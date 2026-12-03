# Static NSConstantArray forensics

## 0x138710 (count=4)
- 0x100000001254d8: '10g'
- 0x100000001254f8: '18g'
- 0x10000000125518: '33g'
- 0x10000000125538: '66g'

## 0x138728 (count=2)
- 0x100000001258b8: '日稳定'
- 0x100000001258d8: '每次随机'

## 0x138740 (count=3)
- 0x10000000125a58: '自动收取能量'
- 0x10000000125a78: 'enableAutoCollect'
- 0x10000000125a98: '森林气泡扫描拾取 · collectEnergy / forFriendCollectEnergy'

## 0x138758 (count=3)
- 0x10000000125ab8: '收取自己能量'
- 0x10000000125ad8: 'enableSelfCollect'
- 0x10000000125af8: '自己首页气泡 · collectEnergy'

## 0x138770 (count=3)
- 0x10000000125b18: '自动复活好友能量'
- 0x10000000125b38: 'enableAutoRevive'
- 0x10000000125b58: 'protectBubble 复活过期能量，每日 6 位'

## 0x138788 (count=3)
- 0x10000000125b78: '好友浇水'
- 0x10000000125638: 'enableAutoWater'
- 0x10000000125b98: 'transferEnergy（按名单与克数）'

## 0x1387a0 (count=3)
- 0x10000000125bb8: '启动浇水后收取'
- 0x100000001255b8: 'enableWaterOnLaunch'
- 0x10000000125bd8: '打开森林首页先浇水再扫能量'

## 0x1387b8 (count=3)
- 0x10000000125bf8: '能量雨'
- 0x10000000125c18: 'enableAutoRain'
- 0x10000000125c38: 'H5 点击驱动（RPC startEnergyRain 未接）'

## 0x1387d0 (count=3)
- 0x10000000125c58: '赚能量（打地鼠）'
- 0x10000000125c78: 'enableAutoEarn'
- 0x10000000125c98: '活动页 H5 点击好友头像'

## 0x1387e8 (count=3)
- 0x10000000125cb8: '神奇海洋 · 清理'
- 0x10000000125cd8: 'enableCleanOcean'
- 0x10000000125cf8: 'cleanOcean / cleanFriendOcean + 拼图收集'

## 0x138800 (count=3)
- 0x10000000125d18: '神奇海洋 · 任务'
- 0x10000000125d38: 'enableAutoOceanTasks'
- 0x10000000125d58: 'queryTaskList → finish / award（ANTOCEAN_TASK）'

## 0x138818 (count=3)
- 0x10000000125d78: '领奖励 & 森林寻宝'
- 0x10000000125d98: 'enableAutoRewardTasks'
- 0x10000000125db8: '任务中心签到/浏览/领奖 + DRAW / LOTTERY 场景'

## 0x138830 (count=3)
- 0x10000000125dd8: '任务中心 · 9 场景'
- 0x10000000125d98: 'enableAutoRewardTasks'
- 0x10000000125df8: 'ANTFARM / ANTSTALL_TASK / LEYUAN×2 / DRAW×2 / ANTOCEAN / ANTAIFISH / HSDWY'

## 0x138848 (count=3)
- 0x10000000125e18: '芭芭农场'
- 0x10000000125e38: 'enableAutoFarmTasks'
- 0x10000000125e58: 'ANTFARM_ORCHARD_TASK_V2 → finish / award 双发 + 换种'

## 0x138860 (count=3)
- 0x10000000125e78: '新版保护地大富翁'
- 0x10000000125e98: 'enableAutoPatrolNew'
- 0x10000000125eb8: 'collectMonopolyCreatureEnergy + HSDWY 任务'

## 0x138878 (count=3)
- 0x10000000125ed8: 'AI摸鱼'
- 0x10000000125ef8: 'enableAutoAIFish'
- 0x10000000125f18: 'ANTAIFISH → finish / award + drawFish'

## 0x138890 (count=3)
- 0x10000000125f38: '我的快递'
- 0x10000000125d98: 'enableAutoRewardTasks'
- 0x10000000125f58: '走主场景通用链路：taskType=KUAIDI_VITALITY / DAOLIU_WODEKUAIDIQUANYI → finish / award'

## 0x1388a8 (count=3)
- 0x10000000125f78: '蚂蚁庄园'
- 0x10000000125f98: 'enableAutoManor'
- 0x10000000125fb8: '签到 / 答题 / 领饲料 / 喂鸡 / 收粪（ANTFARM）'

## 0x1388c0 (count=3)
- 0x10000000125fd8: '定时收取'
- 0x100000001251d8: 'enableScheduledCollect'
- 0x10000000125ff8: '按设定时刻精准命中整点'

