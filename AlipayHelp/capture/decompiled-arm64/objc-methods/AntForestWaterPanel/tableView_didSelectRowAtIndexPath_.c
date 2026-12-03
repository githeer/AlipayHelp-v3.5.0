
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

void AntForestWaterPanel::tableView_didSelectRowAtIndexPath_
               (ID param_1,SEL param_2,ID param_3,ID param_4)

{
  ID IVar1;
  ID IVar2;
  ID self;
  ID IVar3;
  ID self_00;
  ID local_88;
  ID local_48;
  
  IVar1 = filteredFriendIds(param_1);
  IVar2 = objc_stub::row(param_4);
  IVar2 = objc_stub::objectAtIndexedSubscript_(IVar1,IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  self = AntForestManager::waterFriendIds(IVar1);
  IVar3 = objc_stub::mutableCopy(self);
  if (IVar3 == 0) {
    local_88 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
    local_48 = local_88;
  }
  else {
    local_88 = IVar3;
  }
  self_00 = (*(code *)PTR__objc_retain_00124190)(local_88);
  if (IVar3 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_48);
  }
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(self);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = NSMutableArray::containsObject_(self_00,IVar2);
  if ((IVar1 & 1) == 0) {
    NSMutableArray::addObject_(self_00,IVar2);
  }
  else {
    NSMutableArray::removeObject_(self_00,IVar2);
  }
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::setWaterFriendIds_(IVar1,self_00);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::setObject_forKey_(IVar1,self_00,&cf_waterFriendIds);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  objc_stub::deselectRowAtIndexPath_animated_(param_3,param_4,1);
  IVar1 = tableView(param_1);
  objc_stub::reloadData(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

