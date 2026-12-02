
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestSchedulePanel::addTime(ID param_1,SEL param_2)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID self;
  long_long lVar5;
  ID local_88;
  ID local_40;
  
  IVar1 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
  NSDateFormatter::setDateFormat_(IVar1,&cf_HH_mm);
  IVar2 = picker(param_1);
  IVar3 = objc_stub::date(IVar2);
  IVar1 = NSDateFormatter::stringFromDate_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar3 = AntForestManager::scheduledTimes(IVar2);
  IVar4 = objc_stub::mutableCopy(IVar3);
  if (IVar4 == 0) {
    local_88 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
    local_40 = local_88;
  }
  else {
    local_88 = IVar4;
  }
  self = (*(code *)PTR__objc_retain_00124190)(local_88);
  if (IVar4 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_40);
  }
  (*(code *)PTR__objc_release_00124188)(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  lVar5 = editingIndex(param_1);
  if (lVar5 != 0x7fffffffffffffff) {
    lVar5 = editingIndex(param_1);
    NSMutableArray::removeObjectAtIndex_(self,lVar5);
  }
  IVar2 = NSMutableArray::containsObject_(self,IVar1);
  if ((IVar2 & 1) == 0) {
    NSMutableArray::addObject_(self,IVar1);
  }
  NSMutableArray::sortUsingSelector_(self,PTR_s_compare__001414d0);
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::setScheduledTimes_(IVar1,self);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::setObject_forKey_(IVar1,self,&cf_scheduledCollectTimes);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  setEditingIndex_(param_1,_NSNotFound);
  IVar1 = saveButton(param_1);
  objc_stub::setTitle_forState_(IVar1,&cf_mRe,0);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = tableView(param_1);
  objc_stub::reloadData(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  updateEmptyState(param_1);
  return;
}