## 0x1388d8 (count=3)
- 0x10000000126018: '后台循环'
- 0x10000000126038: 'enableBackgroundLoop'
- 0x10000000126058: 'autoCollectTimer + 5s 脉冲 + beginBackgroundTask 续期'

## 0x138908 (count=3)
- 0x10000000126078: '无纸阅读'
- 0x10000000126098: 'enableModuleReading'
- 0x100000001260b8: 'taskFinish→collectTaskPrize→openTreasureBox（参数全确定，最完整）'

## 0x138920 (count=3)
- 0x100000001260d8: '芝麻粒'
- 0x100000001260f8: 'enableModuleSesame'
- 0x10000000126118: 'queryHome→alchemy→claimAward + 宝箱 queryTreasureBox→openTreasureBox'

## 0x138938 (count=3)
- 0x10000000126138: '蚂蚁新村'
- 0x10000000126158: 'enableModuleAntstall'
- 0x10000000126178: 'sign.today→task.list→task.finish→task.award + collectManure'

## 0x138950 (count=3)
- 0x10000000126198: '神奇物种'
- 0x100000001261b8: 'enableModuleDodo'
- 0x100000001261d8: 'antdodo taskList → antiep.finishTask → receiveTaskAward（af-biodiversity）'

## 0x138968 (count=3)
- 0x100000001261f8: '悦动健康岛'
- 0x10000000126218: 'enableModuleNeverland'
- 0x10000000126238: 'queryBaseinfo→querySign→takeSign→queryTaskCenter→pickBubbleTaskEnergy'

## 0x138980 (count=3)
- 0x10000000126258: '运动（健康金币）'
- 0x10000000126278: 'enableModuleSports'
- 0x10000000126298: 'queryCoinTaskPanel→signInCoinTask（operatorType=signIn）'

## 0x138998 (count=3)
- 0x100000001262b8: '金豆'
- 0x100000001262d8: 'enableModuleGoldenbean'
- 0x100000001262f8: 'index→sign（signKey）→collect（assetIds）'

## 0x1389b0 (count=3)
- 0x10000000126318: '小鸡乐园'
- 0x10000000125f98: 'enableAutoManor'
- 0x10000000126338: 'queryGameList→queryOptionalPlay→drawGameCenterAward（drawTimes=1）'

## 0x1389e0 (count=3)
- 0x10000000126358: '网商银行'
- 0x10000000126378: 'enableModuleLoanpromo'
- 0x10000000126398: '仅 signin.query（cycleCount/cycleType/sceneId）；trigger 无 Sesame 模板，默认不发'

## 0x1389f8 (count=3)
- 0x100000001263b8: '合种'
- 0x10000000125e38: 'enableAutoFarmTasks'
- 0x100000001263d8: 'queryUserCooperatePlantList；cooperateWater 已有模板但未接'

## 0x138a10 (count=3)
- 0x100000001263f8: '合种列表'
- 0x10000000125e38: 'enableAutoFarmTasks'
- 0x10000000126418: 'queryUserCooperatePlantList（列表本身即查询级）'

## 0x138a28 (count=3)
- 0x10000000126438: '林地 / 保护森林'
- 0x10000000125e38: 'enableAutoFarmTasks'
- 0x10000000126458: 'queryAreaTrees + queryTreeItemsForExchange（森林域同域查询）'

## 0x138a40 (count=3)
- 0x10000000126478: '绿色生活'
- 0x10000000125e38: 'enableAutoFarmTasks'
- 0x10000000126498: 'retrieveCurrentActivity（森林域同域查询）'

## 0x138a70 (count=3)
- 0x100000001264b8: '小鸡厨房'
- 0x10000000125598: None
- 0x100000001264d8: 'antfarm.cook / collectDailyFoodMaterial / useFarmFood'

## 0x138a88 (count=3)
- 0x100000001264f8: '小鸡乐园商城'
- 0x10000000125598: None
- 0x10000000126518: 'getMallItemDetail → buyMallItem'

## 0x138aa0 (count=3)
- 0x10000000126538: '活力值商城'
- 0x10000000125598: None
- 0x10000000126558: 'itemList → queryVitalityStoreIndex → antcommonweal.exchangeBenefit（现有 exchangeVitality 只是抽奖兑换 LOTTERY_DRAW）'

## 0x138ab8 (count=3)
- 0x10000000126578: '活力值道具'
- 0x10000000125598: None
- 0x10000000126598: 'antiep.itemList / itemDetail'

## 0x138ad0 (count=3)
- 0x100000001265b8: '绿色行动'
- 0x10000000125598: None
- 0x100000001265d8: 'ecolife.rpc.h5.tick / queryHomePage'

## 0x138ae8 (count=3)
- 0x100000001265f8: '绿色医疗'
- 0x10000000125598: None
- 0x10000000126618: 'iblib.channel.data（produce / harvest_forest_energy）'

