
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::setLastManorFoodStockLimit_(ID param_1,SEL param_2,long_long param_3)

{
  ID IVar1;
  
  *(long_long *)(param_1 + 0x68) = param_3;
  if (0 < (long)param_3) {
    IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    NSUserDefaults::setInteger_forKey_(IVar1,param_3,&cf_antforest_lastManorFoodStockLimit);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    NSUserDefaults::synchronize(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  return;
}

