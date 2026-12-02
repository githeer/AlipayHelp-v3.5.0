
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x20 bytes */

void AntForestManager::registerBridge_withUrl_(ID param_1,SEL param_2,ID param_3,ID param_4)

{
  undefined *puVar1;
  ID IVar2;
  dispatch_time_t dVar3;
  ID local_130;
  undefined *local_108;
  undefined4 local_100;
  undefined4 local_fc;
  code *local_f8;
  undefined *local_f0;
  undefined8 local_e8;
  undefined *local_e0;
  undefined4 local_d8;
  undefined4 local_d4;
  code *local_d0;
  undefined *local_c8;
  undefined8 local_c0;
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
  ID local_68;
  byte local_59;
  ID local_58;
  ID local_50;
  ID local_40;
  ID local_38;
  SEL local_30;
  ID local_28;
  
  if (param_3 != 0) {
    local_40 = param_4;
    local_38 = param_3;
    local_30 = param_2;
    local_28 = param_1;
    IVar2 = objc_stub::length(param_4);
    local_59 = 0;
    if (IVar2 == 0) {
      local_130 = objc_stub::effectiveUrlForBridge_(local_28,local_38);
      local_58 = local_130;
    }
    else {
      local_130 = local_40;
    }
    local_59 = IVar2 == 0;
    local_50 = (*(code *)PTR__objc_retain_00124190)(local_130);
    if ((local_59 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_58);
    }
    local_68 = objc_stub::lowercaseString(local_50);
    IVar2 = objc_stub::length(local_68);
    if (IVar2 == 0) {
      IVar2 = objc_stub::jsBridge(local_28);
      (*(code *)PTR__objc_release_00124188)();
      if (IVar2 == 0) {
        objc_stub::setJsBridge_(local_28,local_38);
      }
    }
    else {
      IVar2 = objc_stub::containsString_(local_68,&cf_180020010001293606);
      if (((((IVar2 & 1) == 0) &&
           (IVar2 = objc_stub::containsString_(local_68,&cf_monopoly), (IVar2 & 1) == 0)) &&
          (IVar2 = objc_stub::containsString_(local_68,&cf_hsdwy), (IVar2 & 1) == 0)) &&
         ((IVar2 = objc_stub::containsString_(local_68,&cf_patrol), (IVar2 & 1) == 0 &&
          (IVar2 = objc_stub::containsString_(local_68,&cf_guardian), (IVar2 & 1) == 0)))) {
        IVar2 = objc_stub::containsString_(local_68,&cf_180020010001290531);
        if ((((IVar2 & 1) == 0) &&
            (IVar2 = objc_stub::containsString_(local_68,&cf_aifish), (IVar2 & 1) == 0)) &&
           (IVar2 = objc_stub::containsString_(local_68,&cf_antaifish), (IVar2 & 1) == 0)) {
          IVar2 = objc_stub::containsString_(local_68,&cf_180020010001263018);
          if ((((IVar2 & 1) == 0) &&
              (IVar2 = objc_stub::containsString_(local_68,&cf_farm), (IVar2 & 1) == 0)) &&
             (IVar2 = objc_stub::containsString_(local_68,&cf_orchard), (IVar2 & 1) == 0)) {
            IVar2 = objc_stub::containsString_(local_68,&cf_2021003115672468);
            if (((IVar2 & 1) == 0) &&
               (IVar2 = objc_stub::containsString_(local_68,&cf_ocean), (IVar2 & 1) == 0)) {
              IVar2 = objc_stub::containsString_(local_68,&cf_180020010001279274);
              if ((((IVar2 & 1) == 0) &&
                  (IVar2 = objc_stub::containsString_(local_68,&cf_lotterymachine), (IVar2 & 1) == 0
                  )) && (IVar2 = objc_stub::containsString_(local_68,&cf_draw), (IVar2 & 1) == 0)) {
                IVar2 = objc_stub::containsString_(local_68,&cf_pvphome);
                if (((((IVar2 & 1) == 0) &&
                     (IVar2 = objc_stub::containsString_(local_68,&cf_pvp), (IVar2 & 1) == 0)) &&
                    (IVar2 = objc_stub::containsString_(local_68,&cf_pkcontest), (IVar2 & 1) == 0))
                   && (((IVar2 = objc_stub::containsString_(local_68,&cf_pkfind), (IVar2 & 1) == 0
                        && (IVar2 = objc_stub::containsString_(local_68,&cf_challenge),
                           (IVar2 & 1) == 0)) &&
                       ((IVar2 = objc_stub::containsString_(local_68,&cf_arena), (IVar2 & 1) == 0 &&
                        (IVar2 = objc_stub::containsString_(local_68,&cf_listrank), (IVar2 & 1) == 0
                        )))))) {
                  IVar2 = objc_stub::containsString_(local_68,&cf_180020010001247580);
                  if ((((IVar2 & 1) == 0) ||
                      (IVar2 = objc_stub::containsString_(local_68,&cf_home_html), (IVar2 & 1) == 0)
                      ) && ((IVar2 = objc_stub::containsString_(local_68,&cf_vitality),
                            (IVar2 & 1) == 0 &&
                            ((IVar2 = objc_stub::containsString_(local_68,&cf_reward),
                             (IVar2 & 1) == 0 &&
                             (IVar2 = objc_stub::hasSuffix_(local_68,&cf_home_html),
                             (IVar2 & 1) == 0)))))) {
                    IVar2 = objc_stub::jsBridge(local_28);
                    (*(code *)PTR__objc_release_00124188)();
                    if (IVar2 == 0) {
                      objc_stub::setJsBridge_(local_28,local_38);
                    }
                  }
                  else {
                    objc_stub::setJsBridge_(local_28,local_38);
                    objc_stub::setRewardTaskBridge_(local_28,local_38);
                    objc_stub::setRewardTaskH5Url_(local_28,local_50);
                    dVar3 = _dispatch_time(0,600000000);
                    puVar1 = PTR___dispatch_main_q_00124240;
                    local_108 = PTR___NSConcreteStackBlock_00124210;
                    local_100 = 0xc2000000;
                    local_fc = 0;
                    local_f8 = ___43__AntForestManager_registerBridge_withUrl___block_invoke_4;
                    local_f0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
                    local_e8 = (*(code *)PTR__objc_retain_00124190)(local_28);
                    _dispatch_after(dVar3,puVar1,&local_108);
                    (*(code *)PTR__objc_release_00124188)(puVar1);
                  }
                }
                else {
                  IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
                  NSDate::timeIntervalSince1970(IVar2);
                  objc_stub::setLastPkInteractionTime_(local_28);
                  (*(code *)PTR__objc_release_00124188)(IVar2);
                }
              }
              else {
                objc_stub::setLotteryBridge_(local_28,local_38);
                objc_stub::setLotteryH5Url_(local_28,local_50);
              }
            }
            else {
              objc_stub::setOceanBridge_(local_28,local_38);
              objc_stub::setOceanH5Url_(local_28,local_50);
            }
          }
          else {
            objc_stub::setFarmBridge_(local_28,local_38);
            objc_stub::setFarmH5Url_(local_28,local_50);
            dVar3 = _dispatch_time(0,600000000);
            puVar1 = PTR___dispatch_main_q_00124240;
            local_e0 = PTR___NSConcreteStackBlock_00124210;
            local_d8 = 0xc2000000;
            local_d4 = 0;
            local_d0 = ___43__AntForestManager_registerBridge_withUrl___block_invoke_3;
            local_c8 = &___block_descriptor_40_e8_32s_e5_v8__0l;
            local_c0 = (*(code *)PTR__objc_retain_00124190)(local_28);
            _dispatch_after(dVar3,puVar1,&local_e0);
            (*(code *)PTR__objc_release_00124188)(puVar1);
          }
        }
        else {
          objc_stub::setAiFishBridge_(local_28,local_38);
          objc_stub::setAiFishH5Url_(local_28,local_50);
          dVar3 = _dispatch_time(0,600000000);
          puVar1 = PTR___dispatch_main_q_00124240;
          local_b8 = PTR___NSConcreteStackBlock_00124210;
          local_b0 = 0xc2000000;
          local_ac = 0;
          local_a8 = ___43__AntForestManager_registerBridge_withUrl___block_invoke_2;
          local_a0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
          local_98 = (*(code *)PTR__objc_retain_00124190)(local_28);
          _dispatch_after(dVar3,puVar1,&local_b8);
          (*(code *)PTR__objc_release_00124188)(puVar1);
        }
      }
      else {
        objc_stub::setMonopolyBridge_(local_28,local_38);
        objc_stub::setMonopolyH5Url_(local_28,local_50);
        dVar3 = _dispatch_time(0,600000000);
        puVar1 = PTR___dispatch_main_q_00124240;
        local_90 = PTR___NSConcreteStackBlock_00124210;
        local_88 = 0xc2000000;
        local_84 = 0;
        local_80 = ___43__AntForestManager_registerBridge_withUrl___block_invoke;
        local_78 = &___block_descriptor_40_e8_32s_e5_v8__0l;
        local_70 = (*(code *)PTR__objc_retain_00124190)(local_28);
        _dispatch_after(dVar3,puVar1,&local_90);
        (*(code *)PTR__objc_release_00124188)(puVar1);
      }
    }
  }
  return;
}