## 0x138b00 (count=3)
- 0x10000000126638: '抢好友大战'
- 0x10000000125598: None
- 0x10000000126658: 'antsports.club.home.queryClubHome / train.trainMember'

## 0x138b18 (count=3)
- 0x10000000126678: '会员积分'
- 0x10000000125598: None
- 0x10000000126698: 'antmember.biz.rpc.membertask.h5.executeTask → receivePointByUser'

## 0x138b30 (count=3)
- 0x100000001266b8: '绿色经营'
- 0x10000000125598: None
- 0x100000001266d8: 'mcaplatformunit GreenFinanceTickService.submitTick / batchSelfCollect'

## 0x138b48 (count=3)
- 0x100000001266f8: '芝麻树'
- 0x10000000125598: None
- 0x10000000126718: 'promoprod.play.trigger（refer=zmTree.html）'

## 0x138b60 (count=3)
- 0x10000000126738: '芝麻信用'
- 0x10000000125598: None
- 0x10000000126758: 'zcustprod GrowthTaskRpcManager.pushDailyTask'

## 0x138b78 (count=3)
- 0x10000000126778: '芝麻粒乐游记'
- 0x10000000125598: None
- 0x10000000126798: 'CheckInTaskRpcManager.completeTask（sceneCode=zml）'

## 0x138b90 (count=3)
- 0x100000001267b8: '账单贴纸'
- 0x10000000125598: None
- 0x100000001267d8: 'antfarm.diaryTietie（sceneCode=DIARY）'

## 0x138ba8 (count=3)
- 0x100000001267f8: '余额宝养鱼'
- 0x10000000125598: None
- 0x10000000126818: 'yebbffweb.needle.yebHome.moneyTree.trigger'

## 0x138bc0 (count=3)
- 0x10000000126838: '小鸡装扮'
- 0x10000000125598: None
- 0x10000000126858: 'antfarm.listOrnaments / saveOrnaments'

## 0x138bd8 (count=3)
- 0x10000000126878: '小鸡窝换装'
- 0x10000000125598: None
- 0x10000000126898: 'antfarm.queryLoveCabin（source=LOVECABIN）'

## 0x138bf0 (count=3)
- 0x100000001268b8: '小鸡道具'
- 0x10000000125598: None
- 0x100000001268d8: 'antfarm.listFarmTool / useFarmTool / receiveToolTaskReward'

## 0x138c08 (count=3)
- 0x100000001268f8: '海洋沙滩'
- 0x10000000125598: None
- 0x10000000126918: 'antocean.ocean.h5.queryCultivationList / exchangeTree'

## 0x138c20 (count=3)
- 0x10000000126938: '庄园家庭'
- 0x10000000125598: None
- 0x10000000126958: 'antfarm.familyEatTogether / receiveFamilyAward'

## 0x138c38 (count=3)
- 0x10000000126978: '游戏任务'
- 0x10000000125598: None
- 0x10000000126998: 'gamecenteruprod completeBrowseTask / batchReceiveTaskPrize'

## 0x138c50 (count=3)
- 0x100000001269b8: '第三方APP任务'
- 0x10000000125598: None
- 0x100000001269d8: 'promoprod.applet.trigger（stageCode=send / signup）'

## 0x138c68 (count=3)
- 0x100000001269f8: '助力池'
- 0x10000000125598: None
- 0x10000000126a18: 'antiep.shareP2P / achieveBeShareP2P（ANTSTALL_P2P_SHARER）'

## 0x138c80 (count=3)
- 0x10000000126a38: '行走路线'
- 0x10000000125598: None
- 0x10000000126a58: 'sportsplay.biz.rpc.walk.queryPath / joinPath / go'

## 0x138c98 (count=3)
- 0x10000000126a78: '抽抽乐'
- 0x10000000125598: None
- 0x10000000126a98: 'antiepdrawprod enterDrawActivity / drawopengreen'

## 0x138cc8 (count=3)
- 0x10000000126ab8: '防骗卡'
- 0x10000000125598: None
- 0x10000000126ad8: 'Sesame 与代码均无对应 RPC'

## 0x138ce0 (count=3)
- 0x10000000126af8: '余额宝体验金'
- 0x10000000125598: None
- 0x10000000126b18: '无 RPC；moneyTree.trigger 属养鱼，不含体验金'

## 0x138cf8 (count=3)
- 0x10000000126b38: '花花卡'
- 0x10000000125598: None
- 0x10000000126b58: 'rpc_calls_full.md 零命中'

## 0x138d10 (count=3)
- 0x10000000126b78: '车神卡'
- 0x10000000125598: None
- 0x10000000126b58: 'rpc_calls_full.md 零命中'

