
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

bool _isSelfForestHomeURL(ID param_1)

{
  ulong uVar1;
  cfstringStruct *pcVar2;
  ID IVar3;
  ID IVar4;
  ID self;
  uint local_64;
  cfstringStruct *local_60;
  bool local_11;
  
  uVar1 = _isForestHomeURL(param_1);
  if ((uVar1 & 1) == 0) {
    local_11 = false;
  }
  else {
    pcVar2 = (cfstringStruct *)objc_stub::absoluteString(param_1);
    if (pcVar2 == (cfstringStruct *)0x0) {
      local_60 = &cf___;
    }
    else {
      local_60 = pcVar2;
    }
    IVar3 = (*(code *)PTR__objc_retain_00124190)(local_60);
    (*(code *)PTR__objc_release_00124188)(pcVar2);
    IVar4 = objc_stub::containsString_(IVar3,&cf_userId_);
    if ((IVar4 & 1) == 0) {
      local_11 = true;
    }
    else {
      IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
      self = AntForestManager::myUserId(IVar4);
      (*(code *)PTR__objc_release_00124188)(IVar4);
      IVar4 = objc_stub::length(self);
      local_64 = 0;
      if (IVar4 != 0) {
        IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_userId___);
        IVar3 = objc_stub::containsString_(IVar3);
        local_64 = (uint)IVar3;
        (*(code *)PTR__objc_release_00124188)(IVar4);
      }
      local_11 = (local_64 & 1) != 0;
    }
  }
  return local_11;
}

