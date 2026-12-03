
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::queueAutoReviveForUser_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  undefined *puVar2;
  bool bVar3;
  ulong uVar4;
  ID IVar5;
  long lVar6;
  ID IVar7;
  cfstringStruct *pcVar8;
  double extraout_d0;
  cfstringStruct *local_c0;
  uint local_64;
  ID local_38;
  
  uVar4 = _isWithinReviveHours();
  if ((uVar4 & 1) != 0) {
    bVar3 = enableAutoRevive(param_1);
    bVar1 = false;
    local_64 = 1;
    if ((bVar3 & 1) != 0) {
      IVar5 = objc_stub::length(param_3);
      local_64 = 1;
      if (IVar5 != 0) {
        local_38 = myUserId(param_1);
        bVar1 = true;
        IVar5 = objc_stub::isEqualToString_(param_3);
        local_64 = (uint)IVar5;
      }
    }
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_38);
    }
    if ((local_64 & 1) == 0) {
      lVar6 = _reviveDailyCount();
      if (lVar6 < 6) {
        if (((((_reviveRunning & 1) == 0) ||
             (IVar5 = objc_stub::isEqualToString_(_reviveCurrentUserId,param_3), (IVar5 & 1) == 0))
            && (IVar5 = objc_stub::containsObject_(_reviveQueue,param_3), (IVar5 & 1) == 0)) &&
           (IVar5 = objc_stub::containsObject_(_reviveQueuedIds,param_3),
           puVar2 = PTR_AntForestManager_001416e8, (IVar5 & 1) == 0)) {
          IVar5 = friendsName(param_1);
          IVar7 = objc_stub::objectForKeyedSubscript_(IVar5,param_3);
          pcVar8 = (cfstringStruct *)extractNameFromDictionary_((ID)puVar2,IVar7);
          if (pcVar8 == (cfstringStruct *)0x0) {
            local_c0 = &cf__YS;
          }
          else {
            local_c0 = pcVar8;
          }
          (*(code *)PTR__objc_retain_00124190)(local_c0);
          (*(code *)PTR__objc_release_00124188)(pcVar8);
          (*(code *)PTR__objc_release_00124188)(IVar7);
          (*(code *)PTR__objc_release_00124188)(IVar5);
          IVar5 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Y_m);
          recordStage_(param_1,IVar5);
          (*(code *)PTR__objc_release_00124188)(IVar5);
          objc_stub::addObject_(_reviveQueue,param_3);
          if ((_reviveRunning & 1) == 0) {
            reviveSendNext(param_1);
          }
        }
      }
      else {
        bVar1 = true;
        if (_queueAutoReviveForUser__lastLimitLoggedDate != 0) {
          IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
          NSDate::timeIntervalSinceDate_(IVar5,_queueAutoReviveForUser__lastLimitLoggedDate);
          bVar1 = 180.0 < extraout_d0;
          (*(code *)PTR__objc_release_00124188)(IVar5);
        }
        if (bVar1) {
          IVar7 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
          IVar5 = _queueAutoReviveForUser__lastLimitLoggedDate;
          _queueAutoReviveForUser__lastLimitLoggedDate = IVar7;
          (*(code *)PTR__objc_release_00124188)(IVar5);
          IVar5 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Y_m);
          recordStage_(param_1,IVar5);
          (*(code *)PTR__objc_release_00124188)(IVar5);
        }
      }
    }
  }
  return;
}

