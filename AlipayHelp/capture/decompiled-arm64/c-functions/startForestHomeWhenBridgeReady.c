
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void _startForestHomeWhenBridgeReady(undefined8 param_1)

{
  long lVar1;
  undefined *local_b0;
  undefined4 local_a8;
  undefined4 local_a4;
  code *local_a0;
  undefined *local_98;
  undefined8 *local_90;
  undefined8 *local_88;
  undefined8 local_80;
  undefined8 local_78;
  undefined8 *local_70;
  undefined4 local_68;
  undefined4 local_64;
  code *local_60;
  code *local_58;
  undefined **local_50;
  undefined8 local_48;
  undefined8 *local_40;
  undefined4 local_38;
  undefined4 local_34;
  undefined8 local_30;
  undefined8 local_28;
  undefined8 local_18;
  
  local_18 = param_1;
  lVar1 = _objc_getAssociatedObject(param_1,_ForestHomeStartKey);
  (*(code *)PTR__objc_release_00124188)();
  if (lVar1 == 0) {
    _objc_setAssociatedObject(local_18,_ForestHomeStartKey,PTR____kCFBooleanTrue_00124340,1);
    local_28 = local_18;
    local_88 = &local_48;
    local_48 = 0;
    local_38 = 0x20000000;
    local_34 = 0x20;
    local_30 = 0;
    local_90 = &local_78;
    local_78 = 0;
    local_68 = 0x32000000;
    local_64 = 0x30;
    local_60 = ___Block_byref_object_copy_;
    local_58 = ___Block_byref_object_dispose_;
    local_50 = &local_b0;
    local_b0 = PTR___NSConcreteStackBlock_00124210;
    local_a8 = 0xc2000000;
    local_a4 = 0;
    local_a0 = ___startForestHomeWhenBridgeReady_block_invoke;
    local_98 = &___block_descriptor_56_e8_32r40r_e5_v8__0lu48l8;
    local_80 = local_18;
    local_70 = local_90;
    local_40 = local_88;
    (*(code *)PTR__objc_release_00124188)(0);
    (**(code **)(local_70[5] + 0x10))();
    __Block_object_dispose(&local_78,8);
    local_50 = (undefined **)0x0;
    __Block_object_dispose(&local_48,8);
  }
  return;
}

