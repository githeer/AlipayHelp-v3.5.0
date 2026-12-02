
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestWaterPanel::confirmStart(ID param_1,SEL param_2)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  ID self;
  
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar3 = AntForestManager::waterFriendIds(IVar2);
  objc_stub::count(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  AntForestManager::waterGrams(IVar2);
  puVar1 = PTR__OBJC_CLASS___UIAlertController_00141770;
  IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__);
  self = UIAlertController::alertControllerWithTitle_message_preferredStyle_((ID)puVar1,&cf_nx);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar3 = UIAlertAction::actionWithTitle_style_handler_
                    ((ID)PTR__OBJC_CLASS___UIAlertAction_00141780,&cf_Sm,1);
  UIAlertController::addAction_(self);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  puVar1 = PTR__OBJC_CLASS___UIAlertAction_00141780;
  (*(code *)PTR__objc_retain_00124190)(IVar2);
  IVar2 = UIAlertAction::actionWithTitle_style_handler_((ID)puVar1,&cf___,2);
  UIAlertController::addAction_(self);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  objc_stub::presentViewController_animated_completion_(param_1,self,1,0);
  return;
}

