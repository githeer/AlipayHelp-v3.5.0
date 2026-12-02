
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestLogPanel::clearLogs(ID param_1,SEL param_2)

{
  undefined *puVar1;
  undefined *puVar2;
  ID IVar3;
  ID IVar4;
  ID self;
  undefined8 uVar5;
  double in_d2;
  undefined8 uVar6;
  double in_d3;
  undefined8 uVar7;
  undefined *local_88;
  undefined4 local_80;
  undefined4 local_7c;
  code *local_78;
  undefined *local_70;
  undefined8 local_68;
  undefined *local_60;
  undefined4 local_58;
  undefined4 local_54;
  code *local_50;
  undefined *local_48;
  undefined8 local_40;
  ID local_38;
  SEL local_30;
  ID local_28;
  
  local_30 = param_2;
  local_28 = param_1;
  IVar3 = UIAlertController::alertControllerWithTitle_message_preferredStyle_
                    ((ID)PTR__OBJC_CLASS___UIAlertController_00141770,&cf_nty,&cf_b_);
  puVar2 = PTR__OBJC_CLASS___UIAlertAction_00141780;
  puVar1 = PTR___NSConcreteStackBlock_00124210;
  local_60 = PTR___NSConcreteStackBlock_00124210;
  local_58 = 0xc2000000;
  local_54 = 0;
  local_50 = ___30__AntForestLogPanel_clearLogs__block_invoke;
  local_48 = &___block_descriptor_40_e8_32s_e23_v16__0__UIAlertAction_8l;
  local_38 = IVar3;
  local_40 = (*(code *)PTR__objc_retain_00124190)(local_28);
  IVar4 = UIAlertAction::actionWithTitle_style_handler_((ID)puVar2,&cf_NnzzLe_OYuNe_,0,&local_60);
  UIAlertController::addAction_(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar3 = local_38;
  puVar2 = PTR__OBJC_CLASS___UIAlertAction_00141780;
  local_88 = puVar1;
  local_80 = 0xc2000000;
  local_7c = 0;
  local_78 = ___30__AntForestLogPanel_clearLogs__block_invoke_2;
  local_70 = &___block_descriptor_40_e8_32s_e23_v16__0__UIAlertAction_8l;
  local_68 = (*(code *)PTR__objc_retain_00124190)(local_28);
  IVar4 = UIAlertAction::actionWithTitle_style_handler_
                    ((ID)puVar2,&cfstringStruct_001279f8,2,&local_88);
  objc_stub::addAction_(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar3 = local_38;
  IVar4 = UIAlertAction::actionWithTitle_style_handler_
                    ((ID)PTR__OBJC_CLASS___UIAlertAction_00141780,&cf_Sm,1,0);
  objc_stub::addAction_(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar3 = objc_stub::popoverPresentationController(local_38);
  (*(code *)PTR__objc_release_00124188)();
  if (IVar3 != 0) {
    IVar3 = objc_stub::view(local_28);
    IVar4 = objc_stub::popoverPresentationController(local_38);
    objc_stub::setSourceView_(IVar4,IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = objc_stub::view(local_28);
    objc_stub::bounds(IVar3);
    IVar4 = objc_stub::view(local_28);
    objc_stub::bounds(IVar4);
    in_d3 = in_d3 / 2.0;
    uVar7 = 0x3ff0000000000000;
    uVar6 = 0x3ff0000000000000;
    uVar5 = _CGRectMake(in_d2 / 2.0);
    self = objc_stub::popoverPresentationController(local_38);
    objc_stub::setSourceRect_(self,uVar5,in_d3,uVar6,uVar7);
    (*(code *)PTR__objc_release_00124188)(self);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  objc_stub::presentViewController_animated_completion_(local_28,local_38,1);
  return;
}

