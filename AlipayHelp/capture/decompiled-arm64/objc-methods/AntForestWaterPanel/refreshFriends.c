
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestWaterPanel::refreshFriends(ID param_1,SEL param_2)

{
  ID IVar1;
  
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::refreshWaterFriends(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