## 0x138d28 (count=3)
- 0x10000000126b98: '3小时公益'
- 0x10000000125598: None
- 0x10000000126bb8: '无 RPC（rubick 属森林活动，非公益时长）'

## 0x138d40 (count=3)
- 0x10000000126bd8: '不支持的任务'
- 0x10000000125598: None
- 0x10000000126bf8: '安卓端本地标记机制，无 operationType'

## 0x138d70 (count=5)
- 0x10000000126c18: '① 主流程闭环（查询+执行+领奖）'
- 0x10000000126c38: '② 扩展模块闭环（v3.3.7 新增）'
- 0x10000000126c58: '③ 仅查询（缺执行或领奖）'
- 0x10000000126c78: '④ RPC 模板齐但未接'
- 0x10000000126c98: '⑤ 确实未覆盖'

## 0x138d88 (count=4)
- 0x10000000127c78: '收取'
- 0x10000000125bf8: '能量雨'
- 0x10000000127c98: '浇水'
- 0x10000000127cb8: '庄园'

## 0x138da0 (count=4)
- 0x10000000125a78: 'enableAutoCollect'
- 0x10000000125c18: 'enableAutoRain'
- 0x10000000125638: 'enableAutoWater'
- 0x10000000125f98: 'enableAutoManor'

## 0x138db8 (count=4)
- 0x10000000125a18: '任务清单'
- 0x10000000127578: '收取记录'
- 0x10000000126db8: '功能设置'
- 0x100000001275d8: '复制日志'

## 0x138dd0 (count=4)
- 0x10000000126e18: 'list.bullet'
- 0x10000000127cd8: 'doc.text.fill'
- 0x10000000127cf8: 'slider.horizontal.3'
- 0x100000001275b8: 'doc.on.doc.fill'

## 0x138de8 (count=4)
- 0x10000000125a78: 'enableAutoCollect'
- 0x10000000125c18: 'enableAutoRain'
- 0x10000000125638: 'enableAutoWater'
- 0x10000000125f98: 'enableAutoManor'

## 0x138e00 (count=4)
- 0x10000000127df8: '森林记录'
- 0x10000000127e18: '庄园记录'
- 0x10000000127e38: '农场记录'
- 0x10000000127e58: '全部记录'

## 0x138e18 (count=4)
- 0x10000000127e78: 'tree.fill'
- 0x10000000127e98: 'bird.fill'
- 0x10000000127558: 'leaf.fill'
- 0x10000000127eb8: 'list.bullet.rectangle.fill'

## 0x138e30 (count=18)
- 0x10000000128018: '扩展 ·'
- 0x10000000128038: '[antstall]'
- 0x10000000128058: '[reading]'
- 0x10000000128078: '[dodo]'
- 0x10000000128098: '[sesame]'
- 0x100000001280b8: '[neverland]'
- 0x100000001280d8: '[manor_game]'
- 0x100000001280f8: '[sports]'
- 0x10000000128118: '[goldenbean]'
- 0x10000000128138: '[loanpromo]'
- 0x10000000126138: '蚂蚁新村'
- 0x100000001262b8: '金豆'
- 0x100000001261f8: '悦动健康岛'
- 0x10000000126358: '网商银行'
- 0x10000000126078: '无纸阅读'
- 0x10000000126318: '小鸡乐园'
- 0x10000000126198: '神奇物种'
- 0x100000001260d8: '芝麻粒'

## 0x138e48 (count=10)
- 0x10000000125e18: '芭芭农场'
- 0x10000000128158: '农场'
- 0x10000000128178: '果园'
- 0x10000000128198: 'ORCHARD'
- 0x100000001281b8: 'BABA_FARM'
- 0x100000001281d8: 'AntOrchard'
- 0x100000001281f8: '施肥'
- 0x10000000128218: '肥料'
- 0x10000000128238: 'DEFOLIATION'
- 0x10000000128258: 'PICKFRUIT'

## 0x138e60 (count=11)
- 0x10000000127cb8: '庄园'
- 0x10000000128278: '小鸡'
- 0x10000000128298: '饲料'
- 0x100000001282b8: '喂食'
- 0x100000001282d8: '喂鸡'
- 0x100000001282f8: '收粪'
- 0x10000000128318: '课堂'
- 0x10000000128338: '答题'
- 0x10000000128358: 'manor'
- 0x10000000128378: 'Manor'
- 0x10000000128398: 'ANTFARM_FOOD'

