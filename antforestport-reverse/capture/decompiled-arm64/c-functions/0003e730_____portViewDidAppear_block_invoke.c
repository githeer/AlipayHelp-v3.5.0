
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_unsafeClaimAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___portViewDidAppear_block_invoke(long param_1)

{
  bool bVar1;
  ulong uVar2;
  ID IVar3;
  
  uVar2 = _objc_opt_respondsToSelector
                    (*(undefined8 *)(param_1 + 0x20),PTR_s_navigationController_0013fff0);
  bVar1 = false;
  if ((uVar2 & 1) != 0) {
    IVar3 = objc_stub::navigationController(*(ID *)(param_1 + 0x20));
    bVar1 = IVar3 != 0;
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  if (bVar1) {
    IVar3 = objc_stub::navigationController(*(ID *)(param_1 + 0x20));
    objc_stub::popViewControllerAnimated_(IVar3,0);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  else {
    uVar2 = _objc_opt_respondsToSelector
                      (*(undefined8 *)(param_1 + 0x20),
                       PTR_s_dismissViewControllerAnimated_co_0013f918);
    if ((uVar2 & 1) != 0) {
      objc_stub::dismissViewControllerAnimated_completion_(*(ID *)(param_1 + 0x20),0,0);
    }
  }
  return;
}

