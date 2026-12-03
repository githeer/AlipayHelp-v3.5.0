
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_unsafeClaimAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

int AntForestWaterSchedulePanel::close(int param_1)

{
  int iVar1;
  ID self;
  
  self = objc_stub::navigationController((ulong)(uint)param_1);
  objc_stub::popViewControllerAnimated_(self,1);
  iVar1 = (*(code *)PTR__objc_release_00124188)(self);
  return iVar1;
}

