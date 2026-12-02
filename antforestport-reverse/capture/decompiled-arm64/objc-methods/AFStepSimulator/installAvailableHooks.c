
/* Function Stack Size: 0x10 bytes */

void AFStepSimulator::installAvailableHooks(ID param_1,SEL param_2)

{
  undefined8 uVar1;
  CLASS CVar2;
  
  uVar1 = (*(code *)PTR__objc_retain_00124190)(param_1);
  _objc_sync_enter();
  CVar2 = _NSClassFromString(&cf_APStepInfo);
  installHookForClass_selector_replacement_original_name_
            (param_1,CVar2,PTR_s_numberOfSteps_00141680,
             (undefined4 *)_stepSimulatorAPStepInfoNumberOfSteps,
             (undefined4 **)&_originalAPStepInfoNumberOfSteps,0x136ab8);
  CVar2 = _NSClassFromString(&cf_CMPedometerData);
  installHookForClass_selector_replacement_original_name_
            (param_1,CVar2,PTR_s_numberOfSteps_00141680,
             (undefined4 *)_stepSimulatorCMPedometerDataNumberOfSteps,
             (undefined4 **)&_originalCMPedometerDataNumberOfSteps,0x136af8);
  CVar2 = _NSClassFromString(&cf_HKStatistics);
  installHookForClass_selector_replacement_original_name_
            (param_1,CVar2,PTR_s_sumQuantity_00141688,
             (undefined4 *)_stepSimulatorHKStatisticsSumQuantity,
             (undefined4 **)&_originalHKStatisticsSumQuantity,0x136b38);
  _objc_sync_exit(uVar1);
  (*(code *)PTR__objc_release_00124188)(uVar1);
  return;
}

