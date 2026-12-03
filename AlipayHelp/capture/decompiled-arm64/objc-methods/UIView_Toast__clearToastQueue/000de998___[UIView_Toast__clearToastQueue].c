
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void __UIView_Toast__clearToastQueue_(ID param_1)

{
  ID self;
  
  self = objc_stub::cs_toastQueue(param_1);
  objc_stub::removeAllObjects(self);
  (*(code *)PTR__objc_release_00124188)(self);
  return;
}

