
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___portViewDidAppear_block_invoke_1984(long param_1)

{
  ID IVar1;
  ulong uVar2;
  long lVar3;
  long lVar4;
  long local_58;
  long local_38;
  
  IVar1 = _urlFromController(*(undefined8 *)(param_1 + 0x20));
  uVar2 = _isLotteryURL(IVar1);
  if ((uVar2 & 1) != 0) {
    lVar3 = _rewardBridgeFromController(*(undefined8 *)(param_1 + 0x20));
    if (lVar3 == 0) {
      local_58 = _forestBridgeFromController(*(undefined8 *)(param_1 + 0x20));
      local_38 = local_58;
    }
    else {
      local_58 = lVar3;
    }
    lVar4 = (*(code *)PTR__objc_retain_00124190)(local_58);
    if (lVar3 == 0) {
      (*(code *)PTR__objc_release_00124188)(local_38);
    }
    (*(code *)PTR__objc_release_00124188)(lVar3);
    if ((lVar4 != 0) &&
       (uVar2 = _objc_opt_respondsToSelector(lVar4,PTR_s__doFlushMessageQueue_url__0013f460),
       (uVar2 & 1) != 0)) {
      objc_stub::setLotteryBridge_(*(ID *)(param_1 + 0x28),lVar4);
      IVar1 = objc_stub::absoluteString(IVar1);
      objc_stub::setLotteryH5Url_(*(ID *)(param_1 + 0x28));
      (*(code *)PTR__objc_release_00124188)(IVar1);
    }
    objc_stub::queryLotteryTaskListWithForce_(*(ID *)(param_1 + 0x28),1);
  }
  return;
}

