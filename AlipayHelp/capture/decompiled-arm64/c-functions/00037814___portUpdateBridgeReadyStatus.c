
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

void _portUpdateBridgeReadyStatus(ID param_1,undefined8 param_2,undefined8 param_3)

{
  undefined *puVar1;
  code *pcVar2;
  uint uVar3;
  ulong uVar4;
  ID IVar5;
  ID local_f8;
  undefined *local_a8;
  undefined4 local_a0;
  undefined4 local_9c;
  code *local_98;
  undefined *local_90;
  undefined8 local_88;
  undefined8 local_80;
  byte local_71;
  ID local_70;
  undefined8 local_68;
  ID local_60;
  byte local_45;
  int local_44;
  undefined8 local_40;
  undefined8 local_38;
  undefined8 local_30;
  ID local_28;
  
  local_38 = param_3;
  local_30 = param_2;
  local_28 = param_1;
  if (_originalUpdateBridgeReadyStatus != (code *)0x0) {
    (*_originalUpdateBridgeReadyStatus)(param_1,param_2,param_3);
  }
  local_40 = _forestControllerForBridge(local_28);
  uVar4 = _isEnergyRain(0,local_40);
  if (((uVar4 & 1) == 0) && ((_portUpdateBridgeReadyStatus_isUpdatingBridge & 1) == 0)) {
    _portUpdateBridgeReadyStatus_isUpdatingBridge = 1;
    local_45 = 0;
    uVar3 = _objc_opt_respondsToSelector(local_28,PTR_s_isBridgeReady_00141658);
    if (((uVar3 & 1) == 0) ||
       (IVar5 = _objc_msgSend(local_28,PTR_s_isBridgeReady_00141658), (IVar5 & 1) != 0)) {
      local_60 = _forestControllerForBridge(local_28);
      local_71 = 0;
      uVar3 = _objc_opt_respondsToSelector(local_60,PTR_s_url_00140e80);
      if ((uVar3 & 1) == 0) {
        local_f8 = 0;
      }
      else {
        local_f8 = objc_stub::url(local_60);
        local_71 = 1;
        local_70 = local_f8;
      }
      local_68 = (*(code *)PTR__objc_retain_00124190)(local_f8);
      if ((local_71 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_70);
      }
      uVar3 = _isForestHomeURL(local_68);
      if (((uVar3 & 1) != 0) && (uVar3 = _isEarnEnergyURL(local_68), (uVar3 & 1) == 0)) {
        _objc_setAssociatedObject(local_60,_ForestHomeBridgeKey,local_28,1);
        puVar1 = PTR___dispatch_main_q_00124240;
        local_a8 = PTR___NSConcreteStackBlock_00124210;
        local_a0 = 0xc2000000;
        local_9c = 0;
        local_98 = ___portUpdateBridgeReadyStatus_block_invoke;
        local_90 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
        local_88 = (*(code *)PTR__objc_retain_00124190)(local_60);
        local_80 = (*(code *)PTR__objc_retain_00124190)(local_28);
        _dispatch_async(puVar1,&local_a8);
        (*(code *)PTR__objc_release_00124188)(puVar1);
        local_80 = 0;
        local_88 = 0;
      }
      local_68 = 0;
      local_60 = 0;
      local_44 = 0;
    }
    else {
      local_44 = 1;
    }
    _portUpdateBridgeReadyStatus_isUpdatingBridge = 0;
    if ((local_45 & 1) != 0) {
      _objc_exception_rethrow();
                    /* WARNING: Does not return */
      pcVar2 = (code *)SoftwareBreakpoint(1,0x37bb8);
      (*pcVar2)();
    }
    if (((local_44 != 0) && (local_44 != 2)) && (local_44 == 3)) {
                    /* WARNING: Does not return */
      pcVar2 = (code *)SoftwareBreakpoint(1,0x37cc8);
      (*pcVar2)();
    }
  }
  return;
}

