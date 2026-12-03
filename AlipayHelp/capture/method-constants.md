# Method-level constant forensics

### 1. -[AntForestHomePanel statValueLabel]  (addr 0x273bc, 0 constants)

### 2. -[AntForestManager doAwardCenter]  (addr 0x66070, 1 constants)
- `0x12d278` = "(function(){try{if(window.__afpAwardRun)return;window.__afpAwardRun=1;var B=window.AlipayJSBridge;if(!B||!B.call)return;var H={'source':'chInfo_ch_appcenter__chsub_9patch','ags-source':'chInfo_ch_appcenter__chsub_9patch'};B.call('rpc',{operationType:'alipay.antfarm.award.queryListV2',requestData:[{tabList:['MEDIA'],pageSize:20}],headers:H,getResponse:true},function(r){try{var j=(r&&(r.response||r.data||r))||{};var L=j.awardTemplateList||(j.data&&j.data.awardTemplateList)||[];if(!L.length){console.log('[AFX] 无可领奖励');return}var i=0;function next(){if(i>=L.length)return;var a=L[i++];var id=a.awardTemplateId||a.templateId;if(!id){next();return}B.call('rpc',{operationType:'alipay.antfarm.award.obtainAward',requestData:[{awardTemplateId:id}],headers:H,getResponse:true},function(r2){console.log('[AFX] obtainAward',id,JSON.stringify(r2));setTimeout(next,800)});}next();}catch(e){}});}catch(e){}})()"

### 3. -[AntForestManager doTreasureBox]  (addr 0x65f80, 1 constants)
- `0x12d258` = "(function(){try{if(window.__afpBoxRun)return;window.__afpBoxRun=1;var B=window.AlipayJSBridge;if(!B||!B.call)return;var H={'source':'chInfo_ch_appcenter__chsub_9patch','ags-source':'chInfo_ch_appcenter__chsub_9patch'};B.call('rpc',{operationType:'alipay.antfarm.point.queryTreasureBox',requestData:[{}],headers:H,getResponse:true},function(r){try{var j=(r&&(r.response||r.data||r))||{};var cd=j.countdownSeconds||(j.data&&j.data.countdownSeconds)||0;if(cd>0){console.log('[AFX] 宝箱冷却',cd);return}B.call('rpc',{operationType:'alipay.antfarm.point.openTreasureBox',requestData:[{}],headers:H,getResponse:true},function(r2){console.log('[AFX] openBox ->',JSON.stringify(r2))});}catch(e){}});}catch(e){}})()"

### 4. -[AntForestTaskListPanel badgeTextForLevel:]  (addr 0x14374, 5 constants)
- `0x126cd8` = '闭环'
- `0x126cf8` = '扩展'
- `0x126d18` = '仅查询'
- `0x126d38` = '待接'
- `0x126d58` = '未覆盖'

### 5. -[AntForestGoddessPanel tapLogButton:]  (addr 0x2d45c, 1 constants)
- `0x1285d8` = '显示：%@记录 · 后台继续运行'

### 6. -[AntForestTaskListPanel tableView:numberOfRowsInSection:]  (addr 0x14080, 0 constants)

### 7. +[AntForestExtModules titleForModule:]  (addr 0xd767c, 2 constants)
- `0x125598` = ''
- `0x128f58` = 'title'

### 8. +[AntForestManager sharedInstance]  (addr 0x468c4, 2 constants)
- `0x1273f8` = 'rewardTaskStartTime'
- `0x127078` = '07:00'

### 9. -[AntForestHomePanel toggleSwitch:]  (addr 0x279a4, 3 constants)
- `0x125618` = '关闭'
- `0x1255f8` = '开启'
- `0x126d98` = '设置 · %@ %@'

### 10. -[AntForestTaskListPanel badgeColorForLevel:]  (addr 0x141f4, 0 constants)

### 11. -[AntForestGoddessSettingsPanel toggleSwitch:]  (addr 0x2f3ec, 3 constants)
- `0x125618` = '关闭'
- `0x1255f8` = '开启'
- `0x126d98` = '设置 · %@ %@'

### 12. +[AntForestManager noteRpcSent]  (addr 0x57ea8, 1 constants)
- `0x12bf78` = '统计 · 近 %ld 分钟发出 RPC %lu 条（累计 %lu 条）'

### 13. -[AntForestGoddessSettingsPanel tableView:didSelectRowAtIndexPath:]  (addr 0x2f1f0, 2 constants)
- `0x128638` = 'items'
- `0x128af8` = 'ACTION:'

