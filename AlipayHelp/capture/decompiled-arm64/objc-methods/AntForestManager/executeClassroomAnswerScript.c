
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::executeClassroomAnswerScript(ID param_1,SEL param_2)

{
  undefined8 uVar1;
  ID self;
  
  executeManorScriptOnWebView_(param_1,0x12f718);
  uVar1 = _getCurrentDateString();
  self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::setObject_forKey_(self,uVar1,&cf_lastManorAnswerDate);
  (*(code *)PTR__objc_release_00124188)(self);
  recordStage_(param_1,0x12f758);
  return;
}

