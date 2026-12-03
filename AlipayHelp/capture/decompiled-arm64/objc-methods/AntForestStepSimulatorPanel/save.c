
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestStepSimulatorPanel::save(ID param_1,SEL param_2)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  
  IVar2 = minField(param_1);
  IVar3 = objc_stub::text(IVar2);
  IVar4 = objc_stub::integerValue(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = maxField(param_1);
  IVar3 = objc_stub::text(IVar2);
  IVar5 = objc_stub::integerValue(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  if ((((long)IVar4 < 1) || ((long)IVar5 < (long)IVar4)) || (1000000 < (long)IVar5)) {
    IVar2 = UIAlertController::alertControllerWithTitle_message_preferredStyle_
                      ((ID)PTR__OBJC_CLASS___UIAlertController_00141770,&cf_VeHe,&cf_eQ,1);
    IVar3 = UIAlertAction::actionWithTitle_style_handler_
                      ((ID)PTR__OBJC_CLASS___UIAlertAction_00141780,&cf_wSN,0);
    UIAlertController::addAction_(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    objc_stub::presentViewController_animated_completion_(param_1,IVar2,1,0);
  }
  else {
    IVar2 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
    bVar1 = AFStepSimulator::enabled(IVar2);
    IVar3 = modeControl(param_1);
    IVar6 = objc_stub::selectedSegmentIndex(IVar3);
    AFStepSimulator::updateEnabled_minStep_maxStep_mode_(IVar2,bVar1,IVar4,IVar5,IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    refreshStatus(param_1);
    IVar2 = UIAlertController::alertControllerWithTitle_message_preferredStyle_
                      ((ID)PTR__OBJC_CLASS___UIAlertController_00141770,&cf_OX_bR,
                       &cfstringStruct_001259d8,1);
    IVar3 = UIAlertAction::actionWithTitle_style_handler_
                      ((ID)PTR__OBJC_CLASS___UIAlertAction_00141780,&cf__Yv,0);
    UIAlertController::addAction_(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    objc_stub::presentViewController_animated_completion_(param_1,IVar2,1,0);
  }
  return;
}

