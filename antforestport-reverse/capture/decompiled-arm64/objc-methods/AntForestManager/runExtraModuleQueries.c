
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::runExtraModuleQueries(ID param_1,SEL param_2)

{
  undefined *puVar1;
  bool bVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  dispatch_time_t dVar7;
  long lVar8;
  double extraout_d0;
  ulong local_1f0;
  ulong local_1e8;
  ID local_1c8;
  undefined *local_198;
  undefined4 local_190;
  undefined4 local_18c;
  code *local_188;
  undefined *local_180;
  undefined8 local_178;
  undefined8 local_170;
  undefined8 local_168;
  undefined8 local_160;
  long local_158;
  ID local_150;
  long local_148;
  undefined1 auStack_140 [8];
  long local_138;
  long *local_130;
  ID local_100;
  long local_f8;
  undefined8 local_f0;
  ID local_e8;
  ID local_e0;
  undefined4 local_d8;
  byte local_d1;
  ID local_d0;
  long local_c8;
  SEL local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_b8 = param_2;
  local_b0 = param_1;
  bVar2 = enableAutoFarmTasks(param_1);
  if ((bVar2 & 1) != 0) {
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    if (300.0 <= extraout_d0 - _runExtraModuleQueries_lastExtraModule) {
      _runExtraModuleQueries_lastExtraModule = extraout_d0;
      IVar3 = AntForestExtModules::shared((ID)PTR_AntForestExtModules_001418a8);
      AntForestExtModules::runAllRegisteredModules(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      IVar3 = objc_stub::rewardTaskBridge(local_b0);
      local_d1 = 0;
      if (IVar3 == 0) {
        local_1c8 = objc_stub::jsBridge(local_b0);
        local_d0 = local_1c8;
      }
      else {
        local_1c8 = IVar3;
      }
      local_d1 = IVar3 == 0;
      local_c8 = (*(code *)PTR__objc_retain_00124190)(local_1c8);
      if ((local_d1 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_d0);
      }
      (*(code *)PTR__objc_release_00124188)(IVar3);
      if (local_c8 == 0) {
        local_d8 = 1;
      }
      else {
        local_e0 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
        local_e8 = objc_stub::effectiveUrlForBridge_(local_b0,local_c8);
        local_f0 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139478)
        ;
        local_f8 = 0;
        _memset(auStack_140,0,0x40);
        IVar3 = (*(code *)PTR__objc_retain_00124190)(local_f0);
        local_1e8 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar3,auStack_140,auStack_a8,0x10);
        if (local_1e8 != 0) {
          lVar8 = *local_130;
          local_1f0 = 0;
          do {
            do {
              if (*local_130 - lVar8 != 0) {
                _objc_enumerationMutation(*local_130 - lVar8,IVar3);
              }
              local_100 = *(ID *)(local_138 + local_1f0 * 8);
              IVar4 = objc_stub::count(local_100);
              puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
              if (1 < IVar4) {
                local_148 = local_f8;
                IVar4 = objc_stub::objectAtIndexedSubscript_(local_100);
                IVar5 = objc_stub::objectAtIndexedSubscript_(local_100,1);
                IVar6 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
                local_150 = NSString::stringWithFormat_
                                      ((ID)puVar1,
                                       &
                                       cf____handlerName___rpc___data____operationType________showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData______getResponse__true___callbackId___rpc_______s_lu___
                                      );
                (*(code *)PTR__objc_release_00124188)(IVar6);
                (*(code *)PTR__objc_release_00124188)(IVar5);
                (*(code *)PTR__objc_release_00124188)(IVar4);
                local_158 = local_148 * 800;
                dVar7 = _dispatch_time(0,local_148 * 800000000);
                puVar1 = PTR___dispatch_main_q_00124240;
                local_198 = PTR___NSConcreteStackBlock_00124210;
                local_190 = 0xc2000000;
                local_18c = 0;
                local_188 = ___41__AntForestManager_runExtraModuleQueries__block_invoke;
                local_180 = &___block_descriptor_64_e8_32s40s48s56s_e5_v8__0l;
                local_178 = (*(code *)PTR__objc_retain_00124190)(local_b0);
                local_170 = (*(code *)PTR__objc_retain_00124190)(local_c8);
                local_168 = (*(code *)PTR__objc_retain_00124190)(local_150);
                local_160 = (*(code *)PTR__objc_retain_00124190)(local_e8);
                _dispatch_after(dVar7,puVar1,&local_198);
                (*(code *)PTR__objc_release_00124188)(puVar1);
                local_f8 = local_f8 + 1;
                local_160 = 0;
                local_168 = 0;
                local_170 = 0;
                local_178 = 0;
                local_150 = 0;
              }
              local_1f0 = local_1f0 + 1;
            } while (local_1f0 < local_1e8);
            local_1e8 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar3,auStack_140,auStack_a8,0x10);
            local_1f0 = 0;
          } while (local_1e8 != 0);
        }
        (*(code *)PTR__objc_release_00124188)(IVar3);
        IVar3 = local_b0;
        if (local_f8 != 0) {
          IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_hgW);
          objc_stub::recordStage_(IVar3);
          (*(code *)PTR__objc_release_00124188)(IVar4);
        }
        local_f0 = 0;
        local_e8 = 0;
        local_e0 = 0;
        local_d8 = 0;
      }
      local_c8 = 0;
    }
  }
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

