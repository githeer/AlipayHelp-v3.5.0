
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _isNewPatrolURL(ID param_1,ID param_2)

{
  bool bVar1;
  ID IVar2;
  SEL op;
  ulong uVar3;
  undefined8 uVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  long lVar8;
  ID local_1d8;
  ulong local_1b0;
  ulong local_1a8;
  cfstringStruct *local_188;
  ID local_150;
  undefined1 auStack_130 [8];
  long local_128;
  long *local_120;
  undefined8 local_f0;
  int local_e4;
  ID local_e0;
  bool local_d1;
  cfstringStruct *local_d0;
  ID local_c8;
  ID local_c0;
  ID local_b8;
  byte local_a9;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c0 = param_2;
  local_b8 = param_1;
  IVar2 = objc_stub::absoluteString(param_1);
  local_d1 = false;
  if (IVar2 == 0) {
    local_188 = &cf___;
  }
  else {
    local_188 = (cfstringStruct *)objc_stub::absoluteString(local_b8);
    local_d0 = local_188;
  }
  local_d1 = IVar2 != 0;
  local_c8 = (*(code *)PTR__objc_retain_00124190)(local_188);
  if ((local_d1 & 1U) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_d0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar2);
  local_e0 = objc_stub::lowercaseString(local_c8);
  IVar2 = objc_stub::containsString_(local_c8,&cf_180020010001293606);
  if ((((((IVar2 & 1) == 0) &&
        (IVar2 = objc_stub::containsString_(local_c8,&cf_2060090000398301), (IVar2 & 1) == 0)) &&
       (IVar2 = objc_stub::containsString_(local_e0,&cf_forest_guardian), (IVar2 & 1) == 0)) &&
      ((IVar2 = objc_stub::containsString_(local_e0,&cf_guardian), (IVar2 & 1) == 0 &&
       (IVar2 = objc_stub::containsString_(local_e0,&cf_monopoly), (IVar2 & 1) == 0)))) &&
     ((IVar2 = objc_stub::containsString_(local_e0,&cf_patrol), (IVar2 & 1) == 0 &&
      ((IVar2 = objc_stub::containsString_(local_e0,&cf_antisle), (IVar2 & 1) == 0 &&
       (IVar2 = objc_stub::containsString_(local_e0,&cf_hsdwy), (IVar2 & 1) == 0)))))) {
    _memset(auStack_130,0,0x40);
    IVar2 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139268);
    local_1a8 = NSConstantArray::countByEnumeratingWithState_objects_count_
                          (IVar2,auStack_130,auStack_a8,0x10);
    if (local_1a8 != 0) {
      lVar8 = *local_120;
      local_1b0 = 0;
      do {
        do {
          if (*local_120 - lVar8 != 0) {
            _objc_enumerationMutation(*local_120 - lVar8,IVar2);
          }
          local_f0 = *(undefined8 *)(local_128 + local_1b0 * 8);
          op = (SEL)_NSSelectorFromString(local_f0);
          uVar3 = _objc_opt_respondsToSelector(local_c0,op);
          if ((uVar3 & 1) != 0) {
            local_1d8 = _objc_msgSend(local_c0,op);
            uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
            uVar3 = _objc_opt_isKindOfClass(local_1d8,uVar4);
            bVar1 = (uVar3 & 1) == 0;
            if (bVar1) {
              local_1d8 = objc_stub::description(local_1d8);
              local_150 = local_1d8;
            }
            IVar5 = (*(code *)PTR__objc_retain_00124190)(local_1d8);
            if (bVar1) {
              (*(code *)PTR__objc_release_00124188)(local_150);
            }
            IVar6 = objc_stub::lowercaseString(IVar5);
            IVar7 = objc_stub::containsString_(IVar5,&cf_180020010001293606);
            if (((((((IVar7 & 1) == 0) &&
                   (IVar7 = objc_stub::containsString_(IVar5,&cf_2060090000398301), (IVar7 & 1) == 0
                   )) && (IVar7 = objc_stub::containsString_(IVar6,&cf_monopoly), (IVar7 & 1) == 0))
                 && (((IVar7 = objc_stub::containsString_(IVar6,&cf_patrol), (IVar7 & 1) == 0 &&
                      (IVar7 = objc_stub::containsString_(IVar6,&cf_antisle), (IVar7 & 1) == 0)) &&
                     ((IVar6 = objc_stub::containsString_(IVar6,&cf_hsdwy), (IVar6 & 1) == 0 &&
                      ((IVar6 = objc_stub::containsString_(IVar5,&cf_Ob0W), (IVar6 & 1) == 0 &&
                       (IVar6 = objc_stub::containsString_(IVar5,&cf__b), (IVar6 & 1) == 0))))))))
                && (IVar6 = objc_stub::containsString_(IVar5,&cfstringStruct_001298d8),
                   (IVar6 & 1) == 0)) &&
               ((IVar6 = objc_stub::containsString_(IVar5,&cf_WSN_q_), (IVar6 & 1) == 0 &&
                (IVar5 = objc_stub::containsString_(IVar5,&cf__q_RirV), (IVar5 & 1) == 0)))) {
              local_e4 = 0;
            }
            else {
              local_a9 = 1;
              local_e4 = 1;
            }
            if (local_e4 != 0) goto LAB_000427c0;
          }
          local_1b0 = local_1b0 + 1;
        } while (local_1b0 < local_1a8);
        local_1a8 = NSConstantArray::countByEnumeratingWithState_objects_count_
                              (IVar2,auStack_130,auStack_a8,0x10);
        local_1b0 = 0;
      } while (local_1a8 != 0);
    }
    local_e4 = 0;
LAB_000427c0:
    (*(code *)PTR__objc_release_00124188)(IVar2);
    if (local_e4 == 0) {
      local_a9 = 0;
      local_e4 = 1;
    }
  }
  else {
    local_a9 = 1;
    local_e4 = 1;
  }
  local_e0 = 0;
  local_c8 = 0;
  local_c0 = 0;
  local_b8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_a9 & 1;
}

