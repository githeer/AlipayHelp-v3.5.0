
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

undefined1 _isMultiStageTaskFromDict(ID param_1,ID param_2,undefined8 param_3)

{
  bool bVar1;
  undefined *self;
  bool bVar2;
  undefined8 uVar3;
  ulong uVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  ID local_4a0;
  ID local_498;
  cfstringStruct *local_488;
  cfstringStruct *local_478;
  ID local_468;
  cfstringStruct *local_3d0;
  undefined8 local_370;
  ID local_360;
  ID local_318;
  ID local_2a8;
  ID local_298;
  bool local_249;
  ID local_248;
  ID local_230;
  bool local_219;
  cfstringStruct *local_218;
  bool local_201;
  cfstringStruct *local_200;
  bool local_1e9;
  ID local_1e8;
  ID local_1c8;
  ID local_138;
  ID local_128;
  ID local_118;
  ID local_108;
  ID local_f8;
  ID local_f0;
  ID local_e8;
  bool local_d9;
  ID local_d8;
  ID local_c8;
  ID local_b8;
  undefined1 local_81;
  
  uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar4 = _objc_opt_isKindOfClass(param_1,uVar3);
  if ((uVar4 & 1) == 0) {
    uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar4 = _objc_opt_isKindOfClass(param_2,uVar3);
    if ((uVar4 & 1) == 0) {
      return 0;
    }
  }
  IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskRights);
  uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar4 = _objc_opt_isKindOfClass(IVar5,uVar3);
  bVar1 = false;
  bVar2 = false;
  local_d9 = false;
  if ((uVar4 & 1) == 0) {
    local_c8 = objc_stub::objectForKeyedSubscript_(param_2,&cf_taskRights);
    bVar2 = true;
    uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar4 = _objc_opt_isKindOfClass(local_c8,uVar3);
    local_d9 = (uVar4 & 1) == 0;
    if (local_d9) {
      local_2a8 = 0;
    }
    else {
      local_2a8 = objc_stub::objectForKeyedSubscript_(param_2,&cf_taskRights);
      local_d8 = local_2a8;
    }
    local_d9 = !local_d9;
    local_298 = local_2a8;
  }
  else {
    local_298 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskRights);
    bVar1 = true;
    local_b8 = local_298;
  }
  IVar6 = (*(code *)PTR__objc_retain_00124190)(local_298);
  if (local_d9) {
    (*(code *)PTR__objc_release_00124188)(local_d8);
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_c8);
  }
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_b8);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_rightsTimesLimit);
  local_e8 = objc_stub::integerValue(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_alreadyReceiveAwardCount);
  local_f0 = objc_stub::integerValue(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_rightsTimes);
  local_f8 = objc_stub::integerValue(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  if ((long)local_e8 < 1) {
    IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_rightsTimesLimit);
    local_e8 = objc_stub::integerValue(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
  }
  if ((long)local_e8 < 1) {
    IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_rightsTimesLimit);
    local_e8 = objc_stub::integerValue(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
  }
  if ((long)local_f0 < 1) {
    IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_alreadyReceiveAwardCount);
    local_f0 = objc_stub::integerValue(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
  }
  if ((long)local_f0 < 1) {
    IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_alreadyReceiveAwardCount);
    local_f0 = objc_stub::integerValue(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
  }
  if ((long)local_f8 < 1) {
    IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_rightsTimes);
    local_f8 = objc_stub::integerValue(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
  }
  if ((long)local_f8 < 1) {
    IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_rightsTimes);
    local_f8 = objc_stub::integerValue(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
  }
  if ((long)local_f0 < 1) {
    IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_extend);
    if (IVar5 == 0) {
      local_318 = objc_stub::objectForKeyedSubscript_(param_2,&cf_extend);
      local_108 = local_318;
    }
    else {
      local_318 = IVar5;
    }
    IVar7 = (*(code *)PTR__objc_retain_00124190)(local_318);
    if (IVar5 == 0) {
      (*(code *)PTR__objc_release_00124188)(local_108);
    }
    (*(code *)PTR__objc_release_00124188)(IVar5);
    local_118 = 0;
    uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar4 = _objc_opt_isKindOfClass(IVar7,uVar3);
    if ((uVar4 & 1) == 0) {
      uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
      uVar4 = _objc_opt_isKindOfClass(IVar7,uVar3);
      self = PTR__OBJC_CLASS___NSJSONSerialization_001418c8;
      if ((uVar4 & 1) != 0) {
        IVar5 = objc_stub::dataUsingEncoding_(IVar7,4);
        local_118 = NSJSONSerialization::JSONObjectWithData_options_error_((ID)self,IVar5,0,0);
        (*(code *)PTR__objc_release_00124188)(0);
        (*(code *)PTR__objc_release_00124188)(IVar5);
      }
    }
    else {
      local_118 = IVar7;
    }
    IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_118,&cf_alreadyReceiveAwardCount);
    (*(code *)PTR__objc_release_00124188)();
    if (IVar5 != 0) {
      IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_118,&cf_alreadyReceiveAwardCount);
      NSJSONSerialization::integerValue(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar5);
    }
  }
  IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_bizInfo);
  if (IVar5 == 0) {
    local_360 = objc_stub::objectForKeyedSubscript_(param_2,&cf_bizInfo);
    local_128 = local_360;
  }
  else {
    local_360 = IVar5;
  }
  local_3d0 = (cfstringStruct *)(*(code *)PTR__objc_retain_00124190)(local_360);
  if (IVar5 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_128);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar4 = _objc_opt_isKindOfClass(param_3,uVar3);
  if ((uVar4 & 1) == 0) {
    local_370 = 0;
  }
  else {
    local_370 = param_3;
  }
  local_138 = (*(code *)PTR__objc_retain_00124190)(local_370);
  if (local_138 == 0) {
    uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar4 = _objc_opt_isKindOfClass(local_3d0,uVar3);
    if (((uVar4 & 1) != 0) && (IVar5 = objc_stub::dataUsingEncoding_((ID)local_3d0,4), IVar5 != 0))
    {
      local_138 = NSJSONSerialization::JSONObjectWithData_options_error_
                            ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,IVar5,0,0);
      (*(code *)PTR__objc_release_00124188)(0);
    }
  }
  uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar4 = _objc_opt_isKindOfClass(local_138,uVar3);
  if ((uVar4 & 1) != 0) {
    bVar2 = false;
    if ((long)local_e8 < 1) {
      IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_canDoTaskTimesLimit);
      bVar2 = IVar5 != 0;
      (*(code *)PTR__objc_release_00124188)(IVar5);
    }
    if (bVar2) {
      IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_canDoTaskTimesLimit);
      local_e8 = NSJSONSerialization::integerValue(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar5);
    }
    IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_doneTimes);
    (*(code *)PTR__objc_release_00124188)();
    if (IVar5 != 0) {
      IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_doneTimes);
      IVar7 = NSJSONSerialization::integerValue(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar5);
      if ((long)local_f8 < (long)IVar7) {
        local_f8 = IVar7;
      }
    }
    IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_taskDoneTimes);
    (*(code *)PTR__objc_release_00124188)();
    if (IVar5 != 0) {
      IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_taskDoneTimes);
      IVar7 = NSJSONSerialization::integerValue(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar5);
      if ((long)local_f8 < (long)IVar7) {
        local_f8 = IVar7;
      }
    }
  }
  uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
  uVar4 = _objc_opt_isKindOfClass(local_3d0,uVar3);
  if ((uVar4 & 1) == 0) {
    local_3d0 = &cf___;
  }
  IVar5 = (*(code *)PTR__objc_retain_00124190)(local_3d0);
  IVar7 = objc_stub::length(IVar5);
  if (IVar7 != 0) {
    if (((long)local_e8 < 1) &&
       (IVar7 = objc_stub::containsString_(IVar5,&cf_canDoTaskTimesLimit_), (IVar7 & 1) != 0)) {
      if (_isMultiStageTaskFromDict_onceLimit != -1) {
        _dispatch_once(&_isMultiStageTaskFromDict_onceLimit,&___block_literal_global_3297);
      }
      IVar7 = _isMultiStageTaskFromDict_limitRegex;
      IVar8 = objc_stub::length(IVar5);
      IVar7 = objc_stub::firstMatchInString_options_range_(IVar7,IVar5,0,0,IVar8);
      if ((IVar7 != 0) && (IVar8 = objc_stub::numberOfRanges(IVar7), 1 < IVar8)) {
        IVar7 = objc_stub::rangeAtIndex_(IVar7,1);
        IVar7 = objc_stub::substringWithRange_(IVar5,IVar7,extraout_x1);
        local_e8 = objc_stub::integerValue(IVar7);
        (*(code *)PTR__objc_release_00124188)(IVar7);
      }
    }
    IVar7 = objc_stub::containsString_(IVar5,&cf_doneTimes_);
    if ((IVar7 & 1) == 0) {
      IVar7 = objc_stub::containsString_(IVar5,&cf_taskDoneTimes_);
      if ((IVar7 & 1) == 0) goto LAB_00086cf0;
    }
    if (_isMultiStageTaskFromDict_onceDone != -1) {
      _dispatch_once(&_isMultiStageTaskFromDict_onceDone,&___block_literal_global_3304);
    }
    IVar7 = _isMultiStageTaskFromDict_doneRegex;
    IVar8 = objc_stub::length(IVar5);
    IVar7 = objc_stub::firstMatchInString_options_range_(IVar7,IVar5,0,0,IVar8);
    if (IVar7 != 0) {
      IVar8 = objc_stub::numberOfRanges(IVar7);
      if (1 < IVar8) {
        IVar7 = objc_stub::rangeAtIndex_(IVar7,1);
        IVar5 = objc_stub::substringWithRange_(IVar5,IVar7,extraout_x1_00);
        IVar7 = objc_stub::integerValue(IVar5);
        (*(code *)PTR__objc_release_00124188)(IVar5);
        if ((long)local_f8 < (long)IVar7) {
          local_f8 = IVar7;
        }
      }
    }
  }
