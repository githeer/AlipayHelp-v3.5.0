//
//  AFPRecoveredConstants.h
//  AntForestPort v3.3.28-ci 恢复常量
//
//  来源：AntForestPort-v3.3.28-ci.dylib 的 __cstring section（只读静态取证）
//  采集：tools/macho_forensics.py → capture/macho-v3.3.28-ci.json
//  证据：antforestport-reverse/evidence-ledger.md E-004 / E-005
//
//  说明：键名与端点字符串逐字来自二进制证据；本文件不含目标项目原始代码，
//        不含 UI 文案、图标、图片、字体或任何资产。
//

#import <Foundation/Foundation.h>

#pragma mark - 基础开关（与 main 骨架语义一致）

static NSString * const AFPEnableAutoCollect      = @"enableAutoCollect";
static NSString * const AFPEnableSelfCollect      = @"enableSelfCollect";
static NSString * const AFPEnableAutoRain         = @"enableAutoRain";
static NSString * const AFPEnableBackgroundLoop   = @"enableBackgroundLoop";
static NSString * const AFPEnableScheduledCollect = @"enableScheduledCollect";
static NSString * const AFPEnableWaterOnLaunch    = @"enableWaterOnLaunch";
static NSString * const AFPEnableAutoWater        = @"enableAutoWater";

#pragma mark - v3.3.28-ci 新增开关（E-004）

static NSString * const AFPEnableAutoRevive       = @"enableAutoRevive";
static NSString * const AFPEnableAutoEarn         = @"enableAutoEarn";
static NSString * const AFPEnableCleanOcean       = @"enableCleanOcean";
static NSString * const AFPEnableAutoOceanTasks   = @"enableAutoOceanTasks";
static NSString * const AFPEnableAutoRewardTasks  = @"enableAutoRewardTasks";
static NSString * const AFPEnableAutoFarmTasks    = @"enableAutoFarmTasks";
static NSString * const AFPEnableAutoPatrolNew    = @"enableAutoPatrolNew";
static NSString * const AFPEnableAutoAIFish       = @"enableAutoAIFish";
static NSString * const AFPEnableAutoManor        = @"enableAutoManor";

#pragma mark - 扩展模块开关（E-004 / E-008）

static NSString * const AFPModuleReading          = @"enableModuleReading";
static NSString * const AFPModuleSesame           = @"enableModuleSesame";
static NSString * const AFPModuleAntstall         = @"enableModuleAntstall";
static NSString * const AFPModuleDodo             = @"enableModuleDodo";
static NSString * const AFPModuleNeverland        = @"enableModuleNeverland";
static NSString * const AFPModuleSports           = @"enableModuleSports";
static NSString * const AFPModuleGoldenbean       = @"enableModuleGoldenbean";
static NSString * const AFPModuleLoanpromo        = @"enableModuleLoanpromo";

#pragma mark - 定时与默认值（E-004）

static NSString * const AFPTimeFormat             = @"HH:mm";
static NSString * const AFPDefaultMorningTime     = @"07:00";
static NSString * const AFPWaterAmount10g         = @"10g";
static NSString * const AFPWaterAmount18g         = @"18g";
static NSString * const AFPWaterAmount33g         = @"33g";
static NSString * const AFPWaterAmount66g         = @"66g";

static NSString * const AFPScheduledCollectTimes  = @"scheduledCollectTimes";
static NSString * const AFPWaterScheduledTimes    = @"waterScheduledTimes";
static NSString * const AFPBackgroundIntervalMin  = @"backgroundIntervalMinutes";
static NSString * const AFPRewardTaskStartTime    = @"rewardTaskStartTime";

#pragma mark - 日志文件路径（E-004 / F-007）

static NSString * const AFPLogFixedPath = @"/var/mobile/Documents/AntForestPort/afp_log_latest.txt";

#pragma mark - RPC 端点字符串（E-005）

static NSString * const AFPRPCFarmCook             = @"antfarm.cook / collectDailyFoodMaterial / useFarmFood";
static NSString * const AFPRPCEcolifeTick          = @"ecolife.rpc.h5.tick / queryHomePage";
static NSString * const AFPRPCGreenFinanceTick     = @"mcaplatformunit GreenFinanceTickService.submitTick / batchSelfCollect";
static NSString * const AFPRPCGrowthTask           = @"zcustprod GrowthTaskRpcManager.pushDailyTask";
static NSString * const AFPRPCMoneyTree            = @"yebbffweb.needle.yebHome.moneyTree.trigger";
static NSString * const AFPRPCOrnaments            = @"antfarm.listOrnaments / saveOrnaments";
static NSString * const AFPRPCFarmTool             = @"antfarm.listFarmTool / useFarmTool / receiveToolTaskReward";
static NSString * const AFPRPCOceanCultivation     = @"antocean.ocean.h5.queryCultivationList / exchangeTree";
static NSString * const AFPRPCFamilyEat            = @"antfarm.familyEatTogether / receiveFamilyAward";
static NSString * const AFPRPCBrowseTask           = @"gamecenteruprod completeBrowseTask / batchReceiveTaskPrize";
static NSString * const AFPRPCSportsWalk           = @"sportsplay.biz.rpc.walk.queryPath / joinPath / go";
static NSString * const AFPRPCDrawActivity         = @"antiepdrawprod enterDrawActivity / drawopengreen";