## 0x138e78 (count=20)
- 0x100000001283b8: '森林'
- 0x100000001283d8: '能量'
- 0x100000001283f8: '气泡'
- 0x10000000127c98: '浇水'
- 0x10000000127c78: '收取'
- 0x10000000128418: '复活'
- 0x10000000128438: '巡护'
- 0x10000000128458: '保护地'
- 0x10000000128478: '海洋'
- 0x100000001263b8: '合种'
- 0x10000000128498: '偷'
- 0x100000001284b8: '种树'
- 0x100000001284d8: '活力值'
- 0x100000001284f8: '寻宝'
- 0x10000000128518: '帮助'
- 0x10000000125758: '好友'
- 0x10000000128538: 'forest'
- 0x10000000128558: 'Forest'
- 0x10000000128578: 'ANTFOREST'
- 0x10000000128598: 'ANTOCEAN'

## 0x138e90 (count=4)
- 0x100000001283b8: '森林'
- 0x10000000127cb8: '庄园'
- 0x10000000128158: '农场'
- 0x100000001285b8: '全部'

## 0x138ea8 (count=3)
- 0x10000000125a58: '自动收取能量'
- 0x10000000128658: '扫描成熟气泡自动拾取'
- 0x10000000125a78: 'enableAutoCollect'

## 0x138ec0 (count=3)
- 0x10000000125bf8: '能量雨'
- 0x10000000128678: '能量雨页面自动点击'
- 0x10000000125c18: 'enableAutoRain'

## 0x138ed8 (count=3)
- 0x10000000125b78: '好友浇水'
- 0x10000000128698: '按名单与克数自动浇水'
- 0x10000000125638: 'enableAutoWater'

## 0x138ef0 (count=3)
- 0x10000000125b18: '自动复活好友能量'
- 0x100000001286b8: '每日最多复活 6 位好友'
- 0x10000000125b38: 'enableAutoRevive'

## 0x138f08 (count=3)
- 0x10000000125cb8: '神奇海洋 · 清理'
- 0x10000000126fd8: '自动清理海域与收集拼图'
- 0x10000000125cd8: 'enableCleanOcean'

## 0x138f20 (count=3)
- 0x10000000125d18: '神奇海洋 · 任务'
- 0x100000001286d8: '海洋日常任务与拼图领奖'
- 0x10000000125d38: 'enableAutoOceanTasks'

## 0x138f38 (count=3)
- 0x100000001286f8: '保护地巡护（新版）'
- 0x10000000128718: '自动掷骰子与任务'
- 0x10000000125e98: 'enableAutoPatrolNew'

## 0x138f50 (count=3)
- 0x10000000128738: '保护地巡护（旧版）'
- 0x10000000128758: '旧版物种派遣，默认关闭'
- 0x10000000128778: 'enableAutoPatrol'

## 0x138f80 (count=3)
- 0x10000000125f78: '蚂蚁庄园'
- 0x10000000128798: '签到 / 答题 / 领饲料 / 喂鸡 / 收粪'
- 0x10000000125f98: 'enableAutoManor'

## 0x138f98 (count=3)
- 0x100000001287b8: '芭芭农场 · 做任务'
- 0x100000001287d8: '浏览任务 / 连续签到 / 肥料领取'
- 0x10000000125e38: 'enableAutoFarmTasks'

## 0x138fb0 (count=3)
- 0x10000000126318: '小鸡乐园'
- 0x100000001287f8: '游戏列表 / 可选玩法 / 领奖'
- 0x10000000125f98: 'enableAutoManor'

## 0x138fe0 (count=3)
- 0x100000001262b8: '金豆'
- 0x10000000128838: '签到 / 收取 / 签到日历'
- 0x100000001262d8: 'enableModuleGoldenbean'

## 0x138ff8 (count=3)
- 0x10000000126138: '蚂蚁新村'
- 0x10000000128858: '签到 / 任务列表 / 肥料'
- 0x10000000126158: 'enableModuleAntstall'

## 0x139010 (count=3)
- 0x10000000128878: '运动'
- 0x10000000128898: '走路任务 / 主题 / 金币任务'
- 0x10000000126278: 'enableModuleSports'

## 0x139028 (count=3)
- 0x100000001261f8: '悦动健康岛'
- 0x100000001288b8: '基础信息 / 签到 / 任务中心'
- 0x10000000126218: 'enableModuleNeverland'

## 0x139040 (count=3)
- 0x10000000126358: '网商银行'
- 0x100000001288d8: '签到 / 任务 / 活动领奖'
- 0x10000000126378: 'enableModuleLoanpromo'

## 0x139058 (count=3)
- 0x10000000126078: '无纸阅读'
- 0x100000001288f8: '日常 / 任务中心 / 宝箱'
- 0x10000000126098: 'enableModuleReading'

## 0x139070 (count=3)
- 0x10000000126198: '神奇物种'
- 0x10000000128918: '首页 / 任务 / 收集 / 成就'
- 0x100000001261b8: 'enableModuleDodo'