### 14. -[AntForestExtModules registerBridge:url:moduleId:]  (addr 0xd7db0, 1 constants)
- `0x1352d8` = '扩展 · %@ 页面就绪'

### 15. -[AntForestTaskListPanel tableView:titleForHeaderInSection:]  (addr 0x13e80, 1 constants)
- `0x126cb8` = '%@ · %lu 项'

### 16. -[AntForestExtModules hasBridgeForModule:]  (addr 0xd80bc, 0 constants)

### 17. -[AntForestExtModules cooldownPassedForModule:now:]  (addr 0xd8694, 2 constants)
- `0x135418` = 'day'
- `0x12e518` = 'count'

### 18. -[AntForestGoddessPanel confirmClearLogs]  (addr 0x2b2cc, 7 constants)
- `0x127618` = '清空日志'
- `0x127ed8` = '只清运行记录，能量/克数统计不受影响。清空后会写一条带版本和时间的分隔行。'
- `0x1252f8` = '取消'
- `0x127ef8` = '清空'
- `0x1279d8` = 'logRecord'
- `0x127f18` = 'MM-dd HH:mm:ss'
- `0x127f38` = '===== 日志已清空 · 插件 %s · %@ 起算 ====='

### 19. -[AntForestGoddessSettingsPanel viewDidLoad]  (addr 0x2e560, 2 constants)
- `0x126db8` = '功能设置'
- `0x125a38` = '返回'

### 20. -[AntForestManager selectOrchardSeed:]  (addr 0x65c88, 3 constants)
- `0x12d218` = '果园：无可用 Bridge，换种已跳过'
- `0x125818` = '%ld'
- `0x12d238` = '[{"handlerName":"rpc","data":{"operationType":"com.alipay.antfarm.orchardSelectSeed","showError":false,"showLoading":false,"headers":{"source":"chInfo_ch_appcenter__chsub_9patch","ags-source":"chInfo_ch_appcenter__chsub_9patch"},"requestData":[{"supplyUpgrade":false,"seedCode":"%@"}],"getResponse":true},"callbackId":"rpc_%@.%@_seeds"}]'

### 21. -[AntForestManager renewBackgroundTaskIfNeeded]  (addr 0x510c8, 2 constants)
- `0x12b9d8` = '后台保活：已申请执行窗口（剩余 %.0f 秒）'
- `0x12b9b8` = '后台保活：系统执行窗口到期，重新申请中'

### 22. -[AntForestManager afpOrchardTaobaoData:]  (addr 0x62700, 1 constants)
- `0x12ca78` = 'taobaoData'

### 23. -[AntForestHomePanel refreshData]  (addr 0x27654, 1 constants)
- `0x127d18` = '%ldg'

### 24. -[AntForestManager doOrchardChangeSeed]  (addr 0x65944, 5 constants)
- `0x125818` = '%ld'
- `0x12d198` = '[{"handlerName":"rpc","data":{"operationType":"com.alipay.antfarm.orchardSeedList","showError":false,"showLoading":false,"headers":{"source":"chInfo_ch_appcenter__chsub_9patch","ags-source":"chInfo_ch_appcenter__chsub_9patch"},"requestData":[{"from":"SEED_LIST","page":0}],"getResponse":true},"callbackId":"rpc_%@.%@_seedl"}]'
- `0x12d1b8` = '果园：已发起种子列表查询（ObjC 直发）'
- `0x12d1d8` = "(function(){try{if(window.__afpSeedRun)return;window.__afpSeedRun=1;var B=window.AlipayJSBridge;if(!B||!B.call)return;var H={'source':'chInfo_ch_appcenter__chsub_9patch','ags-source':'chInfo_ch_appcenter__chsub_9patch'};B.call('rpc',{operationType:'com.alipay.antfarm.orchardSeedList',requestData:[{from:'SEED_LIST',page:0}],headers:H,getResponse:true},function(r){try{var j=(r&&(r.response||r.data||r))||{};var L=j.seedList||(j.data&&j.data.seedList)||[];if(!L.length){console.log('[AFX] seedList 空');return}var cur=j.currentSeedCode||(j.data&&j.data.currentSeedCode);var best=null;for(var i=0;i<L.length;i++){var s=L[i];if(!s||!s.seedCode||s.seedCode===cur)continue;if(s.goodsStatus!==undefined&&s.goodsStatus===0)continue;var lv=s.level||s.seedLevel||0;if(lv<1)continue;if(!best||lv>best.lv)best={c:s.seedCode,lv:lv}}if(!best){console.log('[AFX] 无可换种子');return}B.call('rpc',{operationType:'com.alipay.antfarm.orchardSelectSeed',requestData:[{supplyUpgrade:false,seedCode:best.c}],headers:H,getResponse:true},function(r2){console.log('[AFX] selectSeed ->',best.c,JSON.stringify(r2))});}catch(e){console.log('[AFX] err',e)}});}catch(e){}})()"
- `0x12d1f8` = '果园扩展：已发起种子列表查询（自动换种）'

