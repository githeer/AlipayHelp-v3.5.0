
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* Function Stack Size: 0x18 bytes */

void AntForestWaterPanel::updateSearchResultsForSearchController_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  undefined *self;
  ID IVar2;
  ID self_00;
  ID local_100;
  ID local_d0;
  ID local_c0;
  ID local_b0;
  bool local_a1;
  undefined8 *local_a0;
  undefined8 *local_90;
  undefined *local_88;
  undefined4 local_80;
  undefined4 local_7c;
  code *local_78;
  undefined *local_70;
  undefined8 local_68;
  undefined8 local_60;
  byte local_51;
  ID local_50;
  ID local_48;
  ID local_40;
  ID local_38;
  SEL local_30;
  ID local_28;
  
  local_38 = param_3;
  local_30 = param_2;
  local_28 = param_1;
  IVar2 = objc_stub::searchBar(param_3);
  self_00 = objc_stub::text(IVar2);
  local_40 = objc_stub::lowercaseString(self_00);
  (*(code *)PTR__objc_release_00124188)(self_00);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  local_48 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar2 = objc_stub::length(local_40);
  local_51 = 0;
  bVar1 = IVar2 == 0;
  if (bVar1) {
    local_100 = objc_stub::friendIds(local_28);
    local_d0 = local_100;
  }
  else {
    IVar2 = objc_stub::friendIds(local_28);
    self = PTR__OBJC_CLASS___NSPredicate_001417b0;
    local_51 = 1;
    local_88 = PTR___NSConcreteStackBlock_00124210;
    local_80 = 0xc2000000;
    local_7c = 0;
    local_78 = ___62__AntForestWaterPanel_updateSearchResultsForSearchController___block_invoke;
    local_70 = &___block_descriptor_48_e8_32s40s_e35_B24__0__NSString_8__NSDictionary_16l;
    local_90 = &local_68;
    local_50 = IVar2;
    local_68 = (*(code *)PTR__objc_retain_00124190)(local_48);
    local_a0 = &local_60;
    local_60 = (*(code *)PTR__objc_retain_00124190)(local_40);
    local_b0 = NSPredicate::predicateWithBlock_((ID)self,&local_88);
    local_100 = objc_stub::filteredArrayUsingPredicate_(IVar2);
    local_c0 = local_100;
  }
  local_a1 = !bVar1;
  objc_stub::setFilteredFriendIds_(local_28,local_100);
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_d0);
  }
  else {
    (*(code *)PTR__objc_release_00124188)(local_c0);
    (*(code *)PTR__objc_release_00124188)(local_b0);
  }
  if ((local_51 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_50);
  }
  IVar2 = objc_stub::tableView(local_28);
  objc_stub::reloadData(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  if (local_a1) {
    *local_a0 = 0;
    *local_90 = 0;
  }
  return;
}

