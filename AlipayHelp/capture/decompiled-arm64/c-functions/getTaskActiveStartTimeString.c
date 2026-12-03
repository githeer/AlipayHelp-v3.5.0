
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _getTaskActiveStartTimeString(void)

{
  ID IVar1;
  cfstringStruct *self;
  undefined8 uVar2;
  cfstringStruct *local_38;
  cfstringStruct *local_18;
  
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  self = (cfstringStruct *)AntForestManager::rewardTaskStartTime(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = objc_stub::length((ID)self);
  local_18 = self;
  if (IVar1 == 0) {
    IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    local_18 = (cfstringStruct *)NSUserDefaults::stringForKey_(IVar1,&cf_rewardTaskStartTime);
    (*(code *)PTR__objc_release_00124188)(self);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  IVar1 = NSUserDefaults::length((ID)local_18);
  if (IVar1 == 0) {
    local_38 = &cf_07_00;
  }
  else {
    local_38 = local_18;
  }
  uVar2 = (*(code *)PTR__objc_retain_00124190)(local_38);
  return uVar2;
}

