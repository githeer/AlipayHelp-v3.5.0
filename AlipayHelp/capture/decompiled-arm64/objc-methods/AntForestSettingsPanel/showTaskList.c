
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestSettingsPanel::showTaskList(ID param_1,SEL param_2)

{
  undefined8 uVar1;
  ID IVar2;
  
  uVar1 = _objc_alloc_init(PTR_AntForestTaskListPanel_001417f0);
  IVar2 = objc_stub::navigationController(param_1);
  (*(code *)PTR__objc_release_00124188)();
  if (IVar2 == 0) {
    IVar2 = _objc_alloc(PTR__OBJC_CLASS___UINavigationController_001417f8);
    IVar2 = UINavigationController::initWithRootViewController_(IVar2,uVar1);
    UINavigationController::setModalPresentationStyle_(IVar2,1);
    objc_stub::presentViewController_animated_completion_(param_1,IVar2,1);
  }
  else {
    IVar2 = objc_stub::navigationController(param_1);
    objc_stub::pushViewController_animated_(IVar2,uVar1,1);
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  return;
}

