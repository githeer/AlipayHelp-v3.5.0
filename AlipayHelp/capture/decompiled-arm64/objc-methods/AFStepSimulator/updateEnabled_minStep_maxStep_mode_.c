
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x2c bytes */

void AFStepSimulator::updateEnabled_minStep_maxStep_mode_
               (ID param_1,SEL param_2,bool param_3,long_long param_4,long_long param_5,
               long_long param_6)

{
  ID self;
  
  setEnabled_(param_1,param_3 & 1);
  setMinStep_(param_1,param_4);
  setMaxStep_(param_1,param_5);
  setMode_(param_1,param_6);
  setRecentRandomStep_(param_1,0);
  setRecentRandomStepTime_(param_1,0.0);
  self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::setBool_forKey_(self,(ulong)(param_3 & 1),&cf_afStepSimulatorEnabled);
  NSUserDefaults::setInteger_forKey_(self,param_4,&cf_afStepSimulatorMin);
  NSUserDefaults::setInteger_forKey_(self,param_5,&cf_afStepSimulatorMax);
  NSUserDefaults::setInteger_forKey_(self,param_6,&cf_afStepSimulatorMode);
  _NSLog(&cf__AntForestStepSim___mode__ldrange__ld__ld);
  installAvailableHooks(param_1);
  return;
}

