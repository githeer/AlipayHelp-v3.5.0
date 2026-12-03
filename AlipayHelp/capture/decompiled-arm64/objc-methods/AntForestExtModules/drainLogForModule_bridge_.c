
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

void AntForestExtModules::drainLogForModule_bridge_(ID param_1,SEL param_2,ID param_3,ID param_4)

{
  ID self;
  SEL op;
  uint uVar1;
  ID IVar2;
  undefined8 uVar3;
  long lVar4;
  ulong local_188;
  ulong local_180;
  undefined1 auStack_128 [8];
  long local_120;
  long *local_118;
  ID local_e8;
  SEL local_e0;
  undefined4 local_d4;
  ID local_d0;
  ID local_c8;
  ID local_c0;
  SEL local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c8 = param_4;
  local_c0 = param_3;
  local_b8 = param_2;
  local_b0 = param_1;
  local_d0 = _AFXExtTargetsFromBridge(param_4);
  IVar2 = objc_stub::count(local_d0);
  if (IVar2 == 0) {
    local_d4 = 1;
  }
  else {
    local_e0 = PTR_s_evaluateJavaScript_completionHan_00141670;
    _memset(auStack_128,0,0x40);
    IVar2 = (*(code *)PTR__objc_retain_00124190)(local_d0);
    local_180 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar2,auStack_128,auStack_a8,0x10);
    if (local_180 != 0) {
      lVar4 = *local_118;
      local_188 = 0;
      do {
        do {
          if (*local_118 - lVar4 != 0) {
            _objc_enumerationMutation(*local_118 - lVar4,IVar2);
          }
          local_e8 = *(ID *)(local_120 + local_188 * 8);
          uVar1 = _objc_opt_respondsToSelector(local_e8,local_e0);
          op = local_e0;
          self = local_e8;
          if ((uVar1 & 1) != 0) {
            uVar3 = _AFXExtDrainJS();
            _objc_msgSend(self,op,uVar3,&___block_literal_global_70);
            (*(code *)PTR__objc_release_00124188)(uVar3);
          }
          local_188 = local_188 + 1;
        } while (local_188 < local_180);
        local_180 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar2,auStack_128,auStack_a8,0x10);
        local_188 = 0;
      } while (local_180 != 0);
    }
    (*(code *)PTR__objc_release_00124188)(IVar2);
    local_d4 = 0;
  }
  local_d0 = 0;
  local_c8 = 0;
  local_c0 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

