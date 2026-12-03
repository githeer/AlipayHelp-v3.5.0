
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___40__AntForestManager_autoCollectBubblesV1__block_invoke_2(long param_1)

{
  undefined *puVar1;
  ID IVar2;
  dispatch_time_t dVar3;
  long lVar4;
  ulong local_1c0;
  ulong local_1b8;
  undefined *local_188;
  undefined4 local_180;
  undefined4 local_17c;
  code *local_178;
  undefined *local_170;
  undefined8 local_168;
  undefined8 local_160;
  undefined *local_158;
  undefined4 local_150;
  undefined4 local_14c;
  code *local_148;
  undefined *local_140;
  undefined8 local_138;
  undefined8 local_130;
  undefined8 local_128;
  ID local_120;
  undefined1 auStack_118 [8];
  long local_110;
  long *local_108;
  undefined8 local_d8;
  ID local_d0;
  long local_c8;
  long local_c0;
  long local_b8;
  long local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c0 = 0;
  local_c8 = 0;
  local_b8 = param_1;
  local_b0 = param_1;
  local_d0 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  _memset(auStack_118,0,0x40);
  IVar2 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x20));
  local_1b8 = objc_stub::countByEnumeratingWithState_objects_count_
                        (IVar2,auStack_118,auStack_a8,0x10);
  if (local_1b8 != 0) {
    lVar4 = *local_108;
    local_1c0 = 0;
    do {
      do {
        if (*local_108 - lVar4 != 0) {
          _objc_enumerationMutation(*local_108 - lVar4,IVar2);
        }
        local_d8 = *(undefined8 *)(local_110 + local_1c0 * 8);
        objc_stub::addObject_(local_d0,local_d8);
        local_c0 = local_c0 + 1;
        _FileLog(&cf_count__lduserId___);
        if (local_c0 % 0x14 == 0) {
          local_c8 = local_c8 + 1;
          _FileLog(&cf_delay__d);
          local_120 = objc_stub::mutableCopy(local_d0);
          dVar3 = _dispatch_time(0,(local_c8 + -1) * 3000000000);
          puVar1 = PTR___dispatch_main_q_00124240;
          local_158 = PTR___NSConcreteStackBlock_00124210;
          local_150 = 0xc2000000;
          local_14c = 0;
          local_148 = ___40__AntForestManager_autoCollectBubblesV1__block_invoke_3;
          local_140 = &___block_descriptor_56_e8_32s40s48s_e5_v8__0l;
          local_138 = (*(code *)PTR__objc_retain_00124190)(local_d0);
          local_130 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x28));
          local_128 = (*(code *)PTR__objc_retain_00124190)(local_120);
          _dispatch_after(dVar3,puVar1,&local_158);
          (*(code *)PTR__objc_release_00124188)(puVar1);
          objc_stub::removeAllObjects(local_d0);
          local_128 = 0;
          local_130 = 0;
          local_138 = 0;
          local_120 = 0;
        }
        local_1c0 = local_1c0 + 1;
      } while (local_1c0 < local_1b8);
      local_1b8 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar2,auStack_118,auStack_a8,0x10);
      local_1c0 = 0;
    } while (local_1b8 != 0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = objc_stub::count(local_d0);
  if (IVar2 != 0) {
    local_c8 = local_c8 + 1;
    _FileLog(&cf_lastdelay__d);
    dVar3 = _dispatch_time(0,(local_c8 + -1) * 3000000000);
    puVar1 = PTR___dispatch_main_q_00124240;
    local_188 = PTR___NSConcreteStackBlock_00124210;
    local_180 = 0xc2000000;
    local_17c = 0;
    local_178 = ___40__AntForestManager_autoCollectBubblesV1__block_invoke_4;
    local_170 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
    local_168 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x28));
    local_160 = (*(code *)PTR__objc_retain_00124190)(local_d0);
    _dispatch_after(dVar3,puVar1,&local_188);
    (*(code *)PTR__objc_release_00124188)(puVar1);
    local_160 = 0;
    local_168 = 0;
  }
  local_d0 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