### 25. +[AntForestManager isManorURL:]  (addr 0x4fcf4, 12 constants)
- `0x128e58` = '180020010001247580'
- `0x128e78` = 'home.html'
- `0x129c18` = '180020010001263018'
- `0x129c38` = '68687599'
- `0x129bd8` = 'babafarm'
- `0x129b98` = 'alipayfarm'
- `0x129a78` = '2021003115672468'
- `0x129a98` = 'antocean'
- `0x129b18` = '66666674'
- `0x129b38` = '2017090512380701'
- `0x129b58` = 'antfarm'
- `0x129b78` = 'ant_farm'

### 26. -[AntForestExtModules runAllRegisteredModules]  (addr 0xdab0c, 1 constants)
- `0x1354b8` = '扩展 · 本轮调度 %ld 个模块'

### 27. -[AntForestManager spreadOrchardManureIfPossible]  (addr 0x61e10, 5 constants)
- `0x12ca18` = 'orchardManureDoneDate'
- `0x128198` = 'ORCHARD'
- `0x125818` = '%ld'
- `0x12ca38` = '[{"handlerName":"rpc","data":{"operationType":"com.alipay.antfarm.orchardIndex","showError":false,"showLoading":false,"headers":{"source":"ch_appcenter__chsub_9patch","ags-source":"ch_appcenter__chsub_9patch"},"requestData":[{"inHomepage":"true","requestType":"NORMAL","sceneCode":"ORCHARD","source":"ch_appcenter__chsub_9patch","version":"0.1.2411251623.29"}],"getResponse":true},"callbackId":"rpc_%@.%@_oidx"}]'
- `0x12ca58` = '芭芭农场：施肥流程启动（先查 orchardIndex 取前置条件）'

### 28. -[AntForestHomePanel tableView:cellForRowAtIndexPath:]  (addr 0x27efc, 1 constants)
- `0x127d98` = 'Menlo'

### 29. -[AntForestExtModules markRunForModule:now:]  (addr 0xd8944, 2 constants)
- `0x135418` = 'day'
- `0x12e518` = 'count'

### 30. -[AntForestExtModules statusSummary]  (addr 0xdad2c, 5 constants)
- `0x1354f8` = '·关'
- `0x125598` = ''
- `0x135518` = '·无页'
- `0x1354d8` = '%@%@%@'
- `0x135538` = ' | '

### 31. -[AntForestExtModules enabledForModule:]  (addr 0xd8338, 9 constants)
- `0x1352f8` = 'goldenbean'
- `0x135318` = 'antstall'
- `0x135338` = 'sports'
- `0x135358` = 'neverland'
- `0x135378` = 'loanpromo'
- `0x135398` = 'reading'
- `0x1353b8` = 'dodo'
- `0x1353d8` = 'sesame'
- `0x1353f8` = 'manor_game'

### 32. -[AntForestTaskListPanel toggleTask:]  (addr 0x14e14, 4 constants)
- `0x125598` = ''
- `0x125618` = '关闭'
- `0x1255f8` = '开启'
- `0x126d98` = '设置 · %@ %@'

### 33. -[AntForestExtModules drainLogForModule:bridge:]  (addr 0xda418, 0 constants)

### 34. -[AntForestTaskListPanel viewDidLoad]  (addr 0x139bc, 2 constants)
- `0x125a18` = '任务清单'
- `0x125a38` = '返回'

### 35. +[AntForestManager afpDescribeProbe:]  (addr 0x64c0c, 4 constants)
- `0x127d38` = '\n'
- `0x12cef8` = '='
- `0x12cf38` = ','
- `0x12ceb8` = '未知'

### 36. -[AntForestGoddessPanel viewDidLayoutSubviews]  (addr 0x2af54, 0 constants)

