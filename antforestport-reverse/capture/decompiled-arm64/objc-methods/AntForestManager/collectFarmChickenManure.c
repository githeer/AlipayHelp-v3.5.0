
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::collectFarmChickenManure(ID param_1,SEL param_2)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  ID IVar4;
  ID self;
  undefined8 uVar5;
  double extraout_d0;
  ID local_e8;
  ID local_d8;
  ID local_90;
  ID local_68;
  ID local_58;
  ID local_48;
  
  IVar4 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  if (extraout_d0 - _collectFarmChickenManure_lastChickenCollectTime < 10.0) {
    return;
  }
  _collectFarmChickenManure_lastChickenCollectTime = extraout_d0;
  recordStage_(param_1,0x12f638);
  IVar4 = farmBridge(param_1);
  bVar3 = false;
  bVar2 = false;
  bVar1 = false;
  if (IVar4 != 0) {
    local_48 = farmBridge(param_1);
    bVar3 = true;
    local_58 = jsBridge(param_1);
    bVar2 = true;
    if (local_48 != local_58) {
      local_d8 = farmBridge(param_1);
      bVar1 = true;
      local_68 = local_d8;
      goto LAB_0009259c;
    }
  }
  local_d8 = 0;
LAB_0009259c:
  self = (*(code *)PTR__objc_retain_00124190)(local_d8);
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_68);
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_58);
  }
  if (bVar3) {
    (*(code *)PTR__objc_release_00124188)(local_48);
  }
  (*(code *)PTR__objc_release_00124188)(IVar4);
  if (self != 0) {
    NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    IVar4 = effectiveUrlForBridge_(param_1,self);
    if (IVar4 == 0) {
      local_e8 = effectiveUrlForSceneCode_(param_1,0x1281b8);
      local_90 = local_e8;
    }
    else {
      local_e8 = IVar4;
    }
    uVar5 = (*(code *)PTR__objc_retain_00124190)(local_e8);
    if (IVar4 == 0) {
      (*(code *)PTR__objc_release_00124188)(local_90);
    }
    (*(code *)PTR__objc_release_00124188)(IVar4);
    IVar4 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                       &
                       cf____handlerName___rpc___data____operationType___alipay_orchard_manure_collect___showError__false__showLoading__false__requestData_____source___alipayfarm_____getResponse__true___callbackId___rpc_________
                      );
    objc_stub::_doFlushMessageQueue_url_(self,IVar4,uVar5);
  }
  return;
}

