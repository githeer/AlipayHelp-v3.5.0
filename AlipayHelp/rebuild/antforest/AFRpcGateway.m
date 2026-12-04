//
//  AFRpcGateway.m
//  alipayHelp 3.5.9 — 通用 H5 RPC 收发网关
//

#import "AFRpcGateway.h"
#import "AntForestManager.h"
#include <stdlib.h>

// 业务 operation 的 source 写在各自 body 里；报文体本身照抄宿主形状，不额外加 headers。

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
// 未命中回包只记前 12 条，避免页面一刷新就刷屏。
@property (nonatomic, assign) NSInteger orphanLogged;
// 发送/回包形状诊断各记前 8 条。
@property (nonatomic, assign) NSInteger traceSendLogged;
@property (nonatomic, assign) NSInteger traceRecvLogged;
// 同一个 bridge 连续多少次没有回包：真机在庄园「星星球」这类子页上绑到的 bridge 不回包，
// 不熔断的话每个 flow 都要干等 20 秒，一轮下来好几分钟。
@property (nonatomic, weak) id muteBridge;
@property (nonatomic, assign) NSInteger muteStreak;
// 先声明再使用：dispatchResponse: 里同步判定，晚于本方法定义会退化成未知 selector（ARC 下 id→BOOL 直接报错）。
- (BOOL)afgw_successOf:(NSDictionary *)payload;
- (NSString *)afgw_errorTextOf:(NSDictionary *)payload;
- (NSDictionary *)afgw_responseDictFrom:(id)response;
- (void)afgw_noteOrphanResponse:(NSString *)key;
- (void)afgw_finishEntry:(NSDictionary *)entry response:(NSDictionary *)dict;
- (BOOL)afgw_isBenignDuplicate:(NSString *)text;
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
    if (![bridge respondsToSelector:@selector(_doFlushMessageQueue:url:)]) {
        if (completion) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(NO, nil, @"no-flush");
            });
        }
        return NO;
    }
    if (bridge == self.muteBridge && self.muteStreak >= 3) {
        if (completion) {
            dispatch_async(dispatch_get_main_queue(), ^{
                completion(NO, nil, @"bridge-mute");
            });
        }
        return NO;
    }

    // callbackId 必须和宿主自己发的报文同构：`rpc_<毫秒时间戳>.<随机数>`。
    // 3.5.8 里能稳定收到回包的庄园请求（enterFarm/feedAnimal/syncAnimalStatus）全是这个形状；
    // 自造的 `rpc_af_gw_<tag>_<rand>` 在前端 rpc 分发里收不到回包（真机实测 3 个 flow 全 timeout）。
    // tag 只用于本进程内按前缀取消，不参与回包匹配，所以不需要出现在 id 里。
    long long cbMs = (long long)([[NSDate date] timeIntervalSince1970] * 1000);
    NSString *cbId = [NSString stringWithFormat:@"rpc_%lld.%@", cbMs, AFGWRandom15()];
    // 报文体同样照抄宿主自己的形状：庄园这一族报文没有 headers 字段，多塞 headers 会被前端 rpc 处理链丢掉。
    NSString *message = [NSString stringWithFormat:
        @"[{\"handlerName\":\"rpc\",\"data\":{\"operationType\":\"%@\",\"showError\":false,"
         "\"showLoading\":false,\"requestData\":%@,\"getResponse\":true},\"callbackId\":\"%@\"}]",
        operation, AFGWJSONString(body ? @[body] : @[]), cbId];

    NSMutableDictionary *entry = [NSMutableDictionary dictionary];
    entry[@"operation"] = [operation copy];
    entry[@"block"] = [completion copy];
    entry[@"tag"] = tag.length ? [tag copy] : @"op";
    entry[@"at"] = @([[NSDate date] timeIntervalSince1970]);

    @synchronized(self) {
        self.pending[cbId] = entry;
    }

    // 诊断：真机上「包到底发出去没有、发给谁」只能靠这几行。只记前 8 条，正常跑一次不会刷屏。
    if (self.traceSendLogged < 8) {
        self.traceSendLogged += 1;
        NSString *urlHost = url.length ? url : @"(nil)";
        NSString *cls = NSStringFromClass([bridge class]);
        BOOL flushable = [bridge respondsToSelector:@selector(_doFlushMessageQueue:url:)];
        [[AntForestManager sharedInstance] addLog:[NSString stringWithFormat:
            @"网关调试 · 发送 %@ → bridge=%@ flush=%d url=%@ cid=%@",
            operation, cls, (int)flushable, urlHost, cbId]];
    }

    [[AntForestManager sharedInstance] safeFlushBridge:bridge message:message url:url];

    NSTimeInterval timeout = self.timeout > 0 ? self.timeout : 20.0;
    __weak typeof(self) weakSelf = self;
    id bridgeRef = bridge;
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
        // 同一个 bridge 连续无回包 → 熔断，后面的 flow 立刻失败而不是各等 20 秒。
        if (bridgeRef == self_.muteBridge) {
            self_.muteStreak += 1;
        } else {
            self_.muteBridge = bridgeRef;
            self_.muteStreak = 1;
        }
        if (self_.muteStreak == 3) {
            [[AntForestManager sharedInstance] addLog:
                @"网关 · 这个页面的 bridge 连续 3 次没有回包，本轮剩余请求直接跳过（回到庄园首页再试）"];
        }
        if (block) block(NO, nil, @"timeout");
    });
    return YES;
}

