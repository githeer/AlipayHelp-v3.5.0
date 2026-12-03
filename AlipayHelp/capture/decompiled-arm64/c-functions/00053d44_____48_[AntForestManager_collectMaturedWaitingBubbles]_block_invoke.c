
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___48__AntForestManager_collectMaturedWaitingBubbles__block_invoke(long param_1)

{
  ID IVar1;
  ID self;
  
  IVar1 = NSKeyedArchiver::archivedDataWithRootObject_requiringSecureCoding_error_
                    ((ID)PTR__OBJC_CLASS___NSKeyedArchiver_001418f0,*(undefined8 *)(param_1 + 0x20),
                     0,0);
  if (IVar1 != 0) {
    self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    NSUserDefaults::setObject_forKey_(self,IVar1,&cf_friendsBubbles);
    (*(code *)PTR__objc_release_00124188)(self);
  }
  return;
}

