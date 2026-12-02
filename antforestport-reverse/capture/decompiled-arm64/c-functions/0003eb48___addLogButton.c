
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void _addLogButton(ID param_1,byte param_2)

{
  undefined1 uVar1;
  undefined *self;
  bool bVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  undefined8 uVar7;
  ulong uVar8;
  long lVar9;
  float extraout_s0;
  float extraout_s0_00;
  double dVar10;
  double extraout_d0;
  undefined8 uVar11;
  double dVar12;
  double dVar13;
  double dVar14;
  undefined8 uVar15;
  double dVar16;
  ID local_250;
  undefined *local_150;
  undefined4 local_148;
  undefined4 local_144;
  code *local_140;
  undefined *local_138;
  undefined8 local_130;
  ID local_128;
  undefined8 local_120;
  double dStack_118;
  double local_110;
  double dStack_108;
  undefined8 local_f0;
  double local_e8;
  undefined8 local_e0;
  undefined8 local_d0;
  double local_c8;
  undefined8 local_c0;
  undefined8 local_b8;
  double dStack_b0;
  double local_a8;
  double dStack_a0;
  ID local_98;
  byte local_89;
  ID local_88;
  ID local_80;
  ID local_78;
  undefined1 local_69;
  ID local_68;
  ID local_60;
  byte local_51;
  ID local_50;
  byte local_41;
  ID local_40;
  ID local_38;
  byte local_29;
  ID local_28;
  
  local_29 = param_2;
  local_28 = param_1;
  IVar3 = objc_stub::view(param_1);
  (*(code *)PTR__objc_release_00124188)();
  if (IVar3 != 0) {
    IVar3 = objc_stub::view(local_28);
    local_38 = objc_stub::window(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    if (local_38 == 0) {
      IVar4 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
      IVar5 = UIApplication::keyWindow(IVar4);
      IVar3 = local_38;
      local_38 = IVar5;
      (*(code *)PTR__objc_release_00124188)(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar4);
    }
    local_41 = 0;
    local_51 = 0;
    bVar2 = false;
    if (local_38 == 0) {
      local_40 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
      local_41 = 1;
      local_50 = UIApplication::windows(local_40);
      local_51 = 1;
      IVar3 = UIApplication::count(local_50);
      bVar2 = IVar3 != 0;
    }
    if ((local_51 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_50);
    }
    if ((local_41 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_40);
    }
    if (bVar2) {
      IVar4 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
      IVar5 = UIApplication::windows(IVar4);
      IVar6 = UIApplication::firstObject(IVar5);
      IVar3 = local_38;
      local_38 = IVar6;
      (*(code *)PTR__objc_release_00124188)(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar4);
    }
    local_60 = 0;
    if (local_38 != 0) {
      IVar4 = objc_stub::viewWithTag_(local_38,&DAT_000e5c94);
      IVar3 = local_60;
      local_60 = IVar4;
      (*(code *)PTR__objc_release_00124188)(IVar3);
    }
    local_69 = 0;
    bVar2 = false;
    uVar1 = local_60 == 0;
    if ((bool)uVar1) {
      local_68 = objc_stub::view(local_28);
      bVar2 = local_68 != 0;
      local_69 = uVar1;
      (*(code *)PTR__objc_release_00124188)(local_68);
      uVar1 = local_69;
    }
    local_69 = uVar1;
    if (bVar2) {
      IVar4 = objc_stub::view(local_28);
      IVar5 = objc_stub::viewWithTag_(IVar4,&DAT_000e5c94);
      IVar3 = local_60;
      local_60 = IVar5;
      (*(code *)PTR__objc_release_00124188)(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar4);
    }
    if (local_60 == 0) {
      _objc_opt_class(local_28);
      local_78 = _NSStringFromClass();
      IVar3 = local_28;
      uVar7 = _NSClassFromString(&cf_H5WebViewController);
      uVar8 = _objc_opt_isKindOfClass(IVar3,uVar7);
      if ((((uVar8 & 1) != 0) ||
          (IVar3 = objc_stub::containsString_(local_78,&cf_Launcher), (IVar3 & 1) != 0)) ||
         (IVar3 = objc_stub::isEqualToString_(local_78,&cf_DTViewController), (IVar3 & 1) != 0)) {
        local_89 = 0;
        bVar2 = local_38 == 0;
        if (bVar2) {
          local_250 = objc_stub::view(local_28);
          local_88 = local_250;
        }
        else {
          local_250 = local_38;
        }
        local_89 = bVar2;
        local_80 = (*(code *)PTR__objc_retain_00124190)(local_250);
        if ((local_89 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_88);
        }
        local_98 = UIButton::buttonWithType_((ID)PTR__OBJC_CLASS___UIButton_001416e0,1);
        UIButton::setTag_(local_98,_AntForestButtonTag);
        IVar3 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
        objc_stub::setTintColor_(local_98);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        uVar7 = DAT_000ec398;
        dVar13 = DAT_000ec3b8;
        uVar15 = DAT_000ec3b0;
        IVar3 = UIColor::colorWithRed_green_blue_alpha_
                          ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec300);
        objc_stub::setBackgroundColor_(local_98);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        IVar3 = objc_stub::layer(local_98);
        objc_stub::setCornerRadius_(IVar3,0x4038000000000000);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        IVar3 = UIColor::blackColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
        _objc_retainAutorelease();
        IVar4 = UIColor::CGColor(IVar3);
        IVar5 = objc_stub::layer(local_98);
        objc_stub::setShadowColor_(IVar5,IVar4);
        (*(code *)PTR__objc_release_00124188)(IVar5);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        IVar3 = objc_stub::layer(local_98);
        objc_stub::setShadowOpacity_(IVar3,0x3e4ccccd);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        IVar3 = objc_stub::layer(local_98);
        objc_stub::setShadowRadius_(IVar3,0x4020000000000000);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        objc_stub::bounds(local_80);
        uVar11 = 0x4050000000000000;
        dVar10 = dVar13 - 64.0;
        local_d0 = uVar7;
        local_c8 = dVar13;
        local_c0 = uVar15;
        objc_stub::safeAreaInsets(local_80);
        dVar12 = extraout_d0 + 160.0;
        dVar16 = 48.0;
        dVar14 = 48.0;
        local_f0 = uVar11;
        local_e8 = dVar13;
        local_e0 = uVar15;
        local_120 = _CGRectMake(dVar10);
        dStack_118 = dVar12;
        local_110 = dVar14;
        dStack_108 = dVar16;
        local_b8 = local_120;
        dStack_b0 = dVar12;
        local_a8 = dVar14;
        dStack_a0 = dVar16;
        objc_stub::setFrame_(local_98,local_120);
        objc_stub::setAutoresizingMask_(local_98,0x21);
        local_128 = UIImage::systemImageNamed_((ID)PTR__OBJC_CLASS___UIImage_00141758,&cf_leaf_fill)
        ;
        objc_stub::setImage_forState_(local_98,local_128,0);
        objc_stub::addSubview_(local_80,local_98);
        IVar3 = local_98;
        self = PTR__OBJC_CLASS___UIAction_001416d8;
        local_150 = PTR___NSConcreteStackBlock_00124210;
        local_148 = 0xc2000000;
        local_144 = 0;
        local_140 = ___addLogButton_block_invoke;
        local_138 = &___block_descriptor_40_e8_32s_e18_v16__0__UIAction_8l;
        local_130 = (*(code *)PTR__objc_retain_00124190)(local_98);
        IVar4 = UIAction::actionWithHandler_((ID)self,&local_150);
        objc_stub::addAction_forControlEvents_(IVar3,IVar4,0x40);
        (*(code *)PTR__objc_release_00124188)(IVar4);
        IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
        NSUserDefaults::floatForKey_(IVar3,&cf_AntForestButtonX);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
        NSUserDefaults::floatForKey_(IVar3,&cf_AntForestButtonY);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        if ((0.0 < (double)extraout_s0) && (0.0 < (double)extraout_s0_00)) {
          objc_stub::bounds(local_80);
          objc_stub::bounds(local_80);
          dVar16 = (double)extraout_s0_00 * dVar16;
          uVar7 = _CGPointMake((double)extraout_s0 * dVar14);
          objc_stub::setCenter_(local_98,uVar7,dVar16);
        }
        uVar7 = _objc_opt_class(local_80);
        lVar9 = _class_getInstanceMethod(uVar7,PTR_s_antforestHandlePan__00141630);
        if (lVar9 == 0) {
          _class_addMethod(uVar7,PTR_s_antforestHandlePan__00141630,_handleButtonPan,"v@:@");
        }
        IVar3 = _objc_alloc(PTR__OBJC_CLASS___UIPanGestureRecognizer_001418b0);
        IVar3 = UIPanGestureRecognizer::initWithTarget_action_
                          (IVar3,local_80,PTR_s_antforestHandlePan__00141630);
        objc_stub::addGestureRecognizer_(local_98,IVar3);
        _NSLog(&cf__);
        if ((local_29 & 1) == 0) {
          _setButtonCollapsed(local_98,0,0);
        }
        else {
          _scheduleButtonCollapse(local_98);
        }
      }
    }
    else if ((local_29 & 1) != 0) {
      _expandButton(local_60);
      _scheduleButtonCollapse(local_60);
    }
  }
  return;
}

