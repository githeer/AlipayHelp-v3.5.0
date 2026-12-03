
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::oceanSendNext(ID param_1,SEL param_2)

{
  ulong uVar1;
  ID IVar2;
  ID IVar3;
  undefined *puVar4;
  dispatch_time_t dVar5;
  uint local_114;
  undefined *local_f8;
  ID local_d8;
  undefined *local_c0;
  undefined4 local_b8;
  undefined4 local_b4;
  code *local_b0;
  undefined *local_a8;
  undefined8 local_a0;
  long local_98;
  long local_90;
  byte local_81;
  ID local_80;
  ID local_78;
  ID local_70;
  ID local_68;
  undefined8 local_60;
  ID local_58;
  undefined8 local_50;
  uint local_48;
  byte local_41;
  ID local_40;
  long local_38;
  SEL local_30;
  ID local_28;
  
  local_30 = param_2;
  local_28 = param_1;
  uVar1 = _isWithinTaskActiveHours();
  if ((uVar1 & 1) == 0) {
    _oceanRunning = 0;
    _oceanCurrentUserId = 0;
    objc_stub::removeAllObjects(_oceanQueue);
  }
  else {
    IVar2 = objc_stub::oceanBridge(local_28);
    local_41 = 0;
    if (IVar2 == 0) {
      local_d8 = objc_stub::jsBridge(local_28);
      local_40 = local_d8;
    }
    else {
      local_d8 = IVar2;
    }
    local_41 = IVar2 == 0;
    local_38 = (*(code *)PTR__objc_retain_00124190)(local_d8);
    if ((local_41 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_40);
    }
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar2 = objc_stub::enableCleanOcean(local_28);
    if (((IVar2 & 1) == 0) || (local_38 == 0)) {
      if ((_oceanRunning & 1) != 0) {
        objc_stub::oceanStopWithReason_(local_28,&cf_NR__PbkbehcNS_u);
      }
    }
    else {
      local_50 = _getCurrentDateString();
      local_58 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8)
      ;
      IVar2 = NSUserDefaults::stringForKey_(local_58,&cf_oceanCleanedDate);
      IVar3 = NSUserDefaults::isEqualToString_(IVar2,local_50);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      if ((IVar3 & 1) == 0) {
        objc_stub::setObject_forKey_(local_58,local_50,&cf_oceanCleanedDate);
        objc_stub::setObject_forKey_
                  (local_58,PTR____NSArray0__struct_00124328,&cf_oceanCleanedFriendsToday);
        objc_stub::setBool_forKey_(local_58,0,&cf_oceanLimitReachedToday);
      }
      puVar4 = (undefined *)objc_stub::arrayForKey_(local_58,&cf_oceanCleanedFriendsToday);
      if (puVar4 == (undefined *)0x0) {
        local_f8 = PTR____NSArray0__struct_00124328;
      }
      else {
        local_f8 = puVar4;
      }
      local_60 = (*(code *)PTR__objc_retain_00124190)(local_f8);
      (*(code *)PTR__objc_release_00124188)(puVar4);
      local_68 = NSMutableSet::setWithArray_((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8,local_60);
      IVar2 = NSMutableSet::count(local_68);
      if ((IVar2 < 0x14) &&
         ((IVar2 = objc_stub::boolForKey_(local_58,IVar2 - 0x14,&cf_oceanLimitReachedToday),
          (IVar2 & 1) == 0 || (IVar2 = objc_stub::count(local_68), IVar2 < 0x14)))) {
        IVar2 = local_28;
        if (_oceanCleanedInCurrentRound < 5) {
          local_70 = 0;
          do {
            IVar2 = objc_stub::count(_oceanQueue);
            uVar1 = 0;
            if (IVar2 == 0) break;
            local_78 = objc_stub::firstObject(_oceanQueue);
            objc_stub::removeObjectAtIndex_(_oceanQueue,0);
            IVar3 = objc_stub::length(local_78);
            IVar2 = local_78;
            local_81 = 0;
            local_114 = 0;
            if (IVar3 != 0) {
              local_80 = objc_stub::myUserId(local_28);
              local_81 = 1;
              IVar2 = objc_stub::isEqualToString_(IVar2);
              local_114 = 0;
              if ((IVar2 & 1) == 0) {
                IVar2 = objc_stub::containsObject_(local_68,local_78);
                local_114 = (uint)IVar2 ^ 1;
              }
            }
            if ((local_81 & 1) != 0) {
              (*(code *)PTR__objc_release_00124188)(local_80);
            }
            if ((local_114 & 1) == 0) {
              local_48 = 0;
            }
            else {
              local_70 = local_78;
              local_48 = 3;
            }
            local_78 = 0;
            uVar1 = (ulong)local_48;
          } while (local_48 == 0);
          IVar2 = objc_stub::length(local_70,uVar1);
          if (IVar2 == 0) {
            _oceanRunning = 0;
            _oceanCurrentUserId = 0;
          }
          else {
            _oceanRunning = 1;
            _oceanCurrentUserId = local_70;
            _oceanRequestToken = _oceanRequestToken + 1;
            local_90 = _oceanRequestToken;
            objc_stub::cleanFriendsOcean_(local_28,local_70);
            dVar5 = _dispatch_time(0,4000000000);
            puVar4 = PTR___dispatch_main_q_00124240;
            local_c0 = PTR___NSConcreteStackBlock_00124210;
            local_b8 = 0xc2000000;
            local_b4 = 0;
            local_b0 = ___33__AntForestManager_oceanSendNext__block_invoke;
            local_a8 = &___block_descriptor_48_e8_32s_e5_v8__0l;
            local_98 = local_90;
            local_a0 = (*(code *)PTR__objc_retain_00124190)(local_28);
            _dispatch_after(dVar5,puVar4,&local_c0);
            (*(code *)PTR__objc_release_00124188)(puVar4);
          }
        }
        else {
          IVar3 = NSString::stringWithFormat_
                            ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__yGYwmm_gn_bR__R);
          objc_stub::recordStage_(IVar2);
          (*(code *)PTR__objc_release_00124188)(IVar3);
          _oceanRunning = 0;
          _oceanCurrentUserId = 0;
          objc_stub::removeAllObjects(_oceanQueue);
        }
      }
      else {
        objc_stub::setBool_forKey_(local_58,1,&cf_oceanLimitReachedToday);
        objc_stub::recordStage_(local_28,&cf__yGYwmmNe___n);
        _oceanRunning = 0;
        _oceanCurrentUserId = 0;
        objc_stub::removeAllObjects(_oceanQueue);
      }
    }
  }
  return;
}

