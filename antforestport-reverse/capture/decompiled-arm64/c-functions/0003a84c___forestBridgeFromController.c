
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8 _forestBridgeFromController(ID param_1)

{
  ID IVar1;
  ulong uVar2;
  ID self;
  SEL op;
  ID IVar3;
  undefined8 uVar4;
  long lVar5;
  long lVar6;
  ulong local_370;
  ulong local_368;
  ulong local_330;
  ulong local_328;
  ulong local_2f0;
  ulong local_2e8;
  undefined1 auStack_2b0 [8];
  long local_2a8;
  long *local_2a0;
  undefined8 local_270;
  undefined1 auStack_268 [8];
  long local_260;
  long *local_258;
  ID local_228;
  ID local_220;
  SEL local_218;
  undefined1 auStack_210 [8];
  long local_208;
  long *local_200;
  undefined8 local_1d0;
  ID local_1c8;
  int local_1bc;
  ID local_1b8;
  undefined8 local_1b0;
  undefined1 auStack_1a8 [128];
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  if (param_1 == 0) {
    local_1b0 = 0;
    local_1bc = 1;
  }
  else {
    local_1b8 = param_1;
    local_1c8 = NSMutableArray::arrayWithObject_
                          ((ID)PTR__OBJC_CLASS___NSMutableArray_00141730,param_1);
    _memset(auStack_210,0,0x40);
    IVar1 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139190);
    local_2e8 = NSConstantArray::countByEnumeratingWithState_objects_count_
                          (IVar1,auStack_210,auStack_a8,0x10);
    if (local_2e8 != 0) {
      lVar5 = *local_200;
      local_2f0 = 0;
      do {
        do {
          if (*local_200 - lVar5 != 0) {
            _objc_enumerationMutation(*local_200 - lVar5,IVar1);
          }
          local_1d0 = *(undefined8 *)(local_208 + local_2f0 * 8);
          local_218 = (SEL)_NSSelectorFromString(local_1d0);
          uVar2 = _objc_opt_respondsToSelector(local_1b8,local_218);
          if ((uVar2 & 1) != 0) {
            local_220 = _objc_msgSend(local_1b8,local_218);
            if (local_220 != 0) {
              objc_stub::addObject_(local_1c8,local_220);
            }
            local_220 = 0;
          }
          local_2f0 = local_2f0 + 1;
        } while (local_2f0 < local_2e8);
        local_2e8 = NSConstantArray::countByEnumeratingWithState_objects_count_
                              (IVar1,auStack_210,auStack_a8,0x10);
        local_2f0 = 0;
      } while (local_2e8 != 0);
    }
    (*(code *)PTR__objc_release_00124188)(IVar1);
    _memset(auStack_268,0,0x40);
    IVar1 = (*(code *)PTR__objc_retain_00124190)(local_1c8);
    local_328 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar1,auStack_268,auStack_128,0x10);
    if (local_328 != 0) {
      lVar5 = *local_258;
      local_330 = 0;
      do {
        do {
          if (*local_258 - lVar5 != 0) {
            _objc_enumerationMutation(*local_258 - lVar5,IVar1);
          }
          local_228 = *(ID *)(local_260 + local_330 * 8);
          _memset(auStack_2b0,0,0x40);
          self = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001391a8);
          local_368 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                (self,auStack_2b0,auStack_1a8,0x10);
          if (local_368 != 0) {
            lVar6 = *local_2a0;
            local_370 = 0;
            do {
              do {
                if (*local_2a0 - lVar6 != 0) {
                  _objc_enumerationMutation(*local_2a0 - lVar6,self);
                }
                local_270 = *(undefined8 *)(local_2a8 + local_370 * 8);
                op = (SEL)_NSSelectorFromString(local_270);
                uVar2 = _objc_opt_respondsToSelector(local_228,op);
                if ((uVar2 & 1) != 0) {
                  IVar3 = _objc_msgSend(local_228,op);
                  uVar4 = _NSClassFromString(&cf_PSDJsBridge);
                  uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
                  if (((uVar2 & 1) == 0) || (uVar2 = _isForestBridgeAlive(IVar3), (uVar2 & 1) == 0))
                  {
                    local_1bc = 0;
                  }
                  else {
                    local_1b0 = (*(code *)PTR__objc_retain_00124190)(IVar3);
                    local_1bc = 1;
                  }
                  if (local_1bc != 0) goto LAB_0003aca8;
                }
                local_370 = local_370 + 1;
              } while (local_370 < local_368);
              local_368 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                    (self,auStack_2b0,auStack_1a8,0x10);
              local_370 = 0;
            } while (local_368 != 0);
          }
          local_1bc = 0;
LAB_0003aca8:
          (*(code *)PTR__objc_release_00124188)(self);
          if (local_1bc != 0) goto LAB_0003ad24;
          local_330 = local_330 + 1;
        } while (local_330 < local_328);
        local_328 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar1,auStack_268,auStack_128,0x10);
        local_330 = 0;
      } while (local_328 != 0);
    }
    local_1bc = 0;
LAB_0003ad24:
    (*(code *)PTR__objc_release_00124188)(IVar1);
    if (local_1bc == 0) {
      local_1b0 = 0;
      local_1bc = 1;
    }
    local_1c8 = 0;
  }
  local_1b8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_1b0;
}

