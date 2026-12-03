
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

undefined1  [16]
__UIView_Toast__cs_centerPointForPosition_withToast__
          (undefined1 param_1 [16],undefined1 param_2 [16],double param_3,ID param_4,
          undefined8 param_5,ID param_6,ID param_7)

{
  ID IVar1;
  undefined8 uVar2;
  ulong uVar3;
  ulong extraout_d0;
  undefined1 auVar4 [16];
  ulong local_30;
  
  IVar1 = objc_stub::sharedStyle((ID)PTR_CSToastManager_00141978);
  objc_stub::safeAreaInsets(param_4);
  objc_stub::verticalPadding(IVar1);
  objc_stub::verticalPadding(IVar1);
  uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
  uVar3 = _objc_opt_isKindOfClass(param_6,uVar2);
  if ((uVar3 & 1) == 0) {
    uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSValue_00141990);
    uVar3 = _objc_opt_isKindOfClass(param_6,uVar2);
    if ((uVar3 & 1) != 0) {
      objc_stub::CGPointValue(param_6);
      local_30 = extraout_d0;
      goto LAB_000e10bc;
    }
  }
  else {
    IVar1 = objc_stub::caseInsensitiveCompare_(param_6,_CSToastPositionTop);
    if (IVar1 == 0) {
      objc_stub::bounds(param_4);
      objc_stub::frame(param_7);
      local_30 = _CGPointMake(param_3 / 2.0);
      goto LAB_000e10bc;
    }
    IVar1 = objc_stub::caseInsensitiveCompare_(param_6,_CSToastPositionCenter);
    if (IVar1 == 0) {
      objc_stub::bounds(param_4);
      objc_stub::bounds(param_4);
      local_30 = _CGPointMake(param_3 / 2.0);
      goto LAB_000e10bc;
    }
  }
  objc_stub::bounds(param_4);
  objc_stub::bounds(param_4);
  objc_stub::frame(param_7);
  local_30 = _CGPointMake(param_3 / 2.0);
LAB_000e10bc:
  auVar4._8_8_ = 0;
  auVar4._0_8_ = local_30;
  return auVar4;
}