LAB_00086cf0:
  IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_awardCount);
  local_1c8 = objc_stub::integerValue(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  if ((long)local_1c8 < 1) {
    IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_awardCount);
    local_1c8 = objc_stub::integerValue(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
  }
  if ((long)local_1c8 < 1) {
    IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_awardCount);
    objc_stub::integerValue(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
  }
  if (((long)local_e8 < 2) || ((long)local_e8 <= (long)local_f8)) {
    IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_taskRequire);
    IVar6 = objc_stub::integerValue(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_taskProgress);
    IVar7 = objc_stub::integerValue(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    if (((long)IVar6 < 2) || ((long)IVar6 <= (long)IVar7)) {
      IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskDisplayConfig);
      uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      uVar4 = _objc_opt_isKindOfClass(IVar5,uVar3);
      local_1e9 = (uVar4 & 1) == 0;
      if (local_1e9) {
        local_468 = 0;
      }
      else {
        local_468 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskDisplayConfig);
        local_1e8 = local_468;
      }
      local_1e9 = !local_1e9;
      IVar6 = (*(code *)PTR__objc_retain_00124190)(local_468);
      if (local_1e9) {
        (*(code *)PTR__objc_release_00124188)(local_1e8);
      }
      (*(code *)PTR__objc_release_00124188)(IVar5);
      IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_title);
      uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
      uVar4 = _objc_opt_isKindOfClass(IVar5,uVar3);
      local_201 = (uVar4 & 1) == 0;
      if (local_201) {
        local_478 = &cf___;
      }
      else {
        local_478 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar6,&cf_title);
        local_200 = local_478;
      }
      local_201 = !local_201;
      IVar7 = (*(code *)PTR__objc_retain_00124190)(local_478);
      if (local_201) {
        (*(code *)PTR__objc_release_00124188)(local_200);
      }
      (*(code *)PTR__objc_release_00124188)(IVar5);
      IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_subTitle);
      uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
      uVar4 = _objc_opt_isKindOfClass(IVar5,uVar3);
      local_219 = (uVar4 & 1) == 0;
      if (local_219) {
        local_488 = &cf___;
      }
      else {
        local_488 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar6,&cf_subTitle);
        local_218 = local_488;
      }
      local_219 = !local_219;
      IVar6 = (*(code *)PTR__objc_retain_00124190)(local_488);
      if (local_219) {
        (*(code *)PTR__objc_release_00124188)(local_218);
      }
      (*(code *)PTR__objc_release_00124188)(IVar5);
      IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskId);
      if (IVar5 == 0) {
        local_498 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskType);
        local_230 = local_498;
      }
      else {
        local_498 = IVar5;
      }
      local_4a0 = (*(code *)PTR__objc_retain_00124190)(local_498);
      if (IVar5 == 0) {
        (*(code *)PTR__objc_release_00124188)(local_230);
      }
      (*(code *)PTR__objc_release_00124188)(IVar5);
      uVar4 = _objc_opt_respondsToSelector(local_4a0,PTR_s_stringValue_00140c98);
      local_249 = (uVar4 & 1) == 0;
      if (!local_249) {
        local_4a0 = objc_stub::stringValue(local_4a0);
        local_248 = local_4a0;
      }
      local_249 = !local_249;
      IVar5 = (*(code *)PTR__objc_retain_00124190)(local_4a0);
      if (local_249) {
        (*(code *)PTR__objc_release_00124188)(local_248);
      }
      IVar5 = objc_stub::isEqualToString_(IVar5,&cf_70000);
      if ((((IVar5 & 1) == 0) &&
          (IVar5 = objc_stub::containsString_(IVar7,&cf__Yir), (IVar5 & 1) == 0)) &&
         (IVar5 = objc_stub::containsString_(IVar6,&cf_Y_k), (IVar5 & 1) == 0)) {
        local_81 = 0;
      }
      else {
        local_81 = 1;
      }
    }
    else {
      local_81 = 1;
    }
  }
  else {
    local_81 = 1;
  }
  return local_81;
}

