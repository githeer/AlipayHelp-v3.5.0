
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestHomePanel::copyLogs(ID param_1,SEL param_2)

{
  ID IVar1;
  ID IVar2;
  ID self;
  
  IVar1 = logs(param_1);
  IVar2 = objc_stub::componentsJoinedByString_(IVar1,&cf_newline_s_);
  self = UIPasteboard::generalPasteboard((ID)PTR__OBJC_CLASS___UIPasteboard_001417e8);
  UIPasteboard::setString_(self,IVar2);
  (*(code *)PTR__objc_release_00124188)(self);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::recordStage_(IVar1,0x127d58);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

