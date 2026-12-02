
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::addLog_(ID param_1,SEL param_2,ID param_3)

{
  undefined *puVar1;
  undefined8 uVar2;
  ID IVar3;
  ID IVar4;
  dispatch_queue_t pdVar5;
  ID local_248;
  undefined *local_150;
  undefined4 local_148;
  undefined4 local_144;
  code *local_140;
  undefined *local_138;
  undefined8 local_130;
  byte local_121;
  ID local_120;
  byte local_111;
  ID local_110;
  long local_108;
  undefined8 local_100;
  undefined8 local_f8;
  undefined *local_f0;
  undefined4 local_e8;
  undefined4 local_e4;
  code *local_e0;
  undefined *local_d8;
  undefined8 local_d0;
  ID local_c8;
  ID local_b0;
  ID local_a8;
  undefined *local_a0;
  undefined4 local_98;
  undefined4 local_94;
  code *local_90;
  undefined *local_88;
  undefined8 local_80;
  undefined8 local_78;
  ID local_68;
  SEL local_60;
  ID local_58;
  undefined **local_50;
  undefined8 *local_48;
  undefined8 local_40;
  long local_38;
  long local_30;
  undefined8 local_28;
  
  local_68 = param_3;
  local_60 = param_2;
  local_58 = param_1;
  IVar3 = objc_stub::length(param_3);
  if (IVar3 != 0) {
    IVar3 = NSThread::isMainThread((ID)PTR__OBJC_CLASS___NSThread_00141908);
    puVar1 = PTR___dispatch_main_q_00124240;
    if ((IVar3 & 1) == 0) {
      local_a0 = PTR___NSConcreteStackBlock_00124210;
      local_98 = 0xc2000000;
      local_94 = 0;
      local_90 = ___27__AntForestManager_addLog___block_invoke;
      local_88 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
      local_80 = (*(code *)PTR__objc_retain_00124190)(local_58);
      local_78 = (*(code *)PTR__objc_retain_00124190)(local_68);
      _dispatch_async(puVar1,&local_a0);
      (*(code *)PTR__objc_release_00124188)(puVar1);
    }
    else {
      local_a8 = objc_stub::stringByReplacingOccurrencesOfString_withString_
                           (local_68,&cf_newline_s_);
      IVar4 = objc_stub::stringByReplacingOccurrencesOfString_withString_
                        (local_a8,&cf_newline_s_,&cf_newline_s_);
      IVar3 = local_a8;
      local_a8 = IVar4;
      (*(code *)PTR__objc_release_00124188)(IVar3);
      IVar4 = objc_stub::hasPrefix_(local_a8,&cf_6eS);
      IVar3 = local_a8;
      if ((IVar4 & 1) == 0) {
        IVar4 = objc_stub::hasPrefix_(local_a8,&cf_6eS);
        IVar3 = local_a8;
        if ((IVar4 & 1) != 0) {
          IVar4 = objc_stub::length(0x12b898);
          IVar4 = objc_stub::substringFromIndex_(IVar3,IVar4);
          IVar3 = local_a8;
          local_a8 = IVar4;
          (*(code *)PTR__objc_release_00124188)(IVar3);
        }
      }
      else {
        IVar4 = objc_stub::length(0x12b878);
        IVar4 = objc_stub::substringFromIndex_(IVar3,IVar4);
        IVar3 = local_a8;
        local_a8 = IVar4;
        (*(code *)PTR__objc_release_00124188)(IVar3);
      }
      IVar3 = sharedInstance((ID)PTR_AntForestManager_001416e8);
      local_b0 = logRecord(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      while( true ) {
        IVar3 = objc_stub::count(local_b0);
        if (IVar3 < 800 || IVar3 - 800 == 0) break;
        objc_stub::removeObjectAtIndex_(local_b0,0);
      }
      objc_stub::addObject_(local_b0,IVar3 - 800,local_a8);
      _addLog__sAutoDumpCounter = _addLog__sAutoDumpCounter + 1;
      if (0x1d < _addLog__sAutoDumpCounter) {
        _addLog__sAutoDumpCounter = 0;
        local_c8 = objc_stub::copy(local_b0);
        pdVar5 = _dispatch_get_global_queue(-2,0);
        local_f0 = PTR___NSConcreteStackBlock_00124210;
        local_e8 = 0xc2000000;
        local_e4 = 0;
        local_e0 = ___27__AntForestManager_addLog___block_invoke_2;
        local_d8 = &___block_descriptor_40_e8_32s_e5_v8__0l;
        local_d0 = (*(code *)PTR__objc_retain_00124190)(local_c8);
        _dispatch_async(pdVar5,&local_f0);
        (*(code *)PTR__objc_release_00124188)(pdVar5);
        local_d0 = 0;
        local_c8 = 0;
      }
      IVar3 = NSNotificationCenter::defaultCenter
                        ((ID)PTR__OBJC_CLASS___NSNotificationCenter_001417a8);
      NSNotificationCenter::postNotificationName_object_(IVar3,&cf_LogUpdated,0);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      local_48 = &_addLog__onceToken;
      local_50 = &___block_literal_global_2051;
      if (_addLog__onceToken + 1 != 0) {
        _dispatch_once(_addLog__onceToken + 1,&_addLog__onceToken,&___block_literal_global_2051);
      }
      local_50 = (undefined **)0x0;
      local_111 = 0;
      local_121 = 0;
      IVar4 = objc_stub::count(local_b0);
      IVar3 = local_b0;
      if (IVar4 < 200 || IVar4 - 200 == 0) {
        local_248 = objc_stub::copy(local_b0,IVar4 - 200);
        local_121 = 1;
        local_120 = local_248;
      }
      else {
        IVar4 = objc_stub::count(local_b0);
        local_108 = IVar4 - 200;
        local_40 = 200;
        local_28 = 200;
        local_100 = 200;
        local_38 = local_108;
        local_30 = local_108;
        local_248 = objc_stub::subarrayWithRange_(IVar3,local_108,200);
        local_111 = 1;
        local_110 = local_248;
      }
      local_f8 = (*(code *)PTR__objc_retain_00124190)(local_248);
      if ((local_121 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_120);
      }
      if ((local_111 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_110);
      }
      uVar2 = _addLog__logSaveQueue;
      local_150 = PTR___NSConcreteStackBlock_00124210;
      local_148 = 0xc2000000;
      local_144 = 0;
      local_140 = ___27__AntForestManager_addLog___block_invoke_4;
      local_138 = &___block_descriptor_40_e8_32s_e5_v8__0l;
      local_130 = (*(code *)PTR__objc_retain_00124190)(local_f8);
      _dispatch_async(uVar2,&local_150);
    }
  }
  return;
}

