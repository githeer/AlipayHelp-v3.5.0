// AFP33 v3.3.28-ci recovered implementation (GPLv3)
// 16 selectors recovered; stubs are structural placeholders.
#import "AntForestTaskListPanel.h"

@implementation AntForestTaskListPanel

- (void)viewDidLoad {
    // AFP33 L2 | addr 0x139bc | AntForestTaskListPanel -[viewDidLoad]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/viewDidLoad.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestTaskListPanel::viewDidLoad(ID param_1,SEL param_2)
    //
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   undefined8 uVar3;
    //   undefined8 uVar4;
    //   undefined8 uVar5;
    //   undefined8 uVar6;
    //   undefined8 extraout_d0;
    //   undefined8 in_d1;
    //   undefined8 in_d2;
    //   undefined8 in_d3;
    //   ID local_70;
    //   undefined *local_68;
    //   SEL local_60;
    //   ID local_58;
    //   undefined8 local_50;
    //   undefined8 local_48;
    //   undefined8 local_40;
    //   undefined8 local_38;
    //   undefined8 local_30;
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   local_68 = PTR_AntForestTaskListPanel_001419c8;
    //   local_70 = param_1;
    //   local_60 = param_2;
    //   local_58 = param_1;
    //   UIViewController::viewDidLoad((ID)&local_70,PTR_s_viewDidLoad_001414b8);
    //   objc_stub::setTitle_(local_58,&cf_NRnUS);
    //   IVar1 = UIColor::systemGroupedBackgroundColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   IVar2 = objc_stub::view(local_58);
    //   objc_stub::setBackgroundColor_(IVar2,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIBarButtonItem_00141788);
    //   IVar1 = UIBarButtonItem::initWithTitle_style_target_action_
    //                     (IVar1,&cf_V,0,local_58,PTR_s_close_00141528);
    //   IVar2 = objc_stub::navigationItem(local_58);
    //   objc_stub::setLeftBarButtonItem_(IVar2,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   uVar3 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001388f0);
    //   uVar4 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001389c8);
    //   uVar5 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138a58);
    //   uVar6 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138cb0);
    //   local_30 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00138d58);
    //   local_50 = uVar3;
    //   local_48 = uVar4;
    //   local_40 = uVar5;
    //   local_38 = uVar6;
    //   IVar1 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_50,5);
    //   objc_stub::setLevels_(local_58);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   objc_stub::setLevelTitles_(local_58,&PTR__OBJC_CLASS___NSConstantArray_00138d70);
    //   IVar1 = _objc_alloc(PTR__OBJC_CLASS___UITableView_00141720);
    //   IVar2 = objc_stub::view(local_58);
    //   objc_stub::bounds(IVar2);
    //   IVar1 = UITableView::initWithFrame_style_(IVar1,extraout_d0,in_d1,in_d2,in_d3,2);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   UITableView::setAutoresizingMask_(IVar1,0x12);
    //   UITableView::setDataSource_(IVar1,local_58);
    //   UITableView::setDelegate_(IVar1,local_58);
    //   IVar2 = UIColor::clearColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   UITableView::setBackgroundColor_(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   IVar2 = objc_stub::view(local_58);
    //   objc_stub::addSubview_(IVar2,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   objc_stub::setTableView_(local_58,IVar1);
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

- (id)close {
    // AFP33 L1 | addr 0x13dc0 | AntForestTaskListPanel -[close]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/close.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // int AntForestTaskListPanel::close(int param_1)
    //
    // {
    //   ID IVar1;
    //
    //   IVar1 = objc_stub::dismissViewControllerAnimated_completion_((ulong)(uint)param_1,1,0);
    //   return (int)IVar1;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (NSInteger)numberOfSectionsInTableView:(id)a0 {
    // AFP33 L2 | addr 0x13df8 | AntForestTaskListPanel -[numberOfSectionsInTableView:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/numberOfSectionsInTableView_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // long_long AntForestTaskListPanel::numberOfSectionsInTableView_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   ID self;
    //   ID IVar1;
    //
    //   self = levels(param_1);
    //   IVar1 = objc_stub::count(self);
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   return IVar1;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return 0;
}

- (id)tableView:(id)a0 titleForHeaderInSection:(id)a1 {
    // AFP33 L2 | addr 0x13e80 | AntForestTaskListPanel -[tableView:titleForHeaderInSection:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_titleForHeaderInSection_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // ID AntForestTaskListPanel::tableView_titleForHeaderInSection_
    //              (ID param_1,SEL param_2,ID param_3,long_long param_4)
    //
    // {
    //   bool bVar1;
    //   undefined *self;
    //   ID IVar2;
    //   ID IVar3;
    //   ID self_00;
    //   ID self_01;
    //   ID local_18;
    //
    //   bVar1 = true;
    //   if (-1 < (long)param_4) {
    //     IVar2 = levels(param_1);
    //     IVar3 = objc_stub::count(IVar2);
    //     bVar1 = (long)IVar3 <= (long)param_4;
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //   }
    //   self = PTR__OBJC_CLASS___NSString_001416d0;
    //   if (bVar1) {
    //     local_18 = 0;
    //   }
    //   else {
    //     IVar2 = levelTitles(param_1);
    //     IVar3 = objc_stub::objectAtIndexedSubscript_(IVar2,param_4);
    //     self_00 = levels(param_1);
    //     self_01 = objc_stub::objectAtIndexedSubscript_(self_00,param_4);
    //     objc_stub::count(self_01);
    //     local_18 = NSString::stringWithFormat_((ID)self,&::cf__);
    //     (*(code *)PTR__objc_release_00124188)(self_01);
    //     (*(code *)PTR__objc_release_00124188)(self_00);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //   }
    //   return local_18;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(id)a1 {
    // AFP33 L2 | addr 0x14080 | AntForestTaskListPanel -[tableView:numberOfRowsInSection:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_numberOfRowsInSection_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // long_long AntForestTaskListPanel::tableView_numberOfRowsInSection_
    //                     (ID param_1,SEL param_2,ID param_3,long_long param_4)
    //
    // {
    //   bool bVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID local_18;
    //
    //   bVar1 = true;
    //   if (-1 < (long)param_4) {
    //     IVar2 = levels(param_1);
    //     IVar3 = objc_stub::count(IVar2);
    //     bVar1 = (long)IVar3 <= (long)param_4;
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //   }
    //   if (bVar1) {
    //     local_18 = 0;
    //   }
    //   else {
    //     IVar2 = levels(param_1);
    //     IVar3 = objc_stub::objectAtIndexedSubscript_(IVar2,param_4);
    //     local_18 = objc_stub::count(IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //   }
    //   return local_18;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return 0;
}

- (id)badgeColorForLevel:(id)a0 {
    // AFP33 L2 | addr 0x141f4 | AntForestTaskListPanel -[badgeColorForLevel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/badgeColorForLevel_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // ID AntForestTaskListPanel::badgeColorForLevel_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   ID local_18;
    //
    //   if (param_3 == 0) {
    //     local_18 = UIColor::colorWithRed_green_blue_alpha_
    //                          ((ID)PTR__OBJC_CLASS___UIColor_001416a8,0,DAT_000ec270,DAT_000ec298,
    //                           0x3ff0000000000000);
    //   }
    //   else if (param_3 == 1) {
    //     local_18 = UIColor::colorWithRed_green_blue_alpha_
    //                          ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec280,DAT_000ec298,
    //                           DAT_000ec278,0x3ff0000000000000);
    //   }
    //   else if (param_3 == 2) {
    //     local_18 = UIColor::colorWithRed_green_blue_alpha_
    //                          ((ID)PTR__OBJC_CLASS___UIColor_001416a8,0x3feb333333333333,DAT_000ec290,
    //                           DAT_000ec288,0x3ff0000000000000);
    //   }
    //   else if (param_3 == 3) {
    //     local_18 = UIColor::systemGrayColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   }
    //   else {
    //     local_18 = UIColor::colorWithRed_green_blue_alpha_
    //                          ((ID)PTR__OBJC_CLASS___UIColor_001416a8,0x3fe6666666666666,
    //                           0x3fd3333333333333,0x3fd0000000000000,0x3ff0000000000000);
    //   }
    //   return local_18;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)badgeTextForLevel:(id)a0 {
    // AFP33 L2 | addr 0x14374 | AntForestTaskListPanel -[badgeTextForLevel:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/badgeTextForLevel_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // ID AntForestTaskListPanel::badgeTextForLevel_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   ID local_18;
    //
    //   if (param_3 == 0) {
    //     local_18 = (*(code *)PTR__objc_retain_00124190)(&cf_s);
    //   }
    //   else if (param_3 == 1) {
    //     local_18 = (*(code *)PTR__objc_retain_00124190)(&cf_ibU_);
    //   }
    //   else if (param_3 == 2) {
    //     local_18 = (*(code *)PTR__objc_retain_00124190)(&cf_Ng);
    //   }
    //   else if (param_3 == 3) {
    //     local_18 = (*(code *)PTR__objc_retain_00124190)(&cf__c);
    //   }
    //   else {
    //     local_18 = (*(code *)PTR__objc_retain_00124190)(&cf__gv);
    //   }
    //   return local_18;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1 {
    // AFP33 L3 | addr 0x14468 | AntForestTaskListPanel -[tableView:cellForRowAtIndexPath:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView_cellForRowAtIndexPath_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // ID AntForestTaskListPanel::tableView_cellForRowAtIndexPath_
    //              (ID param_1,SEL param_2,ID param_3,ID param_4)
    //
    // {
    //   bool bVar1;
    //   long lVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   ID IVar5;
    //   ID IVar6;
    //   cfstringStruct *local_1a8;
    //   cfstringStruct *local_168;
    //   ID local_150;
    //   cfstringStruct *local_128;
    //   bool local_c9;
    //   cfstringStruct *local_c8;
    //   bool local_b1;
    //   cfstringStruct *local_b0;
    //   ID local_a0;
    //   ID local_90;
    //   bool local_81;
    //   cfstringStruct *local_80;
    //   ID local_50;
    //   ID local_28;
    //
    //   local_50 = objc_stub::dequeueReusableCellWithIdentifier_
    //                        (param_3,_tableView_cellForRowAtIndexPath__cid);
    //   if (local_50 == 0) {
    //     IVar3 = _objc_alloc(PTR__OBJC_CLASS___UITableViewCell_00141738);
    //     local_50 = UITableViewCell::initWithStyle_reuseIdentifier_
    //                          (IVar3,3,_tableView_cellForRowAtIndexPath__cid);
    //     (*(code *)PTR__objc_release_00124188)(0);
    //   }
    //   IVar3 = objc_stub::section(param_4);
    //   bVar1 = true;
    //   if (-1 < (long)IVar3) {
    //     IVar4 = levels(param_1);
    //     IVar5 = objc_stub::count(IVar4);
    //     bVar1 = (long)IVar5 <= (long)IVar3;
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //   }
    //   if (bVar1) {
    //     local_28 = (*(code *)PTR__objc_retain_00124190)(local_50);
    //   }
    //   else {
    //     IVar4 = levels(param_1);
    //     IVar5 = objc_stub::objectAtIndexedSubscript_(IVar4,IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //     IVar4 = objc_stub::row(param_4);
    //     if (-1 < (long)IVar4) {
    //       IVar4 = objc_stub::row(param_4);
    //       IVar6 = objc_stub::count(IVar5);
    //       if ((long)IVar4 < (long)IVar6) {
    //         IVar4 = objc_stub::row(param_4);
    //         IVar4 = objc_stub::objectAtIndexedSubscript_(IVar5,IVar4);
    //         IVar5 = objc_stub::count(IVar4);
    //         if (IVar5 == 0) {
    //           local_128 = &cf___;
    //         }
    //         else {
    //           local_128 = (cfstringStruct *)objc_stub::objectAtIndexedSubscript_(IVar4,IVar5,0);
    //           local_80 = local_128;
    //         }
    //         local_81 = IVar5 != 0;
    //         IVar5 = UITableViewCell::textLabel(local_50);
    //         UITableViewCell::setText_(IVar5,local_128);
    //         (*(code *)PTR__objc_release_00124188)(IVar5);
    //         if (local_81) {
    //           (*(code *)PTR__objc_release_00124188)(local_80);
    //         }
    //         IVar5 = UIFont::systemFontOfSize_weight_
    //                           ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402e000000000000,
    //                            *(undefined8 *)PTR__UIFontWeightMedium_00124068);
    //         IVar6 = UITableViewCell::textLabel(local_50);
    //         UITableViewCell::setFont_(IVar6,IVar5);
    //         (*(code *)PTR__objc_release_00124188)(IVar6);
    //         (*(code *)PTR__objc_release_00124188)(IVar5);
    //         if (1 < (long)IVar3) {
    //           local_150 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //           local_a0 = local_150;
    //         }
    //         else {
    //           local_150 = UIColor::labelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //           local_90 = local_150;
    //         }
    //         IVar5 = UITableViewCell::textLabel(local_50);
    //         UITableViewCell::setTextColor_(IVar5,local_150);
    //         (*(code *)PTR__objc_release_00124188)(IVar5);
    //         if (1 < (long)IVar3) {
    //           (*(code *)PTR__objc_release_00124188)(local_a0);
    //         }
    //         else {
    //           (*(code *)PTR__objc_release_00124188)(local_90);
    //         }
    //         IVar5 = objc_stub::count(IVar4);
    //         lVar2 = IVar5 - 2;
    //         if (IVar5 < 2 || lVar2 == 0) {
    //           local_168 = &cf___;
    //         }
    //         else {
    //           local_168 = (cfstringStruct *)objc_stub::objectAtIndexedSubscript_(IVar4,lVar2,2);
    //           local_b0 = local_168;
    //         }
    //         local_b1 = IVar5 >= 2 && lVar2 != 0;
    //         IVar5 = UITableViewCell::detailTextLabel(local_50);
    //         UITableViewCell::setText_(IVar5,local_168);
    //         (*(code *)PTR__objc_release_00124188)(IVar5);
    //         if (local_b1) {
    //           (*(code *)PTR__objc_release_00124188)(local_b0);
    //         }
    //         IVar5 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4026000000000000);
    //         IVar6 = UITableViewCell::detailTextLabel(local_50);
    //         UITableViewCell::setFont_(IVar6,IVar5);
    //         (*(code *)PTR__objc_release_00124188)(IVar6);
    //         (*(code *)PTR__objc_release_00124188)(IVar5);
    //         IVar5 = UITableViewCell::detailTextLabel(local_50);
    //         UITableViewCell::setNumberOfLines_(IVar5,2);
    //         (*(code *)PTR__objc_release_00124188)(IVar5);
    //         IVar5 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //         IVar6 = UITableViewCell::detailTextLabel(local_50);
    //         UITableViewCell::setTextColor_(IVar6,IVar5);
    //         (*(code *)PTR__objc_release_00124188)(IVar6);
    //         (*(code *)PTR__objc_release_00124188)(IVar5);
    //         UITableViewCell::setSelectionStyle_(local_50,0);
    //         IVar5 = objc_stub::count(IVar4);
    //         lVar2 = IVar5 - 1;
    //         if (IVar5 == 0 || lVar2 == 0) {
    //           local_1a8 = &cf___;
    //         }
    //         else {
    //           local_1a8 = (cfstringStruct *)objc_stub::objectAtIndexedSubscript_(IVar4,lVar2,1);
    //           local_c8 = local_1a8;
    //         }
    //         local_c9 = IVar5 != 0 && lVar2 != 0;
    //         IVar4 = (*(code *)PTR__objc_retain_00124190)(local_1a8);
    //         if (local_c9) {
    //           (*(code *)PTR__objc_release_00124188)(local_c8);
    //         }
    //         if ((IVar3 - 1 == 0 || (long)IVar3 < 1) &&
    //            (IVar5 = objc_stub::length(IVar4,IVar3 - 1), IVar5 != 0)) {
    //           IVar5 = _objc_alloc_init(PTR__OBJC_CLASS___UISwitch_00141708);
    //           IVar6 = NSUserDefaults::standardUserDefaults
    //                             ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //           IVar4 = NSUserDefaults::boolForKey_(IVar6,IVar4);
    //           UISwitch::setOn_(IVar5,IVar4);
    //           (*(code *)PTR__objc_release_00124188)(IVar6);
    //           IVar4 = objc_stub::row(param_4);
    //           UISwitch::setTag_(IVar5,IVar3 * 1000 + IVar4);
    //           UISwitch::addTarget_action_forControlEvents_
    //                     (IVar5,param_1,PTR_s_toggleTask__00141530,0x1000);
    //           UITableViewCell::setAccessoryView_(local_50,IVar5);
    //         }
    //         else {
    //           IVar4 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
    //           IVar5 = badgeTextForLevel_(param_1,IVar3);
    //           UILabel::setText_(IVar4);
    //           (*(code *)PTR__objc_release_00124188)(IVar5);
    //           IVar5 = UIFont::systemFontOfSize_weight_
    //                             ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4026000000000000,
    //                              *(undefined8 *)PTR__UIFontWeightSemibold_00124078);
    //           UILabel::setFont_(IVar4);
    //           (*(code *)PTR__objc_release_00124188)(IVar5);
    //           IVar3 = badgeColorForLevel_(param_1,IVar3);
    //           UILabel::setTextColor_(IVar4);
    //           (*(code *)PTR__objc_release_00124188)(IVar3);
    //           UILabel::sizeToFit(IVar4);
    //           UITableViewCell::setAccessoryView_(local_50,IVar4);
    //         }
    //         IVar3 = (*(code *)PTR__objc_retain_00124190)(local_50);
    //         return IVar3;
    //       }
    //     }
    //     local_28 = (*(code *)PTR__objc_retain_00124190)(local_50);
    //   }
    //   return local_28;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)toggleTask:(id)a0 {
    // AFP33 L2 | addr 0x14e14 | AntForestTaskListPanel -[toggleTask:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/toggleTask_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestTaskListPanel::toggleTask_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   bool bVar1;
    //   long lVar2;
    //   long lVar3;
    //   undefined *puVar4;
    //   ID IVar5;
    //   ID IVar6;
    //   ID IVar7;
    //   ID IVar8;
    //   cfstringStruct *local_d8;
    //   cfstringStruct *local_78;
    //
    //   IVar5 = objc_stub::tag(param_3);
    //   lVar2 = (long)IVar5 / 1000;
    //   IVar5 = objc_stub::tag(param_3);
    //   lVar3 = (long)IVar5 % 1000;
    //   bVar1 = true;
    //   if (-1 < lVar2) {
    //     IVar5 = levels(param_1);
    //     IVar6 = objc_stub::count(IVar5);
    //     bVar1 = (long)IVar6 <= lVar2;
    //     (*(code *)PTR__objc_release_00124188)(IVar5);
    //   }
    //   if (!bVar1) {
    //     IVar5 = levels(param_1);
    //     IVar6 = objc_stub::objectAtIndexedSubscript_(IVar5,lVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar5);
    //     if (-1 < lVar3) {
    //       IVar5 = objc_stub::count(IVar6);
    //       if (lVar3 < (long)IVar5) {
    //         IVar5 = objc_stub::objectAtIndexedSubscript_(IVar6,lVar3 - IVar5,lVar3);
    //         IVar6 = objc_stub::count(IVar5);
    //         lVar2 = IVar6 - 1;
    //         if (IVar6 == 0 || lVar2 == 0) {
    //           local_d8 = &cf___;
    //         }
    //         else {
    //           local_d8 = (cfstringStruct *)objc_stub::objectAtIndexedSubscript_(IVar5,lVar2,1);
    //           local_78 = local_d8;
    //         }
    //         IVar7 = (*(code *)PTR__objc_retain_00124190)(local_d8);
    //         if (IVar6 != 0 && lVar2 != 0) {
    //           (*(code *)PTR__objc_release_00124188)(local_78);
    //         }
    //         IVar6 = objc_stub::length(IVar7);
    //         if (IVar6 != 0) {
    //           IVar6 = NSUserDefaults::standardUserDefaults
    //                             ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //           IVar8 = objc_stub::isOn(param_3);
    //           NSUserDefaults::setBool_forKey_(IVar6,IVar8,IVar7);
    //           (*(code *)PTR__objc_release_00124188)(IVar6);
    //           IVar6 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //           puVar4 = PTR__OBJC_CLASS___NSNumber_001417d0;
    //           IVar8 = objc_stub::isOn(param_3);
    //           IVar8 = NSNumber::numberWithBool_((ID)puVar4,IVar8 & 0xffffffff);
    //           objc_stub::setValue_forKey_(IVar6,IVar8,IVar7);
    //           (*(code *)PTR__objc_release_00124188)(IVar8);
    //           (*(code *)PTR__objc_release_00124188)(IVar6);
    //           IVar6 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //           puVar4 = PTR__OBJC_CLASS___NSString_001416d0;
    //           IVar5 = objc_stub::objectAtIndexedSubscript_(IVar5,0);
    //           objc_stub::isOn(param_3);
    //           IVar7 = NSString::stringWithFormat_((ID)puVar4,&cfstringStruct_00126d98);
    //           AntForestManager::recordStage_(IVar6,IVar7);
    //           (*(code *)PTR__objc_release_00124188)(IVar7);
    //           (*(code *)PTR__objc_release_00124188)(IVar5);
    //           (*(code *)PTR__objc_release_00124188)(IVar6);
    //         }
    //       }
    //     }
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)tableView {
    // AFP33 L1 | addr 0x15310 | AntForestTaskListPanel -[tableView]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/tableView.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestTaskListPanel::tableView(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_tableView);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _tableView;
}

- (void)setTableView:(id)a0 {
    // AFP33 L1 | addr 0x15334 | AntForestTaskListPanel -[setTableView:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/setTableView_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestTaskListPanel::setTableView_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_tableView) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _tableView = a0;
}

- (id)levels {
    // AFP33 L1 | addr 0x15370 | AntForestTaskListPanel -[levels]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/levels.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestTaskListPanel::levels(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_levels);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _levels;
}

- (void)setLevels:(id)a0 {
    // AFP33 L1 | addr 0x15394 | AntForestTaskListPanel -[setLevels:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/setLevels_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestTaskListPanel::setLevels_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_levels) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _levels = a0;
}

- (id)levelTitles {
    // AFP33 L1 | addr 0x153d0 | AntForestTaskListPanel -[levelTitles]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/levelTitles.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestTaskListPanel::levelTitles(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_levelTitles);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _levelTitles;
}

- (void)setLevelTitles:(id)a0 {
    // AFP33 L1 | addr 0x153f4 | AntForestTaskListPanel -[setLevelTitles:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestTaskListPanel/setLevelTitles_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestTaskListPanel::setLevelTitles_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_levelTitles) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _levelTitles = a0;
}

@end