- (void)dispatchResponse:(id)response {
    NSDictionary *dict = [self afgw_responseDictFrom:response];
    // 诊断：有在飞请求时，把进来的回包形状记前 8 条（含没有 id 字段的），否则 timeout 无从判断。
    if (dict && self.pending.count > 0 && self.traceRecvLogged < 8) {
        self.traceRecvLogged += 1;
        NSArray *keys = [dict.allKeys sortedArrayUsingSelector:@selector(compare:)];
        [[AntForestManager sharedInstance] addLog:[NSString stringWithFormat:
            @"网关调试 · 回包 keys=[%@] pend=%lu",
            [keys componentsJoinedByString:@","], (unsigned long)self.pending.count]];
    }
    if (!dict) return;
    // 真机上 3.5.8 的庄园回包（XRJsBridge / render.alipay.com 页）长这样：
    //   keys=[ariverRpcTraceId,header,resData] 或 [ariverRpcTraceId,memo,resultCode,success]
    // **没有 responseId / callbackId**，所以按 id 匹配永远打不中。改成：只有一条在飞请求时直接认领，
    // 多条在飞时按 FIFO 认领最早的一条（各 flow 是顺序发包，decoys 极少）。
    id respId = dict[@"responseId"] ?: dict[@"callbackId"];
    if (respId == nil || (![respId isKindOfClass:[NSString class]] && ![respId isKindOfClass:[NSNumber class]])) {
        NSMutableDictionary *claimedKey = nil;
        NSMutableDictionary *claimedEntry = nil;
        @synchronized(self) {
            if (self.pending.count > 0) {
                NSArray *ordered = [self.pending.allKeys sortedArrayUsingComparator:^NSComparisonResult(id a, id b) {
                    NSNumber *ta = self.pending[a][@"at"] ?: @0;
                    NSNumber *tb = self.pending[b][@"at"] ?: @0;
                    return [ta compare:tb];
                }];
                NSString *firstKey = ordered.firstObject;
                claimedEntry = self.pending[firstKey];
                if (claimedEntry) [self.pending removeObjectForKey:firstKey];
            }
        }
        if (!claimedEntry) return;
        if (self.traceRecvLogged < 8) {
            self.traceRecvLogged += 1;
            [[AntForestManager sharedInstance] addLog:[NSString stringWithFormat:
                @"网关调试 · 无 id 回包按顺序认领 %@", claimedEntry[@"operation"] ?: @"?"]];
        }
        [self afgw_finishEntry:claimedEntry response:dict];
        return;
    }
    NSString *key = [respId isKindOfClass:[NSString class]]
        ? (NSString *)respId : [respId description];
    if (!key.length) return;

    NSMutableDictionary *entry = nil;
    @synchronized(self) {
        entry = self.pending[key];
        if (entry) [self.pending removeObjectForKey:key];
    }

    // 兜底 1：前端有时回的是自己的 responseId 而不是原 callbackId。回包里一般带着 operationType，
    // 只要当前只有一条同 operation 的在飞请求，就可以安全认领（多请求时宁可超时也不猜错）。
    if (!entry) {
        NSString *operation = dict[@"operationType"];
        if (operation.length) {
            NSString *matchedKey = nil;
            NSInteger hits = 0;
            @synchronized(self) {
                for (NSString *k in self.pending) {
                    NSMutableDictionary *item = self.pending[k];
                    if ([item[@"operation"] isEqualToString:operation]) {
                        matchedKey = k;
                        hits++;
                    }
                }
                if (hits == 1 && matchedKey) {
                    entry = self.pending[matchedKey];
                    [self.pending removeObjectForKey:matchedKey];
                }
            }
        }
    }

    if (!entry) {
        [self afgw_noteOrphanResponse:key];
        return;
    }
    [self afgw_finishEntry:entry response:dict];
}

