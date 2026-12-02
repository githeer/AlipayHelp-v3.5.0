
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___portViewDidAppear_block_invoke_4(long param_1)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  
  objc_stub::cleanMyOceanThoroughly(*(ID *)(param_1 + 0x20));
  objc_stub::queryOceanFriendList(*(ID *)(param_1 + 0x20));
  IVar1 = NSMutableOrderedSet::orderedSet((ID)PTR__OBJC_CLASS___NSMutableOrderedSet_001418a0);
  IVar2 = objc_stub::friendsRank(*(ID *)(param_1 + 0x20));
  IVar3 = objc_stub::allKeys(IVar2);
  IVar4 = objc_stub::count(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  if (IVar4 != 0) {
    IVar2 = objc_stub::friendsRank(*(ID *)(param_1 + 0x20));
    IVar3 = objc_stub::allKeys(IVar2);
    NSMutableOrderedSet::addObjectsFromArray_(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  IVar2 = objc_stub::friendsName(*(ID *)(param_1 + 0x20));
  IVar3 = objc_stub::allKeys(IVar2);
  IVar4 = objc_stub::count(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  if (IVar4 != 0) {
    IVar2 = objc_stub::friendsName(*(ID *)(param_1 + 0x20));
    IVar3 = objc_stub::allKeys(IVar2);
    NSMutableOrderedSet::addObjectsFromArray_(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  IVar2 = NSMutableOrderedSet::count(IVar1);
  if (IVar2 != 0) {
    IVar2 = *(ID *)(param_1 + 0x20);
    IVar1 = NSMutableOrderedSet::array(IVar1);
    objc_stub::scanOceanForFriends_(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  return;
}

