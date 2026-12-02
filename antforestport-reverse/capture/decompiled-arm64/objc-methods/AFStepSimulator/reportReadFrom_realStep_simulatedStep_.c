
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x28 bytes */

void AFStepSimulator::reportReadFrom_realStep_simulatedStep_
               (ID param_1,SEL param_2,ID param_3,long_long param_4,long_long param_5)

{
  bool bVar1;
  bool bVar2;
  undefined8 uVar3;
  ID IVar4;
  ID IVar5;
  
  bVar2 = enabled(param_1);
  if ((bVar2 & 1) != 0) {
    uVar3 = (*(code *)PTR__objc_retain_00124190)(param_1);
    _objc_sync_enter();
    IVar4 = reportedAPIs(param_1);
    IVar5 = objc_stub::containsObject_(IVar4,param_3);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    if ((IVar5 & 1) == 0) {
      IVar4 = reportedAPIs(param_1);
      objc_stub::addObject_(IVar4,param_3);
      (*(code *)PTR__objc_release_00124188)(IVar4);
      _NSLog(&cf__AntForestStepSim_hit__real__ldsimulated__ld);
      bVar1 = false;
      if (param_4 != param_5) {
        IVar4 = reportedAPIs(param_1);
        IVar5 = objc_stub::count(IVar4);
        bVar1 = IVar5 == 1;
        (*(code *)PTR__objc_release_00124188)(IVar4);
      }
      if (bVar1) {
        IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
        IVar5 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_ekpe_jb);
        AntForestManager::recordStage_(IVar4,IVar5);
        (*(code *)PTR__objc_release_00124188)(IVar5);
        (*(code *)PTR__objc_release_00124188)(IVar4);
      }
    }
    _objc_sync_exit(uVar3);
    (*(code *)PTR__objc_release_00124188)(uVar3);
  }
  return;
}

