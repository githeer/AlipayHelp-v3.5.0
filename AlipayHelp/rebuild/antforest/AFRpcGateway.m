//
//  AFRpcGateway.m
//  alipayHelp 3.5.9 — 通用 H5 RPC 收发网关
//

#import "AFRpcGateway.h"
#import "AntForestManager.h"
#include <stdlib.h>

// 与既有发包实现同一套 headers；业务 operation 的 source 由各模块写在 body 里。
static NSString *const kAFGWHeaderSource = @"chInfo_ch_appcenter__chsub_9patch";

static NSString *AFGWJSONString(id obj) {
    if (!obj) return @"[]";
    if ([obj isKindOfClass:[NSString class]]) return (NSString *)obj;
    if ([NSJSONSerialization isValidJSONObject:obj]) {
        NSData *data = [NSJSONSerialization dataWithJSONObject:obj options:0 error:NULL];
        if (data.length) {
            NSString *s = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
            if (s.length) return s;
        }
    }
    return @"[]";
}

static NSString *AFGWRandom15(void) {
    NSMutableString *s = [NSMutableString stringWithCapacity:15];
    for (NSInteger i = 0; i < 15; i++) {
        [s appendFormat:@"%d", (int)arc4random_uniform(10)];
    }
    return s;
}

@interface AFRpcGateway ()
@property (nonatomic, strong) NSMutableDictionary<NSString *, NSMutableDictionary *> *pending;
// 先声明再使用：dispatchResponse: 里同步判定，晚于本方法定义会退化成未知 selector（ARC 下 id→BOOL 直接报错）。
- (BOOL)afgw_successOf:(NSDictionary *)payload;
- (NSString *)afgw_errorTextOf:(NSDictionary *)payload;
@end

@implementation AFRpcGateway

+ (instancetype)shared {
    static AFRpcGateway *inst = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        inst = [[AFRpcGateway alloc] init];
    });
    return inst;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _pending = [NSMutableDictionary dictionary];
        _timeout = 20.0;
    }
    return self;
}

- (NSUInteger)pendingCount {
    @synchronized(self) {
        return self.pending.count;
    }
}

+ (NSDictionary *)payloadOf:(NSDictionary *)response {
    if (![response isKindOfClass:[NSDictionary class]]) return nil;
    id resData = response[@"resData"];
    if ([resData isKindOfClass:[NSDictionary class]]) return (NSDictionary *)resData;
    if ([resData isKindOfClass:[NSString class]] && [(NSString *)resData length]) {
        // 部分 operation 的 resData 是 JSON 字符串；模块统一按字典取字段，这里先解一层。
        id parsed = [NSJSONSerialization JSONObjectWithData:[(NSString *)resData dataUsingEncoding:NSUTF8StringEncoding]
                                                     options:0
                                                       error:NULL];
        if ([parsed isKindOfClass:[NSDictionary class]]) return (NSDictionary *)parsed;
    }
    id data = response[@"data"];
    if ([data isKindOfClass:[NSDictionary class]]) return (NSDictionary *)data;
    return response;
}

- (BOOL)sendOperation:(NSString *)operation
                  body:(NSDictionary *)body
                   tag:(NSString *)tag
            completion:(AFRpcCompletion)completion {
    return [self sendOperation:operation body:body tag:tag bridge:nil url:nil completion:completion];
}

- (BOOL)sendOperation:(NSString *)operation
                  body:(NSDictionary *)body
                   tag:(NSString *)tag
                bridge:(id)bridge
                   url:(NSString *)url
            completion:(AFRpcCompletion)completion {
    if (!operation.length) return NO;

    if (!bridge) bridge = self.defaultBridge;
    if (!url.length) url = self.defaultURL;
    if (!bridge) {
        if (completion) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(NO, nil, @"no-bridge");
            });
        }
        return NO;
    }

    NSString *cbId = [NSString stringWithFormat:@"rpc_af_gw_%@_%@",
                      tag.length ? tag : @"op", AFGWRandom15()];
    NSString *message = [NSString stringWithFormat:
        @"[{\"handlerName\":\"rpc\",\"data\":{\"operationType\":\"%@\",\"showError\":false,"
         "\"showLoading\":false,\"headers\":{\"source\":\"%@\",\"ags-source\":\"%@\"},"
         "\"requestData\":%@,\"getResponse\":true},\"callbackId\":\"%@\"}]",
        operation, kAFGWHeaderSource, kAFGWHeaderSource,
        AFGWJSONString(body ? @[body] : @[]), cbId];

    NSMutableDictionary *entry = [NSMutableDictionary dictionary];
    entry[@"operation"] = [operation copy];
    entry[@"block"] = [completion copy];
    entry[@"tag"] = tag.length ? [tag copy] : @"op";
    entry[@"at"] = @([[NSDate date] timeIntervalSince1970]);

    @synchronized(self) {
        self.pending[cbId] = entry;
    }

    [[AntForestManager sharedInstance] safeFlushBridge:bridge message:message url:url];

    NSTimeInterval timeout = self.timeout > 0 ? self.timeout : 20.0;
    __weak typeof(self) weakSelf = self;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(timeout * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        typeof(self) self_ = weakSelf;
        if (!self_) return;
        NSMutableDictionary *pendingEntry = nil;
        @synchronized(self_) {
            pendingEntry = self_.pending[cbId];
            if (pendingEntry) [self_.pending removeObjectForKey:cbId];
        }
        if (!pendingEntry) return;
        AFRpcCompletion block = pendingEntry[@"block"];
        if (block) block(NO, nil, @"timeout");
    });
    return YES;
}

