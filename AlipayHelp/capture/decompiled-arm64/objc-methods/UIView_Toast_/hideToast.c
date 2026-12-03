
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void __UIView_Toast__hideToast_(ID param_1)

{
  ID self;
  ID IVar1;
  
  self = objc_stub::cs_activeToasts(param_1);
  IVar1 = objc_stub::firstObject(self);
  objc_stub::hideToast_(param_1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  (*(code *)PTR__objc_release_00124188)(self);
  return;
}

