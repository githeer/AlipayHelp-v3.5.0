
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void _setButtonCollapsed(undefined1 param_1 [16],double param_2,double param_3,double param_4,
                        ID param_5,byte param_6,byte param_7)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  undefined8 uVar4;
  double local_168;
  double local_158;
  undefined *local_138;
  undefined4 local_130;
  undefined4 local_12c;
  code *local_128;
  undefined *local_120;
  undefined8 local_118;
  double local_110;
  double local_108;
  undefined8 uStack_100;
  byte local_f8;
  undefined **local_f0;
  undefined8 local_e0;
  double local_d8;
  double local_d0;
  undefined8 local_c0;
  double local_b8;
  double local_b0;
  double local_a8;
  undefined8 uStack_a0;
  double local_90;
  double local_88;
  double local_80;
  double local_78;
  double local_70;
  double local_68;
  double local_58;
  double local_50;
  double local_48;
  byte local_3d;
  ID local_38;
  byte local_2a;
  byte local_29;
  ID local_28;
  
  local_2a = param_7;
  local_29 = param_6;
  local_28 = param_5;
  local_38 = objc_stub::superview(param_5);
  if (local_38 != 0) {
    local_3d = _buttonIsOnLeft(local_28);
    objc_stub::safeAreaInsets(local_38);
    local_68 = DAT_000ec2e0;
    local_70 = 14.0;
    local_58 = param_2;
    local_50 = param_3;
    local_48 = param_4;
    objc_stub::bounds(local_28);
    uVar4 = 0x4000000000000000;
    local_78 = (param_3 * local_68) / 2.0;
    local_90 = param_2;
    local_88 = param_3;
    local_80 = param_4;
    if ((local_3d & 1) == 0) {
      objc_stub::bounds(local_38);
      local_158 = ((param_3 - local_48) + local_78) - local_70;
      local_c0 = uVar4;
      local_b8 = param_3;
      local_b0 = param_4;
    }
    else {
      local_158 = (local_58 - local_78) + local_70;
    }
    uVar4 = _buttonCenterY(local_28);
    local_a8 = (double)_CGPointMake(local_158);
    uStack_a0 = uVar4;
    if ((local_29 & 1) == 0) {
      if ((local_3d & 1) == 0) {
        objc_stub::bounds(local_38);
        local_168 = (param_3 - local_48) - 24.0;
        local_e0 = uVar4;
        local_d8 = param_3;
        local_d0 = param_4;
      }
      else {
        local_168 = local_58 + 24.0;
      }
      local_a8 = local_168;
    }
    local_138 = PTR___NSConcreteStackBlock_00124210;
    local_130 = 0xc2000000;
    local_12c = 0;
    local_128 = ___setButtonCollapsed_block_invoke;
    local_120 = &___block_descriptor_65_e8_32s_e5_v8__0l;
    local_118 = (*(code *)PTR__objc_retain_00124190)(local_28);
    local_f8 = local_29 & 1;
    local_110 = local_68;
    uStack_100 = uStack_a0;
    local_108 = local_a8;
    local_f0 = &local_138;
    if ((local_2a & 1) == 0) {
      (*local_128)();
    }
    else {
      UIView::animateWithDuration_delay_options_animations_completion_
                ((ID)PTR__OBJC_CLASS___UIView_00141700,DAT_000ec350,0,0x20004,&local_138,0);
    }
    IVar2 = local_28;
    puVar1 = _AntForestButtonCollapsedKey;
    IVar3 = NSNumber::numberWithBool_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,(ulong)(local_29 & 1))
    ;
    _objc_setAssociatedObject(IVar2,puVar1,IVar3,1);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  return;
}

