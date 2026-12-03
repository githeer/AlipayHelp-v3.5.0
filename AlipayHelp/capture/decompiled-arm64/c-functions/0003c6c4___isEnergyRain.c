
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _isEnergyRain(ID param_1,ID param_2)

{
  bool bVar1;
  bool bVar2;
  ID IVar3;
  SEL op;
  ulong uVar4;
  undefined8 uVar5;
  ID IVar6;
  ID IVar7;
  long lVar8;
  ID local_1a0;
  ulong local_178;
  ulong local_170;
  ID local_128;
  undefined1 auStack_108 [8];
  long local_100;
  long *local_f8;
  undefined8 local_c8;
  ID local_c0;
  ID local_b8;
  byte local_a9;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c0 = param_2;
  local_b8 = param_1;
  if (param_2 != 0) {
    _memset(auStack_108,0,0x40);
    IVar3 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139160);
    local_170 = NSConstantArray::countByEnumeratingWithState_objects_count_
                          (IVar3,auStack_108,auStack_a8,0x10);
    if (local_170 != 0) {
      lVar8 = *local_f8;
      local_178 = 0;
      do {
        do {
          if (*local_f8 - lVar8 != 0) {
            _objc_enumerationMutation(*local_f8 - lVar8,IVar3);
          }
          local_c8 = *(undefined8 *)(local_100 + local_178 * 8);
          op = (SEL)_NSSelectorFromString(local_c8);
          uVar4 = _objc_opt_respondsToSelector(local_c0,op);
          if ((uVar4 & 1) != 0) {
            local_1a0 = _objc_msgSend(local_c0,op);
            uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
            uVar4 = _objc_opt_isKindOfClass(local_1a0,uVar5);
            bVar1 = (uVar4 & 1) == 0;
            if (bVar1) {
              local_1a0 = objc_stub::description(local_1a0);
              local_128 = local_1a0;
            }
            IVar6 = (*(code *)PTR__objc_retain_00124190)(local_1a0);
            if (bVar1) {
              (*(code *)PTR__objc_release_00124188)(local_128);
            }
            IVar7 = objc_stub::containsString_(IVar6,&cf_68687791);
            if ((((IVar7 & 1) == 0) &&
                (IVar7 = objc_stub::containsString_(IVar6,&cf_68687130), (IVar7 & 1) == 0)) &&
               (IVar6 = objc_stub::containsString_(IVar6,&cf__), (IVar6 & 1) == 0)) {
              bVar1 = false;
            }
            else {
              local_a9 = 1;
              bVar1 = true;
            }
            bVar2 = true;
            if (bVar1) goto LAB_0003c9ac;
          }
          local_178 = local_178 + 1;
        } while (local_178 < local_170);
        local_170 = NSConstantArray::countByEnumeratingWithState_objects_count_
                              (IVar3,auStack_108,auStack_a8,0x10);
        local_178 = 0;
      } while (local_170 != 0);
    }
    bVar2 = false;
LAB_0003c9ac:
    (*(code *)PTR__objc_release_00124188)(IVar3);
    if (bVar2) goto LAB_0003cb54;
  }
  if (local_b8 != 0) {
    IVar3 = objc_stub::absoluteString(local_b8);
    IVar6 = objc_stub::lowercaseString(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = objc_stub::containsString_(IVar6,&cf_energyrain);
    if ((((((IVar3 & 1) == 0) &&
          (IVar3 = objc_stub::containsString_(IVar6,&cf_energy_rain), (IVar3 & 1) == 0)) &&
         ((IVar3 = objc_stub::containsString_(IVar6,&cf_energy_rain), (IVar3 & 1) == 0 &&
          ((IVar3 = objc_stub::containsString_(IVar6,&cf_68687791), (IVar3 & 1) == 0 &&
           (IVar3 = objc_stub::containsString_(IVar6,&cf_68687130), (IVar3 & 1) == 0)))))) &&
        (IVar3 = objc_stub::containsString_(IVar6,&cf__p_c_18031y38qhq8), (IVar3 & 1) == 0)) &&
       ((IVar3 = objc_stub::containsString_(IVar6,&cf_rain_html), (IVar3 & 1) == 0 &&
        (IVar3 = objc_stub::containsString_(IVar6,&cf_energyrainhome), (IVar3 & 1) == 0)))) {
      bVar1 = false;
    }
    else {
      local_a9 = 1;
      bVar1 = true;
    }
    if (bVar1) goto LAB_0003cb54;
  }
  local_a9 = 0;
LAB_0003cb54:
  local_c0 = 0;
  local_b8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_a9 & 1;
}