### 37. -[AntForestGoddessSettingsPanel tableView:cellForRowAtIndexPath:]  (addr 0x2ea90, 3 constants)
- `0x128638` = 'items'
- `0x128af8` = 'ACTION:'
- `0x128b18` = '待接入'

### 38. +[AntForestManager afpPickWuaFromProbe:]  (addr 0x6480c, 3 constants)
- `0x127d38` = '\n'
- `0x12cef8` = '='
- `0x12cf18` = 'wua'

### 39. -[AntForestManager handleOrchardManureSpreadResponse:]  (addr 0x63e88, 16 constants)
- `0x12a218` = 'resultCode'
- `0x125598` = ''
- `0x129cd8` = '%@'
- `0x12add8` = 'resultDesc'
- `0x12ca98` = '100'
- `0x12cad8` = '(空)'
- `0x12ce18` = '芭芭农场：施肥被服务端拒绝 code=%@ desc=%@（本轮换下一级 wua 重试）'
- `0x12ce38` = 'currentStage'
- `0x12ce58` = 'stageText'
- `0x12cbf8` = 'totalValue'
- `0x12ce98` = '(无阶段文案)'
- `0x12ceb8` = '未知'
- `0x125818` = '%ld'
- `0x12ce78` = '芭芭农场：施肥成功 %@（进度 %ld → %ld，增量 %@）'
- `0x12ca18` = 'orchardManureDoneDate'
- `0x12ced8` = '芭芭农场：增量 ≤1（只加 0.01%），今日停止施肥'

### 40. +[AntForestManager extractNameFromDictionary:]  (addr 0x47170, 0 constants)

### 41. -[AntForestExtModules runModule:]  (addr 0xd8db4, 4 constants)
- `0x135438` = '扩展 · %@ 开关未开，跳过'
- `0x135458` = '扩展 · %@ 无存活页面，跳过'
- `0x125598` = ''
- `0x135478` = '扩展 · %@ 开始执行'

### 42. +[AntForestManager extractUserIdFromDictionary:]  (addr 0x4760c, 0 constants)

### 43. -[AntForestManager runOrchardDailyExtras]  (addr 0x611b0, 11 constants)
- `0x128198` = 'ORCHARD'
- `0x12c8f8` = 'orchardSignDate'
- `0x125818` = '%ld'
- `0x12c918` = '[{"handlerName":"rpc","data":{"operationType":"com.alipay.antfarm.orchardSign","showError":false,"showLoading":false,"headers":{"source":"chInfo_ch_appcenter__chsub_9patch","ags-source":"chInfo_ch_appcenter__chsub_9patch"},"requestData":[{"requestType":"NORMAL","sceneCode":"ORCHARD","signScene":"ANTFARM_ORCHARD_SIGN_V2","source":"ch_appcenter__chsub_9patch","version":"0.1.2411251623.29"}],"getResponse":true},"callbackId":"rpc_%@.%@_osign"}]'
- `0x12c938` = '芭芭农场：已发送签到（ORCHARD / ANTFARM_ORCHARD_SIGN_V2）'
- `0x12c958` = 'orchardFertPacketDate'
- `0x12c9b8` = 'orchardDrawDate'
- `0x12c978` = '[{"handlerName":"rpc","data":{"operationType":"com.alipay.antorchard.extraInfoSet","showError":false,"showLoading":false,"headers":{"source":"chInfo_ch_appcenter__chsub_9patch","ags-source":"chInfo_ch_appcenter__chsub_9patch"},"requestData":[{"bizCode":"fertilizerPacket","bizParam":{"action":"queryCollectFertilizerPacket"},"requestType":"NORMAL","sceneCode":"ORCHARD","source":"ch_appcenter__chsub_9patch","version":"0.1.2411251623.29"}],"getResponse":true},"callbackId":"rpc_%@.%@_fertpkg"}]'
- `0x12c998` = '芭芭农场：已发送领取肥料包（fertilizerPacket）'
- `0x12c9d8` = '[{"handlerName":"rpc","data":{"operationType":"com.alipay.antorchard.drawLottery","showError":false,"showLoading":false,"headers":{"source":"chInfo_ch_appcenter__chsub_9patch","ags-source":"chInfo_ch_appcenter__chsub_9patch"},"requestData":[{"lotteryScene":"receiveLotteryPlus","requestType":"NORMAL","sceneCode":"ORCHARD","source":"ch_appcenter__chsub_9patch","version":"0.1.2411251623.29"}],"getResponse":true},"callbackId":"rpc_%@.%@_odraw"}]'
- `0x12c9f8` = '芭芭农场：已发送抽奖（receiveLotteryPlus）'

