
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestExtModules::runAllRegisteredModules(ID param_1,SEL param_2)

{
  ID IVar1;
  ID IVar2;
  long lVar3;
  ulong local_138;
  ulong local_130;
  undefined1 auStack_108 [8];
  long local_100;
  long *local_f8;
  undefined8 local_c8;
  long local_c0;
  SEL local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c0 = 0;
  local_b8 = param_2;
  local_b0 = param_1;
  _memset(auStack_108,0,0x40);
  IVar1 = _AFXExtOrder();
  local_130 = objc_stub::countByEnumeratingWithState_objects_count_
                        (IVar1,auStack_108,auStack_a8,0x10);
  if (local_130 != 0) {
    lVar3 = *local_f8;
    local_138 = 0;
    do {
      do {
        if (*local_f8 - lVar3 != 0) {
          _objc_enumerationMutation(*local_f8 - lVar3,IVar1);
        }
        local_c8 = *(undefined8 *)(local_100 + local_138 * 8);
        IVar2 = objc_stub::hasBridgeForModule_(local_b0,local_c8);
        if ((IVar2 & 1) != 0) {
          objc_stub::runModule_(local_b0,local_c8);
          local_c0 = local_c0 + 1;
        }
        local_138 = local_138 + 1;
      } while (local_138 < local_130);
      local_130 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar1,auStack_108,auStack_a8,0x10);
      local_138 = 0;
    } while (local_130 != 0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_ibU_);
  AntForestManager::recordStage_(IVar1,IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

