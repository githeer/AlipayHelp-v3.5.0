
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _portDoFlushMessageQueue
               (undefined8 param_1,undefined8 param_2,ID param_3,cfstringStruct *param_4)

{
  bool bVar1;
  uint uVar2;
  undefined8 uVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  undefined8 extraout_x1_01;
  undefined8 extraout_x1_02;
  ulong uVar8;
  double extraout_d0;
  uint local_57c;
  uint local_4c4;
  uint local_43c;
  ID local_430;
  cfstringStruct *local_2d8;
  cfstringStruct *local_2b8;
  ID local_220;
  ID local_1a0;
  ID local_188;
  ID local_130;
  bool local_121;
  cfstringStruct *local_120;
  
  local_121 = false;
  uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
  uVar2 = _objc_opt_isKindOfClass(param_4,uVar3);
  if ((uVar2 & 1) == 0) {
    uVar2 = _objc_opt_respondsToSelector(param_4,PTR_s_absoluteString_0013f468);
    local_121 = (uVar2 & 1) == 0;
    if (local_121) {
      local_2d8 = &cf___;
    }
    else {
      local_2d8 = (cfstringStruct *)objc_stub::absoluteString((ID)param_4);
      local_120 = local_2d8;
    }
    local_121 = !local_121;
    local_2b8 = local_2d8;
  }
  else {
    local_2b8 = param_4;
  }
  IVar4 = (*(code *)PTR__objc_retain_00124190)(local_2b8);
  if (local_121) {
    (*(code *)PTR__objc_release_00124188)(local_120);
  }
  local_130 = 0;
  uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
  uVar2 = _objc_opt_isKindOfClass(param_3,uVar3);
  if ((uVar2 & 1) == 0) {
    IVar5 = NSJSONSerialization::isValidJSONObject_
                      ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,param_3);
    if (((IVar5 & 1) != 0) &&
       (IVar5 = NSJSONSerialization::dataWithJSONObject_options_error_
                          ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,param_3,0,0),
       IVar5 != 0)) {
      IVar6 = _objc_alloc(PTR__OBJC_CLASS___NSString_001416d0);
      local_130 = NSString::initWithData_encoding_(IVar6,IVar5,4);
      (*(code *)PTR__objc_release_00124188)(0);
    }
  }
  else {
    local_130 = param_3;
  }
  if (local_130 == 0) {
    local_130 = objc_stub::description(param_3);
    (*(code *)PTR__objc_release_00124188)(0);
  }
  IVar5 = objc_stub::length(local_130);
  if (IVar5 != 0) {
    if (_portDoFlushMessageQueue_onceToken + 1 != 0) {
      _dispatch_once(_portDoFlushMessageQueue_onceToken + 1,&_portDoFlushMessageQueue_onceToken,
                     &___block_literal_global_2302);
    }
    IVar5 = _portDoFlushMessageQueue_opRegex;
    IVar6 = objc_stub::length(local_130);
    IVar5 = objc_stub::firstMatchInString_options_range_(IVar5,local_130,0,0,IVar6);
    if ((IVar5 != 0) && (IVar6 = objc_stub::numberOfRanges(IVar5), 1 < IVar6)) {
      IVar5 = objc_stub::rangeAtIndex_(IVar5,1);
      IVar5 = objc_stub::substringWithRange_(local_130,IVar5,extraout_x1);
      IVar6 = objc_stub::length(IVar5);
      if (IVar6 != 0) {
        IVar7 = objc_stub::copy(IVar5);
        IVar6 = _gLastRpcOperationType;
        _gLastRpcOperationType = IVar7;
        (*(code *)PTR__objc_release_00124188)(IVar6);
        IVar6 = objc_stub::copy(IVar5);
        IVar7 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
        AntForestManager::setLastRpcOperationType_(IVar7,IVar6);
        (*(code *)PTR__objc_release_00124188)(IVar7);
        (*(code *)PTR__objc_release_00124188)(IVar6);
        uVar2 = _isStrictPkOperationName(IVar5);
        if ((uVar2 & 1) != 0) {
          IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
          NSDate::timeIntervalSince1970(IVar5);
          IVar6 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
          AntForestManager::setLastPkInteractionTime_(IVar6,extraout_d0);
          (*(code *)PTR__objc_release_00124188)(IVar6);
          (*(code *)PTR__objc_release_00124188)(IVar5);
        }
      }
    }
    IVar5 = objc_stub::containsString_(local_130,&cf_cleanFriendOcean);
    if (((IVar5 & 1) == 0) &&
       (IVar5 = objc_stub::containsString_(local_130,&cf_cleanedUserId), (IVar5 & 1) == 0)) {
      IVar5 = objc_stub::containsString_(local_130,&cf_cleanOcean);
      if ((IVar5 & 1) != 0) {
        local_220 = 0;
        IVar5 = objc_stub::containsString_(IVar4,&cf_userId_);
        uVar8 = IVar5 & 0xffffffff;
        if ((IVar5 & 1) != 0) {
          if (_portDoFlushMessageQueue_urlUToken_2319 + 1 != 0) {
            _dispatch_once(_portDoFlushMessageQueue_urlUToken_2319 + 1,
                           &_portDoFlushMessageQueue_urlUToken_2319,&___block_literal_global_2320);
          }
          IVar5 = _portDoFlushMessageQueue_urlUserRegex_2318;
          IVar6 = objc_stub::length(IVar4);
          IVar5 = objc_stub::firstMatchInString_options_range_(IVar5,IVar4,0,0,IVar6);
          uVar8 = 0;
          if (IVar5 != 0) {
            IVar6 = objc_stub::numberOfRanges(IVar5);
            uVar8 = IVar6 - 1;
            if (IVar6 != 0 && uVar8 != 0) {
              IVar5 = objc_stub::rangeAtIndex_(IVar5,1);
              IVar4 = objc_stub::substringWithRange_(IVar4,IVar5,extraout_x1_02);
              IVar5 = objc_stub::length(IVar4);
              local_57c = 0;
              if (IVar5 != 0) {
                IVar5 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
                IVar6 = AntForestManager::myUserId(IVar5);
                IVar7 = objc_stub::isEqualToString_(IVar4);
                local_57c = (uint)IVar7 ^ 1;
                (*(code *)PTR__objc_release_00124188)(IVar6);
                (*(code *)PTR__objc_release_00124188)(IVar5);
              }
              uVar8 = (ulong)local_57c;
              if ((local_57c & 1) != 0) {
                local_220 = IVar4;
              }
            }
          }
        }
        IVar4 = objc_stub::length(local_220,uVar8);
        if (IVar4 == 0) {
          IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
          IVar5 = AntForestManager::myUserId(IVar4);
          IVar6 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
          AntForestManager::setLastCleanedOceanUserId_(IVar6,IVar5);
          (*(code *)PTR__objc_release_00124188)(IVar6);
          (*(code *)PTR__objc_release_00124188)(IVar5);
          (*(code *)PTR__objc_release_00124188)(IVar4);
        }
        else {
          IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
          AntForestManager::setLastCleanedOceanUserId_(IVar4,local_220);
          (*(code *)PTR__objc_release_00124188)(IVar4);
        }
      }
    }
    else {
      if (_portDoFlushMessageQueue_uToken + 1 != 0) {
        _dispatch_once(_portDoFlushMessageQueue_uToken + 1,&_portDoFlushMessageQueue_uToken,
                       &___block_literal_global_2310);
      }
      IVar5 = _portDoFlushMessageQueue_userRegex;
      IVar6 = objc_stub::length(local_130);
      IVar5 = objc_stub::firstMatchInString_options_range_(IVar5,local_130,0,0,IVar6);
      bVar1 = false;
      if ((IVar5 == 0) || (IVar6 = objc_stub::numberOfRanges(IVar5), IVar6 < 2)) {
        local_430 = 0;
      }
      else {
        IVar5 = objc_stub::rangeAtIndex_(IVar5,1);
        local_430 = objc_stub::substringWithRange_(local_130,IVar5,extraout_x1_00);
        bVar1 = true;
        local_1a0 = local_430;
      }
      local_188 = (*(code *)PTR__objc_retain_00124190)(local_430);
      if (bVar1) {
        (*(code *)PTR__objc_release_00124188)(local_1a0);
      }
      IVar5 = objc_stub::length(local_188);
      local_43c = 1;
      if (IVar5 != 0) {
        IVar5 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
        IVar6 = AntForestManager::myUserId(IVar5);
        IVar7 = objc_stub::isEqualToString_(local_188);
        local_43c = (uint)IVar7;
        (*(code *)PTR__objc_release_00124188)(IVar6);
        (*(code *)PTR__objc_release_00124188)(IVar5);
      }
      uVar8 = (ulong)local_43c;
      if ((local_43c & 1) != 0) {
        if (_portDoFlushMessageQueue_urlUToken + 1 != 0) {
          _dispatch_once(_portDoFlushMessageQueue_urlUToken + 1,&_portDoFlushMessageQueue_urlUToken,
                         &___block_literal_global_2313);
        }
        IVar5 = _portDoFlushMessageQueue_urlUserRegex;
        IVar6 = objc_stub::length(IVar4);
        IVar5 = objc_stub::firstMatchInString_options_range_(IVar5,IVar4,0,0,IVar6);
        uVar8 = 0;
        if (IVar5 != 0) {
          IVar6 = objc_stub::numberOfRanges(IVar5);
          uVar8 = IVar6 - 1;
          if (IVar6 != 0 && uVar8 != 0) {
            IVar5 = objc_stub::rangeAtIndex_(IVar5,1);
            IVar4 = objc_stub::substringWithRange_(IVar4,IVar5,extraout_x1_01);
            IVar5 = objc_stub::length(IVar4);
            local_4c4 = 0;
            if (IVar5 != 0) {
              IVar5 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
              IVar6 = AntForestManager::myUserId(IVar5);
              IVar7 = objc_stub::isEqualToString_(IVar4);
              local_4c4 = (uint)IVar7 ^ 1;
              (*(code *)PTR__objc_release_00124188)(IVar6);
              (*(code *)PTR__objc_release_00124188)(IVar5);
            }
            uVar8 = (ulong)local_4c4;
            if ((local_4c4 & 1) != 0) {
              local_188 = IVar4;
            }
          }
        }
      }
      IVar4 = objc_stub::length(local_188,uVar8);
      if (IVar4 != 0) {
        IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
        AntForestManager::setLastCleanedOceanUserId_(IVar4,local_188);
        (*(code *)PTR__objc_release_00124188)(IVar4);
      }
    }
  }
  if (_originalDoFlushMessageQueue != (code *)0x0) {
    (*_originalDoFlushMessageQueue)(param_1,param_2,param_3,param_4);
  }
  return;
}

