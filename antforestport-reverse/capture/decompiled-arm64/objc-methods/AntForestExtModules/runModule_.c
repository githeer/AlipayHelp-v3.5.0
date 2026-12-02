
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x18 bytes */

void AntForestExtModules::runModule_(ID param_1,SEL param_2,ID param_3)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  cfstringStruct *pcVar4;
  ID IVar5;
  undefined8 uVar6;
  undefined8 extraout_d0;
  cfstringStruct *local_138;
  cfstringStruct *local_120;
  undefined *local_c8;
  undefined4 local_c0;
  undefined4 local_bc;
  code *local_b8;
  undefined *local_b0;
  undefined8 local_a8;
  undefined8 local_a0;
  undefined8 local_98;
  undefined8 local_90;
  undefined1 auStack_88 [8];
  undefined1 auStack_80 [8];
  ID local_78;
  undefined8 local_70;
  undefined8 local_68;
  ID local_60;
  ID local_58;
  undefined8 local_50;
  ID local_48;
  ID local_38;
  SEL local_30;
  ID local_28;
  
  local_38 = param_3;
  local_30 = param_2;
  local_28 = param_1;
  IVar2 = objc_stub::length(param_3);
  if (IVar2 != 0) {
    local_48 = titleForModule_((ID)PTR_AntForestExtModules_001418a8,local_38);
    IVar2 = objc_stub::enabledForModule_(local_28,local_38);
    if ((IVar2 & 1) == 0) {
      IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
      IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_ibU_);
      AntForestManager::recordStage_(IVar2,IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar2);
    }
    else {
      IVar2 = objc_stub::hasBridgeForModule_(local_28,local_38);
      if ((IVar2 & 1) == 0) {
        IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
        IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_ibU_);
        AntForestManager::recordStage_(IVar2,IVar3);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        (*(code *)PTR__objc_release_00124188)(IVar2);
      }
      else {
        IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
        NSDate::timeIntervalSince1970(IVar2);
        (*(code *)PTR__objc_release_00124188)(IVar2);
        local_50 = extraout_d0;
        IVar2 = objc_stub::cooldownPassedForModule_now_(local_28,extraout_d0,local_38);
        if ((IVar2 & 1) != 0) {
          local_58 = _AFXExtBodyForModule(local_38);
          IVar2 = objc_stub::length(local_58);
          if (IVar2 != 0) {
            IVar2 = objc_stub::bridges(local_28);
            local_60 = objc_stub::objectForKey_(IVar2,local_38);
            (*(code *)PTR__objc_release_00124188)(IVar2);
            IVar2 = objc_stub::urls(local_28);
            pcVar4 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar2,local_38);
            if (pcVar4 == (cfstringStruct *)0x0) {
              local_120 = &cf___;
            }
            else {
              local_120 = pcVar4;
            }
            local_68 = (*(code *)PTR__objc_retain_00124190)(local_120);
            (*(code *)PTR__objc_release_00124188)(pcVar4);
            (*(code *)PTR__objc_release_00124188)(IVar2);
            IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
            pcVar4 = (cfstringStruct *)AntForestManager::myUserId(IVar2);
            if (pcVar4 == (cfstringStruct *)0x0) {
              local_138 = &cf___;
            }
            else {
              local_138 = pcVar4;
            }
            local_70 = (*(code *)PTR__objc_retain_00124190)(local_138);
            (*(code *)PTR__objc_release_00124188)(pcVar4);
            (*(code *)PTR__objc_release_00124188)(IVar2);
            IVar3 = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
            IVar2 = local_38;
            uVar6 = local_70;
            local_78 = IVar3;
            IVar5 = objc_stub::blindTrigger(local_28);
            uVar6 = _AFXExtPrelude(IVar2,uVar6,IVar5);
            NSMutableString::appendString_(IVar3);
            (*(code *)PTR__objc_release_00124188)(uVar6);
            objc_stub::appendString_(local_78,local_58);
            IVar2 = local_78;
            uVar6 = _AFXExtEpilogue();
            objc_stub::appendString_(IVar2);
            (*(code *)PTR__objc_release_00124188)(uVar6);
            objc_stub::markRunForModule_now_(local_28,local_50,local_38);
            IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
            IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_ibU_);
            AntForestManager::recordStage_(IVar2,IVar3);
            (*(code *)PTR__objc_release_00124188)(IVar3);
            (*(code *)PTR__objc_release_00124188)(IVar2);
            _objc_initWeak(auStack_80,local_28);
            puVar1 = PTR___dispatch_main_q_00124240;
            local_c8 = PTR___NSConcreteStackBlock_00124210;
            local_c0 = 0xc2000000;
            local_bc = 0;
            local_b8 = ___33__AntForestExtModules_runModule___block_invoke;
            local_b0 = &___block_descriptor_72_e8_32s40s48s56s64w_e5_v8__0l;
            local_a8 = (*(code *)PTR__objc_retain_00124190)(local_60);
            local_a0 = (*(code *)PTR__objc_retain_00124190)(local_48);
            local_98 = (*(code *)PTR__objc_retain_00124190)(local_78);
            _objc_copyWeak(auStack_88,auStack_80);
            local_90 = (*(code *)PTR__objc_retain_00124190)(local_38);
            _dispatch_async(puVar1,&local_c8);
            (*(code *)PTR__objc_release_00124188)(puVar1);
            local_90 = 0;
            _objc_destroyWeak(auStack_88);
            local_98 = 0;
            local_a0 = 0;
            local_a8 = 0;
            _objc_destroyWeak(auStack_80);
          }
        }
      }
    }
  }
  return;
}

