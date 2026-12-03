
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined1  [16]
_buttonCenterY(undefined1 param_1 [16],double param_2,double param_3,double param_4,ID param_5)

{
  ID self;
  double extraout_d0;
  undefined1 auVar1 [16];
  double local_b8;
  double local_b0;
  
  self = objc_stub::superview(param_5);
  objc_stub::safeAreaInsets(self);
  objc_stub::center(param_5);
  local_b0 = extraout_d0 + 24.0;
  if (local_b0 <= param_2) {
    local_b0 = param_2;
  }
  objc_stub::bounds(self);
  local_b8 = (param_4 - param_3) - 24.0;
  if (local_b0 < local_b8) {
    local_b8 = local_b0;
  }
  auVar1._8_8_ = 0;
  auVar1._0_8_ = local_b8;
  return auVar1;
}

