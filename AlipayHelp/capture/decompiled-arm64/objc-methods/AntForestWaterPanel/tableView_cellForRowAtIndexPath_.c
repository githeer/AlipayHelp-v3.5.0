
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestWaterPanel::tableView_cellForRowAtIndexPath_
             (ID param_1,SEL param_2,ID param_3,ID param_4)

{
  undefined8 uVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  cfstringStruct *local_a8;
  ID local_80;
  ID local_40;
  
  IVar2 = objc_stub::dequeueReusableCellWithIdentifier_(param_3,&cf_waterFriend);
  if (IVar2 == 0) {
    IVar3 = _objc_alloc(PTR__OBJC_CLASS___UITableViewCell_00141738);
    local_80 = UITableViewCell::initWithStyle_reuseIdentifier_(IVar3,0,&cf_waterFriend);
    local_40 = local_80;
  }
  else {
    local_80 = IVar2;
  }
  IVar3 = (*(code *)PTR__objc_retain_00124190)(local_80);
  if (IVar2 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_40);
  }
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = filteredFriendIds(param_1);
  IVar4 = objc_stub::row(param_4);
  IVar4 = objc_stub::objectAtIndexedSubscript_(IVar2,IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar5 = AntForestManager::friendsName(IVar2);
  IVar6 = objc_stub::objectForKeyedSubscript_(IVar5,IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  local_a8 = (cfstringStruct *)
             AntForestManager::extractNameFromDictionary_((ID)PTR_AntForestManager_001416e8,IVar6);
  IVar2 = objc_stub::length((ID)local_a8);
  if (IVar2 == 0) {
    local_a8 = &cf__YS;
  }
  IVar2 = UITableViewCell::textLabel(IVar3);
  UITableViewCell::setText_(IVar2,local_a8);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar5 = AntForestManager::waterFriendIds(IVar2);
  IVar4 = objc_stub::containsObject_(IVar5,IVar4);
  uVar1 = 3;
  if ((IVar4 & 1) == 0) {
    uVar1 = 0;
  }
  UITableViewCell::setAccessoryType_(IVar3,uVar1);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = (*(code *)PTR__objc_retain_00124190)(IVar3);
  return IVar2;
}

