
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestManager::afpPickWuaFromProbe_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  long lVar7;
  ID local_1d0;
  ulong local_180;
  ulong local_178;
  undefined1 auStack_130 [8];
  long local_128;
  long *local_120;
  ID local_f0;
  ID local_e8;
  ID local_e0;
  ID local_d8;
  undefined4 local_cc;
  ID local_c8;
  SEL local_c0;
  ID local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c8 = param_3;
  local_c0 = param_2;
  local_b8 = param_1;
  IVar2 = objc_stub::length(param_3);
  if (IVar2 == 0) {
    local_b0 = 0;
  }
  else {
    local_d8 = objc_stub::componentsSeparatedByString_(local_c8,&cf_newline_s_);
    local_e0 = 0;
    local_e8 = 0;
    _memset(auStack_130,0,0x40);
    IVar2 = (*(code *)PTR__objc_retain_00124190)(local_d8);
    local_178 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar2,auStack_130,auStack_a8,0x10);
    if (local_178 != 0) {
      lVar7 = *local_120;
      local_180 = 0;
      do {
        do {
          if (*local_120 - lVar7 != 0) {
            _objc_enumerationMutation(*local_120 - lVar7,IVar2);
          }
          local_f0 = *(ID *)(local_128 + local_180 * 8);
          IVar3 = objc_stub::rangeOfString_(local_f0,&cf__);
          if (IVar3 + 0x8000000000000001 != 0) {
            IVar4 = objc_stub::substringToIndex_(local_f0,IVar3 + 0x8000000000000001,IVar3);
            IVar3 = objc_stub::substringFromIndex_(local_f0,IVar3 + 1);
            IVar5 = objc_stub::length(IVar3);
            if (IVar5 < 0x10) {
              local_cc = 3;
            }
            else {
              IVar4 = objc_stub::lowercaseString(IVar4,IVar5 - 0x10);
              IVar5 = objc_stub::containsString_(IVar4,&cf_wua);
              bVar1 = false;
              if ((IVar5 & 1) != 0) {
                IVar5 = objc_stub::length(IVar3);
                IVar6 = objc_stub::length(local_e0);
                bVar1 = IVar6 < IVar5;
              }
              (*(code *)PTR__objc_release_00124188)(IVar4);
              if (bVar1) {
                local_e0 = IVar3;
              }
              IVar4 = objc_stub::length(IVar3);
              IVar5 = objc_stub::length(local_e8);
              if (IVar5 < IVar4) {
                local_e8 = IVar3;
              }
              local_cc = 0;
            }
          }
          local_180 = local_180 + 1;
        } while (local_180 < local_178);
        local_178 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar2,auStack_130,auStack_a8,0x10);
        local_180 = 0;
      } while (local_178 != 0);
    }
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar2 = objc_stub::length(local_e0);
    if (IVar2 == 0) {
      local_1d0 = local_e8;
    }
    else {
      local_1d0 = local_e0;
    }
    local_b0 = (*(code *)PTR__objc_retain_00124190)(local_1d0);
    local_e8 = 0;
    local_e0 = 0;
    local_d8 = 0;
  }
  local_cc = 1;
  local_c8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_b0;
}

