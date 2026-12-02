
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _dockButton(undefined1 param_1 [16],undefined1 param_2 [16],double param_3,ID param_4)

{
  bool bVar1;
  ID IVar2;
  double extraout_d0;
  
  IVar2 = objc_stub::superview(param_4);
  objc_stub::center(param_4);
  objc_stub::bounds(IVar2);
  bVar1 = extraout_d0 <= param_3 / 2.0;
  IVar2 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::setBool_forKey_(IVar2,(ulong)bVar1,&cf_AntForestButtonSide);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  _setButtonCollapsed(param_4,0,1);
  _saveButtonPosition(param_4,bVar1);
  _scheduleButtonCollapse(param_4);
  return;
}

