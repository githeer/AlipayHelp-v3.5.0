//
//  AFManorModule.h
//  alipayHelp 3.5.9 — 蚂蚁庄园模块（Sesame-M 移植第 1 步）
//
//  移植来源：https://github.com/aw1y2z/Sesame-M （GPL-3.0）的
//  app/src/main/java/io/github/aw1y2z/sesame/model/task/antFarm/AntFarmRpcCall.java
//  这里**不是**代码级翻译，而是把 RPC operation + 请求体 + 时序/去重语义在 iOS 侧重写；
//  每条 flow 的证据出处见 .m 内注释与 references/SESAME-M-ASSESSMENT.md。
//
//  本模块只做「RPC 即可完成」的庄园自动化，不依赖页面点击：
//    签到 / 收取爱心鸡蛋 / 收麦子 / 工具任务领奖 / 装扮抽抽乐 / 游戏宝箱 /
//    小鸡厨房（食材·做饭·厨余）/ 小鸡乐园改分 / 爱心鸡结号赛季奖励
//  需要真人页面或广告的环节（视频任务、看广告）不在此列。
//
//  开关：NSUserDefaults 同名键，默认值见 AFManorTable()（在 .m）。
//  UI：设置面板的「模块抽屉柜」用 -settingsGroups 渲染，不再往平铺列表里加行。
//

#import <Foundation/Foundation.h>
#import "AFModuleDrawer.h"

@interface AFManorModule : NSObject <AFModuleProviding>

+ (instancetype)shared;

#pragma mark - 开关
- (void)loadSwitchesFromDefaults;
- (BOOL)switchOn:(NSString *)key;
- (void)setSwitch:(NSString *)key on:(BOOL)on;

/// 抽屉柜数据源：[{section:NSString, items:[{key,title,detail}]}]，顺序稳定。
- (NSArray<NSDictionary *> *)settingsGroups;

#pragma mark - 运行
/// 庄园页面（或庄园回包）出现时调用：挂上该页 bridge，然后按开关跑一轮。
- (void)attachBridge:(id)bridge url:(NSString *)url;
/// 自动一轮：只跑已开启的 flow；无开关/无 bridge 时静默返回。
- (void)runAutoFlowsIfNeeded;
/// 手动一轮：force=YES 时无视开关跑全部 flow（抽屉柜里的「立即执行」）。
- (void)runAutoFlowsForce:(BOOL)force;

/// 一句话状态，给抽屉柜标题用。
- (NSString *)statusSummary;

@end
