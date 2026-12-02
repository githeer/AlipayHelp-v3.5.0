
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestGoddessPanel::confirmClearLogs(ID param_1,SEL param_2)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  undefined *local_58;
  undefined4 local_50;
  undefined4 local_4c;
  code *local_48;
  undefined *local_40;
  undefined1 auStack_38 [8];
  undefined1 auStack_30 [8];
  ID local_28;
  SEL local_20;
  ID local_18;
  
  local_20 = param_2;
  local_18 = param_1;
  IVar1 = UIAlertController::alertControllerWithTitle_message_preferredStyle_
                    ((ID)PTR__OBJC_CLASS___UIAlertController_00141770,&cf_nzze_,&cf_SnLU__);
  local_28 = IVar1;
  IVar2 = UIAlertAction::actionWithTitle_style_handler_
                    ((ID)PTR__OBJC_CLASS___UIAlertAction_00141780,&cf_Sm,1,0);
  UIAlertController::addAction_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  _objc_initWeak(auStack_30,local_18);
  IVar1 = local_28;
  self = PTR__OBJC_CLASS___UIAlertAction_00141780;
  local_58 = PTR___NSConcreteStackBlock_00124210;
  local_50 = 0xc2000000;
  local_4c = 0;
  local_48 = ___41__AntForestGoddessPanel_confirmClearLogs__block_invoke;
  local_40 = &___block_descriptor_40_e8_32w_e23_v16__0__UIAlertAction_8l;
  _objc_copyWeak(auStack_38,auStack_30);
  IVar2 = UIAlertAction::actionWithTitle_style_handler_((ID)self,&cf_nzz,2,&local_58);
  objc_stub::addAction_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  objc_stub::presentViewController_animated_completion_(local_18,local_28,1,0);
  _objc_destroyWeak(auStack_38);
  _objc_destroyWeak(auStack_30);
  return;
}

