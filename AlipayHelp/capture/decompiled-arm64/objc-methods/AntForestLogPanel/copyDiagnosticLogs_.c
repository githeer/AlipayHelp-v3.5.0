
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x18 bytes */

void AntForestLogPanel::copyDiagnosticLogs_(ID param_1,SEL param_2,ID param_3)

{
  cfstringStruct *pcVar1;
  cfstringStruct *pcVar2;
  cfstringStruct *pcVar3;
  cfstringStruct *pcVar4;
  cfstringStruct *pcVar5;
  cfstringStruct *pcVar6;
  cfstringStruct *pcVar7;
  undefined8 uVar8;
  bool bVar9;
  ID IVar10;
  cfstringStruct *pcVar11;
  double extraout_d0;
  cfstringStruct *local_330;
  cfstringStruct *local_328;
  cfstringStruct *local_320;
  cfstringStruct *local_318;
  cfstringStruct *local_310;
  cfstringStruct *local_308;
  cfstringStruct *local_300;
  undefined8 local_2f8;
  cfstringStruct *local_2f0;
  cfstringStruct *local_2e8;
  cfstringStruct *local_2e0;
  cfstringStruct *local_2d8;
  cfstringStruct *local_2d0;
  cfstringStruct *local_2c8;
  long local_2c0;
  cfstringStruct *local_2b8;
  cfstringStruct *local_2b0;
  cfstringStruct *local_2a8;
  ID local_2a0;
  ID local_298;
  cfstringStruct *local_290;
  ID local_288;
  ID local_280;
  ID local_278;
  ID local_270;
  ID local_268;
  ID local_260;
  ID local_258;
  dispatch_time_t local_250;
  undefined *local_248;
  undefined **local_240;
  dispatch_time_t local_238;
  undefined *local_230;
  undefined8 *local_228;
  ID *local_220;
  ID *local_218;
  ID local_210;
  ID local_208;
  ID local_200;
  ID local_1f8;
  ID local_1f0;
  ID local_1e8;
  cfstringStruct *local_1e0;
  cfstringStruct *local_1d8;
  cfstringStruct *local_1d0;
  cfstringStruct *local_1c8;
  cfstringStruct *local_1c0;
  cfstringStruct *local_1b8;
  cfstringStruct *local_1b0;
  long local_1a8;
  cfstringStruct *local_1a0;
  cfstringStruct *local_198;
  cfstringStruct *local_190;
  ID local_188;
  ID local_180;
  cfstringStruct *local_178;
  ID local_170;
  ID local_168;
  undefined *local_160;
  undefined1 *local_158;
  ID local_150;
  ID local_148;
  cfstringStruct *local_140;
  cfstringStruct *local_138;
  cfstringStruct *local_130;
  undefined *local_128;
  cfstringStruct *local_120;
  ID local_118;
  ID local_110;
  undefined *local_100;
  undefined4 local_f8;
  undefined4 local_f4;
  code *local_f0;
  undefined *local_e8;
  undefined8 local_e0;
  ID local_d8;
  ID local_d0;
  ID local_c8;
  byte local_b9;
  cfstringStruct *local_b8;
  byte local_a9;
  cfstringStruct *local_a8;
  undefined8 local_a0;
  ID local_98;
  ID local_90;
  ID local_88;
  ID local_80;
  ID local_78;
  SEL local_70;
  ID local_68;
  
  local_78 = param_3;
  local_70 = param_2;
  local_68 = param_1;
  local_80 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::checkAndResetTodayEnergyIfNeeded(local_80);
  local_110 = objc_stub::logRecord(local_80);
  local_118 = objc_stub::reverseObjectEnumerator(local_110);
  local_88 = objc_stub::allObjects(local_118);
  (*(code *)PTR__objc_release_00124188)(local_118);
  (*(code *)PTR__objc_release_00124188)(local_110);
  local_90 = NSPredicate::predicateWithBlock_
                       ((ID)PTR__OBJC_CLASS___NSPredicate_001417b0,&___block_literal_global);
  local_98 = objc_stub::filteredArrayUsingPredicate_(local_88,local_90);
  IVar10 = objc_stub::enableAutoRewardTasks(local_80);
  local_a9 = 0;
  local_b9 = 0;
  if ((IVar10 & 1) == 0) {
    local_138 = &cf_sQ;
  }
  else {
    local_128 = PTR__OBJC_CLASS___NSString_001416d0;
    local_120 = (cfstringStruct *)objc_stub::rewardTaskStartTime(local_80);
    local_a9 = 1;
    if (local_120 == (cfstringStruct *)0x0) {
      local_130 = &cf_07_00;
    }
    else {
      local_130 = local_120;
    }
    local_330 = local_130;
    local_a8 = local_120;
    local_138 = (cfstringStruct *)objc_stub::stringWithFormat_((ID)local_128,&cf___);
    local_b9 = 1;
    local_b8 = local_138;
  }
  local_a0 = (*(code *)PTR__objc_retain_00124190)(local_138);
  if ((local_b9 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_b8);
  }
  if ((local_a9 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_a8);
  }
  local_160 = PTR__OBJC_CLASS___NSString_001416d0;
  pcVar11 = (cfstringStruct *)_getCurrentDateTimeString();
  local_140 = pcVar11;
  IVar10 = objc_stub::enableAutoCollect(local_80);
  local_1e0 = &cf_sQ;
  local_1d8 = &cf___;
  pcVar1 = &cf___;
  if ((IVar10 & 1) == 0) {
    pcVar1 = &cf_sQ;
  }
  IVar10 = objc_stub::enableSelfCollect(local_80);
  pcVar2 = local_1d8;
  if ((IVar10 & 1) == 0) {
    pcVar2 = local_1e0;
  }
  IVar10 = objc_stub::enableAutoRain(local_80);
  pcVar3 = local_1d8;
  if ((IVar10 & 1) == 0) {
    pcVar3 = local_1e0;
  }
  IVar10 = objc_stub::enableAutoEarn(local_80);
  pcVar4 = local_1d8;
  if ((IVar10 & 1) == 0) {
    pcVar4 = local_1e0;
  }
  IVar10 = objc_stub::enableCleanOcean(local_80);
  pcVar5 = local_1d8;
  if ((IVar10 & 1) == 0) {
    pcVar5 = local_1e0;
  }
  IVar10 = objc_stub::enableAutoOceanTasks(local_80);
  uVar8 = local_a0;
  pcVar6 = local_1d8;
  if ((IVar10 & 1) == 0) {
    pcVar6 = local_1e0;
  }
  IVar10 = objc_stub::enableAutoAIFish(local_80);
  pcVar7 = local_1d8;
  if ((IVar10 & 1) == 0) {
    pcVar7 = local_1e0;
  }
  IVar10 = objc_stub::enableAutoFarmTasks(local_80);
  local_1d0 = local_1d8;
  if ((IVar10 & 1) == 0) {
    local_1d0 = local_1e0;
  }
  IVar10 = objc_stub::enableAutoManor(local_80);
  local_1c8 = local_1d8;
  if ((IVar10 & 1) == 0) {
    local_1c8 = local_1e0;
  }
  IVar10 = objc_stub::enableAutoPatrolNew(local_80);
  local_1c0 = local_1d8;
  if ((IVar10 & 1) == 0) {
    local_1c0 = local_1e0;
  }
  IVar10 = objc_stub::enableAutoRevive(local_80);
  local_1b8 = local_1d8;
  if ((IVar10 & 1) == 0) {
    local_1b8 = local_1e0;
  }
  IVar10 = objc_stub::enableBackgroundLoop(local_80);
  local_1b0 = local_1d8;
  if ((IVar10 & 1) == 0) {
    local_1b0 = local_1e0;
  }
  objc_stub::collectInterval(local_80);
  local_1a8 = (long)extraout_d0;
  IVar10 = objc_stub::enableScheduledCollect(local_80);
  local_1a0 = local_1d8;
  if ((IVar10 & 1) == 0) {
    local_1a0 = local_1e0;
  }
  IVar10 = objc_stub::enableWaterOnLaunch(local_80);
  local_198 = local_1d8;
  if ((IVar10 & 1) == 0) {
    local_198 = local_1e0;
  }
  IVar10 = objc_stub::enableAutoWater(local_80);
  local_190 = local_1d8;
  if ((IVar10 & 1) == 0) {
    local_190 = local_1e0;
  }
  local_188 = objc_stub::waterGrams(local_80);
  local_148 = objc_stub::waterFriendIds(local_80);
  local_180 = objc_stub::count(local_148);
  local_150 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
  bVar9 = AFStepSimulator::enabled(local_150);
  local_178 = local_1d8;
  if ((bVar9 & 1) == 0) {
    local_178 = local_1e0;
  }
  local_170 = objc_stub::todayCollectedEnergy(local_80);
  local_168 = objc_stub::totalCollectedEnergy(local_80);
  local_278 = objc_stub::count(local_98);
  local_2f8 = uVar8;
  local_2e8 = local_1d0;
  local_2e0 = local_1c8;
  local_2d8 = local_1c0;
  local_2d0 = local_1b8;
  local_2c8 = local_1b0;
  local_2c0 = local_1a8;
  local_2b8 = local_1a0;
  local_2b0 = local_198;
  local_2a8 = local_190;
  local_2a0 = local_188;
  local_298 = local_180;
  local_290 = local_178;
  local_288 = local_170;
  local_280 = local_168;
  local_330 = pcVar11;
  local_328 = pcVar1;
  local_320 = pcVar2;
  local_318 = pcVar3;
  local_310 = pcVar4;
  local_308 = pcVar5;
  local_300 = pcVar6;
  local_2f0 = pcVar7;
  local_158 = (undefined1 *)&local_330;
  local_c8 = objc_stub::stringWithFormat_((ID)local_160,&cf_A);
  (*(code *)PTR__objc_release_00124188)(local_150);
  (*(code *)PTR__objc_release_00124188)(local_148);
  (*(code *)PTR__objc_release_00124188)(local_140);
  local_d0 = NSMutableString::stringWithString_
                       ((ID)PTR__OBJC_CLASS___NSMutableString_001417e0,local_c8);
  IVar10 = objc_stub::count(local_98);
  if (IVar10 == 0) {
    objc_stub::appendString_(local_d0,&cf_lg8_6eSe_);
  }
  else {
    local_1f0 = local_d0;
    local_1e8 = objc_stub::componentsJoinedByString_(local_98,&cf_newline_s_);
    objc_stub::appendString_(local_1f0);
    (*(code *)PTR__objc_release_00124188)(local_1e8);
  }
  local_d8 = objc_stub::probeRecords(local_80);
  IVar10 = objc_stub::count(local_d8);
  if (IVar10 != 0) {
    local_208 = local_d0;
    local_330 = (cfstringStruct *)objc_stub::count(local_d8);
    objc_stub::appendFormat_(local_208,&cf_newline_s_);
    local_200 = local_d0;
    local_1f8 = objc_stub::componentsJoinedByString_(local_d8,&cf_newline_s_);
    objc_stub::appendString_(local_200);
    (*(code *)PTR__objc_release_00124188)(local_1f8);
  }
  local_220 = &local_d0;
  local_270 = local_d0;
  local_268 = UIPasteboard::generalPasteboard((ID)PTR__OBJC_CLASS___UIPasteboard_001417e8);
  UIPasteboard::setString_(local_268,local_270);
  (*(code *)PTR__objc_release_00124188)(local_268);
  local_218 = &local_78;
  local_260 = local_78;
  local_258 = UIImage::systemImageNamed_((ID)PTR__OBJC_CLASS___UIImage_00141758,&cf_checkmark);
  local_250 = 0;
  objc_stub::setImage_forState_(local_260);
  (*(code *)PTR__objc_release_00124188)(local_258);
  local_238 = _dispatch_time(local_250,2000000000);
  local_248 = PTR___dispatch_main_q_00124240;
  local_230 = PTR___dispatch_main_q_00124240;
  local_240 = &local_100;
  local_100 = PTR___NSConcreteStackBlock_00124210;
  local_f8 = 0xc2000000;
  local_f4 = 0;
  local_f0 = ___40__AntForestLogPanel_copyDiagnosticLogs___block_invoke_2;
  local_e8 = &___block_descriptor_40_e8_32s_e5_v8__0l;
  local_228 = &local_e0;
  local_e0 = (*(code *)PTR__objc_retain_00124190)(local_78);
  _dispatch_after(local_238,local_230,local_240);
  (*(code *)PTR__objc_release_00124188)(local_230);
  local_210 = 0;
  *local_228 = 0;
  *local_220 = local_210;
  *local_218 = local_210;
  return;
}

