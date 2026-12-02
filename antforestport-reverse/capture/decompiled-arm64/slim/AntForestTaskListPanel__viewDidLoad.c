void AntForestTaskListPanel::viewDidLoad(ID param_1,SEL param_2)
{
  local_68 = PTR_AntForestTaskListPanel_001419c8;
  local_70 = param_1;
  local_60 = param_2;
  local_58 = param_1;
  UIViewController::viewDidLoad((ID)&local_70,PTR_s_viewDidLoad_001414b8);
  objc_stub::setTitle_(local_58,&cf_NRnUS);
  IVar1 = UIColor::systemGroupedBackgroundColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  IVar2 = objc_stub::view(local_58);
  objc_stub::setBackgroundColor_(IVar2,IVar1);
  IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIBarButtonItem_00141788);
  IVar1 = UIBarButtonItem::initWithTitle_style_target_action_
                    (IVar1,&cf_V,0,local_58,PTR_s_close_00141528);
  IVar2 = objc_stub::navigationItem(local_58);
  objc_stub::setLeftBarButtonItem_(IVar2,IVar1);
  local_50 = uVar3;
  local_48 = uVar4;
  local_40 = uVar5;
  local_38 = uVar6;
  IVar1 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_50,5);
  objc_stub::setLevels_(local_58);
  objc_stub::setLevelTitles_(local_58,&PTR__OBJC_CLASS___NSConstantArray_00138d70);
  IVar1 = _objc_alloc(PTR__OBJC_CLASS___UITableView_00141720);
  IVar2 = objc_stub::view(local_58);
  objc_stub::bounds(IVar2);
  IVar1 = UITableView::initWithFrame_style_(IVar1,extraout_d0,in_d1,in_d2,in_d3,2);
  UITableView::setAutoresizingMask_(IVar1,0x12);
  UITableView::setDataSource_(IVar1,local_58);
  UITableView::setDelegate_(IVar1,local_58);
  IVar2 = UIColor::clearColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  UITableView::setBackgroundColor_(IVar1);
  IVar2 = objc_stub::view(local_58);
  objc_stub::addSubview_(IVar2,IVar1);
  objc_stub::setTableView_(local_58,IVar1);
  }
  return;
}