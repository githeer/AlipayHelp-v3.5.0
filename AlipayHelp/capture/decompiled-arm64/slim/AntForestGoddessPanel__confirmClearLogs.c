void AntForestGoddessPanel::confirmClearLogs(ID param_1,SEL param_2)
{
  local_20 = param_2;
  local_18 = param_1;
  IVar1 = UIAlertController::alertControllerWithTitle_message_preferredStyle_
                    ((ID)PTR__OBJC_CLASS___UIAlertController_00141770,&cf_nzze_,&cf_SnLU__);
  local_28 = IVar1;
  IVar2 = UIAlertAction::actionWithTitle_style_handler_
                    ((ID)PTR__OBJC_CLASS___UIAlertAction_00141780,&cf_Sm,1,0);
  UIAlertController::addAction_(IVar1);
  IVar1 = local_28;
  self = PTR__OBJC_CLASS___UIAlertAction_00141780;
  local_58 = PTR___NSConcreteStackBlock_00124210;
  local_50 = 0xc2000000;
  local_48 = ___41__AntForestGoddessPanel_confirmClearLogs__block_invoke;
  local_40 = &___block_descriptor_40_e8_32w_e23_v16__0__UIAlertAction_8l;
  IVar2 = UIAlertAction::actionWithTitle_style_handler_((ID)self,&cf_nzz,2,&local_58);
  objc_stub::addAction_(IVar1);
  objc_stub::presentViewController_animated_completion_(local_18,local_28,1,0);
  return;
}