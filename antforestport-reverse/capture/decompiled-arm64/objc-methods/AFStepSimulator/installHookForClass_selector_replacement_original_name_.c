
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x38 bytes */

bool AFStepSimulator::installHookForClass_selector_replacement_original_name_
               (ID param_1,SEL param_2,CLASS param_3,SEL param_4,undefined4 *param_5,
               undefined4 **param_6,ID param_7)

{
  long lVar1;
  ID IVar2;
  ID IVar3;
  undefined8 uVar4;
  ulong uVar5;
  undefined4 *puVar6;
  byte local_11;
  
  if ((param_3 == 0) || (lVar1 = _class_getInstanceMethod(param_3,param_4), lVar1 == 0)) {
    local_11 = 0;
  }
  else {
    IVar2 = objc_stub::stringByReplacingOccurrencesOfString_withString_(param_7,&cf__,&cf__);
    IVar3 = objc_stub::stringByAppendingString_(0x136a18);
    uVar4 = _NSSelectorFromString();
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    uVar5 = _class_addMethod(param_3,uVar4,_stepSimulatorHookMarker,"v@:");
    if ((uVar5 & 1) == 0) {
      local_11 = 1;
    }
    else {
      uVar4 = _class_getInstanceMethod(param_3,param_4);
      puVar6 = (undefined4 *)_method_setImplementation(uVar4,param_5);
      *param_6 = puVar6;
      IVar2 = hookedAPIs(param_1);
      objc_stub::addObject_(IVar2,param_7);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      _NSLog(&cf__AntForestStepSim_hooked__);
      local_11 = 1;
    }
  }
  return (uint)local_11;
}

