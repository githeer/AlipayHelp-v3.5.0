
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void _initializeManager(void)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  undefined8 uVar8;
  ID IVar9;
  long_long lVar10;
  cfstringStruct *pcVar11;
  undefined *puVar12;
  undefined4 in_w3;
  double dVar13;
  ID local_338;
  ID local_330;
  undefined *local_320;
  undefined *local_310;
  long_long local_300;
  int local_2f4;
  undefined *local_2e8;
  int local_2d4;
  int local_2c8;
  int local_2b4;
  int local_2a4;
  int local_294;
  int local_284;
  int local_274;
  int local_264;
  int local_254;
  int local_244;
  int local_234;
  int local_224;
  int local_214;
  cfstringStruct *local_208;
  int local_1f4;
  int local_1e4;
  int local_1d4;
  int local_1c4;
  int local_1b4;
  bool local_1a4;
  int local_194;
  ID local_148;
  ID local_128;
  ID local_108;
  ID local_e8;
  ID local_88;
  ID local_78;
  ID local_68;
  ID local_58;
  
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_friendsBubbles);
  IVar5 = NSUserDefaults::objectForKey_(IVar3,&cf_friendsName);
  IVar6 = NSUserDefaults::objectForKey_(IVar3,&cf_logRecord);
  IVar7 = NSUserDefaults::objectForKey_(IVar3,&cf_cachedFriendsRank);
  uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  IVar4 = _unarchiveDataSafe(IVar4,uVar8);
  IVar9 = objc_stub::mutableCopy(IVar4);
  if (IVar9 == 0) {
    local_e8 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    local_58 = local_e8;
  }
  else {
    local_e8 = IVar9;
  }
  AntForestManager::setFriendsBubbles_(IVar2,local_e8);
  if (IVar9 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_58);
  }
  (*(code *)PTR__objc_release_00124188)(IVar9);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  IVar4 = _unarchiveDataSafe(IVar5,uVar8);
  IVar5 = objc_stub::mutableCopy(IVar4);
  if (IVar5 == 0) {
    local_108 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    local_68 = local_108;
  }
  else {
    local_108 = IVar5;
  }
  AntForestManager::setFriendsName_(IVar2,local_108);
  if (IVar5 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_68);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  IVar4 = _unarchiveDataSafe(IVar7,uVar8);
  IVar5 = objc_stub::mutableCopy(IVar4);
  if (IVar5 == 0) {
    local_128 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    local_78 = local_128;
  }
  else {
    local_128 = IVar5;
  }
  AntForestManager::setFriendsRank_(IVar2,local_128);
  if (IVar5 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_78);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
  IVar4 = _unarchiveDataSafe(IVar6,uVar8);
  IVar5 = objc_stub::mutableCopy(IVar4);
  if (IVar5 == 0) {
    local_148 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
    local_88 = local_148;
  }
  else {
    local_148 = IVar5;
  }
  AntForestManager::setLogRecord_(IVar2,local_148);
  if (IVar5 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_88);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::integerForKey_(IVar3,&cf_totalCollectedEnergy);
  AntForestManager::setTotalCollectedEnergy_(IVar2,IVar4);
  lVar10 = AntForestManager::totalCollectedEnergy(IVar2);
  if (1000000 < (long)lVar10) {
    AntForestManager::setTotalCollectedEnergy_(IVar2,0);
    in_w3 = 0x127a38;
    NSUserDefaults::setInteger_forKey_(IVar3,0);
  }
  IVar4 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
  IVar5 = NSLocale::localeWithLocaleIdentifier_
                    ((ID)PTR__OBJC_CLASS___NSLocale_00141870,&cf_en_US_POSIX);
  NSDateFormatter::setLocale_(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  NSDateFormatter::setDateFormat_(IVar4,&cf_yyyy_MM_dd);
  IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  IVar4 = NSDateFormatter::stringFromDate_(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = NSUserDefaults::stringForKey_(IVar3,&cf_todayCollectedEnergyDate);
  IVar6 = NSUserDefaults::isEqualToString_(IVar5,IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  if ((IVar6 & 1) == 0) {
    AntForestManager::setTodayCollectedEnergy_(IVar2,0);
    NSUserDefaults::setInteger_forKey_(IVar3,0,&cf_todayCollectedEnergy);
    in_w3 = 0x128c98;
    NSUserDefaults::setObject_forKey_(IVar3,IVar4);
    NSUserDefaults::synchronize(IVar3);
  }
  else {
    IVar4 = NSUserDefaults::integerForKey_(IVar3,&cf_todayCollectedEnergy);
    AntForestManager::setTodayCollectedEnergy_(IVar2,IVar4);
    lVar10 = AntForestManager::todayCollectedEnergy(IVar2);
    if (50000 < (long)lVar10) {
      AntForestManager::setTodayCollectedEnergy_(IVar2,0);
      in_w3 = 0x127a18;
      NSUserDefaults::setInteger_forKey_(IVar3,0);
    }
  }
  IVar4 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoCollect);
  AntForestManager::setEnableAutoCollect_(IVar2,(bool)IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableSelfCollect);
  if (IVar4 == 0) {
    local_194 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableSelfCollect);
    local_194 = (int)IVar5;
  }
  AntForestManager::setEnableSelfCollect_(IVar2,(uint)(local_194 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoRain);
  if (IVar4 == 0) {
    local_1a4 = AntForestManager::enableAutoCollect(IVar2);
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoRain);
    local_1a4 = (bool)IVar5;
  }
  AntForestManager::setEnableAutoRain_(IVar2,(uint)(local_1a4 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoEarn);
  if (IVar4 == 0) {
    local_1b4 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoEarn);
    local_1b4 = (int)IVar5;
  }
  AntForestManager::setEnableAutoEarn_(IVar2,(uint)(local_1b4 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoRevive);
  if (IVar4 == 0) {
    local_1c4 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoRevive);
    local_1c4 = (int)IVar5;
  }
  AntForestManager::setEnableAutoRevive_(IVar2,(uint)(local_1c4 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableCleanOcean);
  if (IVar4 == 0) {
    local_1d4 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableCleanOcean);
    local_1d4 = (int)IVar5;
  }
  AntForestManager::setEnableCleanOcean_(IVar2,(uint)(local_1d4 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoOceanTasks);
  if (IVar4 == 0) {
    local_1e4 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoOceanTasks);
    local_1e4 = (int)IVar5;
  }
  AntForestManager::setEnableAutoOceanTasks_(IVar2,(uint)(local_1e4 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoRewardTasks);
  if (IVar4 == 0) {
    local_1f4 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoRewardTasks);
    local_1f4 = (int)IVar5;
  }
  AntForestManager::setEnableAutoRewardTasks_(IVar2,(uint)(local_1f4 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  pcVar11 = (cfstringStruct *)NSUserDefaults::stringForKey_(IVar3,&cf_rewardTaskStartTime);
  if (pcVar11 == (cfstringStruct *)0x0) {
    local_208 = &cf_07_00;
  }
  else {
    local_208 = pcVar11;
  }
  AntForestManager::setRewardTaskStartTime_(IVar2,(ID)local_208);
  (*(code *)PTR__objc_release_00124188)(pcVar11);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoAIFish);
  if (IVar4 == 0) {
    local_214 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoAIFish);
    local_214 = (int)IVar5;
  }
  AntForestManager::setEnableAutoAIFish_(IVar2,(uint)(local_214 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoFarmTasks);
  if (IVar4 == 0) {
    local_224 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoFarmTasks);
    local_224 = (int)IVar5;
  }
  AntForestManager::setEnableAutoFarmTasks_(IVar2,(uint)(local_224 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoManor);
  if (IVar4 == 0) {
    local_234 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoManor);
    local_234 = (int)IVar5;
  }
  AntForestManager::setEnableAutoManor_(IVar2,(uint)(local_234 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleGoldenbean);
  if (IVar4 == 0) {
    local_244 = 0;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleGoldenbean);
    local_244 = (int)IVar5;
  }
  AntForestManager::setEnableModuleGoldenbean_(IVar2,(uint)(local_244 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleAntstall);
  if (IVar4 == 0) {
    local_254 = 0;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleAntstall);
    local_254 = (int)IVar5;
  }
  AntForestManager::setEnableModuleAntstall_(IVar2,(uint)(local_254 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleSports);
  if (IVar4 == 0) {
    local_264 = 0;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleSports);
    local_264 = (int)IVar5;
  }
  AntForestManager::setEnableModuleSports_(IVar2,(uint)(local_264 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleNeverland);
  if (IVar4 == 0) {
    local_274 = 0;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleNeverland);
    local_274 = (int)IVar5;
  }
  AntForestManager::setEnableModuleNeverland_(IVar2,(uint)(local_274 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleLoanpromo);
  if (IVar4 == 0) {
    local_284 = 0;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleLoanpromo);
    local_284 = (int)IVar5;
  }
  AntForestManager::setEnableModuleLoanpromo_(IVar2,(uint)(local_284 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleReading);
  if (IVar4 == 0) {
    local_294 = 0;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleReading);
    local_294 = (int)IVar5;
  }
  AntForestManager::setEnableModuleReading_(IVar2,(uint)(local_294 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleDodo);
  if (IVar4 == 0) {
    local_2a4 = 0;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleDodo);
    local_2a4 = (int)IVar5;
  }
  AntForestManager::setEnableModuleDodo_(IVar2,(uint)(local_2a4 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleSesame);
  if (IVar4 == 0) {
    local_2b4 = 0;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleSesame);
    local_2b4 = (int)IVar5;
  }
  AntForestManager::setEnableModuleSesame_(IVar2,(uint)(local_2b4 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  AntForestManager::setEnableAutoPatrol_(IVar2,0);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoPatrolNew);
  if (IVar4 == 0) {
    local_2c8 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoPatrolNew);
    local_2c8 = (int)IVar5;
  }
  AntForestManager::setEnableAutoPatrolNew_(IVar2,(uint)(local_2c8 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableBackgroundLoop);
  if (IVar4 == 0) {
    local_2d4 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableBackgroundLoop);
    local_2d4 = (int)IVar5;
  }
  AntForestManager::setEnableBackgroundLoop_(IVar2,(uint)(local_2d4 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::boolForKey_(IVar3,&cf_enableScheduledCollect);
  AntForestManager::setEnableScheduledCollect_(IVar2,(bool)IVar4);
  puVar12 = (undefined *)NSUserDefaults::arrayForKey_(IVar3,&cf_scheduledCollectTimes);
  if (puVar12 == (undefined *)0x0) {
    local_2e8 = PTR____NSArray0__struct_00124328;
  }
  else {
    local_2e8 = puVar12;
  }
  AntForestManager::setScheduledTimes_(IVar2,(ID)local_2e8);
  (*(code *)PTR__objc_release_00124188)(puVar12);
  IVar4 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoWater);
  AntForestManager::setEnableAutoWater_(IVar2,(bool)IVar4);
  IVar4 = NSUserDefaults::boolForKey_(IVar3,&cf_enableWaterOnLaunch);
  AntForestManager::setEnableWaterOnLaunch_(IVar2,(bool)IVar4);
  IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_waterReminderEnabled);
  if (IVar4 == 0) {
    local_2f4 = 1;
  }
  else {
    IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_waterReminderEnabled);
    local_2f4 = (int)IVar5;
  }
  AntForestManager::setWaterReminderEnabled_(IVar2,(uint)(local_2f4 != 0));
  (*(code *)PTR__objc_release_00124188)(IVar4);
  local_300 = NSUserDefaults::integerForKey_(IVar3,&cf_waterEnergyId);
  if (((long)local_300 < 0x27) || (0x2a < (long)local_300)) {
    local_300 = 0x27;
  }
  AntForestManager::setWaterEnergyId_(IVar2,local_300);
  puVar12 = (undefined *)NSUserDefaults::arrayForKey_(IVar3,&cf_waterFriendIds);
  if (puVar12 == (undefined *)0x0) {
    local_310 = PTR____NSArray0__struct_00124328;
  }
  else {
    local_310 = puVar12;
  }
  AntForestManager::setWaterFriendIds_(IVar2,(ID)local_310);
  (*(code *)PTR__objc_release_00124188)(puVar12);
  puVar12 = (undefined *)NSUserDefaults::arrayForKey_(IVar3,&cf_waterScheduledTimes);
  if (puVar12 == (undefined *)0x0) {
    local_320 = PTR____NSArray0__struct_00124328;
  }
  else {
    local_320 = puVar12;
  }
  AntForestManager::setWaterScheduledTimes_(IVar2,(ID)local_320);
  (*(code *)PTR__objc_release_00124188)(puVar12);
  local_330 = NSUserDefaults::integerForKey_(IVar3,&cf_backgroundIntervalMinutes);
  if (local_330 == 0) {
    local_330 = 5;
  }
  if ((long)local_330 < 2) {
    local_338 = 1;
  }
  else {
    local_338 = local_330;
  }
  AntForestManager::setCollectInterval_(IVar2,(double)(long)(local_338 * 0x3c));
  AntForestManager::setBridgeProbeHandler_(IVar2,0x124638,in_w3);
  _probeAndRestoreForestBridge();
  puVar12 = PTR__OBJC_CLASS___NSString_001416d0;
  AntForestManager::enableAutoCollect(IVar2);
  AntForestManager::enableBackgroundLoop(IVar2);
  IVar3 = NSString::stringWithFormat_((ID)puVar12,&cf_e);
  AntForestManager::recordStage_(IVar2,IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  bVar1 = AntForestManager::enableAutoCollect(IVar2);
  if (((bVar1 & 1) != 0) &&
     (bVar1 = AntForestManager::enableBackgroundLoop(IVar2), (bVar1 & 1) != 0)) {
    dVar13 = AntForestManager::collectInterval(IVar2);
    AntForestManager::startAutoCollectTimerWithInterval_(IVar2,dVar13);
  }
  bVar1 = AntForestManager::enableAutoCollect(IVar2);
  if ((bVar1 & 1) != 0) {
    AntForestManager::startScheduledCollectTimer(IVar2);
  }
  bVar1 = AntForestManager::enableAutoWater(IVar2);
  if ((bVar1 & 1) != 0) {
    AntForestManager::startScheduledWaterTimer(IVar2);
  }
  return;
}

