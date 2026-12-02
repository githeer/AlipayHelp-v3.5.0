
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::checkAndRunManorAutomations(ID param_1,SEL param_2)

{
  undefined *puVar1;
  bool bVar2;
  ID IVar3;
  dispatch_time_t dVar4;
  ID IVar5;
  double extraout_d0;
  undefined *local_b8;
  undefined4 local_b0;
  undefined4 local_ac;
  code *local_a8;
  undefined *local_a0;
  undefined8 local_98;
  undefined *local_90;
  undefined4 local_88;
  undefined4 local_84;
  code *local_80;
  undefined *local_78;
  undefined8 local_70;
  undefined8 local_68;
  undefined *local_60;
  undefined4 local_58;
  undefined4 local_54;
  code *local_50;
  undefined *local_48;
  undefined8 local_40;
  SEL local_30;
  ID local_28;
  
  local_30 = param_2;
  local_28 = param_1;
  bVar2 = enableAutoManor(param_1);
  if ((bVar2 & 1) != 0) {
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    if (15.0 <= extraout_d0 - _checkAndRunManorAutomations_lastCheckTime) {
      _checkAndRunManorAutomations_lastCheckTime = extraout_d0;
      objc_stub::recordStage_(local_28,&cf__Vck_WgbLe8_RSSOh_);
      objc_stub::enterManorFarm(local_28);
      objc_stub::signManorDaily(local_28);
      dVar4 = _dispatch_time(0,1500000000);
      puVar1 = PTR___dispatch_main_q_00124240;
      local_60 = PTR___NSConcreteStackBlock_00124210;
      local_58 = 0xc2000000;
      local_54 = 0;
      local_50 = ___47__AntForestManager_checkAndRunManorAutomations__block_invoke;
      local_48 = &___block_descriptor_40_e8_32s_e5_v8__0l;
      local_40 = (*(code *)PTR__objc_retain_00124190)(local_28);
      _dispatch_after(dVar4,puVar1,&local_60);
      (*(code *)PTR__objc_release_00124188)(puVar1);
      local_68 = _getCurrentDateString();
      IVar3 = objc_stub::lastManorManureCollectDate(local_28);
      IVar5 = objc_stub::isEqualToString_(IVar3,local_68);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      if ((IVar5 & 1) == 0) {
        dVar4 = _dispatch_time(0,2500000000);
        puVar1 = PTR___dispatch_main_q_00124240;
        local_90 = PTR___NSConcreteStackBlock_00124210;
        local_88 = 0xc2000000;
        local_84 = 0;
        local_80 = ___47__AntForestManager_checkAndRunManorAutomations__block_invoke_2;
        local_78 = &___block_descriptor_40_e8_32s_e5_v8__0l;
        local_70 = (*(code *)PTR__objc_retain_00124190)(local_28);
        _dispatch_after(dVar4,puVar1,&local_90);
        (*(code *)PTR__objc_release_00124188)(puVar1);
        local_70 = 0;
      }
      dVar4 = _dispatch_time(0,4000000000);
      puVar1 = PTR___dispatch_main_q_00124240;
      local_b8 = PTR___NSConcreteStackBlock_00124210;
      local_b0 = 0xc2000000;
      local_ac = 0;
      local_a8 = ___47__AntForestManager_checkAndRunManorAutomations__block_invoke_3;
      local_a0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
      local_98 = (*(code *)PTR__objc_retain_00124190)(local_28);
      _dispatch_after(dVar4,puVar1,&local_b8);
      (*(code *)PTR__objc_release_00124188)(puVar1);
    }
  }
  return;
}

