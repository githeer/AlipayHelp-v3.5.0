
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestGoddessPanel::closeSelf(ID param_1,SEL param_2)

{
  ID self;
  
  self = timer(param_1);
  objc_stub::invalidate(self);
  (*(code *)PTR__objc_release_00124188)(self);
  objc_stub::dismissViewControllerAnimated_completion_(param_1,1,0);
  return;
}

