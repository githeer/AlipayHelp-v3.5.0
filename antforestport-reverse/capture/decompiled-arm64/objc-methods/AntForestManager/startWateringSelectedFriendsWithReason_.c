
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::startWateringSelectedFriendsWithReason_(ID param_1,SEL param_2,ID param_3)

{
  undefined *puVar1;
  undefined *puVar2;
  ID IVar3;
  ID self;
  ID IVar4;
  ID self_00;
  cfstringStruct *local_88;
  undefined *local_58;
  
  puVar1 = PTR__OBJC_CLASS___NSOrderedSet_001418e0;
  if ((_waterRunning & 1) == 0) {
    puVar2 = (undefined *)waterFriendIds(param_1);
    if (puVar2 == (undefined *)0x0) {
      local_58 = PTR____NSArray0__struct_00124328;
    }
    else {
      local_58 = puVar2;
    }
    IVar3 = NSOrderedSet::orderedSetWithArray_((ID)puVar1,local_58);
    self = NSOrderedSet::array(IVar3);
    IVar4 = NSPredicate::predicateWithBlock_
                      ((ID)PTR__OBJC_CLASS___NSPredicate_001417b0,&___block_literal_global_274);
    self_00 = NSOrderedSet::filteredArrayUsingPredicate_(self);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    (*(code *)PTR__objc_release_00124188)(self);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(puVar2);
    IVar3 = NSOrderedSet::count(self_00);
    if (IVar3 == 0) {
      recordStage_(param_1,0x12b4f8);
    }
    else {
      IVar3 = jsBridge(param_1);
      (*(code *)PTR__objc_release_00124188)();
      puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
      if (IVar3 == 0) {
        recordStage_(param_1,0x12b518);
      }
      else {
        _waterRunning = 1;
        _waterQueueIndex = 0;
        if (param_3 == 0) {
          local_88 = &cf_KbRGm4l;
        }
        else {
          local_88 = (cfstringStruct *)param_3;
        }
        _waterRunReason = local_88;
        _waterQueue = self_00;
        NSOrderedSet::count(self_00);
        waterGrams(param_1);
        IVar3 = NSString::stringWithFormat_((ID)puVar1,&cf_Gm4l);
        recordStage_(param_1,IVar3);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        waterStartNextFriend(param_1);
      }
    }
  }
  else {
    recordStage_(param_1,0x12b4d8);
  }
  return;
}

