// AFP33 v3.3.28-ci recovered implementation (GPLv3)
// 13 selectors recovered; stubs are structural placeholders.
#import "AntForestGoddessSettingsPanel.h"

@implementation AntForestGoddessSettingsPanel

- (void)viewDidLoad {
    // AFP33 L2 | addr 0x2e560 | AntForestGoddessSettingsPanel -[viewDidLoad]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/viewDidLoad.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestGoddessSettingsPanel::viewDidLoad(ID param_1,SEL param_2)
    //
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   undefined8 extraout_d0;
    //   undefined8 in_d1;
    //   undefined8 in_d2;
    //   undefined8 in_d3;
    //
    //   objc_stub::setTitle_(param_1,&cfstringStruct_00126db8);
    //   IVar1 = UIColor::systemGroupedBackgroundColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   IVar2 = objc_stub::view(param_1);
    //   objc_stub::setBackgroundColor_(IVar2,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIBarButtonItem_00141788);
    //   IVar1 = UIBarButtonItem::initWithTitle_style_target_action_
    //                     (IVar1,&cf_V,0,param_1,PTR_s_goddessClose_00141628);
    //   IVar2 = objc_stub::navigationItem(param_1);
    //   objc_stub::setLeftBarButtonItem_(IVar2,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   setSections_(param_1,0x139148);
    //   IVar1 = _objc_alloc(PTR__OBJC_CLASS___UITableView_00141720);
    //   IVar2 = objc_stub::view(param_1);
    //   objc_stub::bounds(IVar2);
    //   IVar1 = UITableView::initWithFrame_style_(IVar1,extraout_d0,in_d1,in_d2,in_d3,2);
    //   setTable_(param_1,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   IVar1 = table(param_1);
    //   objc_stub::setAutoresizingMask_(IVar1,0x12);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = table(param_1);
    //   objc_stub::setDataSource_(IVar1,param_1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = table(param_1);
    //   objc_stub::setDelegate_(IVar1,param_1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = objc_stub::view(param_1);
    //   IVar2 = table(param_1);
    //   objc_stub::addSubview_(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)goddessClose {
    // AFP33 L1 | addr 0x2e81c | AntForestGoddessSettingsPanel -[goddessClose]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/goddessClose.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestGoddessSettingsPanel::goddessClose(ID param_1,SEL param_2)
    //
    // {
    //   objc_stub::dismissViewControllerAnimated_completion_(param_1,1,0);
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (NSInteger)numberOfSectionsInTableView:(id)a0 {
    // AFP33 L2 | addr 0x2e854 | AntForestGoddessSettingsPanel -[numberOfSectionsInTableView:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/numberOfSectionsInTableView_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // long_long AntForestGoddessSettingsPanel::numberOfSectionsInTableView_
    //                     (ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   ID self;
    //   ID IVar1;
    //
    //   self = sections(param_1);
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
    // AFP33 L2 | addr 0x2e8dc | AntForestGoddessSettingsPanel -[tableView:titleForHeaderInSection:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_titleForHeaderInSection_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // ID AntForestGoddessSettingsPanel::tableView_titleForHeaderInSection_
    //              (ID param_1,SEL param_2,ID param_3,long_long param_4)
    //
    // {
    //   ID self;
    //   ID self_00;
    //   ID IVar1;
    //
    //   self = sections(param_1);
    //   self_00 = objc_stub::objectAtIndexedSubscript_(self,param_4);
    //   IVar1 = objc_stub::objectForKeyedSubscript_(self_00,&cf_t);
    //   (*(code *)PTR__objc_release_00124188)(self_00);
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   return IVar1;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(id)a1 {
    // AFP33 L2 | addr 0x2e9a8 | AntForestGoddessSettingsPanel -[tableView:numberOfRowsInSection:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_numberOfRowsInSection_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // long_long AntForestGoddessSettingsPanel::tableView_numberOfRowsInSection_
    //                     (ID param_1,SEL param_2,ID param_3,long_long param_4)
    //
    // {
    //   ID self;
    //   ID self_00;
    //   ID self_01;
    //   ID IVar1;
    //
    //   self = sections(param_1);
    //   self_00 = objc_stub::objectAtIndexedSubscript_(self,param_4);
    //   self_01 = objc_stub::objectForKeyedSubscript_(self_00,&cf_items);
    //   IVar1 = objc_stub::count(self_01);
    //   (*(code *)PTR__objc_release_00124188)(self_01);
    //   (*(code *)PTR__objc_release_00124188)(self_00);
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
    // AFP33 L3 | addr 0x2ea90 | AntForestGoddessSettingsPanel -[tableView:cellForRowAtIndexPath:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_cellForRowAtIndexPath_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // ID AntForestGoddessSettingsPanel::tableView_cellForRowAtIndexPath_
    //              (ID param_1,SEL param_2,ID param_3,ID param_4)
    //
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   ID local_48;
    //
    //   local_48 = objc_stub::dequeueReusableCellWithIdentifier_
    //                        (param_3,_tableView_cellForRowAtIndexPath__cid_1717);
    //   if (local_48 == 0) {
    //     IVar1 = _objc_alloc(PTR__OBJC_CLASS___UITableViewCell_00141738);
    //     local_48 = UITableViewCell::initWithStyle_reuseIdentifier_
    //                          (IVar1,3,_tableView_cellForRowAtIndexPath__cid_1717);
    //     (*(code *)PTR__objc_release_00124188)(0);
    //   }
    //   IVar1 = sections(param_1);
    //   IVar2 = objc_stub::section(param_4);
    //   IVar2 = objc_stub::objectAtIndexedSubscript_(IVar1,IVar2);
    //   IVar3 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_items);
    //   IVar4 = objc_stub::row(param_4);
    //   IVar4 = objc_stub::objectAtIndexedSubscript_(IVar3,IVar4);
    //   (*(code *)PTR__objc_release_00124188)(IVar3);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = objc_stub::objectAtIndexedSubscript_(IVar4);
    //   IVar2 = objc_stub::objectAtIndexedSubscript_(IVar4,1);
    //   IVar3 = objc_stub::objectAtIndexedSubscript_(IVar4);
    //   IVar4 = UITableViewCell::textLabel(local_48);
    //   UITableViewCell::setText_(IVar4,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar4);
    //   IVar1 = UIFont::systemFontOfSize_weight_
    //                     ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402e000000000000,
    //                      *(undefined8 *)PTR__UIFontWeightMedium_00124068);
    //   IVar4 = UITableViewCell::textLabel(local_48);
    //   UITableViewCell::setFont_(IVar4,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar4);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = UITableViewCell::detailTextLabel(local_48);
    //   UITableViewCell::setText_(IVar1,IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4026000000000000);
    //   IVar2 = UITableViewCell::detailTextLabel(local_48);
    //   UITableViewCell::setFont_(IVar2,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = UITableViewCell::detailTextLabel(local_48);
    //   UITableViewCell::setNumberOfLines_(IVar1,2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //   IVar2 = UITableViewCell::detailTextLabel(local_48);
    //   UITableViewCell::setTextColor_(IVar2,IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   UITableViewCell::setSelectionStyle_(local_48,0);
    //   UITableViewCell::setAccessoryView_(local_48,0);
    //   UITableViewCell::setAccessoryType_(local_48,0);
    //   IVar1 = objc_stub::hasPrefix_(IVar3,&cf_ACTION_);
    //   if ((IVar1 & 1) == 0) {
    //     IVar1 = objc_stub::length(IVar3);
    //     if (IVar1 == 0) {
    //       IVar1 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
    //       UILabel::setText_(IVar1,&cf__ceQ);
    //       IVar2 = UIFont::systemFontOfSize_weight_
    //                         ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4026000000000000,
    //                          *(undefined8 *)PTR__UIFontWeightMedium_00124068);
    //       UILabel::setFont_(IVar1);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //       IVar2 = UIColor::tertiaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //       UILabel::setTextColor_(IVar1);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //       UILabel::sizeToFit(IVar1);
    //       UITableViewCell::setAccessoryView_(local_48,IVar1);
    //       IVar1 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //       IVar2 = UITableViewCell::textLabel(local_48);
    //       UITableViewCell::setTextColor_(IVar2,IVar1);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar1);
    //     }
    //     else {
    //       IVar1 = _objc_alloc_init(PTR__OBJC_CLASS___UISwitch_00141708);
    //       IVar2 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //       IVar4 = NSUserDefaults::boolForKey_(IVar2,IVar3);
    //       UISwitch::setOn_(IVar1,IVar4);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //       _objc_setAssociatedObject(IVar1,PTR_s_toggleSwitch__001415f8,IVar3,1);
    //       UISwitch::addTarget_action_forControlEvents_
    //                 (IVar1,param_1,PTR_s_toggleSwitch__001415f8,0x1000);
    //       UITableViewCell::setAccessoryView_(local_48,IVar1);
    //       IVar1 = UIColor::labelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //       IVar2 = UITableViewCell::textLabel(local_48);
    //       UITableViewCell::setTextColor_(IVar2,IVar1);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //       (*(code *)PTR__objc_release_00124188)(IVar1);
    //     }
    //   }
    //   else {
    //     UITableViewCell::setAccessoryType_(local_48,1);
    //     IVar1 = UIColor::labelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    //     IVar2 = UITableViewCell::textLabel(local_48);
    //     UITableViewCell::setTextColor_(IVar2,IVar1);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   IVar1 = (*(code *)PTR__objc_retain_00124190)(local_48);
    //   return IVar1;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)tableView:(id)a0 didSelectRowAtIndexPath:(id)a1 {
    // AFP33 L2 | addr 0x2f1f0 | AntForestGoddessSettingsPanel -[tableView:didSelectRowAtIndexPath:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/tableView_didSelectRowAtIndexPath_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // void AntForestGoddessSettingsPanel::tableView_didSelectRowAtIndexPath_
    //                (ID param_1,SEL param_2,ID param_3,ID param_4)
    //
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   ID self;
    //   ID IVar3;
    //   SEL op;
    //   ulong uVar4;
    //
    //   IVar1 = sections(param_1);
    //   IVar2 = objc_stub::section(param_4);
    //   IVar2 = objc_stub::objectAtIndexedSubscript_(IVar1,IVar2);
    //   self = objc_stub::objectForKeyedSubscript_(IVar2,&cf_items);
    //   IVar3 = objc_stub::row(param_4);
    //   IVar3 = objc_stub::objectAtIndexedSubscript_(self,IVar3);
    //   (*(code *)PTR__objc_release_00124188)(self);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = objc_stub::objectAtIndexedSubscript_(IVar3,2);
    //   IVar2 = objc_stub::hasPrefix_(IVar1,&cf_ACTION_);
    //   if ((IVar2 & 1) != 0) {
    //     IVar1 = objc_stub::substringFromIndex_(IVar1,7);
    //     op = (SEL)_NSSelectorFromString();
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     uVar4 = _objc_opt_respondsToSelector(param_1,op);
    //     if ((uVar4 & 1) != 0) {
    //       _objc_msgSend(param_1,op);
    //     }
    //     objc_stub::deselectRowAtIndexPath_animated_(param_3,param_4,1);
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)toggleSwitch:(id)a0 {
    // AFP33 L2 | addr 0x2f3ec | AntForestGoddessSettingsPanel -[toggleSwitch:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/toggleSwitch_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessSettingsPanel::toggleSwitch_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //
    //   IVar2 = _objc_getAssociatedObject(param_3,PTR_s_toggleSwitch__001415f8);
    //   IVar3 = objc_stub::length(IVar2);
    //   if (IVar3 != 0) {
    //     IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    //     IVar4 = objc_stub::isOn(param_3);
    //     NSUserDefaults::setBool_forKey_(IVar3,IVar4,IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     IVar3 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //     puVar1 = PTR__OBJC_CLASS___NSNumber_001417d0;
    //     IVar4 = objc_stub::isOn(param_3);
    //     IVar4 = NSNumber::numberWithBool_((ID)puVar1,IVar4 & 0xffffffff);
    //     objc_stub::setValue_forKey_(IVar3,IVar4,IVar2);
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //     puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    //     objc_stub::isOn(param_3);
    //     IVar3 = NSString::stringWithFormat_((ID)puVar1,&cfstringStruct_00126d98);
    //     AntForestManager::recordStage_(IVar2,IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)table {
    // AFP33 L1 | addr 0x2f688 | AntForestGoddessSettingsPanel -[table]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/table.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessSettingsPanel::table(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_table);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _table;
}

- (void)setTable:(id)a0 {
    // AFP33 L1 | addr 0x2f6ac | AntForestGoddessSettingsPanel -[setTable:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/setTable_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessSettingsPanel::setTable_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_table) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _table = a0;
}

- (id)sections {
    // AFP33 L1 | addr 0x2f6e8 | AntForestGoddessSettingsPanel -[sections]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/sections.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestGoddessSettingsPanel::sections(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + (long)_sections);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _sections;
}

- (void)setSections:(id)a0 {
    // AFP33 L1 | addr 0x2f70c | AntForestGoddessSettingsPanel -[setSections:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestGoddessSettingsPanel/setSections_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestGoddessSettingsPanel::setSections_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + (long)_sections) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _sections = a0;
}

@end
