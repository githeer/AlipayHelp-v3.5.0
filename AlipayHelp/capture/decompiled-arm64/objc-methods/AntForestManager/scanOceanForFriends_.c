
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::scanOceanForFriends_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  undefined *puVar4;
  ID IVar5;
  long lVar6;
  uint local_1cc;
  ulong local_1b0;
  ulong local_1a8;
  undefined *local_188;
  undefined1 auStack_148 [8];
  long local_140;
  long *local_138;
  ID local_108;
  long local_100;
  ID local_f8;
  undefined8 local_f0;
  ID local_e8;
  undefined8 local_e0;
  undefined4 local_d4;
  ID local_d0;
  SEL local_c8;
  ID local_c0;
  undefined **local_b8;
  long *local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_d0 = param_3;
  local_c8 = param_2;
  local_c0 = param_1;
  bVar1 = enableCleanOcean(param_1);
  if (((bVar1 & 1) == 0) || (IVar2 = objc_stub::count(local_d0), IVar2 == 0)) {
    local_d4 = 1;
  }
  else {
    local_b0 = &_scanOceanForFriends__onceToken;
    local_b8 = &___block_literal_global_1954;
    if (_scanOceanForFriends__onceToken != -1) {
      _dispatch_once(&_scanOceanForFriends__onceToken,&___block_literal_global_1954);
    }
    local_b8 = (undefined **)0x0;
    local_e0 = _getCurrentDateString();
    local_e8 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    IVar2 = NSUserDefaults::stringForKey_(local_e8,&cf_oceanCleanedDate);
    IVar3 = NSUserDefaults::isEqualToString_(IVar2,local_e0);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    if ((IVar3 & 1) == 0) {
      objc_stub::setObject_forKey_(local_e8,local_e0,&cf_oceanCleanedDate);
      objc_stub::setObject_forKey_
                (local_e8,PTR____NSArray0__struct_00124328,&cf_oceanCleanedFriendsToday);
      objc_stub::setBool_forKey_(local_e8,0,&cf_oceanLimitReachedToday);
    }
    puVar4 = (undefined *)objc_stub::arrayForKey_(local_e8,&cf_oceanCleanedFriendsToday);
    if (puVar4 == (undefined *)0x0) {
      local_188 = PTR____NSArray0__struct_00124328;
    }
    else {
      local_188 = puVar4;
    }
    local_f0 = (*(code *)PTR__objc_retain_00124190)(local_188);
    (*(code *)PTR__objc_release_00124188)(puVar4);
    local_f8 = NSMutableSet::setWithArray_((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8,local_f0);
    IVar2 = NSMutableSet::count(local_f8);
    if ((IVar2 < 0x14) &&
       ((IVar2 = objc_stub::boolForKey_(local_e8,IVar2 - 0x14,&cf_oceanLimitReachedToday),
        (IVar2 & 1) == 0 || (IVar2 = objc_stub::count(local_f8), IVar2 < 0x14)))) {
      local_100 = 0;
      _memset(auStack_148,0,0x40);
      IVar2 = (*(code *)PTR__objc_retain_00124190)(local_d0);
      local_1a8 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar2,auStack_148,auStack_a8,0x10);
      if (local_1a8 != 0) {
        lVar6 = *local_138;
        local_1b0 = 0;
        do {
          do {
            if (*local_138 - lVar6 != 0) {
              _objc_enumerationMutation(*local_138 - lVar6,IVar2);
            }
            local_108 = *(ID *)(local_140 + local_1b0 * 8);
            IVar5 = objc_stub::length(local_108);
            IVar3 = local_108;
            local_1cc = 1;
            if (IVar5 != 0) {
              IVar5 = objc_stub::myUserId(local_c0);
              IVar3 = objc_stub::isEqualToString_(IVar3);
              local_1cc = (uint)IVar3;
              (*(code *)PTR__objc_release_00124188)(IVar5);
            }
            if (((((local_1cc & 1) == 0) &&
                 (IVar3 = objc_stub::containsObject_(local_f8,local_108), (IVar3 & 1) == 0)) &&
                (IVar3 = objc_stub::containsObject_(_oceanQueue,local_108), (IVar3 & 1) == 0)) &&
               (IVar3 = objc_stub::isEqualToString_(_oceanCurrentUserId,local_108), (IVar3 & 1) == 0
               )) {
              objc_stub::addObject_(_oceanQueue,local_108);
              local_100 = local_100 + 1;
            }
            local_1b0 = local_1b0 + 1;
          } while (local_1b0 < local_1a8);
          local_1a8 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar2,auStack_148,auStack_a8,0x10);
          local_1b0 = 0;
        } while (local_1a8 != 0);
      }
      (*(code *)PTR__objc_release_00124188)(IVar2);
      if (((_oceanRunning & 1) == 0) &&
         (IVar3 = objc_stub::count(_oceanQueue), IVar2 = local_c0,
         puVar4 = PTR__OBJC_CLASS___NSString_001416d0, IVar3 != 0)) {
        if ((_oceanPlanLoggedThisRound & 1) == 0) {
          _oceanPlanLoggedThisRound = 1;
          objc_stub::count(local_f8);
          objc_stub::count(_oceanQueue);
          IVar3 = NSString::stringWithFormat_((ID)puVar4,&cf__yGYwmmNe___);
          objc_stub::recordStage_(IVar2);
          (*(code *)PTR__objc_release_00124188)(IVar3);
        }
        objc_stub::oceanSendNext(local_c0);
      }
      local_d4 = 0;
    }
    else {
      local_d4 = 1;
    }
    local_f8 = 0;
    local_f0 = 0;
    local_e8 = 0;
    local_e0 = 0;
  }
  local_d0 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

