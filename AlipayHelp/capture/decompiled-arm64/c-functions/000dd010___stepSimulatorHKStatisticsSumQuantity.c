
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _stepSimulatorHKStatisticsSumQuantity(undefined8 param_1,undefined8 param_2)

{
  bool bVar1;
  bool bVar2;
  ID IVar3;
  ulong uVar4;
  ID IVar5;
  ID self;
  SEL op;
  SEL op_00;
  SEL op_01;
  long_long lVar6;
  double extraout_d0;
  ID local_c0;
  undefined8 local_a8;
  undefined8 local_38;
  undefined8 local_18;
  
  bVar1 = _originalHKStatisticsSumQuantity == (code *)0x0;
  if (bVar1) {
    local_a8 = 0;
  }
  else {
    local_a8 = (*_originalHKStatisticsSumQuantity)(param_1,param_2);
    local_38 = local_a8;
  }
  local_c0 = (*(code *)PTR__objc_retain_00124190)(local_a8);
  if (!bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_38);
  }
  IVar3 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
  bVar2 = AFStepSimulator::enabled(IVar3);
  if (((bVar2 & 1) == 0) ||
     (uVar4 = _objc_opt_respondsToSelector(local_c0,PTR_s_doubleValueForUnit__00141690),
     (uVar4 & 1) == 0)) {
    local_18 = (*(code *)PTR__objc_retain_00124190)(local_c0);
  }
  else {
    IVar5 = _NSClassFromString(&cf_HKUnit);
    self = _NSClassFromString(&cf_HKQuantity);
    op = (SEL)_NSSelectorFromString(&cf_countUnit);
    op_00 = (SEL)_NSSelectorFromString(&cf_doubleValueForUnit_);
    op_01 = (SEL)_NSSelectorFromString(&cf_quantityWithUnit_doubleValue_);
    if ((((IVar5 == 0) || (self == 0)) ||
        (uVar4 = _objc_opt_respondsToSelector(IVar5,op), (uVar4 & 1) == 0)) ||
       (uVar4 = _objc_opt_respondsToSelector(self,op_01), (uVar4 & 1) == 0)) {
      local_18 = (*(code *)PTR__objc_retain_00124190)(local_c0);
    }
    else {
      IVar5 = _objc_msgSend(IVar5,op);
      if (IVar5 == 0) {
        local_18 = (*(code *)PTR__objc_retain_00124190)(local_c0);
      }
      else {
        _objc_msgSend(local_c0,op_00,IVar5);
        lVar6 = _AFStepSimulatorValue((long)extraout_d0);
        AFStepSimulator::reportReadFrom_realStep_simulatedStep_
                  (IVar3,0x136b38,(long)extraout_d0,lVar6);
        IVar3 = _objc_msgSend(self,op_01,(double)(long)lVar6,IVar5);
        if (IVar3 != 0) {
          local_c0 = IVar3;
        }
        local_18 = (*(code *)PTR__objc_retain_00124190)(local_c0);
        (*(code *)PTR__objc_release_00124188)(IVar3);
      }
    }
  }
  return local_18;
}

