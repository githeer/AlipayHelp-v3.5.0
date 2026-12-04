//
//  AFDodoModule.h
//  alipayHelp 3.5.9 — 神奇物种（antdodo）模块
//
//  移植来源：Sesame-M model/task/antDodo/AntDodo.java + AntDodoRpcCall.java（GPL-3.0）。
//  这里只重写 operation 名、请求体、判定字段与时序，没有翻译 Java 代码。
//  本模块的 flow 全部是纯 RPC，不需要打开物种小程序或点页面。
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "AFModuleDrawer.h"

@interface AFDodoModule : NSObject <AFModuleProviding>

+ (instancetype)shared;

/// 页面 URL 判定：物种 H5 页 URL 形如 ...antdodo...，用它决定什么时候把页面 bridge 交给模块。
+ (BOOL)isDodoURL:(NSString *)url;

- (void)loadSwitchesFromDefaults;
- (void)attachBridge:(id)bridge url:(NSString *)url;

/// 页面来了就跑一轮（模块内自带冷却，不会每次回包都触发）。
- (void)runAutoFlowsIfNeeded;

/// 抽屉柜「立即执行」：force=YES 时无视开关与冷却。
- (void)runAutoFlowsForce:(BOOL)force;

@end
