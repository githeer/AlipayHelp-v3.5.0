
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestExtModules::moduleIdForURL_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  ID IVar2;
  cfstringStruct *pcVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  long lVar7;
  long lVar8;
  ulong local_280;
  ulong local_278;
  ulong local_238;
  ulong local_230;
  cfstringStruct *local_210;
  undefined1 auStack_1f0 [8];
  long local_1e8;
  long *local_1e0;
  ID local_1b0;
  ID local_1a8;
  undefined1 auStack_1a0 [8];
  long local_198;
  long *local_190;
  undefined8 local_160;
  ID local_158;
  int local_14c;
  ID local_148;
  SEL local_140;
  ID local_138;
  ID local_130;
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_140 = param_2;
  local_138 = param_1;
  if (param_3 == 0) {
    local_130 = 0;
    local_14c = 1;
  }
  else {
    local_148 = param_3;
    IVar2 = objc_stub::absoluteString(param_3);
    pcVar3 = (cfstringStruct *)objc_stub::lowercaseString(IVar2);
    if (pcVar3 == (cfstringStruct *)0x0) {
      local_210 = &cf___;
    }
    else {
      local_210 = pcVar3;
    }
    local_158 = (*(code *)PTR__objc_retain_00124190)(local_210);
    (*(code *)PTR__objc_release_00124188)(pcVar3);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar2 = objc_stub::length(local_158);
    if (IVar2 == 0) {
      local_130 = 0;
      local_14c = 1;
    }
    else {
      IVar2 = objc_stub::containsString_(local_158,&cf_180020010001247580);
      if (((IVar2 & 1) == 0) &&
         (IVar2 = objc_stub::containsString_(local_158,&cf_60000002), (IVar2 & 1) == 0)) {
        IVar2 = objc_stub::containsString_(local_158,&cf_antocean);
        if (((IVar2 & 1) == 0) &&
           (IVar2 = objc_stub::containsString_(local_158,&cf_2021003115672468), (IVar2 & 1) == 0)) {
          bVar1 = AntForestManager::isManorURL_((ID)PTR_AntForestManager_001416e8,local_148);
          if ((bVar1 & 1) == 0) {
            IVar2 = objc_stub::containsString_(local_158,&cf_antforest);
            if (((IVar2 & 1) == 0) &&
               (IVar2 = objc_stub::containsString_(local_158,&cf_antmember_forest), (IVar2 & 1) == 0
               )) {
              _memset(auStack_1a0,0,0x40);
              IVar2 = _AFXExtOrder();
              local_230 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar2,auStack_1a0,auStack_a8,0x10);
              if (local_230 != 0) {
                lVar7 = *local_190;
                local_238 = 0;
                do {
                  do {
                    if (*local_190 - lVar7 != 0) {
                      _objc_enumerationMutation(*local_190 - lVar7,IVar2);
                    }
                    local_160 = *(undefined8 *)(local_198 + local_238 * 8);
                    IVar4 = _AFXExtMeta();
                    local_1a8 = objc_stub::objectForKeyedSubscript_(IVar4,local_160);
                    (*(code *)PTR__objc_release_00124188)(IVar4);
                    _memset(auStack_1f0,0,0x40);
                    IVar4 = objc_stub::objectForKeyedSubscript_(local_1a8,&cf_urlKeys);
                    local_278 = objc_stub::countByEnumeratingWithState_objects_count_
                                          (IVar4,auStack_1f0,auStack_128,0x10);
                    if (local_278 != 0) {
                      lVar8 = *local_1e0;
                      local_280 = 0;
                      do {
                        do {
                          if (*local_1e0 - lVar8 != 0) {
                            _objc_enumerationMutation(*local_1e0 - lVar8,IVar4);
                          }
                          IVar6 = local_158;
                          local_1b0 = *(ID *)(local_1e8 + local_280 * 8);
                          IVar5 = objc_stub::lowercaseString(local_1b0);
                          IVar6 = objc_stub::containsString_(IVar6);
                          (*(code *)PTR__objc_release_00124188)(IVar5);
                          if ((IVar6 & 1) != 0) {
                            local_130 = (*(code *)PTR__objc_retain_00124190)(local_160);
                            local_14c = 1;
                            goto LAB_000d7c8c;
                          }
                          local_280 = local_280 + 1;
                        } while (local_280 < local_278);
                        local_278 = objc_stub::countByEnumeratingWithState_objects_count_
                                              (IVar4,auStack_1f0,auStack_128,0x10);
                        local_280 = 0;
                      } while (local_278 != 0);
                    }
                    local_14c = 0;
LAB_000d7c8c:
                    (*(code *)PTR__objc_release_00124188)(IVar4);
                    if (local_14c == 0) {
                      local_14c = 0;
                    }
                    local_1a8 = 0;
                    if (local_14c != 0) goto LAB_000d7d28;
                    local_238 = local_238 + 1;
                  } while (local_238 < local_230);
                  local_230 = objc_stub::countByEnumeratingWithState_objects_count_
                                        (IVar2,auStack_1a0,auStack_a8,0x10);
                  local_238 = 0;
                } while (local_230 != 0);
              }
              local_14c = 0;
LAB_000d7d28:
              (*(code *)PTR__objc_release_00124188)(IVar2);
              if (local_14c == 0) {
                local_130 = 0;
                local_14c = 1;
              }
            }
            else {
              local_130 = 0;
              local_14c = 1;
            }
          }
          else {
            local_130 = 0;
            local_14c = 1;
          }
        }
        else {
          local_130 = 0;
          local_14c = 1;
        }
      }
      else {
        local_130 = 0;
        local_14c = 1;
      }
    }
    local_158 = 0;
  }
  local_148 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_130;
}

