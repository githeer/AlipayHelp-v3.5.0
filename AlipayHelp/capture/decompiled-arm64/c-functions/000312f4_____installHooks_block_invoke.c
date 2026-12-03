
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___installHooks_block_invoke(void)

{
  ID IVar1;
  
  _shouldRevealLeafOnNextForestAppearance = 1;
  IVar1 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
  AFStepSimulator::installAvailableHooks(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

