
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_unsafeClaimAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

int AntForestSchedulePanel::close(int param_1)

{
  int iVar1;
  ulong self;
  ID IVar2;
  ID self_00;
  ID IVar3;
  
  self = (ulong)(uint)param_1;
  IVar2 = objc_stub::navigationController(self);
  self_00 = objc_stub::viewControllers(IVar2);
  IVar3 = objc_stub::count(self_00);
  (*(code *)PTR__objc_release_00124188)(self_00);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  if (IVar3 == 0 || IVar3 - 1 == 0) {
    IVar2 = objc_stub::dismissViewControllerAnimated_completion_(self,1,0);
    iVar1 = (int)IVar2;
  }
  else {
    IVar2 = objc_stub::navigationController(self,IVar3 - 1);
    objc_stub::popViewControllerAnimated_(IVar2,1);
    iVar1 = (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  return iVar1;
}

