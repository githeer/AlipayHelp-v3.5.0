
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x20 bytes */

void AntForestManager::releaseSelfPriorityForCycle_reason_
               (ID param_1,SEL param_2,unsigned_long_long param_3,ID param_4)

{
  undefined *puVar1;
  undefined8 uVar2;
  ID IVar3;
  ID IVar4;
  dispatch_time_t dVar5;
  long lVar6;
  ulong local_1c8;
  ulong local_1c0;
  undefined *local_180;
  undefined4 local_178;
  undefined4 local_174;
  code *local_170;
  undefined *local_168;
  undefined8 local_160;
  unsigned_long_long local_158;
  undefined *local_150;
  undefined4 local_148;
  undefined4 local_144;
  code *local_140;
  undefined *local_138;
  undefined8 local_130;
  undefined8 local_128;
  undefined1 auStack_120 [8];
  long local_118;
  long *local_110;
  undefined8 local_e0;
  ID local_d8;
  undefined4 local_cc;
  ID local_c8;
  unsigned_long_long local_c0;
  SEL local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c0 = param_3;
  local_b8 = param_2;
  local_b0 = param_1;
  if (((_selfPriorityPending & 1) == 0) || (_selfPriorityCycle != param_3)) {
    local_cc = 1;
  }
  else {
    _selfPriorityPending = 0;
    local_c8 = param_4;
    local_d8 = objc_stub::copy(_deferredFriendRankIds);
    objc_stub::removeAllObjects(_deferredFriendRankIds);
    IVar4 = local_b0;
    _deferredRankedFriendIds = 0;
    IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__gNOHQ_b);
    objc_stub::recordStage_(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    _memset(auStack_120,0,0x40);
    IVar4 = (*(code *)PTR__objc_retain_00124190)(local_d8);
    local_1c0 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar4,auStack_120,auStack_a8,0x10);
    if (local_1c0 != 0) {
      lVar6 = *local_110;
      local_1c8 = 0;
      do {
        do {
          if (*local_110 - lVar6 != 0) {
            _objc_enumerationMutation(*local_110 - lVar6,IVar4);
          }
          uVar2 = _globalSerialQueueQuery;
          local_e0 = *(undefined8 *)(local_118 + local_1c8 * 8);
          local_150 = PTR___NSConcreteStackBlock_00124210;
          local_148 = 0xc2000000;
          local_144 = 0;
          local_140 = ___55__AntForestManager_releaseSelfPriorityForCycle_reason___block_invoke;
          local_138 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
          local_130 = (*(code *)PTR__objc_retain_00124190)(local_b0);
          local_128 = (*(code *)PTR__objc_retain_00124190)(local_e0);
          _dispatch_async(uVar2,&local_150);
          local_128 = 0;
          local_130 = 0;
          local_1c8 = local_1c8 + 1;
        } while (local_1c8 < local_1c0);
        local_1c0 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar4,auStack_120,auStack_a8,0x10);
        local_1c8 = 0;
      } while (local_1c0 != 0);
    }
    (*(code *)PTR__objc_release_00124188)(IVar4);
    dVar5 = _dispatch_time(0,600000000);
    puVar1 = PTR___dispatch_main_q_00124240;
    local_180 = PTR___NSConcreteStackBlock_00124210;
    local_178 = 0xc2000000;
    local_174 = 0;
    local_170 = ___55__AntForestManager_releaseSelfPriorityForCycle_reason___block_invoke_353;
    local_168 = &___block_descriptor_48_e8_32s_e5_v8__0l;
    local_160 = (*(code *)PTR__objc_retain_00124190)(local_b0);
    local_158 = local_c0;
    _dispatch_after(dVar5,puVar1,&local_180);
    (*(code *)PTR__objc_release_00124188)(puVar1);
    local_160 = 0;
    local_d8 = 0;
    local_cc = 0;
  }
  local_c8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

