//
//  BackgroundKeepAlive.h
//  alipayHelp
//
//  支付宝进程内的轻量保活模块。
//
//  设计目标（与 ImmortalizerJailed 的“改场景/改 applicationState”方案完全不同）：
//  1. 不 Hook FBSWorkspaceScenesClient，不丢 scene 回调，避免把 FrontBoard/SpringBoard 拖死；
//  2. 不 Hook UIApplication.applicationState，不伪造前后台状态；
//  3. 不创建任何 UIWindow，不抢 key window；
//  4. 只使用系统公开的后台能力：优先 location 后台模式（iOS 17 配合
//     CLBackgroundActivitySession），不可用时回退低幅白噪声；两者都没有时退化为
//     有限次 beginBackgroundTask 续期，并在日志里明确说明限制。
//
//  由 PortEntryV3328Merged.m 的 constructor 在 initializeManager() 之后启动，
//  并跟随“自动收取 + 后台循环”两个开关（AntForestManager.enableAutoCollect /
//  enableBackgroundLoop）；任一关闭即停止保活。
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface AFBackgroundKeepAlive : NSObject

+ (instancetype)sharedInstance;

/// 安装通知监听并打印一次运行环境诊断。重复调用无副作用。
- (void)start;

/// 根据当前开关/前后台状态重新计算是否应该保活。切换“后台循环”开关后调用。
- (void)refresh;

/// 立即停止定位、低幅噪声与后台任务（回到前台或用户关闭开关时）。
- (void)stop;

@end

NS_ASSUME_NONNULL_END
