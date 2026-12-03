void AntForestManager::runExtraModuleQueries(ID param_1,SEL param_2)
{
  dispatch_time_t dVar7;
  local_b8 = param_2;
  local_b0 = param_1;
  bVar2 = enableAutoFarmTasks(param_1);
  if ((bVar2 & 1) != 0) {
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar3);
    if (300.0 <= extraout_d0 - _runExtraModuleQueries_lastExtraModule) {
      _runExtraModuleQueries_lastExtraModule = extraout_d0;
      IVar3 = AntForestExtModules::shared((ID)PTR_AntForestExtModules_001418a8);
      AntForestExtModules::runAllRegisteredModules(IVar3);
      IVar3 = objc_stub::rewardTaskBridge(local_b0);
      if (IVar3 == 0) {
        local_1c8 = objc_stub::jsBridge(local_b0);
        local_d0 = local_1c8;
      }
      else {
        local_1c8 = IVar3;
      }
      local_d1 = IVar3 == 0;
      if ((local_d1 & 1) != 0) {
      }
      if (local_c8 == 0) {
        local_d8 = 1;
      }
      else {
        local_e0 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
        local_e8 = objc_stub::effectiveUrlForBridge_(local_b0,local_c8);
        ;
        _memset(auStack_140,0,0x40);
        local_1e8 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar3,auStack_140,auStack_a8,0x10);
        if (local_1e8 != 0) {
          lVar8 = *local_130;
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
                local_158 = local_148 * 800;
                dVar7 = _dispatch_time(0,local_148 * 800000000);
                puVar1 = PTR___dispatch_main_q_00124240;
                local_198 = PTR___NSConcreteStackBlock_00124210;
                local_190 = 0xc2000000;
                local_188 = ___41__AntForestManager_runExtraModuleQueries__block_invoke;
                local_180 = &___block_descriptor_64_e8_32s40s48s56s_e5_v8__0l;
                _dispatch_after(dVar7,puVar1,&local_198);
                local_f8 = local_f8 + 1;
              }
              local_1f0 = local_1f0 + 1;
            } while (local_1f0 < local_1e8);
            local_1e8 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar3,auStack_140,auStack_a8,0x10);
          } while (local_1e8 != 0);
        }
        IVar3 = local_b0;
        if (local_f8 != 0) {
          IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_hgW);
          objc_stub::recordStage_(IVar3);
        }
      }
    }
  }
  }
  return;
}