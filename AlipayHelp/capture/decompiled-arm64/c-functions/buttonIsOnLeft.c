
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

bool _buttonIsOnLeft(undefined1 param_1 [16],undefined1 param_2 [16],double param_3,ID param_4)

{
  ID IVar1;
  ID self;
  double extraout_d0;
  uint local_7c;
  ID local_40;
  
  IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  self = NSUserDefaults::objectForKey_(IVar1,&cf_AntForestButtonSide);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  if (self == 0) {
    objc_stub::center(param_4);
    local_40 = objc_stub::superview(param_4);
    objc_stub::bounds(local_40);
    local_7c = (uint)(extraout_d0 <= param_3 / 2.0);
  }
  else {
    IVar1 = NSUserDefaults::boolValue(self);
    local_7c = (uint)IVar1;
  }
  if (self == 0) {
    (*(code *)PTR__objc_release_00124188)(local_40);
  }
  return local_7c != 0;
}

