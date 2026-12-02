
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::signManorDaily(ID param_1,SEL param_2)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  undefined8 uVar5;
  ID IVar6;
  ID IVar7;
  cfstringStruct *pcVar8;
  cfstringStruct *local_f8;
  ID local_d8;
  ID local_78;
  ID local_68;
  ID local_58;
  
  bVar4 = enableAutoManor(param_1);
  if ((bVar4 & 1) == 0) {
    return;
  }
  uVar5 = _getCurrentDateString();
  IVar6 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar7 = NSUserDefaults::stringForKey_(IVar6,&cf_lastManorSignDate);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  IVar6 = NSUserDefaults::isEqualToString_(IVar7,uVar5);
  if ((IVar6 & 1) != 0) {
    return;
  }
  recordStage_(param_1,0x12f6b8);
  IVar6 = manorBridge(param_1);
  bVar3 = false;
  bVar2 = false;
  bVar1 = false;
  if (IVar6 != 0) {
    local_58 = manorBridge(param_1);
    bVar3 = true;
    local_68 = jsBridge(param_1);
    bVar2 = true;
    if (local_58 != local_68) {
      local_d8 = manorBridge(param_1);
      bVar1 = true;
      local_78 = local_d8;
      goto LAB_000937f4;
    }
  }
  local_d8 = 0;
LAB_000937f4:
  IVar7 = (*(code *)PTR__objc_retain_00124190)(local_d8);
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_78);
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_68);
  }
  if (bVar3) {
    (*(code *)PTR__objc_release_00124188)(local_58);
  }
  (*(code *)PTR__objc_release_00124188)(IVar6);
  if (IVar7 != 0) {
    IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    pcVar8 = (cfstringStruct *)manorH5Url(param_1);
    if (pcVar8 == (cfstringStruct *)0x0) {
      local_f8 = &cf_https___66666674_h5app_alipay_com_www_index_html;
    }
    else {
      local_f8 = pcVar8;
    }
    uVar5 = (*(code *)PTR__objc_retain_00124190)(local_f8);
    (*(code *)PTR__objc_release_00124188)(pcVar8);
    IVar6 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                       &
                       cf____handlerName___rpc___data____operationType___com_alipay_antfarm_sign___showError__false__showLoading__false__requestData_____requestType___NORMAL___sceneCode___ANTFARM___source___H5___version___1_8_2302070202_46_____getResponse__true___callbackId___rpc_________
                      );
    objc_stub::_doFlushMessageQueue_url_(IVar7,IVar6,uVar5);
  }
  executeManorScriptOnWebView_(param_1,0x12f6f8);
  return;
}