/// 命中/认领到回包后的统一收尾：解析 payload、判成败、清熔断、回调。
- (void)afgw_finishEntry:(NSDictionary *)entry response:(NSDictionary *)dict {
    NSDictionary *payload = [AFRpcGateway payloadOf:dict];
    BOOL ok = [self afgw_successOf:payload];
    // 「重复签到/已领取」这类不是失败：动作幂等，服务端只是告诉我们今天已经做过。
    NSString *benign = ok ? nil : [self afgw_errorTextOf:payload];
    if (!ok && [self afgw_isBenignDuplicate:benign]) {
        ok = YES;
    }
    // 有回包就说明这个 bridge 是活的，清掉无回包计数。
    self.muteStreak = 0;
    self.muteBridge = nil;
    AFRpcCompletion block = entry[@"block"];
    if (block) {
        // 从前端回调里退一步再执行，避免在 responseData 转换过程中重入发包。
        NSString *reason = ok ? nil : [self afgw_errorTextOf:payload];
        dispatch_async(dispatch_get_main_queue(), ^{
            block(ok, payload, reason);
        });
    }
}

/// 幂等动作的「已经做过」不算错误（真机 sign 会回 memo=重复签到）。
- (BOOL)afgw_isBenignDuplicate:(NSString *)text {
    if (!text.length) return NO;
    for (NSString *word in @[@"重复", @"已签到", @"已领取", @"已经领取", @"今日已", @"已参与", @"已结束"]) {
        if ([text rangeOfString:word].location != NSNotFound) return YES;
    }
    return NO;
}

- (NSDictionary *)afgw_responseDictFrom:(id)response {
    if ([response isKindOfClass:[NSDictionary class]]) return (NSDictionary *)response;
    if ([response isKindOfClass:[NSArray class]]) {
        for (id item in (NSArray *)response) {
            if ([item isKindOfClass:[NSDictionary class]]) return (NSDictionary *)item;
        }
        return nil;
    }
    // 有些回包在 transformResponseData: 里是 JSON 字符串（不是字典）；不解析就会永远匹配不上。
    if ([response isKindOfClass:[NSString class]] || [response isKindOfClass:[NSData class]]) {
        NSData *data = [response isKindOfClass:[NSData class]]
            ? (NSData *)response
            : [(NSString *)response dataUsingEncoding:NSUTF8StringEncoding];
        if (!data.length) return nil;
        id parsed = [NSJSONSerialization JSONObjectWithData:data options:0 error:NULL];
        if ([parsed isKindOfClass:[NSDictionary class]]) return (NSDictionary *)parsed;
        if ([parsed isKindOfClass:[NSArray class]]) {
            for (id item in (NSArray *)parsed) {
                if ([item isKindOfClass:[NSDictionary class]]) return (NSDictionary *)item;
            }
        }
    }
    return nil;
}

// 回包 id 没命中时记一条：真机上 timeout 到底有没有回包、回包 id 长什么样，只能靠这条日志判断。
- (void)afgw_noteOrphanResponse:(NSString *)key {
    if (self.orphanLogged >= 12) return;
    self.orphanLogged += 1;
    NSString *preview = key.length > 48 ? [key substringToIndex:48] : key;
    [[AntForestManager sharedInstance] addLog:[NSString stringWithFormat:@"网关 · 回包未匹配：%@", preview]];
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
    id msg = payload[@"error"] ?: payload[@"errorMessage"] ?: payload[@"errorMsg"] ?: payload[@"memo"] ?: payload[@"resultMsg"];
    if ([msg isKindOfClass:[NSString class]] && [(NSString *)msg length]) return (NSString *)msg;
    id code = payload[@"resultCode"];
    if (code != nil) {
        return [NSString stringWithFormat:@"resultCode=%@",
                [code isKindOfClass:[NSString class]] ? (NSString *)code : [code description]];
    }
    return @"failed";
}

+ (NSString *)errorTextOfPayload:(NSDictionary *)payload {
    return [[AFRpcGateway shared] afgw_errorTextOf:payload];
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
