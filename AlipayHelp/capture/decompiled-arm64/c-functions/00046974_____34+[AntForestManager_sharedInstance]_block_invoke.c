
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_unsafeClaimAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */

void ___34__AntForestManager_sharedInstance__block_invoke(long param_1)

{
  dispatch_queue_t pdVar1;
  ID IVar2;
  dispatch_queue_t pdVar3;
  ID IVar4;
  cfstringStruct *pcVar5;
  undefined8 uVar6;
  cfstringStruct *local_60;
  
  IVar2 = _objc_alloc_init(*(undefined8 *)(param_1 + 0x20));
  IVar4 = _afm;
  _afm = IVar2;
  (*(code *)PTR__objc_release_00124188)(IVar4);
  objc_stub::clearProbeLogs(_afm);
  pdVar3 = _dispatch_queue_create("antforest_query",(dispatch_queue_attr_t)0x0);
  pdVar1 = _globalSerialQueueQuery;
  _globalSerialQueueQuery = pdVar3;
  (*(code *)PTR__objc_release_00124188)(pdVar1);
  pdVar3 = _dispatch_queue_create("antforest_collect",(dispatch_queue_attr_t)0x0);
  pdVar1 = _globalSerialQueueCollect;
  _globalSerialQueueCollect = pdVar3;
  (*(code *)PTR__objc_release_00124188)(pdVar1);
  pdVar3 = _dispatch_queue_create("antforest_test",(dispatch_queue_attr_t)0x0);
  pdVar1 = _globalSerialQueueTest;
  _globalSerialQueueTest = pdVar3;
  (*(code *)PTR__objc_release_00124188)(pdVar1);
  IVar2 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
  IVar4 = _recordedCollectedBubbles;
  _recordedCollectedBubbles = IVar2;
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar2 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
  IVar4 = _pendingCollectBubbles;
  _pendingCollectBubbles = IVar2;
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar2 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
  IVar4 = _takeLookVisitedFriends;
  _takeLookVisitedFriends = IVar2;
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar2 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  IVar4 = _deferredFriendRankIds;
  _deferredFriendRankIds = IVar2;
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar2 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  IVar4 = _reviveQueue;
  _reviveQueue = IVar2;
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar2 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
  IVar4 = _reviveQueuedIds;
  _reviveQueuedIds = IVar2;
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar2 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
  IVar4 = _todayCollectedAnimalKeys;
  _todayCollectedAnimalKeys = IVar2;
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar2 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
  IVar4 = _lastAnimalCollectAttemptTimes;
  _lastAnimalCollectAttemptTimes = IVar2;
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar2 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
  IVar4 = _shieldReportedFriendsInRound;
  _shieldReportedFriendsInRound = IVar2;
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar2 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
  IVar4 = _sDoubleCollectCheckedUsers;
  _sDoubleCollectCheckedUsers = IVar2;
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  pcVar5 = (cfstringStruct *)NSUserDefaults::stringForKey_(IVar4,&cf_rewardTaskStartTime);
  if (pcVar5 == (cfstringStruct *)0x0) {
    local_60 = &cf_07_00;
  }
  else {
    local_60 = pcVar5;
  }
  objc_stub::setRewardTaskStartTime_(_afm,local_60);
  (*(code *)PTR__objc_release_00124188)(pcVar5);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  objc_stub::ensureBackgroundPulseTimer(_afm);
  IVar4 = NSNotificationCenter::defaultCenter((ID)PTR__OBJC_CLASS___NSNotificationCenter_001417a8);
  uVar6 = *(undefined8 *)PTR__UIApplicationSignificantTimeChangeNotification_00124048;
  IVar2 = NSOperationQueue::mainQueue((ID)PTR__OBJC_CLASS___NSOperationQueue_00141860);
  NSNotificationCenter::addObserverForName_object_queue_usingBlock_
            (IVar4,uVar6,0,IVar2,&___block_literal_global);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSNotificationCenter::defaultCenter((ID)PTR__OBJC_CLASS___NSNotificationCenter_001417a8);
  uVar6 = *(undefined8 *)PTR__UIApplicationDidBecomeActiveNotification_00124040;
  IVar2 = NSOperationQueue::mainQueue((ID)PTR__OBJC_CLASS___NSOperationQueue_00141860);
  NSNotificationCenter::addObserverForName_object_queue_usingBlock_
            (IVar4,uVar6,0,IVar2,&___block_literal_global_12);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  return;
}