## 0x139088 (count=3)
- 0x10000000128938: '芝麻粒炼金'
- 0x10000000128958: '炼金 / 金豆 / 宝箱 / 积分任务'
- 0x100000001260f8: 'enableModuleSesame'

## 0x1390b8 (count=3)
- 0x100000001250f8: '定时收取设置'
- 0x10000000126e38: '管理每日固定收取时刻'
- 0x10000000128998: 'ACTION:showSchedule'

## 0x1390d0 (count=3)
- 0x10000000125798: '步数模拟设置'
- 0x10000000126e78: '独立配置支付宝可见步数'
- 0x100000001289b8: 'ACTION:showStepSimulator'

## 0x1390e8 (count=3)
- 0x100000001289d8: '奖励任务时间'
- 0x100000001289f8: '每日开启时刻'
- 0x10000000128a18: 'ACTION:showRewardTimePicker'

## 0x139100 (count=3)
- 0x10000000125a18: '任务清单'
- 0x10000000128a38: '五级覆盖度：闭环 / 扩展 / 仅查询 / 待接 / 未覆盖'
- 0x10000000128a58: 'ACTION:showTaskList'

## 0x139118 (count=3)
- 0x10000000128a78: '导出日志'
- 0x10000000128a98: '全部记录写入文件并复制到剪贴板'
- 0x10000000128ab8: 'ACTION:exportLog'

## 0x139160 (count=7)
- 0x10000000128eb8: 'appId'
- 0x10000000128ed8: 'appID'
- 0x10000000128ef8: 'currentAppId'
- 0x10000000128f18: 'appName'
- 0x10000000128f38: 'name'
- 0x10000000128f58: 'title'
- 0x10000000128f78: 'defaultTitle'

## 0x139178 (count=2)
- 0x10000000129098: 'rvkViewController'
- 0x100000001290b8: 'psdViewController'

## 0x139190 (count=2)
- 0x100000001290d8: 'contentView'
- 0x100000001290f8: 'rvkContentView'

## 0x1391a8 (count=2)
- 0x10000000129118: 'jsBridge'
- 0x10000000129138: 'bridge'

## 0x1391c0 (count=2)
- 0x100000001290d8: 'contentView'
- 0x100000001290f8: 'rvkContentView'

## 0x1391d8 (count=2)
- 0x10000000129118: 'jsBridge'
- 0x10000000129138: 'bridge'

## 0x1391f0 (count=2)
- 0x100000001291f8: 'rvkSession'
- 0x10000000129218: 'session'

## 0x139208 (count=5)
- 0x100000001292f8: 'webView'
- 0x10000000129318: 'psdContentView'
- 0x10000000129338: 'h5WebView'
- 0x100000001290d8: 'contentView'
- 0x100000001290f8: 'rvkContentView'

## 0x139268 (count=6)
- 0x10000000128eb8: 'appId'
- 0x10000000128ed8: 'appID'
- 0x10000000128ef8: 'currentAppId'
- 0x10000000128f18: 'appName'
- 0x10000000128f38: 'name'
- 0x10000000128f58: 'title'

## 0x139280 (count=9)
- 0x1000000012a858: 'displayName'
- 0x1000000012a878: 'userName'
- 0x1000000012a898: 'remarkName'
- 0x10000000128f38: 'name'
- 0x1000000012a8b8: 'nickName'
- 0x1000000012a8d8: 'userDisplayName'
- 0x1000000012a8f8: 'showName'
- 0x1000000012a918: 'realName'
- 0x1000000012a938: 'alias'

## 0x139298 (count=4)
- 0x1000000012a298: 'userBaseInfo'
- 0x1000000012a758: 'userInfo'
- 0x1000000012a958: 'contact'
- 0x1000000012a978: 'extInfo'

## 0x1392b0 (count=4)
- 0x1000000012a778: 'userId'
- 0x1000000012a998: 'userID'
- 0x1000000012a9b8: 'uid'
- 0x1000000012a9d8: 'id'

## 0x1392c8 (count=3)
- 0x1000000012a298: 'userBaseInfo'
- 0x1000000012a758: 'userInfo'
- 0x1000000012a958: 'contact'

## 0x1392e0 (count=2)
- 0x1000000012c5f8: 'ANTFARM'
- 0x10000000128578: 'ANTFOREST'

## 0x1392f8 (count=2)
- 0x1000000012c618: 'ANTSTALL_TASK'
- 0x1000000012ab58: 'chInfo_ch_appcenter__chsub_9patch'

## 0x139310 (count=2)
- 0x12c638: 'ANTFOREST_LEYUAN_DAILY_TASK'
- 0x1000000012ab58: 'chInfo_ch_appcenter__chsub_9patch'

## 0x139328 (count=2)
- 0x1000000012c658: 'ANTORCHARD_LEYUAN_DAILY_TASK'
- 0x1000000012ab58: 'chInfo_ch_appcenter__chsub_9patch'

