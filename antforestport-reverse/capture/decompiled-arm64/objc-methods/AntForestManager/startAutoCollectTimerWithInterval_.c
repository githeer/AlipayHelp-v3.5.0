
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::startAutoCollectTimerWithInterval_(ID param_1,SEL param_2,double param_3)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  undefined8 in_x6;
  undefined8 in_x7;
  long lVar4;
  double dVar5;
  double local_80;
  double local_28;
  
  local_28 = param_3;
  if (param_3 <= 0.0) {
    local_28 = 300.0;
  }
  IVar2 = autoCollectTimer(param_1);
  IVar3 = objc_stub::isValid(IVar2);
  bVar1 = false;
  if ((IVar3 & 1) != 0) {
    dVar5 = collectInterval(param_1);
    bVar1 = dVar5 == local_28;
  }
  (*(code *)PTR__objc_release_00124188)(IVar2);
  if (!bVar1) {
    IVar2 = autoCollectTimer(param_1);
    objc_stub::invalidate(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    setAutoCollectTimer_(param_1,0);
    setCollectInterval_(param_1,local_28);
    setFailedTimes_(param_1,0);
    local_80 = local_28 / 60.0;
    if (local_80 <= 1.0) {
      local_80 = 1.0;
    }
    lVar4 = (long)local_80;
    IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_TS_s__TR_);
    recordStage_(param_1,IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar2 = NSTimer::timerWithTimeInterval_target_selector_userInfo_repeats_
                      ((ID)PTR__OBJC_CLASS___NSTimer_00141848,local_28,param_1,
                       PTR_s_autoCollectBubbles_0013f5d8,0,1,in_x6,in_x7,lVar4);
    setAutoCollectTimer_(param_1,IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar2 = NSRunLoop::mainRunLoop((ID)PTR__OBJC_CLASS___NSRunLoop_001418e8);
    IVar3 = autoCollectTimer(param_1);
    NSRunLoop::addTimer_forMode_(IVar2,IVar3,*(undefined8 *)PTR__NSRunLoopCommonModes_00124318);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    ensureBackgroundPulseTimer(param_1);
    ensureMaturedBubbleTimer(param_1);
    IVar2 = autoCollectTimer(param_1);
    objc_stub::fire(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  return;
}

