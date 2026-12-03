
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

void AntForestManager::receiveManorFarmTaskAwardWithTaskId_title_
               (ID param_1,SEL param_2,ID param_3,ID param_4)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  ID IVar5;
  ID self;
  cfstringStruct *pcVar6;
  undefined8 uVar7;
  cfstringStruct *local_f8;
  ID local_d8;
  ID local_78;
  ID local_68;
  ID local_58;
  
  bVar4 = enableAutoManor(param_1);
  if ((bVar4 & 1) == 0) {
    return;
  }
  IVar5 = objc_stub::length(param_3);
  if (IVar5 == 0) {
    return;
  }
  IVar5 = manorBridge(param_1);
  bVar3 = false;
  bVar2 = false;
  bVar1 = false;
  if (IVar5 != 0) {
    local_58 = manorBridge(param_1);
    bVar3 = true;
    local_68 = jsBridge(param_1);
    bVar2 = true;
    if (local_58 != local_68) {
      local_d8 = manorBridge(param_1);
      bVar1 = true;
      local_78 = local_d8;
      goto LAB_000948b4;
    }
  }
  local_d8 = 0;
LAB_000948b4:
  self = (*(code *)PTR__objc_retain_00124190)(local_d8);
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_78);
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_68);
  }
  if (bVar3) {
    (*(code *)PTR__objc_release_00124188)(local_58);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  if (self != 0) {
    IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    pcVar6 = (cfstringStruct *)manorH5Url(param_1);
    if (pcVar6 == (cfstringStruct *)0x0) {
      local_f8 = &cf_https___66666674_h5app_alipay_com_www_index_html;
    }
    else {
      local_f8 = pcVar6;
    }
    uVar7 = (*(code *)PTR__objc_retain_00124190)(local_f8);
    (*(code *)PTR__objc_release_00124188)(pcVar6);
    IVar5 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                       &
                       cf____handlerName___rpc___data____operationType___com_alipay_antfarm_receiveFarmTaskAward___showError__false__showLoading__false__requestData_____requestType___NORMAL___sceneCode___ANTFARM___source___H5___taskId________version___1_8_2302070202_46_____getResponse__true___callbackId___rpc_________
                      );
    objc_stub::_doFlushMessageQueue_url_(self,IVar5,uVar7);
    IVar5 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__V_cNS_);
    recordStage_(param_1,IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
  }
  return;
}

