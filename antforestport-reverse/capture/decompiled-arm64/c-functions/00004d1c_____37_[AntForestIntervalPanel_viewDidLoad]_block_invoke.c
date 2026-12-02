
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___37__AntForestIntervalPanel_viewDidLoad__block_invoke(long param_1)

{
  undefined *self;
  ID IVar1;
  
  self = PTR__OBJC_CLASS___NSString_001416d0;
  objc_stub::value(*(ID *)(param_1 + 0x28));
  IVar1 = NSString::stringWithFormat_((ID)self,&cf__);
  objc_stub::setText_(*(ID *)(param_1 + 0x20));
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