## 0x139340 (count=2)
- 0x1000000012c4b8: 'ANTFOREST_NORMAL_DRAW_TASK'
- 0x10000000128578: 'ANTFOREST'

## 0x139358 (count=2)
- 0x1000000012c498: 'ANTFOREST_ACTIVITY_DRAW_TASK'
- 0x10000000128578: 'ANTFOREST'

## 0x139370 (count=2)
- 0x1000000012c678: 'ANTOCEAN_TASK'
- 0x1000000012c698: 'ANT_OCEAN'

## 0x139388 (count=2)
- 0x1000000012c2d8: 'ANTAIFISH'
- 0x1000000012c698: 'ANT_OCEAN'

## 0x1393a0 (count=2)
- 0x1000000012c4d8: 'ANTFOREST_MONOPOLY_TASK_HSDWY'
- 0x10000000128578: 'ANTFOREST'

## 0x1393d0 (count=10)
- 0x1000000012cf58: 'MPWuaManager'
- 0x1000000012cf78: 'H5WuaManager'
- 0x1000000012cf98: 'APWebViewUAProvider'
- 0x1000000012cfb8: 'AlipayWua'
- 0x1000000012cfd8: 'MPWua'
- 0x1000000012cff8: 'APWuaUtils'
- 0x1000000012d018: 'H5WuaHelper'
- 0x1000000012d038: 'APWebViewWua'
- 0x1000000012d058: 'WuaManager'
- 0x1000000012d078: 'APWuaManager'

## 0x1393e8 (count=6)
- 0x1000000012d098: 'getWua'
- 0x1000000012cf18: 'wua'
- 0x1000000012d0b8: 'currentWua'
- 0x1000000012d0d8: 'getWUA'
- 0x1000000012d0f8: 'wuaString'
- 0x1000000012d118: 'sharedWua'

## 0x139400 (count=3)
- 0x1000000012d138: 'sharedInstance'
- 0x1000000012d158: 'shared'
- 0x1000000012d178: 'defaultManager'

## 0x139418 (count=2)
- 0x1000000012ddd8: 'alipay.antmember.forest.h5.queryUserCooperatePlantList'
- 0x1000000012ddf8: '[{}]'

## 0x139430 (count=2)
- 0x1000000012de18: 'alipay.antmember.forest.h5.queryAreaTrees'
- 0x1000000012ddf8: '[{}]'

## 0x139448 (count=2)
- 0x1000000012de38: 'alipay.antforest.forest.h5.queryTreeItemsForExchange'
- 0x1000000012de58: '[{"cityCode":"","itemTypes":"","source":"chInfo_ch_appcenter__chsub_9patch","version":"20230522"}]'

## 0x139460 (count=2)
- 0x1000000012de78: 'alipay.bizfmcg.greenlife.retrieveCurrentActivity'
- 0x1000000012ddf8: '[{}]'

## 0x139490 (count=15)
- 0x10000000129f58: 'forestTasksNew'
- 0x1000000012e818: 'stageTaskList'
- 0x1000000012e838: 'stageInfoList'
- 0x1000000012e858: 'stagePrizeList'
- 0x1000000012e878: 'stageAwards'
- 0x1000000012e898: 'accumulateTasks'
- 0x1000000012e8b8: 'ladderTasks'
- 0x1000000012e8d8: 'taskGroupList'
- 0x1000000012e8f8: 'forestTasks'
- 0x1000000012e918: 'challengeTasks'
- 0x1000000012e938: 'challengeTaskList'
- 0x1000000012a5b8: 'pkTaskList'
- 0x1000000012a5d8: 'pkTasks'
- 0x1000000012e958: 'subTaskList'
- 0x10000000129dd8: 'taskList'

## 0x1394a8 (count=11)
- 0x1000000012a238: 'success'
- 0x100000001329f8: 'result'
- 0x1000000012a218: 'resultCode'
- 0x1000000012add8: 'resultDesc'
- 0x10000000132a18: 'resultMessage'
- 0x10000000132a38: 'errorCode'
- 0x10000000132a58: 'errorMsg'
- 0x10000000132a78: 'message'
- 0x1000000012adf8: 'memo'
- 0x1000000012df58: 'desc'
- 0x1000000012b238: 'waterLimit'

## 0x1394c0 (count=8)
- 0x1000000012a218: 'resultCode'
- 0x1000000012add8: 'resultDesc'
- 0x10000000132a18: 'resultMessage'
- 0x10000000132a38: 'errorCode'
- 0x10000000132a58: 'errorMsg'
- 0x10000000132a78: 'message'
- 0x1000000012adf8: 'memo'
- 0x1000000012df58: 'desc'