- (void)dispatchResponse:(id)response {
    if (![response isKindOfClass:[NSDictionary class]]) return;
    NSDictionary *dict = (NSDictionary *)response;
    id respId = dict[@"responseId"] ?: dict[@"callbackId"];
    if (respId == nil) return;
    NSString *key = [respId isKindOfClass:[NSString class]]
        ? (NSString *)respId : [respId description];
    if (!key.length) return;

    NSMutableDictionary *entry = nil;
    @synchronized(self) {
        entry = self.pending[key];
        if (entry) [self.pending removeObjectForKey:key];
    }
    if (!entry) return;

    NSDictionary *payload = [AFRpcGateway payloadOf:dict];
    BOOL ok = [self afgw_successOf:payload];
    AFRpcCompletion block = entry[@"block"];
    if (block) {
        // 从前端回调里退一步再执行，避免在 responseData 转换过程中重入发包。
        NSString *reason = ok ? nil : [self afgw_errorTextOf:payload];
        dispatch_async(dispatch_get_main_queue(), ^{
            block(ok, payload, reason);
        });
    }
}

- (BOOL)afgw_successOf:(NSDictionary *)payload {
    if (![payload isKindOfClass:[NSDictionary class]]) return NO;
    // Sesame-M 的新通道判定的是 success/isSuccess（NewRpcBridge.java:139-162），resultCode 只是补充；
    // 两者都在时以 success 为准，避免把 resultCode 的非 100 开头成功码误判成失败。
    id flag = payload[@"success"] ?: payload[@"isSuccess"];
    if (flag != nil) {
        if ([flag respondsToSelector:@selector(boolValue)]) return [flag boolValue];
        return YES;
    }
    id code = payload[@"resultCode"];
    if (code != nil) {
        NSString *cs = [code isKindOfClass:[NSString class]] ? (NSString *)code : [code description];
        return [cs hasPrefix:@"100"] || [cs isEqualToString:@"200"] || [cs hasPrefix:@"1000"];
    }
    return YES;
}

- (NSString *)afgw_errorTextOf:(NSDictionary *)payload {
    if (![payload isKindOfClass:[NSDictionary class]]) return @"bad-response";
    id msg = payload[@"error"] ?: payload[@"errorMsg"] ?: payload[@"memo"] ?: payload[@"resultMsg"];
    if ([msg isKindOfClass:[NSString class]] && [(NSString *)msg length]) return (NSString *)msg;
    id code = payload[@"resultCode"];
    if (code != nil) {
        return [NSString stringWithFormat:@"resultCode=%@",
                [code isKindOfClass:[NSString class]] ? (NSString *)code : [code description]];
    }
    return @"failed";
}

- (void)cancelPendingWithTagPrefix:(NSString *)prefix {
    if (!prefix.length) return;
    NSMutableArray<NSMutableDictionary *> *matched = [NSMutableArray array];
    @synchronized(self) {
        for (NSString *key in self.pending.allKeys) {
            NSMutableDictionary *entry = self.pending[key];
            NSString *tag = entry[@"tag"];
            if ([tag hasPrefix:prefix]) {
                [matched addObject:entry];
                [self.pending removeObjectForKey:key];
            }
        }
    }
    for (NSMutableDictionary *entry in matched) {
        AFRpcCompletion block = entry[@"block"];
        if (!block) continue;
        // 与 dispatchResponse: 一致：异步回调，避免在 attachBridge 的调用栈里重入发包。
        dispatch_async(dispatch_get_main_queue(), ^{
            block(NO, nil, @"cancelled");
        });
    }
}

- (void)cancelAll {
    NSArray<NSMutableDictionary *> *all = nil;
    @synchronized(self) {
        all = self.pending.allValues;
        [self.pending removeAllObjects];
    }
    for (NSMutableDictionary *entry in all) {
        AFRpcCompletion block = entry[@"block"];
        if (block) block(NO, nil, @"cancelled");
    }
}

@end
