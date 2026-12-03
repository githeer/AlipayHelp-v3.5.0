
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___portViewDidAppear_block_invoke_8(long param_1)

{
  ID IVar1;
  
  IVar1 = AntForestExtModules::shared((ID)PTR_AntForestExtModules_001418a8);
  AntForestExtModules::runModule_(IVar1,*(ID *)(param_1 + 0x20));
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