### 44. -[AntForestManager afpFindValueForKey:inObject:depth:]  (addr 0x621ac, 0 constants)

### 45. -[AntForestManager runExtraModuleQueries]  (addr 0x73cc4, 3 constants)
- `0x125818` = '%ld'
- `0x12de98` = '[{"handlerName":"rpc","data":{"operationType":"%@","showError":false,"showLoading":false,"headers":{"source":"chInfo_ch_appcenter__chsub_9patch","ags-source":"chInfo_ch_appcenter__chsub_9patch"},"requestData":%@,"getResponse":true},"callbackId":"rpc_%@.%@_s%lu"}]'
- `0x12deb8` = '森林域 · 补充查询已排入 %lu 条'

### 46. +[AntForestExtModules moduleIdForURL:]  (addr 0xd7818, 8 constants)
- `0x125598` = ''
- `0x128e58` = '180020010001247580'
- `0x128e98` = '60000002'
- `0x129a98` = 'antocean'
- `0x129a78` = '2021003115672468'
- `0x135298` = 'antforest'
- `0x131df8` = 'antmember.forest'
- `0x1352b8` = 'urlKeys'

### 47. -[AntForestTaskListPanel tableView:cellForRowAtIndexPath:]  (addr 0x14468, 1 constants)
- `0x125598` = ''

### 48. -[AntForestGoddessPanel applyButtonHighlight]  (addr 0x2cce8, 0 constants)

### 49. -[AntForestGoddessPanel classifyLog:]  (addr 0x2c63c, 0 constants)

### 50. -[AntForestGoddessPanel tableView:cellForRowAtIndexPath:]  (addr 0x2d678, 3 constants)
- `0x127d98` = 'Menlo'
- `0x127d38` = '\n'
- `0x125598` = ''

### 51. -[AntForestManager afpProbeWuaFromNativeClasses]  (addr 0x64f6c, 0 constants)

### 52. -[AntForestManager dumpLogSnapshot:]  (addr 0xaf624, 11 constants)
- `0x130ff8` = '# AntForestPort 日志（自动导出）\n'
- `0x131018` = '# 更新时间：%@\n'
- `0x131038` = '# 记录数：%lu\n'
- `0x127298` = '# ------------------------------------------------------------\n'
- `0x1272b8` = '%@\n'
- `0x131058` = '/var/mobile/Documents/AntForestPort'
- `0x131078` = 'AntForestPort'
- `0x131098` = 'yyyyMMdd_HHmmss'
- `0x1310b8` = 'afp_log_latest.txt'
- `0x1310d8` = 'afp_log_%@.txt'
- `0x1310f8` = 'afp_log_'

### 53. -[AntForestManager learnSceneCodesFromResponse:fallback:]  (addr 0x743b0, 5 constants)
- `0x12a038` = 'sceneCode'
- `0x12ded8` = 'iepSceneCode'
- `0x12def8` = 'taskSceneCode'
- `0x12c6d8` = 'afpLearnedSceneCodes'
- `0x12df18` = '任务 · 学习场景 +%lu（累计 %lu）'

### 54. -[AntForestGoddessPanel refreshData]  (addr 0x2b7a4, 8 constants)
- `0x125818` = '%ld'
- `0x127f58` = 'g\n'
- `0x127f78` = '累计 %ldg · 森林 %ld · 庄园 %ld · 农场 %ld · 全部 %ld'
- `0x127f98` = '暂无庄园日志\n① 未开启「蚂蚁庄园」开关\n② 本次运行还没进过蚂蚁庄园页面\n③ 庄园日志已被更早的记录挤出保留窗口'
- `0x127fb8` = '暂无农场日志\n① 未开启「芭芭农场·做任务」开关\n② 本次运行还没进过芭芭农场页面\n③ 农场日志已被更早的记录挤出保留窗口'
- `0x127fd8` = '暂无森林日志\n① 未开启「自动收取能量」\n② 还没进过蚂蚁森林首页'
- `0x127ff8` = '暂无日志\n进一次蚂蚁森林或芭芭农场即可产生记录'
- `0x125598` = ''

