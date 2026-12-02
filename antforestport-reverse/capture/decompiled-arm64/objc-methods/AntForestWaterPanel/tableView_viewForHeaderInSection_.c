
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestWaterPanel::tableView_viewForHeaderInSection_
             (ID param_1,SEL param_2,ID param_3,long_long param_4)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  double in_d2;
  undefined8 uVar9;
  undefined8 uVar10;
  
  IVar2 = _objc_alloc(PTR__OBJC_CLASS___UIView_00141700);
  objc_stub::bounds(param_3);
  uVar7 = _CGRectMake(0);
  IVar2 = UIView::initWithFrame_(IVar2,uVar7);
  IVar3 = _objc_alloc(PTR__OBJC_CLASS___UILabel_001416b0);
  UIView::bounds(IVar2);
  in_d2 = in_d2 - 110.0;
  uVar8 = 0x401c000000000000;
  uVar7 = _CGRectMake(0x4034000000000000);
  IVar3 = UILabel::initWithFrame_(IVar3,uVar7,uVar8);
  UILabel::setAutoresizingMask_(IVar3,2);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar5 = AntForestManager::waterFriendIds(IVar4);
  objc_stub::count(IVar5);
  IVar6 = NSString::stringWithFormat_((ID)puVar1,&cf__YSRh_);
  UILabel::setText_(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  puVar1 = PTR__UIFontWeightSemibold_00124078;
  IVar4 = UIFont::systemFontOfSize_weight_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402e000000000000)
  ;
  UILabel::setFont_(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  UILabel::setTextColor_(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = UIButton::buttonWithType_((ID)PTR__OBJC_CLASS___UIButton_001416e0);
  UIView::bounds(IVar2);
  uVar8 = 0x4010000000000000;
  uVar9 = 0x4051000000000000;
  uVar10 = 0x4042000000000000;
  uVar7 = _CGRectMake(in_d2 - 84.0);
  UIButton::setFrame_(IVar4,uVar7,uVar8,uVar9,uVar10);
  UIButton::setAutoresizingMask_(IVar4,1);
  UIButton::setTitle_forState_(IVar4,&cf_7Re,0);
  IVar5 = UIFont::systemFontOfSize_weight_
                    ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402c000000000000,*(undefined8 *)puVar1)
  ;
  IVar6 = UIButton::titleLabel(IVar4);
  UIButton::setFont_(IVar6,IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  UIButton::addTarget_action_forControlEvents_(IVar4,param_1,PTR_s_refreshFriends_00141510,0x40);
  UIView::addSubview_(IVar2,IVar3);
  UIView::addSubview_(IVar2,IVar4);
  IVar2 = (*(code *)PTR__objc_retain_00124190)(IVar2);
  return IVar2;
}

