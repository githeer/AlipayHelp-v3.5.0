void AntForestGoddessSettingsPanel::viewDidLoad(ID param_1,SEL param_2)
{
  objc_stub::setTitle_(param_1,&cfstringStruct_00126db8);
  IVar1 = UIColor::systemGroupedBackgroundColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  IVar2 = objc_stub::view(param_1);
  objc_stub::setBackgroundColor_(IVar2,IVar1);
  IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIBarButtonItem_00141788);
  IVar1 = UIBarButtonItem::initWithTitle_style_target_action_
                    (IVar1,&cf_V,0,param_1,PTR_s_goddessClose_00141628);
  IVar2 = objc_stub::navigationItem(param_1);
  objc_stub::setLeftBarButtonItem_(IVar2,IVar1);
  setSections_(param_1,0x139148);
  IVar1 = _objc_alloc(PTR__OBJC_CLASS___UITableView_00141720);
  IVar2 = objc_stub::view(param_1);
  objc_stub::bounds(IVar2);
  IVar1 = UITableView::initWithFrame_style_(IVar1,extraout_d0,in_d1,in_d2,in_d3,2);
  setTable_(param_1,IVar1);
  IVar1 = table(param_1);
  objc_stub::setAutoresizingMask_(IVar1,0x12);
  IVar1 = table(param_1);
  objc_stub::setDataSource_(IVar1,param_1);
  IVar1 = table(param_1);
  objc_stub::setDelegate_(IVar1,param_1);
  IVar1 = objc_stub::view(param_1);
  IVar2 = table(param_1);
  objc_stub::addSubview_(IVar1);
  return;
}