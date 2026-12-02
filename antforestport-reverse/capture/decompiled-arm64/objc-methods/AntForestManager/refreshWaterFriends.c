
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::refreshWaterFriends(ID param_1,SEL param_2)

{
  ID self;
  
  self = friendsRank(param_1);
  objc_stub::removeAllObjects(self);
  (*(code *)PTR__objc_release_00124188)(self);
  _waterFriendRefreshPending = 1;
  queryTotalRank(param_1);
  recordStage_(param_1,0x12b7b8);
  return;
}

