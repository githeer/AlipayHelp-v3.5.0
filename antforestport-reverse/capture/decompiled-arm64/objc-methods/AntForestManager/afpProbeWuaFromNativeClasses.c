
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

ID AntForestManager::afpProbeWuaFromNativeClasses(ID param_1,SEL param_2)

{
  uint uVar1;
  ID self;
  ID IVar2;
  ID IVar3;
  undefined8 uVar4;
  SEL op;
  ID self_00;
  ID IVar5;
  long lVar6;
  long lVar7;
  long lVar8;
  ulong local_538;
  ulong local_530;
  ulong local_4d0;
  ulong local_4c8;
  ulong local_440;
  ulong local_438;
  ulong local_3f8;
  ulong local_3f0;
  undefined1 auStack_3b0 [8];
  long local_3a8;
  long *local_3a0;
  undefined8 local_370;
  ID local_368;
  SEL local_360;
  undefined1 auStack_358 [8];
  long local_350;
  long *local_348;
  undefined8 local_318;
  int local_308;
  ID local_2f8;
  SEL local_2f0;
  undefined1 auStack_2e8 [8];
  long local_2e0;
  long *local_2d8;
  undefined8 local_2a8;
  ID local_2a0;
  undefined1 auStack_298 [8];
  long local_290;
  long *local_288;
  undefined8 local_258;
  undefined8 local_250;
  undefined8 local_248;
  SEL local_240;
  ID local_238;
  ID local_230;
  undefined1 auStack_228 [128];
  undefined1 auStack_1a8 [128];
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_240 = param_2;
  local_238 = param_1;
  local_248 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001393d0);
  local_250 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001393e8);
  _memset(auStack_298,0,0x40);
  self = (*(code *)PTR__objc_retain_00124190)(local_248);
  local_3f0 = objc_stub::countByEnumeratingWithState_objects_count_
                        (self,auStack_298,auStack_a8,0x10);
  if (local_3f0 != 0) {
    lVar6 = *local_288;
    local_3f8 = 0;
    do {
      do {
        if (*local_288 - lVar6 != 0) {
          _objc_enumerationMutation(*local_288 - lVar6,self);
        }
        local_258 = *(undefined8 *)(local_290 + local_3f8 * 8);
        local_2a0 = _NSClassFromString(local_258);
        if (local_2a0 != 0) {
          _memset(auStack_2e8,0,0x40);
          IVar2 = (*(code *)PTR__objc_retain_00124190)(local_250);
          local_438 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar2,auStack_2e8,auStack_128,0x10);
          if (local_438 != 0) {
            lVar7 = *local_2d8;
            local_440 = 0;
            do {
              do {
                if (*local_2d8 - lVar7 != 0) {
                  _objc_enumerationMutation(*local_2d8 - lVar7,IVar2);
                }
                local_2a8 = *(undefined8 *)(local_2e0 + local_440 * 8);
                local_2f0 = (SEL)_NSSelectorFromString(local_2a8);
                uVar1 = _objc_opt_respondsToSelector(local_2a0,local_2f0);
                if ((uVar1 & 1) != 0) {
                  IVar3 = _objc_msgSend(local_2a0,local_2f0);
                  local_2f8 = IVar3;
                  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                  uVar1 = _objc_opt_isKindOfClass(IVar3,uVar4);
                  if (((uVar1 & 1) == 0) || (IVar3 = objc_stub::length(local_2f8), IVar3 < 0x10)) {
                    local_308 = 0;
                  }
                  else {
                    local_230 = (*(code *)PTR__objc_retain_00124190)(local_2f8);
                    local_308 = 1;
                  }
                  local_2f8 = 0;
                  if (local_308 != 0) goto LAB_0006533c;
                }
                local_440 = local_440 + 1;
              } while (local_440 < local_438);
              local_438 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar2,auStack_2e8,auStack_128,0x10);
              local_440 = 0;
            } while (local_438 != 0);
          }
          local_308 = 0;
LAB_0006533c:
          (*(code *)PTR__objc_release_00124188)(IVar2);
          if (local_308 != 0) goto LAB_0006584c;
          _memset(auStack_358,0,0x40);
          IVar2 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139400);
          local_4c8 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                (IVar2,auStack_358,auStack_1a8,0x10);
          if (local_4c8 != 0) {
            lVar7 = *local_348;
            local_4d0 = 0;
            do {
              do {
                if (*local_348 - lVar7 != 0) {
                  _objc_enumerationMutation(*local_348 - lVar7,IVar2);
                }
                local_318 = *(undefined8 *)(local_350 + local_4d0 * 8);
                local_360 = (SEL)_NSSelectorFromString(local_318);
                uVar1 = _objc_opt_respondsToSelector(local_2a0,local_360);
                if ((uVar1 & 1) != 0) {
                  local_368 = _objc_msgSend(local_2a0,local_360);
                  if (local_368 == 0) {
                    local_308 = 8;
                  }
                  else {
                    _memset(auStack_3b0,0,0x40);
                    IVar3 = (*(code *)PTR__objc_retain_00124190)(local_250);
                    local_530 = objc_stub::countByEnumeratingWithState_objects_count_
                                          (IVar3,auStack_3b0,auStack_228,0x10);
                    if (local_530 != 0) {
                      lVar8 = *local_3a0;
                      local_538 = 0;
                      do {
                        do {
                          if (*local_3a0 - lVar8 != 0) {
                            _objc_enumerationMutation(*local_3a0 - lVar8,IVar3);
                          }
                          local_370 = *(undefined8 *)(local_3a8 + local_538 * 8);
                          op = (SEL)_NSSelectorFromString(local_370);
                          uVar1 = _objc_opt_respondsToSelector(local_368,op);
                          if ((uVar1 & 1) != 0) {
                            self_00 = _objc_msgSend(local_368,op);
                            uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                            uVar1 = _objc_opt_isKindOfClass(self_00,uVar4);
                            if (((uVar1 & 1) == 0) ||
                               (IVar5 = objc_stub::length(self_00), IVar5 < 0x10)) {
                              local_308 = 0;
                            }
                            else {
                              local_230 = (*(code *)PTR__objc_retain_00124190)(self_00);
                              local_308 = 1;
                            }
                            if (local_308 != 0) goto LAB_000656f8;
                          }
                          local_538 = local_538 + 1;
                        } while (local_538 < local_530);
                        local_530 = objc_stub::countByEnumeratingWithState_objects_count_
                                              (IVar3,auStack_3b0,auStack_228,0x10);
                        local_538 = 0;
                      } while (local_530 != 0);
                    }
                    local_308 = 0;
LAB_000656f8:
                    (*(code *)PTR__objc_release_00124188)(IVar3);
                    if (local_308 == 0) {
                      local_308 = 0;
                    }
                  }
                  local_368 = 0;
                  if ((local_308 != 0) && (local_308 != 8)) goto LAB_000657c0;
                }
                local_4d0 = local_4d0 + 1;
              } while (local_4d0 < local_4c8);
              local_4c8 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                    (IVar2,auStack_358,auStack_1a8,0x10);
              local_4d0 = 0;
            } while (local_4c8 != 0);
          }
          local_308 = 0;
LAB_000657c0:
          (*(code *)PTR__objc_release_00124188)(IVar2);
          if (local_308 != 0) goto LAB_0006584c;
        }
        local_3f8 = local_3f8 + 1;
      } while (local_3f8 < local_3f0);
      local_3f0 = objc_stub::countByEnumeratingWithState_objects_count_
                            (self,auStack_298,auStack_a8,0x10);
      local_3f8 = 0;
    } while (local_3f0 != 0);
  }
  local_308 = 0;
LAB_0006584c:
  (*(code *)PTR__objc_release_00124188)(self);
  if (local_308 == 0) {
    local_230 = 0;
    local_308 = 1;
  }
  local_250 = 0;
  local_248 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_230;
}

