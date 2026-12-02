
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestGoddessPanel::openSettings(ID param_1,SEL param_2)

{
  undefined8 uVar1;
  ID IVar2;
  
  uVar1 = _objc_alloc_init(PTR_AntForestGoddessSettingsPanel_00141850);
  IVar2 = _objc_alloc(PTR__OBJC_CLASS___UINavigationController_001417f8);
  IVar2 = UINavigationController::initWithRootViewController_(IVar2,uVar1);
  UINavigationController::setModalPresentationStyle_(IVar2,1);
  objc_stub::presentViewController_animated_completion_(param_1,IVar2,1);
  return;
}