## 0x1394d8 (count=23)
- 0x10000000134af8: 'canProtectBubble'
- 0x10000000134a18: 'canProtect'
- 0x10000000131cd8: 'protectBubble'
- 0x10000000134b98: 'canProtectEnergy'
- 0x10000000134a58: 'canRevive'
- 0x10000000134b18: 'canReviveBubble'
- 0x10000000134bb8: 'energyRevive'
- 0x10000000134bd8: 'reviveBubble'
- 0x10000000134b58: 'hasProtectBubble'
- 0x10000000134bf8: 'hasReviveBubble'
- 0x10000000134b78: 'hasRebornBubble'
- 0x10000000134c18: 'canHelpRevive'
- 0x10000000134c38: 'canHelpProtect'
- 0x10000000134c58: 'canHelpReborn'
- 0x10000000134a78: 'canReborn'
- 0x10000000134b38: 'canRebornBubble'
- 0x10000000134c78: 'rebornBubble'
- 0x10000000134c98: 'protectFlag'
- 0x10000000134cb8: 'rebornFlag'
- 0x10000000134cd8: 'reviveFlag'
- 0x10000000134cf8: 'fuhuoFlag'
- 0x10000000134d18: 'canProtectReborn'
- 0x10000000134d38: 'hasProtectReborn'

## 0x1394f0 (count=3)
- 0x10000000134d78: 'protectStatus'
- 0x10000000134d98: 'rebornStatus'
- 0x10000000134db8: 'reviveStatus'

## 0x139508 (count=5)
- 0x10000000134e58: 'protectRewardEnergy'
- 0x10000000134e78: 'rebornRewardEnergy'
- 0x10000000134e98: 'protectEnergy'
- 0x10000000134eb8: 'rebornEnergy'
- 0x10000000134ed8: 'reviveEnergy'

## 0x139520 (count=13)
- 0x10000000130938: 'actionText'
- 0x10000000134f18: 'rightDesc'
- 0x10000000134f38: 'tag'
- 0x10000000134f58: 'tagText'
- 0x10000000134f78: 'tagDesc'
- 0x10000000134f98: 'badge'
- 0x10000000134fb8: 'badgeText'
- 0x10000000134fd8: 'bubbleText'
- 0x10000000132df8: 'subTitle'
- 0x10000000134ff8: 'operateType'
- 0x1000000012ed38: 'buttonText'
- 0x10000000135018: 'robFlag'
- 0x10000000135038: 'userRobFlag'

## 0x139538 (count=4)
- 0x100000001350b8: 'robFlags'
- 0x100000001350d8: 'userRobFlags'
- 0x100000001350f8: 'userRobFlagList'
- 0x10000000135118: 'tags'

## 0x139550 (count=9)
- 0x10000000135318: 'antstall'
- 0x10000000135398: 'reading'
- 0x100000001353b8: 'dodo'
- 0x100000001353d8: 'sesame'
- 0x10000000135358: 'neverland'
- 0x100000001353f8: 'manor_game'
- 0x10000000135338: 'sports'
- 0x100000001352f8: 'goldenbean'
- 0x10000000135378: 'loanpromo'

## 0x139568 (count=3)
- 0x10000000135318: 'antstall'
- 0x10000000135558: '2021003141'
- 0x10000000135578: 'village'

## 0x139580 (count=4)
- 0x10000000135598: 'antbookpromo'
- 0x100000001355b8: 'antbookread'
- 0x100000001355d8: 'readinggame'
- 0x100000001355f8: 'dadaDaily'

## 0x139598 (count=2)
- 0x10000000135618: 'antdodo'
- 0x10000000135638: 'biodiversity'

## 0x1395b0 (count=3)
- 0x10000000135658: 'zmmemberop'
- 0x10000000135678: 'zmxy'
- 0x10000000135698: 'zml'

## 0x1395c8 (count=3)
- 0x10000000135358: 'neverland'
- 0x100000001356b8: 'healthisland'
- 0x100000001356d8: 'jkd'

## 0x1395e0 (count=3)
- 0x100000001356f8: 'charitygamecenter'
- 0x10000000135718: 'gamecenter'
- 0x10000000135738: 'leyuan'

## 0x1395f8 (count=5)
- 0x10000000135758: 'sportshealth'
- 0x10000000135778: 'sportsplay'
- 0x10000000135798: 'antsports'
- 0x100000001357b8: 'tiyubiz'
- 0x100000001357d8: 'healthstep'

## 0x139610 (count=2)
- 0x100000001352f8: 'goldenbean'
- 0x100000001357f8: '180020010001291350'

## 0x139628 (count=3)
- 0x10000000135818: 'loanpromoweb'
- 0x10000000135838: 'promo.signin'
- 0x10000000135378: 'loanpromo'
