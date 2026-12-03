
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestWaterPanel::reloadFriends(ID param_1,SEL param_2)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  ID self_00;
  ID IVar3;
  ID IVar4;
  
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar2 = AntForestManager::friendsRank(IVar1);
  self_00 = objc_stub::allKeys(IVar2);
  self = PTR__OBJC_CLASS___NSPredicate_001417b0;
  (*(code *)PTR__objc_retain_00124190)(IVar1);
  IVar3 = NSPredicate::predicateWithBlock_((ID)self);
  IVar4 = objc_stub::filteredArrayUsingPredicate_(self_00);
  setFriendIds_(param_1,IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(self_00);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = friendIds(param_1);
  (*(code *)PTR__objc_retain_00124190)(IVar1);
  IVar1 = objc_stub::sortedArrayUsingComparator_(IVar2);
  setFriendIds_(param_1,IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar1 = searchController(param_1);
  objc_stub::updateSearchResultsForSearchController_(param_1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

