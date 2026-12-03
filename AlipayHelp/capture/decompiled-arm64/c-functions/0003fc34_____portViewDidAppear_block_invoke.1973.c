
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___portViewDidAppear_block_invoke_1973(long param_1)

{
  ID IVar1;
  ulong uVar2;
  long lVar3;
  ID IVar4;
  ID IVar5;
  ID local_90;
  long local_68;
  ID local_48;
  long local_38;
  
  IVar1 = _urlFromController(*(undefined8 *)(param_1 + 0x20));
  uVar2 = _isPatrolURL(IVar1,*(undefined8 *)(param_1 + 0x20));
  if ((uVar2 & 1) != 0) {
    lVar3 = _rewardBridgeFromController(*(undefined8 *)(param_1 + 0x20));
    if (lVar3 == 0) {
      local_68 = _forestBridgeFromController(*(undefined8 *)(param_1 + 0x20));
      local_38 = local_68;
    }
    else {
      local_68 = lVar3;
    }
    IVar4 = (*(code *)PTR__objc_retain_00124190)(local_68);
    if (lVar3 == 0) {
      (*(code *)PTR__objc_release_00124188)(local_38);
    }
    (*(code *)PTR__objc_release_00124188)(lVar3);
    if ((IVar4 != 0) &&
       (uVar2 = _objc_opt_respondsToSelector(IVar4,PTR_s__doFlushMessageQueue_url__0013f460),
       (uVar2 & 1) != 0)) {
      IVar5 = objc_stub::monopolyBridge(*(ID *)(param_1 + 0x28));
      (*(code *)PTR__objc_release_00124188)();
      if (IVar5 != IVar4) {
        objc_stub::setMonopolyBridge_(*(ID *)(param_1 + 0x28),IVar4);
        IVar1 = objc_stub::absoluteString(IVar1);
        if (IVar1 == 0) {
          local_90 = objc_stub::absoluteString(*(ID *)(param_1 + 0x30));
          local_48 = local_90;
        }
        else {
          local_90 = IVar1;
        }
        objc_stub::setMonopolyH5Url_(*(ID *)(param_1 + 0x28),local_90);
        if (IVar1 == 0) {
          (*(code *)PTR__objc_release_00124188)(local_48);
        }
        (*(code *)PTR__objc_release_00124188)(IVar1);
        objc_stub::recordStage_(*(ID *)(param_1 + 0x28),&cf_eHrOb0Wn_NbR1__v___);
      }
    }
    objc_stub::queryMonopolyTaskListWithForce_(*(ID *)(param_1 + 0x28),1);
    IVar1 = objc_stub::monopolyDrawerOpened(*(ID *)(param_1 + 0x28));
    if ((IVar1 & 1) == 0) {
      objc_stub::openMonopolyTaskPanelOnWebView(*(ID *)(param_1 + 0x28));
    }
    _installPatrolAutoPilot(*(undefined8 *)(param_1 + 0x20));
  }
  return;
}

