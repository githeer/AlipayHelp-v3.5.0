
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _saveButtonPosition(undefined1 param_1 [16],undefined1 param_2 [16],double param_3,
                        double param_4,ID param_5,byte param_6)

{
  ID self;
  ID self_00;
  double extraout_d0;
  
  self = objc_stub::superview(param_5);
  objc_stub::bounds(self);
  if ((param_3 != 0.0) && (objc_stub::bounds(self), param_4 != 0.0)) {
    self_00 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    objc_stub::center(param_5);
    objc_stub::bounds(self);
    NSUserDefaults::setFloat_forKey_
              (self_00,(ulong)(uint)(float)(extraout_d0 / param_3),&cf_AntForestButtonX);
    objc_stub::center(param_5);
    objc_stub::bounds(self);
    NSUserDefaults::setFloat_forKey_
              (self_00,(ulong)(uint)(float)(param_3 / param_4),&cf_AntForestButtonY);
    NSUserDefaults::setBool_forKey_(self_00,(ulong)(param_6 & 1),&cf_AntForestButtonSide);
  }
  return;
}

