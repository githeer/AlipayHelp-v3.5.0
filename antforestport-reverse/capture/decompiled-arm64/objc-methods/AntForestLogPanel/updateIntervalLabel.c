
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestLogPanel::updateIntervalLabel(ID param_1,SEL param_2)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::integerForKey_(IVar1,&cf_backgroundIntervalMinutes);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = intervalButton(param_1);
  IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&::cf__);
  objc_stub::setTitle_forState_(IVar1,IVar2,0);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

