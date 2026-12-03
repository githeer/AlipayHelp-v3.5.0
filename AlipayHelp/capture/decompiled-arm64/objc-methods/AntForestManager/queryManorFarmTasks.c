
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::queryManorFarmTasks(ID param_1,SEL param_2)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  ulong uVar5;
  ID IVar6;
  ID self;
  cfstringStruct *pcVar7;
  undefined8 uVar8;
  cfstringStruct *local_d8;
  ID local_b8;
  ID local_60;
  ID local_50;
  ID local_40;
  
  uVar5 = _isWithinTaskActiveHours();
  if ((uVar5 & 1) == 0) {
    return;
  }
  bVar4 = enableAutoManor(param_1);
  if ((bVar4 & 1) == 0) {
    return;
  }
  IVar6 = manorBridge(param_1);
  bVar3 = false;
  bVar2 = false;
  bVar1 = false;
  if (IVar6 != 0) {
    local_40 = manorBridge(param_1);
    bVar3 = true;
    local_50 = jsBridge(param_1);
    bVar2 = true;
    if (local_40 != local_50) {
      local_b8 = manorBridge(param_1);
      bVar1 = true;
      local_60 = local_b8;
      goto LAB_00094108;
    }
  }
  local_b8 = 0;
LAB_00094108:
  self = (*(code *)PTR__objc_retain_00124190)(local_b8);
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_60);
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_50);
  }
  if (bVar3) {
    (*(code *)PTR__objc_release_00124188)(local_40);
  }
  (*(code *)PTR__objc_release_00124188)(IVar6);
  if (self != 0) {
    IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    pcVar7 = (cfstringStruct *)manorH5Url(param_1);
    if (pcVar7 == (cfstringStruct *)0x0) {
      local_d8 = &cf_https___66666674_h5app_alipay_com_www_index_html;
    }
    else {
      local_d8 = pcVar7;
    }
    uVar8 = (*(code *)PTR__objc_retain_00124190)(local_d8);
    (*(code *)PTR__objc_release_00124188)(pcVar7);
    IVar6 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                       &
                       cf____handlerName___rpc___data____operationType___com_alipay_antfarm_listFarmTask___showError__false__showLoading__false__requestData_____requestType___NORMAL___sceneCode___ANTFARM___source___H5___version___1_8_2302070202_46_____getResponse__true___callbackId___rpc_________
                      );
    objc_stub::_doFlushMessageQueue_url_(self,IVar6,uVar8);
  }
  return;
}

