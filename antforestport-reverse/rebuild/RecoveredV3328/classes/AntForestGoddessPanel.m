// AFP33 v3.3.28-ci recovered implementation (GPLv3)
// 28 selectors recovered; stubs are structural placeholders.
#import "AntForestGoddessPanel.h"

@implementation AntForestGoddessPanel

- (void)viewDidLoad {
    // AFP33 L3 | addr 0x28540 | AntForestGoddessPanel -[viewDidLoad]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/viewDidLoad.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Restarted to delay deadcode elimination for space: stack */
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestGoddessPanel::viewDidLoad(ID param_1,SEL param_2)
    //
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   ID IVar5;
    //   ID IVar6;
    //   ID IVar7;
    //   ID IVar8;
    //   ID self;
    //   ID IVar9;
    //   ID IVar10;
    //   ID IVar11;
    //   ID IVar12;
    //   ID IVar13;
    //   ID IVar14;
    //   ID IVar15;
    //   ID IVar16;
    //   ID IVar17;
    //   ID IVar18;
    //   ID IVar19;
    //   ID IVar20;
    //   ID IVar21;
    //   ID IVar22;
    //   ID IVar23;
    //   ID self_00;
    //   ID IVar24;
    //   ID IVar25;
    //   ID self_01;
    //   ID IVar26;
    //   ID IVar27;
    //   ID self_02;
    //   ID IVar28;
    //   ID IVar29;
    //   ID self_03;
    //   ID IVar30;
    //   ID IVar31;
    //   ID self_04;
    //   ID IVar32;
    //   ID self_05;
    //   ID IVar33;
    //   ID IVar34;
    //   ID self_06;
    //   ID IVar35;
    //   ID self_07;
    //   ID IVar36;
    //   ID IVar37;
    //   ID IVar38;
    //   ID self_08;
    //   ID self_09;
    //   ID self_10;
    //   ID IVar39;
    //   ID IVar40;
    //   ID self_11;
    //   ID self_12;
    //   ID self_13;
    //   ID IVar41;
    //   ID IVar42;
    //   ID self_14;
    //   ID self_15;
    //   ID IVar43;
    //   ID self_16;
    //   ID self_17;
    //   ID self_18;
    //   ID IVar44;
    //   ID IVar45;
    //   ID self_19;
    //   ID self_20;
    //   ID self_21;
    //   ID IVar46;
    //   ID IVar47;
    //   ID self_22;
    //   ID self_23;
    //   ID self_24;
    //   ID IVar48;
    //   ID IVar49;
    //   ID self_25;
    //   ID self_26;
    //   ID self_27;
    //   ID IVar50;
    //   ID IVar51;
    //   ID IVar52;
    //   undefined8 uVar53;
    //   undefined8 uVar54;
    //   undefined8 local_340;
    //   ulong local_230;
    //   ulong local_1d0;
    //   ID local_138;
    //   undefined *local_130;
    //   SEL local_128;
    //   ID local_120;
    //   ID local_118;
    //   ID local_110;
    //   ID local_108;
    //   ID local_100;
    //   ID local_f8;
    //   ID local_f0;
    //   ID local_e8;
    //   ID local_e0;
    //   ID local_d8;
    //   ID local_d0;
    //   ID local_c8;
    //   ID local_c0;
    //   ID local_b8;
    //   ID local_b0;
    //   ID local_a8;
    //   ID local_a0;
    //   ID local_98;
    //   ID local_90;
    //   ID local_88;
    //   ID local_80;
    //   ID local_78;
    //   ID local_70;
    //   ID local_68;
    //   ID local_60;
    //   ID local_58;
    //   ID local_50;
    //   ID local_48;
    //   ID local_40;
    //   ID local_38;
    //   ID local_30;
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   local_130 = PTR_AntForestGoddessPanel_001419e8;
    //   local_138 = param_1;
    //   local_128 = param_2;
    //   local_120 = param_1;
    //   UIViewController::viewDidLoad((ID)&local_138,PTR_s_viewDidLoad_001414b8);
    //   IVar2 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   IVar3 = objc_stub::view(local_120);
    //   objc_stub::setBackgroundColor_(IVar3,IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar3);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   IVar2 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
    //   objc_stub::setLogs_(local_120);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   IVar2 = _objc_alloc_init(PTR__OBJC_CLASS___UIView_00141700);
    //   UIView::setTranslatesAutoresizingMaskIntoConstraints_(IVar2,0);
    //   IVar3 = CAGradientLayer::layer((ID)PTR__OBJC_CLASS___CAGradientLayer_00141838);
    //   local_340 = 0;
    //   IVar4 = UIColor::colorWithRed_green_blue_alpha_
    //                     ((ID)PTR__OBJC_CLASS___UIColor_001416a8,0,DAT_000ec378,DAT_000ec370);
    //   _objc_retainAutorelease();
    //   local_38 = UIColor::CGColor(IVar4);
    //   IVar5 = UIColor::colorWithRed_green_blue_alpha_
    //                     ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec368,DAT_000ec360,DAT_000ec358,
    //                      0x3ff0000000000000);
    //   _objc_retainAutorelease();
    //   local_30 = UIColor::CGColor(IVar5);
    //   IVar6 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_38,2);
    //   CAGradientLayer::setColors_(IVar3);
    //   (*(code *)PTR__objc_release_00124188)(IVar6);
    //   (*(code *)PTR__objc_release_00124188)(IVar5);
    //   (*(code *)PTR__objc_release_00124188)(IVar4);
    //   uVar54 = local_340;
    //   uVar53 = _CGPointMake(0);
    //   CAGradientLayer::setStartPoint_(IVar3,uVar53,uVar54);
    //   uVar54 = _CGPointMake(0x3ff0000000000000);
    //   CAGradientLayer::setEndPoint_(IVar3,uVar54,local_340);
    //   IVar4 = UIView::layer(IVar2);
    //   UIView::addSublayer_(IVar4,IVar3);
    //   (*(code *)PTR__objc_release_00124188)(IVar4);
    //   IVar3 = objc_stub::view(local_120);
    //   objc_stub::addSubview_(IVar3,IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar3);
    //   IVar3 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
    //   IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__eN__RKb);
    //   UILabel::setText_(IVar3);
    //   (*(code *)PTR__objc_release_00124188)(IVar4);
    //   IVar4 = UIFont::systemFontOfSize_weight_
    //                     ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402e000000000000,
    //                      *(undefined8 *)PTR__UIFontWeightSemibold_00124078);
    //   UILabel::setFont_(IVar3);
    //   (*(code *)PTR__objc_release_00124188)(IVar4);
    //   UILabel::setAdjustsFontSizeToFitWidth_(IVar3,1);
    //   UILabel::setMinimumScaleFactor_(IVar3,DAT_000ec278);
    //   IVar4 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   UILabel::setTextColor_(IVar3);
    //   (*(code *)PTR__objc_release_00124188)(IVar4);
    //   UILabel::setTranslatesAutoresizingMaskIntoConstraints_(IVar3,0);
    //   UIView::addSubview_(IVar2,IVar3);
    //   IVar4 = UIButton::buttonWithType_((ID)PTR__OBJC_CLASS___UIButton_001416e0);
    //   IVar5 = UIImage::systemImageNamed_((ID)PTR__OBJC_CLASS___UIImage_00141758,&cf_trash_fill);
    //   UIButton::setImage_forState_(IVar4);
    //   (*(code *)PTR__objc_release_00124188)(IVar5);
    //   IVar5 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   UIButton::setTintColor_(IVar4);
    //   (*(code *)PTR__objc_release_00124188)(IVar5);
    //   UIButton::setTranslatesAutoresizingMaskIntoConstraints_(IVar4,0);
    //   UIButton::addTarget_action_forControlEvents_(IVar4,local_120,PTR_s_confirmClearLogs_00141610);
    //   UIView::addSubview_(IVar2,IVar4);
    //   IVar5 = UIButton::buttonWithType_((ID)PTR__OBJC_CLASS___UIButton_001416e0,1);
    //   IVar6 = UIImage::systemImageNamed_((ID)PTR__OBJC_CLASS___UIImage_00141758,&cf_gearshape_fill);
    //   UIButton::setImage_forState_(IVar5,IVar6,0);
    //   (*(code *)PTR__objc_release_00124188)(IVar6);
    //   IVar6 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   UIButton::setTintColor_(IVar5);
    //   (*(code *)PTR__objc_release_00124188)(IVar6);
    //   UIButton::setTranslatesAutoresizingMaskIntoConstraints_(IVar5,0);
    //   UIButton::addTarget_action_forControlEvents_(IVar5,local_120,PTR_s_openSettings_001415e8,0x40);
    //   UIView::addSubview_(IVar2,IVar5);
    //   IVar6 = UIButton::buttonWithType_((ID)PTR__OBJC_CLASS___UIButton_001416e0,1);
    //   IVar7 = UIImage::systemImageNamed_((ID)PTR__OBJC_CLASS___UIImage_00141758,&cf_xmark);
    //   UIButton::setImage_forState_(IVar6,IVar7,0);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   UIButton::setTintColor_(IVar6);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   UIButton::setTranslatesAutoresizingMaskIntoConstraints_(IVar6,0);
    //   UIButton::addTarget_action_forControlEvents_(IVar6,local_120,PTR_s_closeSelf_001415f0,0x40);
    //   UIView::addSubview_(IVar2,IVar6);
    //   uVar54 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
    //   objc_stub::setStatLabel_(local_120);
    //   (*(code *)PTR__objc_release_00124188)(uVar54);
    //   IVar7 = objc_stub::statLabel(local_120);
    //   objc_stub::setTextAlignment_(IVar7,1);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = objc_stub::statLabel(local_120);
    //   objc_stub::setNumberOfLines_(IVar7,0);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = objc_stub::statLabel(local_120);
    //   objc_stub::setTranslatesAutoresizingMaskIntoConstraints_(IVar7,0);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = objc_stub::view(local_120);
    //   IVar8 = objc_stub::statLabel(local_120);
    //   objc_stub::addSubview_(IVar7);
    //   (*(code *)PTR__objc_release_00124188)(IVar8);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138e00);
    //   IVar8 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138e18);
    //   self = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
    //   local_1d0 = 0;
    //   while( true ) {
    //     IVar9 = NSConstantArray::count(IVar7);
    //     if (IVar9 <= local_1d0) break;
    //     IVar9 = UIButton::buttonWithType_((ID)PTR__OBJC_CLASS___UIButton_001416e0,0);
    //     IVar10 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //     UIButton::setBackgroundColor_(IVar9);
    //     (*(code *)PTR__objc_release_00124188)(IVar10);
    //     IVar10 = UIButton::layer(IVar9);
    //     UIButton::setCornerRadius_(IVar10,0x4028000000000000);
    //     (*(code *)PTR__objc_release_00124188)(IVar10);
    //     IVar10 = UIColor::blackColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //     _objc_retainAutorelease();
    //     IVar11 = UIColor::CGColor(IVar10);
    //     IVar12 = UIButton::layer(IVar9);
    //     UIButton::setShadowColor_(IVar12,IVar11);
    //     (*(code *)PTR__objc_release_00124188)(IVar12);
    //     (*(code *)PTR__objc_release_00124188)(IVar10);
    //     IVar10 = UIButton::layer(IVar9);
    //     UIButton::setShadowOpacity_(IVar10,0x3dcccccd);
    //     (*(code *)PTR__objc_release_00124188)(IVar10);
    //     IVar10 = UIButton::layer(IVar9);
    //     UIButton::setShadowRadius_(IVar10,0x4018000000000000);
    //     (*(code *)PTR__objc_release_00124188)(IVar10);
    //     uVar53 = 0x4000000000000000;
    //     uVar54 = _CGSizeMake(0);
    //     IVar10 = UIButton::layer(IVar9);
    //     UIButton::setShadowOffset_(IVar10,uVar54,uVar53);
    //     (*(code *)PTR__objc_release_00124188)(IVar10);
    //     UIButton::setTag_(IVar9,local_1d0);
    //     UIButton::setTranslatesAutoresizingMaskIntoConstraints_(IVar9,0);
    //     UIButton::addTarget_action_forControlEvents_(IVar9,local_120,PTR_s_tapLogButton__00141618,0x40);
    //     IVar10 = objc_stub::view(local_120);
    //     objc_stub::addSubview_(IVar10,IVar9);
    //     (*(code *)PTR__objc_release_00124188)(IVar10);
    //     IVar10 = _objc_alloc(PTR__OBJC_CLASS___UIImageView_001417a0);
    //     puVar1 = PTR__OBJC_CLASS___UIImage_00141758;
    //     IVar11 = NSConstantArray::objectAtIndexedSubscript_(IVar8,local_1d0);
    //     IVar12 = UIImage::systemImageNamed_((ID)puVar1);
    //     IVar10 = UIImageView::initWithImage_(IVar10);
    //     (*(code *)PTR__objc_release_00124188)(IVar12);
    //     (*(code *)PTR__objc_release_00124188)(IVar11);
    //     UIImageView::setContentMode_(IVar10);
    //     UIImageView::setTranslatesAutoresizingMaskIntoConstraints_(IVar10,0);
    //     IVar11 = UIImageView::widthAnchor(IVar10);
    //     IVar12 = UIImageView::constraintEqualToConstant_(IVar11);
    //     UIImageView::setActive_(IVar12,1);
    //     (*(code *)PTR__objc_release_00124188)(IVar12);
    //     (*(code *)PTR__objc_release_00124188)(IVar11);
    //     IVar11 = UIImageView::heightAnchor(IVar10);
    //     IVar12 = UIImageView::constraintEqualToConstant_(IVar11,0x403a000000000000);
    //     UIImageView::setActive_(IVar12,1);
    //     (*(code *)PTR__objc_release_00124188)(IVar12);
    //     (*(code *)PTR__objc_release_00124188)(IVar11);
    //     IVar11 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
    //     IVar12 = NSConstantArray::objectAtIndexedSubscript_(IVar7,local_1d0);
    //     UILabel::setText_(IVar11);
    //     (*(code *)PTR__objc_release_00124188)(IVar12);
    //     IVar12 = UIFont::systemFontOfSize_weight_
    //                        ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402a000000000000,
    //                         *(undefined8 *)PTR__UIFontWeightMedium_00124068);
    //     UILabel::setFont_(IVar11);
    //     (*(code *)PTR__objc_release_00124188)(IVar12);
    //     UILabel::setTextAlignment_(IVar11,1);
    //     UILabel::setTranslatesAutoresizingMaskIntoConstraints_(IVar11,0);
    //     IVar12 = _objc_alloc(PTR__OBJC_CLASS___UIStackView_00141718);
    //     local_48 = IVar10;
    //     local_40 = IVar11;
    //     IVar11 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_48);
    //     IVar12 = UIStackView::initWithArrangedSubviews_(IVar12);
    //     (*(code *)PTR__objc_release_00124188)(IVar11);
    //     UIStackView::setAxis_(IVar12,1);
    //     UIStackView::setAlignment_(IVar12,3);
    //     UIStackView::setSpacing_(IVar12,0x4022000000000000);
    //     UIStackView::setUserInteractionEnabled_(IVar12,0);
    //     UIStackView::setTranslatesAutoresizingMaskIntoConstraints_(IVar12,0);
    //     UIButton::addSubview_(IVar9,IVar12);
    //     puVar1 = PTR__OBJC_CLASS___NSLayoutConstraint_001416f0;
    //     IVar11 = UIStackView::centerXAnchor(IVar12);
    //     IVar13 = UIButton::centerXAnchor(IVar9);
    //     IVar14 = UIStackView::constraintEqualToAnchor_(IVar11);
    //     local_58 = IVar14;
    //     IVar12 = UIStackView::centerYAnchor(IVar12);
    //     IVar15 = UIButton::centerYAnchor(IVar9);
    //     IVar16 = UIStackView::constraintEqualToAnchor_(IVar12);
    //     local_50 = IVar16;
    //     IVar17 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_58,2);
    //     NSLayoutConstraint::activateConstraints_((ID)puVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar17);
    //     (*(code *)PTR__objc_release_00124188)(IVar16);
    //     (*(code *)PTR__objc_release_00124188)(IVar15);
    //     (*(code *)PTR__objc_release_00124188)(IVar12);
    //     (*(code *)PTR__objc_release_00124188)(IVar14);
    //     (*(code *)PTR__objc_release_00124188)(IVar13);
    //     (*(code *)PTR__objc_release_00124188)(IVar11);
    //     _objc_setAssociatedObject(IVar9,PTR_s_applyButtonHighlight_0013f590,IVar10,1);
    //     NSMutableArray::addObject_(self,IVar9);
    //     local_1d0 = local_1d0 + 1;
    //   }
    //   objc_stub::setButtons_(local_120,local_1d0 - IVar9,self);
    //   objc_stub::setLogCategory_(local_120,3);
    //   IVar7 = _objc_alloc(PTR__OBJC_CLASS___UITableView_00141720);
    //   IVar7 = UITableView::initWithFrame_style_
    //                     (IVar7,*(undefined8 *)PTR__CGRectZero_001240a8,
    //                      *(undefined8 *)(PTR__CGRectZero_001240a8 + 8),
    //                      *(undefined8 *)(PTR__CGRectZero_001240a8 + 0x10),
    //                      *(undefined8 *)(PTR__CGRectZero_001240a8 + 0x18));
    //   objc_stub::setLogTable_(local_120);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = local_120;
    //   IVar8 = objc_stub::logTable(local_120);
    //   objc_stub::setDataSource_(IVar8,IVar7);
    //   (*(code *)PTR__objc_release_00124188)(IVar8);
    //   uVar54 = *(undefined8 *)PTR__UITableViewAutomaticDimension_00124088;
    //   IVar7 = objc_stub::logTable(local_120);
    //   objc_stub::setRowHeight_(IVar7,uVar54);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = objc_stub::logTable(local_120);
    //   objc_stub::setEstimatedRowHeight_(IVar7,0x404b000000000000);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = objc_stub::logTable(local_120);
    //   objc_stub::setSeparatorStyle_(IVar7,0);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = UIColor::clearColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   IVar8 = objc_stub::logTable(local_120);
    //   objc_stub::setBackgroundColor_(IVar8,IVar7);
    //   (*(code *)PTR__objc_release_00124188)(IVar8);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = objc_stub::logTable(local_120);
    //   objc_stub::setTranslatesAutoresizingMaskIntoConstraints_(IVar7,0);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = objc_stub::view(local_120);
    //   IVar8 = objc_stub::logTable(local_120);
    //   objc_stub::addSubview_(IVar7);
    //   (*(code *)PTR__objc_release_00124188)(IVar8);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar7 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
    //   IVar8 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402a000000000000);
    //   UILabel::setFont_(IVar7);
    //   (*(code *)PTR__objc_release_00124188)(IVar8);
    //   IVar8 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   UILabel::setTextColor_(IVar7);
    //   (*(code *)PTR__objc_release_00124188)(IVar8);
    //   UILabel::setTextAlignment_(IVar7,1);
    //   UILabel::setNumberOfLines_(IVar7,0);
    //   UILabel::setHidden_(IVar7,1);
    //   UILabel::setTranslatesAutoresizingMaskIntoConstraints_(IVar7,0);
    //   IVar8 = objc_stub::view(local_120);
    //   objc_stub::addSubview_(IVar8,IVar7);
    //   (*(code *)PTR__objc_release_00124188)(IVar8);
    //   objc_stub::setEmptyLabel_(local_120,IVar7);
    //   puVar1 = PTR__OBJC_CLASS___NSLayoutConstraint_001416f0;
    //   IVar8 = UILabel::centerXAnchor(IVar7);
    //   IVar9 = objc_stub::logTable(local_120);
    //   IVar10 = objc_stub::centerXAnchor(IVar9);
    //   IVar11 = UILabel::constraintEqualToAnchor_(IVar8);
    //   local_78 = IVar11;
    //   IVar12 = UILabel::centerYAnchor(IVar7);
    //   IVar13 = objc_stub::logTable(local_120);
    //   IVar14 = objc_stub::centerYAnchor(IVar13);
    //   IVar15 = UILabel::constraintEqualToAnchor_(IVar12);
    //   local_70 = IVar15;
    //   IVar16 = UILabel::leadingAnchor(IVar7);
    //   IVar17 = objc_stub::view(local_120);
    //   IVar18 = objc_stub::leadingAnchor(IVar17);
    //   IVar19 = UILabel::constraintEqualToAnchor_constant_(IVar16,0x4040000000000000);
    //   local_68 = IVar19;
    //   IVar7 = UILabel::trailingAnchor(IVar7);
    //   IVar20 = objc_stub::view(local_120);
    //   IVar21 = objc_stub::trailingAnchor(IVar20);
    //   IVar22 = UILabel::constraintEqualToAnchor_constant_(IVar7,0xc040000000000000);
    //   local_60 = IVar22;
    //   IVar23 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_78,4);
    //   NSLayoutConstraint::activateConstraints_((ID)puVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar23);
    //   (*(code *)PTR__objc_release_00124188)(IVar22);
    //   (*(code *)PTR__objc_release_00124188)(IVar21);
    //   (*(code *)PTR__objc_release_00124188)(IVar20);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   (*(code *)PTR__objc_release_00124188)(IVar19);
    //   (*(code *)PTR__objc_release_00124188)(IVar18);
    //   (*(code *)PTR__objc_release_00124188)(IVar17);
    //   (*(code *)PTR__objc_release_00124188)(IVar16);
    //   (*(code *)PTR__objc_release_00124188)(IVar15);
    //   (*(code *)PTR__objc_release_00124188)(IVar14);
    //   (*(code *)PTR__objc_release_00124188)(IVar13);
    //   (*(code *)PTR__objc_release_00124188)(IVar12);
    //   (*(code *)PTR__objc_release_00124188)(IVar11);
    //   (*(code *)PTR__objc_release_00124188)(IVar10);
    //   (*(code *)PTR__objc_release_00124188)(IVar9);
    //   (*(code *)PTR__objc_release_00124188)(IVar8);
    //   puVar1 = PTR__OBJC_CLASS___NSLayoutConstraint_001416f0;
    //   IVar7 = UIView::topAnchor(IVar2);
    //   IVar8 = objc_stub::view(local_120);
    //   IVar9 = objc_stub::topAnchor(IVar8);
    //   IVar10 = UIView::constraintEqualToAnchor_(IVar7);
    //   local_118 = IVar10;
    //   IVar11 = UIView::leadingAnchor(IVar2);
    //   IVar12 = objc_stub::view(local_120);
    //   IVar13 = objc_stub::leadingAnchor(IVar12);
    //   IVar14 = UIView::constraintEqualToAnchor_(IVar11);
    //   local_110 = IVar14;
    //   IVar15 = UIView::trailingAnchor(IVar2);
    //   IVar16 = objc_stub::view(local_120);
    //   IVar17 = objc_stub::trailingAnchor(IVar16);
    //   IVar18 = UIView::constraintEqualToAnchor_(IVar15);
    //   local_108 = IVar18;
    //   IVar19 = UIView::bottomAnchor(IVar2);
    //   IVar20 = objc_stub::view(local_120);
    //   IVar21 = objc_stub::safeAreaLayoutGuide(IVar20);
    //   IVar22 = objc_stub::topAnchor(IVar21);
    //   IVar23 = UIView::constraintEqualToAnchor_constant_(IVar19,0x4048000000000000);
    //   local_100 = IVar23;
    //   self_00 = UILabel::leadingAnchor(IVar3);
    //   IVar24 = UIView::leadingAnchor(IVar2);
    //   IVar25 = UILabel::constraintEqualToAnchor_constant_(self_00);
    //   local_f8 = IVar25;
    //   self_01 = UILabel::bottomAnchor(IVar3);
    //   IVar26 = UIView::bottomAnchor(IVar2);
    //   IVar27 = UILabel::constraintEqualToAnchor_constant_(self_01,0xc028000000000000);
    //   local_f0 = IVar27;
    //   self_02 = UIButton::trailingAnchor(IVar6);
    //   IVar28 = UIView::trailingAnchor(IVar2);
    //   IVar29 = UIButton::constraintEqualToAnchor_constant_(self_02);
    //   local_e8 = IVar29;
    //   self_03 = UIButton::centerYAnchor(IVar6);
    //   IVar30 = UILabel::centerYAnchor(IVar3);
    //   IVar31 = UIButton::constraintEqualToAnchor_(self_03);
    //   local_e0 = IVar31;
    //   self_04 = UIButton::trailingAnchor(IVar5);
    //   IVar6 = UIButton::leadingAnchor(IVar6);
    //   IVar32 = UIButton::constraintEqualToAnchor_constant_(self_04);
    //   local_d8 = IVar32;
    //   self_05 = UIButton::centerYAnchor(IVar5);
    //   IVar33 = UILabel::centerYAnchor(IVar3);
    //   IVar34 = UIButton::constraintEqualToAnchor_(self_05);
    //   local_d0 = IVar34;
    //   self_06 = UIButton::trailingAnchor(IVar4);
    //   IVar5 = UIButton::leadingAnchor(IVar5);
    //   IVar35 = UIButton::constraintEqualToAnchor_constant_(self_06,0xc02c000000000000);
    //   local_c8 = IVar35;
    //   self_07 = UIButton::centerYAnchor(IVar4);
    //   IVar36 = UILabel::centerYAnchor(IVar3);
    //   IVar37 = UIButton::constraintEqualToAnchor_(self_07);
    //   local_c0 = IVar37;
    //   IVar3 = UILabel::trailingAnchor(IVar3);
    //   IVar4 = UIButton::leadingAnchor(IVar4);
    //   IVar38 = UILabel::constraintLessThanOrEqualToAnchor_constant_(IVar3);
    //   local_b8 = IVar38;
    //   self_08 = objc_stub::statLabel(local_120);
    //   self_09 = objc_stub::leadingAnchor(self_08);
    //   self_10 = objc_stub::view(local_120);
    //   IVar39 = objc_stub::leadingAnchor(self_10);
    //   IVar40 = objc_stub::constraintEqualToAnchor_constant_(self_09,0x4030000000000000);
    //   local_b0 = IVar40;
    //   self_11 = objc_stub::statLabel(local_120);
    //   self_12 = objc_stub::trailingAnchor(self_11);
    //   self_13 = objc_stub::view(local_120);
    //   IVar41 = objc_stub::trailingAnchor(self_13);
    //   IVar42 = objc_stub::constraintEqualToAnchor_constant_(self_12,0xc030000000000000);
    //   local_a8 = IVar42;
    //   self_14 = objc_stub::statLabel(local_120);
    //   self_15 = objc_stub::topAnchor(self_14);
    //   IVar2 = UIView::bottomAnchor(IVar2);
    //   IVar43 = objc_stub::constraintEqualToAnchor_constant_(self_15,0x402e000000000000);
    //   local_a0 = IVar43;
    //   self_16 = objc_stub::logTable(local_120);
    //   self_17 = objc_stub::leadingAnchor(self_16);
    //   self_18 = objc_stub::view(local_120);
    //   IVar44 = objc_stub::leadingAnchor(self_18);
    //   IVar45 = objc_stub::constraintEqualToAnchor_constant_(self_17,0x4030000000000000);
    //   local_98 = IVar45;
    //   self_19 = objc_stub::logTable(local_120);
    //   self_20 = objc_stub::trailingAnchor(self_19);
    //   self_21 = objc_stub::view(local_120);
    //   IVar46 = objc_stub::trailingAnchor(self_21);
    //   IVar47 = objc_stub::constraintEqualToAnchor_constant_(self_20,0xc030000000000000);
    //   local_90 = IVar47;
    //   self_22 = objc_stub::logTable(local_120);
    //   self_23 = objc_stub::topAnchor(self_22);
    //   self_24 = NSMutableArray::objectAtIndexedSubscript_(self,0);
    //   IVar48 = NSMutableArray::bottomAnchor(self_24);
    //   IVar49 = objc_stub::constraintEqualToAnchor_constant_(self_23,0x402c000000000000);
    //   local_88 = IVar49;
    //   self_25 = objc_stub::logTable(local_120);
    //   self_26 = objc_stub::bottomAnchor(self_25);
    //   self_27 = objc_stub::view(local_120);
    //   IVar50 = objc_stub::bottomAnchor(self_27);
    //   IVar51 = objc_stub::constraintEqualToAnchor_constant_(self_26,0xc020000000000000);
    //   local_80 = IVar51;
    //   IVar52 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_118,0x14);
    //   NSLayoutConstraint::activateConstraints_((ID)puVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar52);
    //   (*(code *)PTR__objc_release_00124188)(IVar51);
    //   (*(code *)PTR__objc_release_00124188)(IVar50);
    //   (*(code *)PTR__objc_release_00124188)(self_27);
    //   (*(code *)PTR__objc_release_00124188)(self_26);
    //   (*(code *)PTR__objc_release_00124188)(self_25);
    //   (*(code *)PTR__objc_release_00124188)(IVar49);
    //   (*(code *)PTR__objc_release_00124188)(IVar48);
    //   (*(code *)PTR__objc_release_00124188)(self_24);
    //   (*(code *)PTR__objc_release_00124188)(self_23);
    //   (*(code *)PTR__objc_release_00124188)(self_22);
    //   (*(code *)PTR__objc_release_00124188)(IVar47);
    //   (*(code *)PTR__objc_release_00124188)(IVar46);
    //   (*(code *)PTR__objc_release_00124188)(self_21);
    //   (*(code *)PTR__objc_release_00124188)(self_20);
    //   (*(code *)PTR__objc_release_00124188)(self_19);
    //   (*(code *)PTR__objc_release_00124188)(IVar45);
    //   (*(code *)PTR__objc_release_00124188)(IVar44);
    //   (*(code *)PTR__objc_release_00124188)(self_18);
    //   (*(code *)PTR__objc_release_00124188)(self_17);
    //   (*(code *)PTR__objc_release_00124188)(self_16);
    //   (*(code *)PTR__objc_release_00124188)(IVar43);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(self_15);
    //   (*(code *)PTR__objc_release_00124188)(self_14);
    //   (*(code *)PTR__objc_release_00124188)(IVar42);
    //   (*(code *)PTR__objc_release_00124188)(IVar41);
    //   (*(code *)PTR__objc_release_00124188)(self_13);
    //   (*(code *)PTR__objc_release_00124188)(self_12);
    //   (*(code *)PTR__objc_release_00124188)(self_11);
    //   (*(code *)PTR__objc_release_00124188)(IVar40);
    //   (*(code *)PTR__objc_release_00124188)(IVar39);
    //   (*(code *)PTR__objc_release_00124188)(self_10);
    //   (*(code *)PTR__objc_release_00124188)(self_09);
    //   (*(code *)PTR__objc_release_00124188)(self_08);
    //   (*(code *)PTR__objc_release_00124188)(IVar38);
    //   (*(code *)PTR__objc_release_00124188)(IVar4);
    //   (*(code *)PTR__objc_release_00124188)(IVar3);
    //   (*(code *)PTR__objc_release_00124188)(IVar37);
    //   (*(code *)PTR__objc_release_00124188)(IVar36);
    //   (*(code *)PTR__objc_release_00124188)(self_07);
    //   (*(code *)PTR__objc_release_00124188)(IVar35);
    //   (*(code *)PTR__objc_release_00124188)(IVar5);
    //   (*(code *)PTR__objc_release_00124188)(self_06);
    //   (*(code *)PTR__objc_release_00124188)(IVar34);
    //   (*(code *)PTR__objc_release_00124188)(IVar33);
    //   (*(code *)PTR__objc_release_00124188)(self_05);
    //   (*(code *)PTR__objc_release_00124188)(IVar32);
    //   (*(code *)PTR__objc_release_00124188)(IVar6);
    //   (*(code *)PTR__objc_release_00124188)(self_04);
    //   (*(code *)PTR__objc_release_00124188)(IVar31);
    //   (*(code *)PTR__objc_release_00124188)(IVar30);
    //   (*(code *)PTR__objc_release_00124188)(self_03);
    //   (*(code *)PTR__objc_release_00124188)(IVar29);
    //   (*(code *)PTR__objc_release_00124188)(IVar28);
    //   (*(code *)PTR__objc_release_00124188)(self_02);
    //   (*(code *)PTR__objc_release_00124188)(IVar27);
    //   (*(code *)PTR__objc_release_00124188)(IVar26);
    //   (*(code *)PTR__objc_release_00124188)(self_01);
    //   (*(code *)PTR__objc_release_00124188)(IVar25);
    //   (*(code *)PTR__objc_release_00124188)(IVar24);
    //   (*(code *)PTR__objc_release_00124188)(self_00);
    //   (*(code *)PTR__objc_release_00124188)(IVar23);
    //   (*(code *)PTR__objc_release_00124188)(IVar22);
    //   (*(code *)PTR__objc_release_00124188)(IVar21);
    //   (*(code *)PTR__objc_release_00124188)(IVar20);
    //   (*(code *)PTR__objc_release_00124188)(IVar19);
    //   (*(code *)PTR__objc_release_00124188)(IVar18);
    //   (*(code *)PTR__objc_release_00124188)(IVar17);
    //   (*(code *)PTR__objc_release_00124188)(IVar16);
    //   (*(code *)PTR__objc_release_00124188)(IVar15);
    //   (*(code *)PTR__objc_release_00124188)(IVar14);
    //   (*(code *)PTR__objc_release_00124188)(IVar13);
    //   (*(code *)PTR__objc_release_00124188)(IVar12);
    //   (*(code *)PTR__objc_release_00124188)(IVar11);
    //   (*(code *)PTR__objc_release_00124188)(IVar10);
    //   (*(code *)PTR__objc_release_00124188)(IVar9);
    //   (*(code *)PTR__objc_release_00124188)(IVar8);
    //   (*(code *)PTR__objc_release_00124188)(IVar7);
    //   IVar2 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
    //   local_230 = 0;
    //   while( true ) {
    //     IVar3 = NSMutableArray::count(self);
    //     if (IVar3 <= local_230) break;
    //     IVar3 = NSMutableArray::objectAtIndexedSubscript_(self,local_230 - IVar3,local_230);
    //     IVar4 = NSMutableArray::topAnchor(IVar3);
    //     IVar5 = objc_stub::statLabel(local_120);
    //     IVar6 = objc_stub::bottomAnchor(IVar5);
    //     IVar7 = NSMutableArray::constraintEqualToAnchor_constant_(IVar4,0x4030000000000000);
    //     NSMutableArray::addObject_(IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar7);
    //     (*(code *)PTR__objc_release_00124188)(IVar6);
    //     (*(code *)PTR__objc_release_00124188)(IVar5);
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //     IVar4 = NSMutableArray::heightAnchor(IVar3);
    //     IVar5 = NSMutableArray::constraintEqualToConstant_(IVar4,0x4058000000000000);
    //     NSMutableArray::addObject_(IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar5);
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //     if (local_230 == 0) {
    //       IVar4 = NSMutableArray::leadingAnchor(IVar3);
    //       IVar5 = objc_stub::view(local_120);
    //       IVar6 = objc_stub::leadingAnchor(IVar5);
    //       IVar7 = NSMutableArray::constraintEqualToAnchor_constant_(IVar4,0x4024000000000000);
    //       NSMutableArray::addObject_(IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar7);
    //       (*(code *)PTR__objc_release_00124188)(IVar6);
    //       (*(code *)PTR__objc_release_00124188)(IVar5);
    //       (*(code *)PTR__objc_release_00124188)(IVar4);
    //     }
    //     else {
    //       IVar4 = NSMutableArray::leadingAnchor(IVar3);
    //       IVar5 = NSMutableArray::objectAtIndexedSubscript_(self,local_230 - 1);
    //       IVar6 = NSMutableArray::trailingAnchor(IVar5);
    //       IVar7 = NSMutableArray::constraintEqualToAnchor_constant_(IVar4,0x4020000000000000);
    //       NSMutableArray::addObject_(IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar7);
    //       (*(code *)PTR__objc_release_00124188)(IVar6);
    //       (*(code *)PTR__objc_release_00124188)(IVar5);
    //       (*(code *)PTR__objc_release_00124188)(IVar4);
    //     }
    //     IVar4 = NSMutableArray::count(self);
    //     if (local_230 == IVar4 - 1) {
    //       IVar4 = NSMutableArray::trailingAnchor(IVar3);
    //       IVar5 = objc_stub::view(local_120);
    //       IVar6 = objc_stub::trailingAnchor(IVar5);
    //       IVar7 = NSMutableArray::constraintEqualToAnchor_constant_(IVar4,0xc024000000000000);
    //       NSMutableArray::addObject_(IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar7);
    //       (*(code *)PTR__objc_release_00124188)(IVar6);
    //       (*(code *)PTR__objc_release_00124188)(IVar5);
    //       (*(code *)PTR__objc_release_00124188)(IVar4);
    //     }
    //     if (local_230 != 0) {
    //       IVar3 = NSMutableArray::widthAnchor(IVar3);
    //       IVar4 = NSMutableArray::objectAtIndexedSubscript_(self,0);
    //       IVar5 = NSMutableArray::widthAnchor(IVar4);
    //       IVar6 = NSMutableArray::constraintEqualToAnchor_(IVar3);
    //       NSMutableArray::addObject_(IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar6);
    //       (*(code *)PTR__objc_release_00124188)(IVar5);
    //       (*(code *)PTR__objc_release_00124188)(IVar4);
    //       (*(code *)PTR__objc_release_00124188)(IVar3);
    //     }
    //     local_230 = local_230 + 1;
    //   }
    //   NSLayoutConstraint::activateConstraints_((ID)PTR__OBJC_CLASS___NSLayoutConstraint_001416f0,IVar2);
    //   objc_stub::applyButtonHighlight(local_120);
    //   objc_stub::refreshData(local_120);
    //   IVar2 = NSTimer::scheduledTimerWithTimeInterval_target_selector_userInfo_repeats_
    //                     ((ID)PTR__OBJC_CLASS___NSTimer_00141848,0x3ff0000000000000,local_120,
    //                      PTR_s_refreshData_00140208,0,1);
    //   objc_stub::setTimer_(local_120);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (void)viewDidLayoutSubviews {
    // AFP33 L3 | addr 0x2af54 | AntForestGoddessPanel -[viewDidLayoutSubviews]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/viewDidLayoutSubviews.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestGoddessPanel::viewDidLayoutSubviews(ID param_1,SEL param_2)
    //
    // {
    //   ID IVar1;
    //   ID self;
    //   ID self_00;
    //   undefined8 uVar2;
    //   ulong uVar3;
    //   long lVar4;
    //   long lVar5;
    //   undefined8 extraout_d0;
    //   ulong local_2a0;
    //   ulong local_298;
    //   ulong local_258;
    //   ulong local_250;
    //   undefined1 auStack_1d8 [8];
    //   long local_1d0;
    //   long *local_1c8;
    //   ID local_198;
    //   undefined1 auStack_190 [8];
    //   long local_188;
    //   long *local_180;
    //   ID local_150;
    //   ID local_148;
    //   undefined *local_140;
    //   SEL local_138;
    //   ID local_130;
    //   undefined1 auStack_128 [128];
    //   undefined1 auStack_a8 [128];
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   local_140 = PTR_AntForestGoddessPanel_001419e8;
    //   local_148 = param_1;
    //   local_138 = param_2;
    //   local_130 = param_1;
    //   UIViewController::viewDidLayoutSubviews((ID)&local_148,PTR_s_viewDidLayoutSubviews_00141620);
    //   _memset(auStack_190,0,0x40);
    //   IVar1 = objc_stub::view(local_130);
    //   self = objc_stub::subviews(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   local_250 = objc_stub::countByEnumeratingWithState_objects_count_
    //                         (self,auStack_190,auStack_a8,0x10);
    //   if (local_250 != 0) {
    //     lVar4 = *local_180;
    //     local_258 = 0;
    //     do {
    //       do {
    //         if (*local_180 - lVar4 != 0) {
    //           _objc_enumerationMutation(*local_180 - lVar4,self);
    //         }
    //         local_150 = *(ID *)(local_188 + local_258 * 8);
    //         _memset(auStack_1d8,0,0x40);
    //         IVar1 = objc_stub::layer(local_150);
    //         self_00 = objc_stub::sublayers(IVar1);
    //         (*(code *)PTR__objc_release_00124188)(IVar1);
    //         local_298 = objc_stub::countByEnumeratingWithState_objects_count_
    //                               (self_00,auStack_1d8,auStack_128,0x10);
    //         if (local_298 != 0) {
    //           lVar5 = *local_1c8;
    //           local_2a0 = 0;
    //           do {
    //             do {
    //               if (*local_1c8 - lVar5 != 0) {
    //                 _objc_enumerationMutation(*local_1c8 - lVar5,self_00);
    //               }
    //               IVar1 = *(ID *)(local_1d0 + local_2a0 * 8);
    //               local_198 = IVar1;
    //               uVar2 = _objc_opt_class(PTR__OBJC_CLASS___CAGradientLayer_00141838);
    //               uVar3 = _objc_opt_isKindOfClass(IVar1,uVar2);
    //               if ((uVar3 & 1) != 0) {
    //                 objc_stub::bounds(local_150);
    //                 objc_stub::setFrame_(local_198,extraout_d0);
    //               }
    //               local_2a0 = local_2a0 + 1;
    //             } while (local_2a0 < local_298);
    //             local_298 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                   (self_00,auStack_1d8,auStack_128,0x10);
    //             local_2a0 = 0;
    //           } while (local_298 != 0);
    //         }
    //         (*(code *)PTR__objc_release_00124188)(self_00);
    //         local_258 = local_258 + 1;
    //       } while (local_258 < local_250);
    //       local_250 = objc_stub::countByEnumeratingWithState_objects_count_
    //                             (self,auStack_190,auStack_a8,0x10);
    //       local_258 = 0;
    //     } while (local_250 != 0);
    //   }
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)confirmClearLogs {
    // AFP33 L2 | addr 0x2b2cc | AntForestGoddessPanel -[confirmClearLogs]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/confirmClearLogs.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestGoddessPanel::confirmClearLogs(ID param_1,SEL param_2)
    //
    // {
    //   undefined *self;
    //   ID IVar1;
    //   ID IVar2;
    //   undefined *local_58;
    //   undefined4 local_50;
    //   undefined4 local_4c;
    //   code *local_48;
    //   undefined *local_40;
    //   undefined1 auStack_38 [8];
    //   undefined1 auStack_30 [8];
    //   ID local_28;
    //   SEL local_20;
    //   ID local_18;
    //
    //   local_20 = param_2;
    //   local_18 = param_1;
    //   IVar1 = UIAlertController::alertControllerWithTitle_message_preferredStyle_
    //                     ((ID)PTR__OBJC_CLASS___UIAlertController_00141770,&cf_nzze_,&cf_SnLU__);
    //   local_28 = IVar1;
    //   IVar2 = UIAlertAction::actionWithTitle_style_handler_
    //                     ((ID)PTR__OBJC_CLASS___UIAlertAction_00141780,&cf_Sm,1,0);
    //   UIAlertController::addAction_(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   _objc_initWeak(auStack_30,local_18);
    //   IVar1 = local_28;
    //   self = PTR__OBJC_CLASS___UIAlertAction_00141780;
    //   local_58 = PTR___NSConcreteStackBlock_00124210;
    //   local_50 = 0xc2000000;
    //   local_4c = 0;
    //   local_48 = ___41__AntForestGoddessPanel_confirmClearLogs__block_invoke;
    //   local_40 = &___block_descriptor_40_e8_32w_e23_v16__0__UIAlertAction_8l;
    //   _objc_copyWeak(auStack_38,auStack_30);
    //   IVar2 = UIAlertAction::actionWithTitle_style_handler_((ID)self,&cf_nzz,2,&local_58);
    //   objc_stub::addAction_(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   objc_stub::presentViewController_animated_completion_(local_18,local_28,1,0);
    //   _objc_destroyWeak(auStack_38);
    //   _objc_destroyWeak(auStack_30);
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)refreshData {
    // AFP33 L3 | addr 0x2b7a4 | AntForestGoddessPanel -[refreshData]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/refreshData.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Restarted to delay deadcode elimination for space: stack */
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestGoddessPanel::refreshData(ID param_1,SEL param_2)
    //
    // {
    //   undefined *puVar1;
    //   undefined *puVar2;
    //   undefined *self;
    //   bool bVar3;
    //   ID IVar4;
    //   ID IVar5;
    //   ID IVar6;
    //   ID IVar7;
    //   undefined8 uVar8;
    //   ulong uVar9;
    //   ID IVar10;
    //   long_long lVar11;
    //   long_long lVar12;
    //   ID IVar13;
    //   ID IVar14;
    //   ID IVar15;
    //   cfstringStruct *local_358;
    //   uint local_340;
    //   uint local_33c;
    //   ID local_198;
    //   ID local_170;
    //   long local_130;
    //   ID local_118;
    //   ID local_d0;
    //   undefined8 local_88;
    //   undefined8 local_80;
    //   ID local_78;
    //   ID local_70;
    //   undefined8 local_68;
    //   undefined8 local_60;
    //   ID local_58;
    //   ID local_50;
    //   undefined8 local_48;
    //   undefined8 local_40;
    //   ID local_38;
    //   ID local_30;
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //   IVar5 = AntForestManager::logRecord(IVar4);
    //   IVar6 = objc_stub::count(IVar5);
    //   local_d0 = IVar6;
    //   while (local_d0 = local_d0 - 1, -1 < (long)local_d0) {
    //     IVar7 = objc_stub::objectAtIndexedSubscript_(IVar5,local_d0);
    //     uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    //     uVar9 = _objc_opt_isKindOfClass(IVar7,uVar8);
    //     if ((uVar9 & 1) != 0) {
    //       classifyLog_(param_1,IVar7);
    //     }
    //   }
    //   IVar7 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
    //   local_118 = IVar6;
    //   local_198 = IVar6;
    //   if (200 < (long)IVar6) {
    //     local_198 = 200;
    //   }
    // LAB_0002ba04:
    //   do {
    //     local_118 = local_118 - 1;
    //     if ((long)local_118 < (long)(IVar6 - local_198) || (long)local_118 < 0) {
    //       lVar11 = logCategory(param_1);
    //       if (((lVar11 != 3) && (IVar10 = NSMutableArray::count(IVar7), IVar10 < 5)) &&
    //          ((long)local_198 < (long)IVar6)) {
    //         local_130 = IVar6 - local_198;
    //         while( true ) {
    //           local_130 = local_130 + -1;
    //           bVar3 = false;
    //           if (-1 < local_130) {
    //             IVar6 = NSMutableArray::count(IVar7);
    //             bVar3 = IVar6 < 0x50;
    //           }
    //           if (!bVar3) break;
    //           IVar6 = objc_stub::objectAtIndexedSubscript_(IVar5,local_130);
    //           uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    //           uVar9 = _objc_opt_isKindOfClass(IVar6,uVar8);
    //           if ((uVar9 & 1) != 0) {
    //             IVar6 = (*(code *)PTR__objc_retain_00124190)(IVar6);
    //             lVar11 = classifyLog_(param_1,IVar6);
    //             lVar12 = logCategory(param_1);
    //             if (lVar11 == lVar12) {
    //               NSMutableArray::addObject_(IVar7,IVar6);
    //             }
    //           }
    //         }
    //       }
    //       IVar5 = logs(param_1);
    //       IVar6 = objc_stub::count(IVar5);
    //       (*(code *)PTR__objc_release_00124188)(IVar5);
    //       IVar5 = logs(param_1);
    //       local_358 = (cfstringStruct *)objc_stub::firstObject(IVar5);
    //       (*(code *)PTR__objc_release_00124188)(IVar5);
    //       setLogs_(param_1,IVar7);
    //       IVar5 = _objc_alloc(PTR__OBJC_CLASS___NSMutableAttributedString_00141740);
    //       puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    //       AntForestManager::todayCollectedEnergy(IVar4);
    //       IVar10 = NSString::stringWithFormat_((ID)puVar1,&cf__ld);
    //       puVar1 = PTR__NSFontAttributeName_00124030;
    //       local_48 = *(undefined8 *)PTR__NSFontAttributeName_00124030;
    //       IVar13 = UIFont::systemFontOfSize_weight_
    //                          ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4041000000000000,
    //                           *(undefined8 *)PTR__UIFontWeightBold_00124060);
    //       puVar2 = PTR__NSForegroundColorAttributeName_00124038;
    //       local_40 = *(undefined8 *)PTR__NSForegroundColorAttributeName_00124038;
    //       local_38 = IVar13;
    //       IVar14 = UIColor::blackColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //       local_30 = IVar14;
    //       IVar15 = NSDictionary::dictionaryWithObjects_forKeys_count_
    //                          ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_38,&local_48);
    //       IVar5 = NSMutableAttributedString::initWithString_attributes_(IVar5,IVar10);
    //       (*(code *)PTR__objc_release_00124188)(IVar15);
    //       (*(code *)PTR__objc_release_00124188)(IVar14);
    //       (*(code *)PTR__objc_release_00124188)(IVar13);
    //       (*(code *)PTR__objc_release_00124188)(IVar10);
    //       IVar10 = _objc_alloc(PTR__OBJC_CLASS___NSAttributedString_00141750);
    //       local_68 = *(undefined8 *)puVar1;
    //       IVar13 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402a000000000000);
    //       local_60 = *(undefined8 *)puVar2;
    //       local_58 = IVar13;
    //       IVar14 = UIColor::grayColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //       local_50 = IVar14;
    //       IVar15 = NSDictionary::dictionaryWithObjects_forKeys_count_
    //                          ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_58,&local_68,2);
    //       IVar10 = NSAttributedString::initWithString_attributes_(IVar10,&cf_g);
    //       NSMutableAttributedString::appendAttributedString_(IVar5);
    //       (*(code *)PTR__objc_release_00124188)(IVar10);
    //       (*(code *)PTR__objc_release_00124188)(IVar15);
    //       (*(code *)PTR__objc_release_00124188)(IVar14);
    //       (*(code *)PTR__objc_release_00124188)(IVar13);
    //       IVar10 = _objc_alloc(PTR__OBJC_CLASS___NSAttributedString_00141750);
    //       self = PTR__OBJC_CLASS___NSString_001416d0;
    //       AntForestManager::totalCollectedEnergy(IVar4);
    //       IVar4 = NSString::stringWithFormat_((ID)self,&cf___);
    //       local_88 = *(undefined8 *)puVar1;
    //       IVar13 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4028000000000000);
    //       local_80 = *(undefined8 *)puVar2;
    //       local_78 = IVar13;
    //       IVar14 = UIColor::grayColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //       local_70 = IVar14;
    //       IVar15 = NSDictionary::dictionaryWithObjects_forKeys_count_
    //                          ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_78,&local_88,2);
    //       IVar10 = NSAttributedString::initWithString_attributes_(IVar10,IVar4);
    //       NSMutableAttributedString::appendAttributedString_(IVar5);
    //       (*(code *)PTR__objc_release_00124188)(IVar10);
    //       (*(code *)PTR__objc_release_00124188)(IVar15);
    //       (*(code *)PTR__objc_release_00124188)(IVar14);
    //       (*(code *)PTR__objc_release_00124188)(IVar13);
    //       (*(code *)PTR__objc_release_00124188)(IVar4);
    //       uVar8 = (*(code *)PTR__objc_retain_00124190)(IVar5);
    //       IVar4 = statLabel(param_1);
    //       objc_stub::setAttributedText_(IVar4,uVar8);
    //       (*(code *)PTR__objc_release_00124188)(IVar4);
    //       (*(code *)PTR__objc_release_00124188)(uVar8);
    //       IVar4 = NSMutableArray::count(IVar7);
    //       IVar5 = emptyLabel(param_1);
    //       objc_stub::setHidden_(IVar5,(ulong)(IVar4 != 0));
    //       (*(code *)PTR__objc_release_00124188)(IVar5);
    //       IVar4 = NSMutableArray::count(IVar7);
    //       if (IVar4 == 0) {
    //         lVar11 = logCategory(param_1);
    //         if (lVar11 == 1) {
    //           IVar4 = emptyLabel(param_1);
    //           objc_stub::setText_(IVar4,&cf_fe_Ve_);
    //           (*(code *)PTR__objc_release_00124188)(IVar4);
    //         }
    //         else {
    //           lVar11 = logCategory(param_1);
    //           if (lVar11 == 2) {
    //             IVar4 = emptyLabel(param_1);
    //             objc_stub::setText_(IVar4,&cf_feQ_We_);
    //             (*(code *)PTR__objc_release_00124188)(IVar4);
    //           }
    //           else {
    //             lVar11 = logCategory(param_1);
    //             if (lVar11 == 0) {
    //               IVar4 = emptyLabel(param_1);
    //               objc_stub::setText_(IVar4,&cf_fehge_);
    //               (*(code *)PTR__objc_release_00124188)(IVar4);
    //             }
    //             else {
    //               IVar4 = emptyLabel(param_1);
    //               objc_stub::setText_(IVar4,&cf_fee_);
    //               (*(code *)PTR__objc_release_00124188)(IVar4);
    //             }
    //           }
    //         }
    //       }
    //       IVar4 = NSMutableArray::count(IVar7);
    //       bVar3 = false;
    //       local_33c = 1;
    //       if (IVar4 == IVar6) {
    //         IVar4 = NSMutableArray::count(IVar7);
    //         local_340 = 0;
    //         if (IVar4 != 0) {
    //           local_170 = NSMutableArray::firstObject(IVar7);
    //           bVar3 = true;
    //           if (local_358 == (cfstringStruct *)0x0) {
    //             local_358 = &cf___;
    //           }
    //           IVar4 = NSMutableArray::isEqualToString_(local_170,local_358);
    //           local_340 = (uint)IVar4 ^ 1;
    //         }
    //         local_33c = local_340;
    //       }
    //       if (bVar3) {
    //         (*(code *)PTR__objc_release_00124188)(local_170);
    //       }
    //       if ((local_33c & 1) != 0) {
    //         IVar4 = logTable(param_1);
    //         objc_stub::reloadData(IVar4);
    //         (*(code *)PTR__objc_release_00124188)(IVar4);
    //       }
    //       if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //         ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //       }
    //       return;
    //     }
    //     IVar10 = objc_stub::objectAtIndexedSubscript_(IVar5,local_118);
    //     uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    //     uVar9 = _objc_opt_isKindOfClass(IVar10,uVar8);
    //   } while ((uVar9 & 1) == 0);
    //   IVar10 = (*(code *)PTR__objc_retain_00124190)(IVar10);
    //   lVar11 = logCategory(param_1);
    //   if (lVar11 != 3) goto LAB_0002bad4;
    //   goto LAB_0002bb10;
    // LAB_0002bad4:
    //   lVar11 = classifyLog_(param_1,IVar10);
    //   lVar12 = logCategory(param_1);
    //   if (lVar11 == lVar12) {
    // LAB_0002bb10:
    //     IVar13 = NSMutableArray::count(IVar7);
    //     if (IVar13 < 0x50) {
    //       NSMutableArray::addObject_(IVar7,IVar10);
    //     }
    //   }
    //   goto LAB_0002ba04;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)classifyLog:(id)a0 {
    // AFP33 L3 | addr 0x2c63c | AntForestGoddessPanel -[classifyLog:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/classifyLog_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // long_long AntForestGoddessPanel::classifyLog_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   long lVar3;
    //   ulong local_480;
    //   ulong local_478;
    //   ulong local_440;
    //   ulong local_438;
    //   ulong local_400;
    //   ulong local_3f8;
    //   ulong local_3c0;
    //   ulong local_3b8;
    //   undefined1 auStack_390 [8];
    //   long local_388;
    //   long *local_380;
    //   undefined8 local_350;
    //   undefined8 local_348;
    //   undefined1 auStack_340 [8];
    //   long local_338;
    //   long *local_330;
    //   undefined8 local_300;
    //   undefined8 local_2f8;
    //   undefined1 auStack_2f0 [8];
    //   long local_2e8;
    //   long *local_2e0;
    //   undefined8 local_2b0;
    //   undefined8 local_2a8;
    //   undefined1 auStack_2a0 [8];
    //   long local_298;
    //   long *local_290;
    //   undefined8 local_260;
    //   undefined8 local_258;
    //   int local_24c;
    //   ID local_248;
    //   SEL local_240;
    //   ID local_238;
    //   long_long local_230;
    //   undefined1 auStack_228 [128];
    //   undefined1 auStack_1a8 [128];
    //   undefined1 auStack_128 [128];
    //   undefined1 auStack_a8 [128];
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   local_248 = param_3;
    //   local_240 = param_2;
    //   local_238 = param_1;
    //   IVar1 = objc_stub::length(param_3);
    //   if (IVar1 == 0) {
    //     local_230 = 3;
    //     local_24c = 1;
    //   }
    //   else {
    //     local_258 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138e30);
    //     _memset(auStack_2a0,0,0x40);
    //     IVar1 = (*(code *)PTR__objc_retain_00124190)(local_258);
    //     local_3b8 = objc_stub::countByEnumeratingWithState_objects_count_
    //                           (IVar1,auStack_2a0,auStack_a8,0x10);
    //     if (local_3b8 != 0) {
    //       lVar3 = *local_290;
    //       local_3c0 = 0;
    //       do {
    //         do {
    //           if (*local_290 - lVar3 != 0) {
    //             _objc_enumerationMutation(*local_290 - lVar3,IVar1);
    //           }
    //           local_260 = *(undefined8 *)(local_298 + local_3c0 * 8);
    //           IVar2 = objc_stub::containsString_(local_248,local_260);
    //           if ((IVar2 & 1) != 0) {
    //             local_230 = 3;
    //             local_24c = 1;
    //             goto LAB_0002c7ec;
    //           }
    //           local_3c0 = local_3c0 + 1;
    //         } while (local_3c0 < local_3b8);
    //         local_3b8 = objc_stub::countByEnumeratingWithState_objects_count_
    //                               (IVar1,auStack_2a0,auStack_a8,0x10);
    //         local_3c0 = 0;
    //       } while (local_3b8 != 0);
    //     }
    //     local_24c = 0;
    // LAB_0002c7ec:
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     if (local_24c == 0) {
    //       local_2a8 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138e48);
    //       _memset(auStack_2f0,0,0x40);
    //       IVar1 = (*(code *)PTR__objc_retain_00124190)(local_2a8);
    //       local_3f8 = objc_stub::countByEnumeratingWithState_objects_count_
    //                             (IVar1,auStack_2f0,auStack_128,0x10);
    //       if (local_3f8 != 0) {
    //         lVar3 = *local_2e0;
    //         local_400 = 0;
    //         do {
    //           do {
    //             if (*local_2e0 - lVar3 != 0) {
    //               _objc_enumerationMutation(*local_2e0 - lVar3,IVar1);
    //             }
    //             local_2b0 = *(undefined8 *)(local_2e8 + local_400 * 8);
    //             IVar2 = objc_stub::containsString_(local_248,local_2b0);
    //             if ((IVar2 & 1) != 0) {
    //               local_230 = 2;
    //               local_24c = 1;
    //               goto LAB_0002c958;
    //             }
    //             local_400 = local_400 + 1;
    //           } while (local_400 < local_3f8);
    //           local_3f8 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                 (IVar1,auStack_2f0,auStack_128,0x10);
    //           local_400 = 0;
    //         } while (local_3f8 != 0);
    //       }
    //       local_24c = 0;
    // LAB_0002c958:
    //       (*(code *)PTR__objc_release_00124188)(IVar1);
    //       if (local_24c == 0) {
    //         local_2f8 = (*(code *)PTR__objc_retain_00124190)
    //                               (&PTR__OBJC_CLASS___NSConstantArray_00138e60);
    //         _memset(auStack_340,0,0x40);
    //         IVar1 = (*(code *)PTR__objc_retain_00124190)(local_2f8);
    //         local_438 = objc_stub::countByEnumeratingWithState_objects_count_
    //                               (IVar1,auStack_340,auStack_1a8,0x10);
    //         if (local_438 != 0) {
    //           lVar3 = *local_330;
    //           local_440 = 0;
    //           do {
    //             do {
    //               if (*local_330 - lVar3 != 0) {
    //                 _objc_enumerationMutation(*local_330 - lVar3,IVar1);
    //               }
    //               local_300 = *(undefined8 *)(local_338 + local_440 * 8);
    //               IVar2 = objc_stub::containsString_(local_248,local_300);
    //               if ((IVar2 & 1) != 0) {
    //                 local_230 = 1;
    //                 local_24c = 1;
    //                 goto LAB_0002cac4;
    //               }
    //               local_440 = local_440 + 1;
    //             } while (local_440 < local_438);
    //             local_438 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                   (IVar1,auStack_340,auStack_1a8,0x10);
    //             local_440 = 0;
    //           } while (local_438 != 0);
    //         }
    //         local_24c = 0;
    // LAB_0002cac4:
    //         (*(code *)PTR__objc_release_00124188)(IVar1);
    //         if (local_24c == 0) {
    //           local_348 = (*(code *)PTR__objc_retain_00124190)
    //                                 (&PTR__OBJC_CLASS___NSConstantArray_00138e78);
    //           _memset(auStack_390,0,0x40);
    //           IVar1 = (*(code *)PTR__objc_retain_00124190)(local_348);
    //           local_478 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                 (IVar1,auStack_390,auStack_228,0x10);
    //           if (local_478 != 0) {
    //             lVar3 = *local_380;
    //             local_480 = 0;
    //             do {
    //               do {
    //                 if (*local_380 - lVar3 != 0) {
    //                   _objc_enumerationMutation(*local_380 - lVar3,IVar1);
    //                 }
    //                 local_350 = *(undefined8 *)(local_388 + local_480 * 8);
    //                 IVar2 = objc_stub::containsString_(local_248,local_350);
    //                 if ((IVar2 & 1) != 0) {
    //                   local_230 = 0;
    //                   local_24c = 1;
    //                   goto LAB_0002cc2c;
    //                 }
    //                 local_480 = local_480 + 1;
    //               } while (local_480 < local_478);
    //               local_478 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                     (IVar1,auStack_390,auStack_228,0x10);
    //               local_480 = 0;
    //             } while (local_478 != 0);
    //           }
    //           local_24c = 0;
    // LAB_0002cc2c:
    //           (*(code *)PTR__objc_release_00124188)(IVar1);
    //           if (local_24c == 0) {
    //             local_230 = 3;
    //             local_24c = 1;
    //           }
    //           local_348 = 0;
    //         }
    //         local_2f8 = 0;
    //       }
    //       local_2a8 = 0;
    //     }
    //     local_258 = 0;
    //   }
    //   local_248 = 0;
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //   }
    //   return local_230;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)applyButtonHighlight {
    // AFP33 L3 | addr 0x2cce8 | AntForestGoddessPanel -[applyButtonHighlight]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/applyButtonHighlight.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestGoddessPanel::applyButtonHighlight(ID param_1,SEL param_2)
    //
    // {
    //   bool bVar1;
    //   ID self;
    //   ID IVar2;
    //   ID IVar3;
    //   undefined8 uVar4;
    //   ulong uVar5;
    //   long lVar6;
    //   long lVar7;
    //   long lVar8;
    //   ID IVar9;
    //   double dVar10;
    //   ID local_3e0;
    //   ID local_3d0;
    //   ulong local_3a8;
    //   ulong local_3a0;
    //   ulong local_360;
    //   ulong local_358;
    //   ID local_328;
    //   ulong local_300;
    //   ulong local_2f8;
    //   undefined1 auStack_2c0 [8];
    //   long local_2b8;
    //   long *local_2b0;
    //   ID local_280;
    //   undefined1 auStack_278 [8];
    //   long local_270;
    //   long *local_268;
    //   ID local_238;
    //   byte local_229;
    //   ID local_228;
    //   byte local_219;
    //   undefined1 auStack_218 [8];
    //   long local_210;
    //   long *local_208;
    //   ID local_1d8;
    //   ID local_1d0;
    //   ID local_1c8;
    //   ID local_1c0;
    //   SEL local_1b8;
    //   ID local_1b0;
    //   undefined1 auStack_1a8 [128];
    //   undefined1 auStack_128 [128];
    //   undefined1 auStack_a8 [128];
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   local_1b8 = param_2;
    //   local_1b0 = param_1;
    //   local_1c0 = UIColor::colorWithRed_green_blue_alpha_
    //                         ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec368,DAT_000ec360,
    //                          DAT_000ec358);
    //   local_1c8 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   local_1d0 = UIColor::colorWithRed_green_blue_alpha_
    //                         ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec390,DAT_000ec388,
    //                          DAT_000ec380,0x3ff0000000000000);
    //   _memset(auStack_218,0,0x40);
    //   self = objc_stub::buttons(local_1b0);
    //   local_2f8 = objc_stub::countByEnumeratingWithState_objects_count_
    //                         (self,auStack_218,auStack_a8,0x10);
    //   if (local_2f8 != 0) {
    //     lVar6 = *local_208;
    //     local_300 = 0;
    //     do {
    //       do {
    //         if (*local_208 - lVar6 != 0) {
    //           _objc_enumerationMutation(*local_208 - lVar6,self);
    //         }
    //         local_1d8 = *(ID *)(local_210 + local_300 * 8);
    //         IVar2 = objc_stub::tag(local_1d8);
    //         IVar3 = objc_stub::logCategory(local_1b0);
    //         local_219 = IVar2 == IVar3;
    //         local_229 = 0;
    //         bVar1 = !(bool)local_219;
    //         if (bVar1) {
    //           local_328 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //           local_228 = local_328;
    //         }
    //         else {
    //           local_328 = local_1c0;
    //         }
    //         local_229 = bVar1;
    //         objc_stub::setBackgroundColor_(local_1d8,local_328);
    //         if ((local_229 & 1) != 0) {
    //           (*(code *)PTR__objc_release_00124188)(local_228);
    //         }
    //         dVar10 = DAT_000ec250;
    //         if ((local_219 & 1) == 0) {
    //           dVar10 = DAT_000ec318;
    //         }
    //         IVar2 = objc_stub::layer(local_1d8,(ulong)(local_219 & 1));
    //         objc_stub::setShadowOpacity_(IVar2,(ulong)(uint)(float)dVar10);
    //         (*(code *)PTR__objc_release_00124188)(IVar2);
    //         _memset(auStack_278,0,0x40);
    //         IVar2 = objc_stub::subviews(local_1d8);
    //         local_358 = objc_stub::countByEnumeratingWithState_objects_count_
    //                               (IVar2,auStack_278,auStack_128,0x10);
    //         if (local_358 != 0) {
    //           lVar7 = *local_268;
    //           local_360 = 0;
    //           do {
    //             do {
    //               if (*local_268 - lVar7 != 0) {
    //                 _objc_enumerationMutation(*local_268 - lVar7,IVar2);
    //               }
    //               IVar3 = *(ID *)(local_270 + local_360 * 8);
    //               local_238 = IVar3;
    //               uVar4 = _objc_opt_class(PTR__OBJC_CLASS___UIStackView_00141718);
    //               uVar5 = _objc_opt_isKindOfClass(IVar3,uVar4);
    //               if ((uVar5 & 1) != 0) {
    //                 _memset(auStack_2c0,0,0x40);
    //                 IVar3 = objc_stub::arrangedSubviews(local_238);
    //                 local_3a0 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                       (IVar3,auStack_2c0,auStack_1a8,0x10);
    //                 if (local_3a0 != 0) {
    //                   lVar8 = *local_2b0;
    //                   local_3a8 = 0;
    //                   do {
    //                     do {
    //                       if (*local_2b0 - lVar8 != 0) {
    //                         _objc_enumerationMutation(*local_2b0 - lVar8,IVar3);
    //                       }
    //                       IVar9 = *(ID *)(local_2b8 + local_3a8 * 8);
    //                       local_280 = IVar9;
    //                       uVar4 = _objc_opt_class(PTR__OBJC_CLASS___UILabel_001416b0);
    //                       uVar5 = _objc_opt_isKindOfClass(IVar9,uVar4);
    //                       IVar9 = local_280;
    //                       if ((uVar5 & 1) == 0) {
    //                         uVar4 = _objc_opt_class(PTR__OBJC_CLASS___UIImageView_001417a0);
    //                         uVar5 = _objc_opt_isKindOfClass(IVar9,uVar4);
    //                         if ((uVar5 & 1) != 0) {
    //                           if ((local_219 & 1) == 0) {
    //                             local_3e0 = local_1c0;
    //                           }
    //                           else {
    //                             local_3e0 = local_1c8;
    //                           }
    //                           objc_stub::setTintColor_(local_280,local_3e0);
    //                         }
    //                       }
    //                       else {
    //                         if ((local_219 & 1) == 0) {
    //                           local_3d0 = local_1d0;
    //                         }
    //                         else {
    //                           local_3d0 = local_1c8;
    //                         }
    //                         objc_stub::setTextColor_(local_280,local_3d0);
    //                       }
    //                       local_3a8 = local_3a8 + 1;
    //                     } while (local_3a8 < local_3a0);
    //                     local_3a0 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                           (IVar3,auStack_2c0,auStack_1a8,0x10);
    //                     local_3a8 = 0;
    //                   } while (local_3a0 != 0);
    //                 }
    //                 (*(code *)PTR__objc_release_00124188)(IVar3);
    //               }
    //               local_360 = local_360 + 1;
    //             } while (local_360 < local_358);
    //             local_358 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                   (IVar2,auStack_278,auStack_128,0x10);
    //             local_360 = 0;
    //           } while (local_358 != 0);
    //         }
    //         (*(code *)PTR__objc_release_00124188)(IVar2);
    //         local_300 = local_300 + 1;
    //       } while (local_300 < local_2f8);
    //       local_2f8 = objc_stub::countByEnumeratingWithState_objects_count_
    //                             (self,auStack_218,auStack_a8,0x10);
    //       local_300 = 0;
    //     } while (local_2f8 != 0);
    //   }
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   local_1d0 = 0;
    //   local_1c8 = 0;
    //   local_1c0 = 0;
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)closeSelf {
    // AFP33 L1 | addr 0x2d350 | AntForestGoddessPanel -[closeSelf]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/closeSelf.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestGoddessPanel::closeSelf(ID param_1,SEL param_2)
    //
    // {
    //   ID self;
    //
    //   self = timer(param_1);
    //   objc_stub::invalidate(self);
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   objc_stub::dismissViewControllerAnimated_completion_(param_1,1,0);
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)openSettings {
    // AFP33 L2 | addr 0x2d3b8 | AntForestGoddessPanel -[openSettings]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/openSettings.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestGoddessPanel::openSettings(ID param_1,SEL param_2)
    //
    // {
    //   undefined8 uVar1;
    //   ID IVar2;
    //
    //   uVar1 = _objc_alloc_init(PTR_AntForestGoddessSettingsPanel_00141850);
    //   IVar2 = _objc_alloc(PTR__OBJC_CLASS___UINavigationController_001417f8);
    //   IVar2 = UINavigationController::initWithRootViewController_(IVar2,uVar1);
    //   UINavigationController::setModalPresentationStyle_(IVar2,1);
    //   objc_stub::presentViewController_animated_completion_(param_1,IVar2,1);
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)tapLogButton:(id)a0 {
    // AFP33 L2 | addr 0x2d45c | AntForestGoddessPanel -[tapLogButton:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tapLogButton_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::tapLogButton_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   ID local_58;
    //
    //   IVar1 = objc_stub::tag(param_3);
    //   setLogCategory_(param_1,IVar1);
    //   applyButtonHighlight(param_1);
    //   refreshData(param_1);
    //   local_58 = objc_stub::tag(param_3);
    //   if (2 < (long)local_58) {
    //     local_58 = 3;
    //   }
    //   NSConstantArray::objectAtIndexedSubscript_(0x138e90,local_58);
    //   IVar1 = objc_stub::view(param_1);
    //   IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_>f_y_);
    //   objc_stub::makeToast_duration_position_(IVar1,0x3ff3333333333333,IVar2,_CSToastPositionBottom);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(id)a1 {
    // AFP33 L2 | addr 0x2d5e4 | AntForestGoddessPanel -[tableView:numberOfRowsInSection:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tableView_numberOfRowsInSection_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // long_long AntForestGoddessPanel::tableView_numberOfRowsInSection_
    //                     (ID param_1,SEL param_2,ID param_3,long_long param_4)
    //
    // {
    //   ID self;
    //   ID IVar1;
    //
    //   self = logs(param_1);
    //   IVar1 = objc_stub::count(self);
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   return IVar1;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return 0;
}

- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1 {
    // AFP33 L3 | addr 0x2d678 | AntForestGoddessPanel -[tableView:cellForRowAtIndexPath:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/tableView_cellForRowAtIndexPath_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // ID AntForestGoddessPanel::tableView_cellForRowAtIndexPath_
    //              (ID param_1,SEL param_2,ID param_3,ID param_4)
    //
    // {
    //   long lVar1;
    //   undefined *self;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   ID self_00;
    //   ID IVar5;
    //   ID IVar6;
    //   ID self_01;
    //   ID self_02;
    //   ID IVar7;
    //   ID IVar8;
    //   ID self_03;
    //   ID self_04;
    //   ID IVar9;
    //   ID IVar10;
    //   ID self_05;
    //   ID IVar11;
    //   ID IVar12;
    //   ID self_06;
    //   ID IVar13;
    //   ID IVar14;
    //   ID self_07;
    //   ID IVar15;
    //   ID self_08;
    //   ID IVar16;
    //   ID IVar17;
    //   ID IVar18;
    //   ID local_280;
    //   cfstringStruct *local_260;
    //   ID local_118;
    //   ID local_d8;
    //   cfstringStruct *local_c8;
    //   ID local_98;
    //   ID local_88;
    //   ID local_60;
    //   ID local_58;
    //   ID local_50;
    //   ID local_48;
    //   ID local_40;
    //   ID local_38;
    //   ID local_30;
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   local_88 = objc_stub::dequeueReusableCellWithIdentifier_
    //                        (param_3,_tableView_cellForRowAtIndexPath__cid_1544);
    //   if (local_88 == 0) {
    //     IVar2 = _objc_alloc(PTR__OBJC_CLASS___UITableViewCell_00141738);
    //     local_88 = UITableViewCell::initWithStyle_reuseIdentifier_
    //                          (IVar2,0,_tableView_cellForRowAtIndexPath__cid_1544);
    //     (*(code *)PTR__objc_release_00124188)(0);
    //     UITableViewCell::setSelectionStyle_(local_88,0);
    //     IVar2 = UIColor::clearColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //     UITableViewCell::setBackgroundColor_(local_88);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     IVar2 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
    //     UILabel::setTag_(IVar2,0x3e9);
    //     IVar3 = UIFont::fontWithName_size_
    //                       ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4024000000000000,&cf_Menlo);
    //     if (IVar3 == 0) {
    //       local_118 = UIFont::systemFontOfSize_
    //                             ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4024000000000000);
    //       local_98 = local_118;
    //     }
    //     else {
    //       local_118 = IVar3;
    //     }
    //     UILabel::setFont_(IVar2,local_118);
    //     if (IVar3 == 0) {
    //       (*(code *)PTR__objc_release_00124188)(local_98);
    //     }
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     IVar3 = UIColor::colorWithWhite_alpha_((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec310);
    //     UILabel::setTextColor_(IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     UILabel::setTranslatesAutoresizingMaskIntoConstraints_(IVar2,0);
    //     IVar3 = UITableViewCell::contentView(local_88);
    //     UITableViewCell::addSubview_(IVar3,IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     IVar3 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
    //     UILabel::setTag_(IVar3,0x3ea);
    //     IVar4 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402a000000000000);
    //     UILabel::setFont_(IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //     IVar4 = UIColor::colorWithWhite_alpha_
    //                       ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec398,0x3ff0000000000000);
    //     UILabel::setTextColor_(IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //     UILabel::setNumberOfLines_(IVar3,3);
    //     UILabel::setTranslatesAutoresizingMaskIntoConstraints_(IVar3,0);
    //     IVar4 = UITableViewCell::contentView(local_88);
    //     UITableViewCell::addSubview_(IVar4,IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //     self = PTR__OBJC_CLASS___NSLayoutConstraint_001416f0;
    //     IVar4 = UILabel::leadingAnchor(IVar2);
    //     self_00 = UITableViewCell::contentView(local_88);
    //     IVar5 = UITableViewCell::leadingAnchor(self_00);
    //     IVar6 = UILabel::constraintEqualToAnchor_constant_(IVar4,0x4010000000000000);
    //     local_60 = IVar6;
    //     self_01 = UILabel::topAnchor(IVar2);
    //     self_02 = UITableViewCell::contentView(local_88);
    //     IVar7 = UITableViewCell::topAnchor(self_02);
    //     IVar8 = UILabel::constraintEqualToAnchor_constant_(self_01,0x4020000000000000);
    //     local_58 = IVar8;
    //     self_03 = UILabel::trailingAnchor(IVar2);
    //     self_04 = UITableViewCell::contentView(local_88);
    //     IVar9 = UITableViewCell::trailingAnchor(self_04);
    //     IVar10 = UILabel::constraintEqualToAnchor_constant_(self_03,0xc010000000000000);
    //     local_50 = IVar10;
    //     self_05 = UILabel::leadingAnchor(IVar3);
    //     IVar11 = UILabel::leadingAnchor(IVar2);
    //     IVar12 = UILabel::constraintEqualToAnchor_(self_05);
    //     local_48 = IVar12;
    //     self_06 = UILabel::trailingAnchor(IVar3);
    //     IVar13 = UILabel::trailingAnchor(IVar2);
    //     IVar14 = UILabel::constraintEqualToAnchor_(self_06);
    //     local_40 = IVar14;
    //     self_07 = UILabel::topAnchor(IVar3);
    //     IVar2 = UILabel::bottomAnchor(IVar2);
    //     IVar15 = UILabel::constraintEqualToAnchor_constant_(self_07,0x4000000000000000);
    //     local_38 = IVar15;
    //     IVar3 = UILabel::bottomAnchor(IVar3);
    //     self_08 = UITableViewCell::contentView(local_88);
    //     IVar16 = UITableViewCell::bottomAnchor(self_08);
    //     IVar17 = UILabel::constraintEqualToAnchor_constant_(IVar3,0xc020000000000000);
    //     local_30 = IVar17;
    //     IVar18 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_60,7);
    //     NSLayoutConstraint::activateConstraints_((ID)self);
    //     (*(code *)PTR__objc_release_00124188)(IVar18);
    //     (*(code *)PTR__objc_release_00124188)(IVar17);
    //     (*(code *)PTR__objc_release_00124188)(IVar16);
    //     (*(code *)PTR__objc_release_00124188)(self_08);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar15);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     (*(code *)PTR__objc_release_00124188)(self_07);
    //     (*(code *)PTR__objc_release_00124188)(IVar14);
    //     (*(code *)PTR__objc_release_00124188)(IVar13);
    //     (*(code *)PTR__objc_release_00124188)(self_06);
    //     (*(code *)PTR__objc_release_00124188)(IVar12);
    //     (*(code *)PTR__objc_release_00124188)(IVar11);
    //     (*(code *)PTR__objc_release_00124188)(self_05);
    //     (*(code *)PTR__objc_release_00124188)(IVar10);
    //     (*(code *)PTR__objc_release_00124188)(IVar9);
    //     (*(code *)PTR__objc_release_00124188)(self_04);
    //     (*(code *)PTR__objc_release_00124188)(self_03);
    //     (*(code *)PTR__objc_release_00124188)(IVar8);
    //     (*(code *)PTR__objc_release_00124188)(IVar7);
    //     (*(code *)PTR__objc_release_00124188)(self_02);
    //     (*(code *)PTR__objc_release_00124188)(self_01);
    //     (*(code *)PTR__objc_release_00124188)(IVar6);
    //     (*(code *)PTR__objc_release_00124188)(IVar5);
    //     (*(code *)PTR__objc_release_00124188)(self_00);
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //   }
    //   IVar2 = logs(param_1);
    //   IVar3 = objc_stub::row(param_4);
    //   local_280 = objc_stub::objectAtIndexedSubscript_(IVar2,IVar3);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   IVar2 = objc_stub::rangeOfString_(local_280,&cf_newline_s_);
    //   lVar1 = IVar2 + 0x8000000000000001;
    //   if (lVar1 == 0) {
    //     local_260 = &cf___;
    //   }
    //   else {
    //     local_260 = (cfstringStruct *)objc_stub::substringToIndex_(local_280,lVar1,IVar2);
    //     local_c8 = local_260;
    //   }
    //   IVar3 = UITableViewCell::contentView(local_88);
    //   IVar4 = UITableViewCell::viewWithTag_(IVar3,0x3e9);
    //   UITableViewCell::setText_(IVar4,local_260);
    //   (*(code *)PTR__objc_release_00124188)(IVar4);
    //   (*(code *)PTR__objc_release_00124188)(IVar3);
    //   if (lVar1 != 0) {
    //     (*(code *)PTR__objc_release_00124188)(local_c8);
    //   }
    //   if (IVar2 != 0x7fffffffffffffff) {
    //     local_280 = objc_stub::substringFromIndex_(local_280,IVar2 + 1);
    //     local_d8 = local_280;
    //   }
    //   IVar3 = UITableViewCell::contentView(local_88);
    //   IVar4 = UITableViewCell::viewWithTag_(IVar3,0x3ea);
    //   UITableViewCell::setText_(IVar4,local_280);
    //   (*(code *)PTR__objc_release_00124188)(IVar4);
    //   (*(code *)PTR__objc_release_00124188)(IVar3);
    //   if (IVar2 != 0x7fffffffffffffff) {
    //     (*(code *)PTR__objc_release_00124188)(local_d8);
    //   }
    //   IVar2 = (*(code *)PTR__objc_retain_00124190)(local_88);
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //   }
    //   return IVar2;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)logTable {
    // AFP33 L1 | addr 0x2e1a0 | AntForestGoddessPanel -[logTable]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/logTable.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::logTable(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_logTable);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _logTable;
}

- (void)setLogTable:(id)a0 {
    // AFP33 L1 | addr 0x2e1c4 | AntForestGoddessPanel -[setLogTable:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setLogTable_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setLogTable_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_logTable) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _logTable = a0;
}

- (id)logs {
    // AFP33 L1 | addr 0x2e200 | AntForestGoddessPanel -[logs]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/logs.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::logs(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_logs);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _logs;
}

- (void)setLogs:(id)a0 {
    // AFP33 L1 | addr 0x2e224 | AntForestGoddessPanel -[setLogs:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setLogs_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setLogs_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_logs) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _logs = a0;
}

- (id)statLabel {
    // AFP33 L1 | addr 0x2e260 | AntForestGoddessPanel -[statLabel]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/statLabel.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::statLabel(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_statLabel);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _statLabel;
}

- (void)setStatLabel:(id)a0 {
    // AFP33 L1 | addr 0x2e284 | AntForestGoddessPanel -[setStatLabel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setStatLabel_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setStatLabel_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_statLabel) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _statLabel = a0;
}

- (id)listTitleLabel {
    // AFP33 L1 | addr 0x2e2c0 | AntForestGoddessPanel -[listTitleLabel]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/listTitleLabel.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::listTitleLabel(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_listTitleLabel);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _listTitleLabel;
}

- (void)setListTitleLabel:(id)a0 {
    // AFP33 L1 | addr 0x2e2e4 | AntForestGoddessPanel -[setListTitleLabel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setListTitleLabel_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setListTitleLabel_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_listTitleLabel) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _listTitleLabel = a0;
}

- (id)buttons {
    // AFP33 L1 | addr 0x2e320 | AntForestGoddessPanel -[buttons]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/buttons.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::buttons(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_buttons);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _buttons;
}

- (void)setButtons:(id)a0 {
    // AFP33 L1 | addr 0x2e344 | AntForestGoddessPanel -[setButtons:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setButtons_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setButtons_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_buttons) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _buttons = a0;
}

- (id)timer {
    // AFP33 L1 | addr 0x2e380 | AntForestGoddessPanel -[timer]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/timer.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::timer(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_timer);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _timer;
}

- (void)setTimer:(id)a0 {
    // AFP33 L1 | addr 0x2e3a4 | AntForestGoddessPanel -[setTimer:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setTimer_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setTimer_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_timer) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _timer = a0;
}

- (id)logCategory {
    // AFP33 L1 | addr 0x2e3e0 | AntForestGoddessPanel -[logCategory]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/logCategory.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // long_long AntForestGoddessPanel::logCategory(ID param_1,SEL param_2)
    //
    // {
    //   return *(long_long *)(param_1 + (long)_logCategory);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _logCategory;
}

- (void)setLogCategory:(id)a0 {
    // AFP33 L1 | addr 0x2e404 | AntForestGoddessPanel -[setLogCategory:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setLogCategory_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setLogCategory_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   *(long_long *)(param_1 + (long)_logCategory) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _logCategory = a0;
}

- (id)emptyLabel {
    // AFP33 L1 | addr 0x2e430 | AntForestGoddessPanel -[emptyLabel]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/emptyLabel.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessPanel::emptyLabel(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_emptyLabel);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _emptyLabel;
}

- (void)setEmptyLabel:(id)a0 {
    // AFP33 L1 | addr 0x2e454 | AntForestGoddessPanel -[setEmptyLabel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessPanel/setEmptyLabel_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessPanel::setEmptyLabel_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_emptyLabel) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _emptyLabel = a0;
}

@end
