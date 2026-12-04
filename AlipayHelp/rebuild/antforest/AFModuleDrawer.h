//
//  AFModuleDrawer.h
//  alipayHelp 3.5.9 — 模块抽屉柜
//
//  背景：Sesame-M 有 337 个配置项，本地设置页原本是「一行一个开关」的平铺列表，
//  移植庄园一个模块就要再加 9 行，几轮之后面板会失控。
//
//  这里改成「抽屉柜」：一屏之内每个模块是一节，点标题展开/收起，展开后直接看到
//  该模块自己的开关（按模块内部再分小组），不需要再点进二级页。每个模块只实现
//  AFModuleProviding，抽屉柜不关心它是庄园还是农场。
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@protocol AFModuleProviding <NSObject>
@required
/// 稳定标识，用于记「这一节展开没展开」，不参与存储。
- (NSString *)moduleIdentifier;
/// 抽屉标题，如「蚂蚁庄园」。
- (NSString *)moduleTitle;
/// 分组数据源：[{section:NSString, items:[{key,title,detail}]}]。
- (NSArray<NSDictionary *> *)settingsGroups;
- (BOOL)switchOn:(NSString *)key;
- (void)setSwitch:(NSString *)key on:(BOOL)on;
/// 一行状态，显示在抽屉标题下方，如「3 项已开 · bridge 已绑定」。
- (NSString *)statusSummary;
/// 无视开关跑一轮（抽屉展开后最后一行的「立即执行」）。
- (void)runAutoFlowsForce:(BOOL)force;
@end

@interface AFModuleDrawer : UITableViewController

/// 模块注册入口（可重复调用，按 moduleIdentifier 去重）。
+ (void)registerProvider:(id<AFModuleProviding>)provider;

/// 抽屉柜；外面套一层 UINavigationController 再 present。
+ (instancetype)sharedDrawer;

@end
