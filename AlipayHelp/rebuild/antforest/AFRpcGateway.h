//
//  AFRpcGateway.h
//  alipayHelp 3.5.9 — 通用 H5 RPC 收发网关
//
//  为什么需要它：
//  Sesame-M 的每个业务方法都是「发一条 RPC → 读回包字段 → 再发下一条」的同步写法
//  （Android 侧 ApplicationHook.requestString 是阻塞的）。iOS 的 H5 bridge 只有异步
//  flush，没有同步返回，所以要把「请求 → 回包」用 callbackId 配对成一次异步事务。
//
//  报文壳与本地既有实现保持一致（见 AntForestManagerV3328Merged.m 的发包模板 /
//  AFV4Modules flushOp:requestData:bridge:url:tag:）：
//    [{"handlerName":"rpc","data":{"operationType":%@,"headers":{"source":…},
//      "requestData":[%@],"getResponse":true},"callbackId":"rpc_af_gw_…"}]
//  回包由 PortEntry 的 transformResponseData 与 AntForestManager 的 handleFarmResponse:
//  统一喂进 -dispatchResponse:，按 responseId/callbackId 找回对应的 completion。
//
//  ⚠️ 约束：默认 bridge 为空时**不发包**。庄园/农场等模块各自在页面绑定时
//  attach 自己的 bridge，避免在森林首页桥上发庄园 operation。
//

#import <Foundation/Foundation.h>

/// 回包回调：ok=服务端是否成功；payload=已解包的业务字典（优先 resData）；error=本地失败原因（超时/无 bridge）。
typedef void (^AFRpcCompletion)(BOOL ok, NSDictionary *payload, NSString *error);

@interface AFRpcGateway : NSObject

+ (instancetype)shared;

/// 模块绑定的 bridge / 页面 URL（弱引用；页面销毁后自动失效）。
@property (nonatomic, weak) id defaultBridge;
@property (nonatomic, copy) NSString *defaultURL;

/// 单条请求的回包等待上限，默认 20 秒；超时回调 error=@"timeout"。
@property (nonatomic, assign) NSTimeInterval timeout;

/// 未完成请求数（排障用）。
@property (nonatomic, readonly) NSUInteger pendingCount;

/// 发一条 H5 RPC。body 为 requestData 数组里的那个对象（本方法负责外层数组与报文壳）。
/// @return 是否真的发出去（无 bridge / operation 为空 → NO，并立即回调 no-bridge）。
- (BOOL)sendOperation:(NSString *)operation
                  body:(NSDictionary *)body
                   tag:(NSString *)tag
            completion:(AFRpcCompletion)completion;

/// 指定 bridge / url 的版本：多个模块各自绑页面时，必须用它，否则会串到别人的页面上。
- (BOOL)sendOperation:(NSString *)operation
                  body:(NSDictionary *)body
                   tag:(NSString *)tag
                bridge:(id)bridge
                   url:(NSString *)url
            completion:(AFRpcCompletion)completion;

/// 回包入口，可重复调用（不命中 pending 时静默忽略）。
- (void)dispatchResponse:(id)response;

/// 解包：优先 resData，其次 data，最后原字典。
+ (NSDictionary *)payloadOf:(NSDictionary *)response;

/// 回包里的失败文案（error/errorMessage/errorMsg/memo/resultMsg），模块用来区分「可跳过」与真失败。
+ (NSString *)errorTextOfPayload:(NSDictionary *)payload;

/// 只取消某个模块的挂起请求（按 tag 前缀，例如 @"manor_"），避免换页时误杀别的模块在飞的请求。
- (void)cancelPendingWithTagPrefix:(NSString *)prefix;

/// 释放所有未完成请求（页面销毁/关闭模块时用），逐个回调 cancelled。
- (void)cancelAll;

@end
