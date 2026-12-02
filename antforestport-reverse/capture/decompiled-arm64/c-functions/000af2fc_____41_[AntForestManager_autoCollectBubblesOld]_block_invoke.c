
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___41__AntForestManager_autoCollectBubblesOld__block_invoke(long param_1)

{
  ID IVar1;
  ID IVar2;
  
  objc_stub::collectMaturedWaitingBubbles(*(ID *)(param_1 + 0x20));
  IVar1 = *(ID *)(param_1 + 0x20);
  IVar2 = objc_stub::failedTimes(IVar1);
  objc_stub::setFailedTimes_(IVar1,(ulong)((int)IVar2 + 1));
  IVar1 = NSNotificationCenter::defaultCenter((ID)PTR__OBJC_CLASS___NSNotificationCenter_001417a8);
  NSNotificationCenter::postNotificationName_object_(IVar1,&cf_LogUpdated,0);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