### 55. +[AntForestManager isManorResponse:]  (addr 0x4ff8c, 18 constants)
- `0x129c58` = 'resData'
- `0x12a258` = 'bubbles'
- `0x12a278` = 'wateringBubbles'
- `0x12a318` = 'totalDatas'
- `0x12a338` = 'friendRanking'
- `0x12a2f8` = 'combineHandlerVOMap'
- `0x129df8` = 'limitedTimeChallenge'
- `0x129d18` = 'manureFactory'
- `0x129d98` = 'subplotsActivityList'
- `0x129cb8` = 'operationType'
- `0x125598` = ''
- `0x129cd8` = '%@'
- `0x12b8d8` = 'com.alipay.antfarm'
- `0x12b8f8` = 'antfarm.'
- `0x12b918` = 'subFarmVO'
- `0x12b938` = 'dynamicGlobalConfig'
- `0x12b958` = 'farmTaskList'
- `0x12b978` = 'antfarmP2POfflineTime'

### 56. -[AntForestManager handleOrchardManureIndexResponse:]  (addr 0x6296c, 35 constants)
- `0x12a218` = 'resultCode'
- `0x125598` = ''
- `0x129cd8` = '%@'
- `0x12ca98` = '100'
- `0x12cad8` = '(空)'
- `0x12add8` = 'resultDesc'
- `0x12cab8` = '芭芭农场：施肥前置查询被拒 code=%@ desc=%@'
- `0x12caf8` = '芭芭农场：施肥前置查询回执里没有 taobaoData，跳过施肥'
- `0x12cb18` = 'gameInfo'
- `0x12cb38` = 'accountInfo'
- `0x12cb58` = 'plantInfo'
- `0x12cb78` = 'seedStage'
- `0x12cb98` = 'happyPoint'
- `0x12b118` = '0'
- `0x12cbb8` = 'wateringCost'
- `0x12cbd8` = 'wateringLeftTimes'
- `0x12cbf8` = 'totalValue'
- `0x12cc18` = '芭芭农场：施肥前置 快乐值=%ld 单次消耗=%ld 剩余次数=%ld 当前进度=%ld'
- `0x12cc38` = '芭芭农场：剩余浇水次数为 0，今日不施肥'
- `0x12cc58` = '芭芭农场：快乐值 %ld 不够一次施肥（消耗 %ld），今日不施肥'
- `0x12cc78` = 'orchardManureTried_%@'
- `0x12cc98` = 'null,'
- `0x12ccb8` = 'null'
- `0x12ccd8` = 'wua="null"（安卓同款，farm.log 实证可过）'
- `0x12ccf8` = 'native,'
- `0x12cd18` = 'Native 类 wua（%lu 字符）'
- `0x12cd38` = 'nowua,'
- `0x12cd58` = 'useWua=false（第三级兜底）'
- `0x12cd78` = '芭芭农场：施肥三条路径今日均已试过，等明天重置（看上面的回执定位哪一级能用）'
- `0x128198` = 'ORCHARD'
- `0x125818` = '%ld'
- `0x12cd98` = '[{"requestType":"NORMAL","sceneCode":"ORCHARD","source":"ch_appcenter__chsub_9patch","useWua":true,"version":"0.1.2411251623.29","wua":"%@"}]'
- `0x12cdb8` = '[{"requestType":"NORMAL","sceneCode":"ORCHARD","source":"ch_appcenter__chsub_9patch","useWua":false,"version":"0.1.2411251623.29"}]'
- `0x12cdd8` = '[{"handlerName":"rpc","data":{"operationType":"com.alipay.antfarm.orchardSpreadManure","showError":false,"showLoading":false,"headers":{"source":"ch_appcenter__chsub_9patch","ags-source":"ch_appcenter__chsub_9patch"},"requestData":%@,"getResponse":true},"callbackId":"rpc_%@.%@_omanure"}]'
- `0x12cdf8` = '芭芭农场：已发送施肥（%@）'

### 57. -[AntForestGoddessPanel viewDidLoad]  (addr 0x28540, 4 constants)
- `0x127db8` = '支付宝小助手 %s'
- `0x1275f8` = 'trash.fill'
- `0x127598` = 'gearshape.fill'
- `0x127dd8` = 'xmark'

### 58. -[AntForestHomePanel viewDidLoad]  (addr 0x238b8, 6 constants)
- `0x127558` = 'leaf.fill'
- `0x127bf8` = '蚂蚁森林助手'
- `0x127598` = 'gearshape.fill'
- `0x127c18` = 'xmark.circle.fill'
- `0x127c38` = '今日'
- `0x127c58` = '累计'
