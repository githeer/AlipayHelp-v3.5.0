//
//  AFStallModule.h
//  alipayHelp 3.6.2 — 蚂蚁新村（antstall）模块
//
//  移植自 Sesame-M 的 model/task/antStall/（AntStallRpcCall.java 315 行 /
//  AntStall.java 1318 行）。它和庄园模块共用同一套 H5 RPC 网关：
//  先由页面进入时绑定 bridge，之后按开关顺序跑 flow。
//

#import <Foundation/Foundation.h>
#import "AFModuleDrawer.h"

@interface AFStallModule : NSObject <AFModuleProviding>

+ (instancetype)shared;

/// 页面 URL 是否属于蚂蚁新村（含摆摊/贴罚单/公益等子页）。
+ (BOOL)isStallURL:(NSString *)url;

/// 回包是否属于新村（用于在没有 URL 时补绑 bridge）。
+ (BOOL)isStallPayload:(NSDictionary *)payload;

- (void)loadSwitchesFromDefaults;
- (void)attachBridge:(id)bridge url:(NSString *)url;
- (void)runAutoFlowsIfNeeded;
- (void)runAutoFlowsForce:(BOOL)force;

@end