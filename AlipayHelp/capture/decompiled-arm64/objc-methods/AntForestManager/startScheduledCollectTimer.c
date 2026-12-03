
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::startScheduledCollectTimer(ID param_1,SEL param_2)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = scheduledCollectTimer(param_1);
  objc_stub::invalidate(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = NSTimer::timerWithTimeInterval_target_selector_userInfo_repeats_
                    ((ID)PTR__OBJC_CLASS___NSTimer_00141848,0x3ff0000000000000,param_1,
                     PTR_s_checkScheduledCollect_0013f6b0,0,1);
  setScheduledCollectTimer_(param_1,IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = NSRunLoop::mainRunLoop((ID)PTR__OBJC_CLASS___NSRunLoop_001418e8);
  IVar2 = scheduledCollectTimer(param_1);
  NSRunLoop::addTimer_forMode_(IVar1,IVar2,*(undefined8 *)PTR__NSRunLoopCommonModes_00124318);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  ensureBackgroundPulseTimer(param_1);
  checkScheduledCollect(param_1);
  return;
}

