
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void Tool::Toast_(ID param_1,SEL param_2,ID param_3)

{
  ID self;
  ID self_00;
  ID self_01;
  ID self_02;
  
  self = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
  self_00 = UIApplication::keyWindow(self);
  self_01 = UIApplication::rootViewController(self_00);
  self_02 = UIApplication::view(self_01);
  UIApplication::makeToast_(self_02,param_3);
  (*(code *)PTR__objc_release_00124188)(self_02);
  (*(code *)PTR__objc_release_00124188)(self_01);
  (*(code *)PTR__objc_release_00124188)(self_00);
  (*(code *)PTR__objc_release_00124188)(self);
  return;
}

