
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x18 bytes */

long_long AntForestGoddessPanel::classifyLog_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  long lVar3;
  ulong local_480;
  ulong local_478;
  ulong local_440;
  ulong local_438;
  ulong local_400;
  ulong local_3f8;
  ulong local_3c0;
  ulong local_3b8;
  undefined1 auStack_390 [8];
  long local_388;
  long *local_380;
  undefined8 local_350;
  undefined8 local_348;
  undefined1 auStack_340 [8];
  long local_338;
  long *local_330;
  undefined8 local_300;
  undefined8 local_2f8;
  undefined1 auStack_2f0 [8];
  long local_2e8;
  long *local_2e0;
  undefined8 local_2b0;
  undefined8 local_2a8;
  undefined1 auStack_2a0 [8];
  long local_298;
  long *local_290;
  undefined8 local_260;
  undefined8 local_258;
  int local_24c;
  ID local_248;
  SEL local_240;
  ID local_238;
  long_long local_230;
  undefined1 auStack_228 [128];
  undefined1 auStack_1a8 [128];
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_248 = param_3;
  local_240 = param_2;
  local_238 = param_1;
  IVar1 = objc_stub::length(param_3);
  if (IVar1 == 0) {
    local_230 = 3;
    local_24c = 1;
  }
  else {
    local_258 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138e30);
    _memset(auStack_2a0,0,0x40);
    IVar1 = (*(code *)PTR__objc_retain_00124190)(local_258);
    local_3b8 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar1,auStack_2a0,auStack_a8,0x10);
    if (local_3b8 != 0) {
      lVar3 = *local_290;
      local_3c0 = 0;
      do {
        do {
          if (*local_290 - lVar3 != 0) {
            _objc_enumerationMutation(*local_290 - lVar3,IVar1);
          }
          local_260 = *(undefined8 *)(local_298 + local_3c0 * 8);
          IVar2 = objc_stub::containsString_(local_248,local_260);
          if ((IVar2 & 1) != 0) {
            local_230 = 3;
            local_24c = 1;
            goto LAB_0002c7ec;
          }
          local_3c0 = local_3c0 + 1;
        } while (local_3c0 < local_3b8);
        local_3b8 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar1,auStack_2a0,auStack_a8,0x10);
        local_3c0 = 0;
      } while (local_3b8 != 0);
    }
    local_24c = 0;
LAB_0002c7ec:
    (*(code *)PTR__objc_release_00124188)(IVar1);
    if (local_24c == 0) {
      local_2a8 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138e48);
      _memset(auStack_2f0,0,0x40);
      IVar1 = (*(code *)PTR__objc_retain_00124190)(local_2a8);
      local_3f8 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar1,auStack_2f0,auStack_128,0x10);
      if (local_3f8 != 0) {
        lVar3 = *local_2e0;
        local_400 = 0;
        do {
          do {
            if (*local_2e0 - lVar3 != 0) {
              _objc_enumerationMutation(*local_2e0 - lVar3,IVar1);
            }
            local_2b0 = *(undefined8 *)(local_2e8 + local_400 * 8);
            IVar2 = objc_stub::containsString_(local_248,local_2b0);
            if ((IVar2 & 1) != 0) {
              local_230 = 2;
              local_24c = 1;
              goto LAB_0002c958;
            }
            local_400 = local_400 + 1;
          } while (local_400 < local_3f8);
          local_3f8 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar1,auStack_2f0,auStack_128,0x10);
          local_400 = 0;
        } while (local_3f8 != 0);
      }
      local_24c = 0;
LAB_0002c958:
      (*(code *)PTR__objc_release_00124188)(IVar1);
      if (local_24c == 0) {
        local_2f8 = (*(code *)PTR__objc_retain_00124190)
                              (&PTR__OBJC_CLASS___NSConstantArray_00138e60);
        _memset(auStack_340,0,0x40);
        IVar1 = (*(code *)PTR__objc_retain_00124190)(local_2f8);
        local_438 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar1,auStack_340,auStack_1a8,0x10);
        if (local_438 != 0) {
          lVar3 = *local_330;
          local_440 = 0;
          do {
            do {
              if (*local_330 - lVar3 != 0) {
                _objc_enumerationMutation(*local_330 - lVar3,IVar1);
              }
              local_300 = *(undefined8 *)(local_338 + local_440 * 8);
              IVar2 = objc_stub::containsString_(local_248,local_300);
              if ((IVar2 & 1) != 0) {
                local_230 = 1;
                local_24c = 1;
                goto LAB_0002cac4;
              }
              local_440 = local_440 + 1;
            } while (local_440 < local_438);
            local_438 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar1,auStack_340,auStack_1a8,0x10);
            local_440 = 0;
          } while (local_438 != 0);
        }
        local_24c = 0;
LAB_0002cac4:
        (*(code *)PTR__objc_release_00124188)(IVar1);
        if (local_24c == 0) {
          local_348 = (*(code *)PTR__objc_retain_00124190)
                                (&PTR__OBJC_CLASS___NSConstantArray_00138e78);
          _memset(auStack_390,0,0x40);
          IVar1 = (*(code *)PTR__objc_retain_00124190)(local_348);
          local_478 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar1,auStack_390,auStack_228,0x10);
          if (local_478 != 0) {
            lVar3 = *local_380;
            local_480 = 0;
            do {
              do {
                if (*local_380 - lVar3 != 0) {
                  _objc_enumerationMutation(*local_380 - lVar3,IVar1);
                }
                local_350 = *(undefined8 *)(local_388 + local_480 * 8);
                IVar2 = objc_stub::containsString_(local_248,local_350);
                if ((IVar2 & 1) != 0) {
                  local_230 = 0;
                  local_24c = 1;
                  goto LAB_0002cc2c;
                }
                local_480 = local_480 + 1;
              } while (local_480 < local_478);
              local_478 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar1,auStack_390,auStack_228,0x10);
              local_480 = 0;
            } while (local_478 != 0);
          }
          local_24c = 0;
LAB_0002cc2c:
          (*(code *)PTR__objc_release_00124188)(IVar1);
          if (local_24c == 0) {
            local_230 = 3;
            local_24c = 1;
          }
          local_348 = 0;
        }
        local_2f8 = 0;
      }
      local_2a8 = 0;
    }
    local_258 = 0;
  }
  local_248 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_230;
}

