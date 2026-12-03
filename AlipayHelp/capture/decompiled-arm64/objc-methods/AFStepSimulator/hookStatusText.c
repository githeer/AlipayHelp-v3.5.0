
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

ID AFStepSimulator::hookStatusText(ID param_1,SEL param_2)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  ID self_00;
  ID IVar3;
  ID local_18;
  
  IVar1 = hookedAPIs(param_1);
  IVar2 = objc_stub::count(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  self = PTR__OBJC_CLASS___NSString_001416d0;
  if (IVar2 == 0) {
    local_18 = (*(code *)PTR__objc_retain_00124190)(&cf_I___eN_ekcSR_);
  }
  else {
    IVar1 = hookedAPIs(param_1);
    IVar2 = objc_stub::allObjects(IVar1);
    self_00 = objc_stub::sortedArrayUsingSelector_(IVar2,PTR_s_compare__001414d0);
    IVar3 = objc_stub::componentsJoinedByString_(self_00,&cf_0);
    local_18 = NSString::stringWithFormat_((ID)self,&cf__c_);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(self_00);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  return local_18;
}

