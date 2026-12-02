
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestTaskListPanel::viewDidLoad(ID param_1,SEL param_2)

{
  ID IVar1;
  ID IVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 extraout_d0;
  undefined8 in_d1;
  undefined8 in_d2;
  undefined8 in_d3;
  ID local_70;
  undefined *local_68;
  SEL local_60;
  ID local_58;
  undefined8 local_50;
  undefined8 local_48;
  undefined8 local_40;
  undefined8 local_38;
  undefined8 local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_68 = PTR_AntForestTaskListPanel_001419c8;
  local_70 = param_1;
  local_60 = param_2;
  local_58 = param_1;
  UIViewController::viewDidLoad((ID)&local_70,PTR_s_viewDidLoad_001414b8);
  objc_stub::setTitle_(local_58,&cf_NRnUS);
  IVar1 = UIColor::systemGroupedBackgroundColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  IVar2 = objc_stub::view(local_58);
  objc_stub::setBackgroundColor_(IVar2,IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIBarButtonItem_00141788);
  IVar1 = UIBarButtonItem::initWithTitle_style_target_action_
                    (IVar1,&cf_V,0,local_58,PTR_s_close_00141528);
  IVar2 = objc_stub::navigationItem(local_58);
  objc_stub::setLeftBarButtonItem_(IVar2,IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  uVar3 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001388f0);
  uVar4 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001389c8);
  uVar5 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138a58);
  uVar6 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138cb0);
  local_30 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138d58);
  local_50 = uVar3;
  local_48 = uVar4;
  local_40 = uVar5;
  local_38 = uVar6;
  IVar1 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_50,5);
  objc_stub::setLevels_(local_58);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  objc_stub::setLevelTitles_(local_58,&PTR__OBJC_CLASS___NSConstantArray_00138d70);
  IVar1 = _objc_alloc(PTR__OBJC_CLASS___UITableView_00141720);
  IVar2 = objc_stub::view(local_58);
  objc_stub::bounds(IVar2);
  IVar1 = UITableView::initWithFrame_style_(IVar1,extraout_d0,in_d1,in_d2,in_d3,2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  UITableView::setAutoresizingMask_(IVar1,0x12);
  UITableView::setDataSource_(IVar1,local_58);
  UITableView::setDelegate_(IVar1,local_58);
  IVar2 = UIColor::clearColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  UITableView::setBackgroundColor_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = objc_stub::view(local_58);
  objc_stub::addSubview_(IVar2,IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  objc_stub::setTableView_(local_58,IVar1);
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

