
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

void ___startForestHomeWhenBridgeReady_block_invoke(long param_1)

{
  bool bVar1;
  undefined *puVar2;
  ID IVar3;
  ulong uVar4;
  undefined8 uVar5;
  long lVar6;
  dispatch_time_t dVar7;
  long lVar8;
  long local_80;
  ID local_68;
  long local_50;
  ID local_38;
  
  IVar3 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x30));
  uVar4 = _objc_opt_respondsToSelector(IVar3,PTR_s_url_00140e80);
  bVar1 = (uVar4 & 1) == 0;
  if (bVar1) {
    local_68 = 0;
  }
  else {
    local_68 = objc_stub::url(IVar3);
    local_38 = local_68;
  }
  uVar5 = (*(code *)PTR__objc_retain_00124190)(local_68);
  if (!bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_38);
  }
  if (((IVar3 == 0) || (uVar4 = _isForestHomeURL(uVar5), (uVar4 & 1) == 0)) ||
     (uVar4 = _isEarnEnergyURL(uVar5), (uVar4 & 1) != 0)) {
    lVar8 = *(long *)(*(long *)(param_1 + 0x20) + 8);
    uVar5 = *(undefined8 *)(lVar8 + 0x28);
    *(undefined8 *)(lVar8 + 0x28) = 0;
    (*(code *)PTR__objc_release_00124188)(uVar5);
  }
  else {
    lVar8 = _forestBridgeFromController(IVar3);
    if (lVar8 == 0) {
      local_80 = _objc_getAssociatedObject(IVar3,_ForestHomeBridgeKey);
      local_50 = local_80;
    }
    else {
      local_80 = lVar8;
    }
    lVar6 = (*(code *)PTR__objc_retain_00124190)(local_80);
    if (lVar8 == 0) {
      (*(code *)PTR__objc_release_00124188)(local_50);
    }
    (*(code *)PTR__objc_release_00124188)(lVar8);
    if (lVar6 == 0) {
      lVar8 = *(long *)(*(long *)(param_1 + 0x28) + 8);
      uVar4 = *(long *)(lVar8 + 0x18) + 1;
      *(ulong *)(lVar8 + 0x18) = uVar4;
      if (uVar4 < 10) {
        dVar7 = _dispatch_time(0,500000000);
        puVar2 = PTR___dispatch_main_q_00124240;
        _dispatch_after(dVar7,PTR___dispatch_main_q_00124240,
                        *(undefined8 *)(*(long *)(*(long *)(param_1 + 0x20) + 8) + 0x28));
        (*(code *)PTR__objc_release_00124188)(puVar2);
      }
      else {
        _objc_setAssociatedObject(IVar3,_ForestHomeStartKey,0,1);
        IVar3 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
        AntForestManager::recordStage_(IVar3,0x129738);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        lVar8 = *(long *)(*(long *)(param_1 + 0x20) + 8);
        uVar5 = *(undefined8 *)(lVar8 + 0x28);
        *(undefined8 *)(lVar8 + 0x28) = 0;
        (*(code *)PTR__objc_release_00124188)(uVar5);
      }
    }
    else {
      _finishForestHomeStart(IVar3,lVar6);
      lVar8 = *(long *)(*(long *)(param_1 + 0x20) + 8);
      uVar5 = *(undefined8 *)(lVar8 + 0x28);
      *(undefined8 *)(lVar8 + 0x28) = 0;
      (*(code *)PTR__objc_release_00124188)(uVar5);
    }
  }
  return;
}

