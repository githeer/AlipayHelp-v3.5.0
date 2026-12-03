
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

long_long AntForestManager::lastManorFoodStock(ID param_1,SEL param_2)

{
  ID self;
  ID IVar1;
  long_long local_18;
  
  if (*(long *)(param_1 + 0x60) < 1) {
    self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    IVar1 = NSUserDefaults::integerForKey_(self,&cf_antforest_lastManorFoodStock);
    (*(code *)PTR__objc_release_00124188)(self);
    if ((long)IVar1 < 1) {
      local_18 = *(long_long *)(param_1 + 0x60);
    }
    else {
      *(ID *)(param_1 + 0x60) = IVar1;
      local_18 = *(long_long *)(param_1 + 0x60);
    }
  }
  else {
    local_18 = *(long_long *)(param_1 + 0x60);
  }
  return local_18;
}

