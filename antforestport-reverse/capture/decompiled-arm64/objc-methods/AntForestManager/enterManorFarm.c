
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::enterManorFarm(ID param_1,SEL param_2)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  ID IVar5;
  ID self;
  ID IVar6;
  cfstringStruct *pcVar7;
  ID IVar8;
  undefined8 uVar9;
  cfstringStruct *local_148;
  cfstringStruct *local_130;
  cfstringStruct *local_120;
  cfstringStruct *local_108;
  ID local_f8;
  cfstringStruct *local_98;
  ID local_88;
  cfstringStruct *local_78;
  ID local_60;
  ID local_50;
  ID local_40;
  
  bVar4 = enableAutoManor(param_1);
  if ((bVar4 & 1) == 0) {
    return;
  }
  IVar5 = manorBridge(param_1);
  bVar3 = false;
  bVar2 = false;
  bVar1 = false;
  if (IVar5 != 0) {
    local_40 = manorBridge(param_1);
    bVar3 = true;
    local_50 = jsBridge(param_1);
    bVar2 = true;
    if (local_40 != local_50) {
      local_f8 = manorBridge(param_1);
      bVar1 = true;
      local_60 = local_f8;
      goto LAB_00097134;
    }
  }
  local_f8 = 0;
LAB_00097134:
  self = (*(code *)PTR__objc_retain_00124190)(local_f8);
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_60);
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_50);
  }
  if (bVar3) {
    (*(code *)PTR__objc_release_00124188)(local_40);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  if (self != 0) {
    IVar5 = myUserId(param_1);
    IVar6 = objc_stub::length(IVar5);
    bVar3 = false;
    bVar2 = false;
    bVar1 = false;
    if (IVar6 == 0) {
      local_88 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8)
      ;
      bVar2 = true;
      local_98 = (cfstringStruct *)NSUserDefaults::stringForKey_(local_88,&cf_lastKnownUserId);
      bVar1 = true;
      if (local_98 == (cfstringStruct *)0x0) {
        local_120 = &cf___;
      }
      else {
        local_120 = local_98;
      }
      local_108 = local_120;
    }
    else {
      local_108 = (cfstringStruct *)myUserId(param_1);
      bVar3 = true;
      local_78 = local_108;
    }
    IVar6 = (*(code *)PTR__objc_retain_00124190)(local_108);
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_98);
    }
    if (bVar2) {
      (*(code *)PTR__objc_release_00124188)(local_88);
    }
    if (bVar3) {
      (*(code *)PTR__objc_release_00124188)(local_78);
    }
    (*(code *)PTR__objc_release_00124188)(IVar5);
    pcVar7 = (cfstringStruct *)lastManorFarmId(param_1);
    if (pcVar7 == (cfstringStruct *)0x0) {
      local_130 = &cf___;
    }
    else {
      local_130 = pcVar7;
    }
    IVar5 = (*(code *)PTR__objc_retain_00124190)(local_130);
    (*(code *)PTR__objc_release_00124188)(pcVar7);
    IVar8 = objc_stub::length(IVar6);
    if ((IVar8 == 0) && (IVar8 = objc_stub::length(IVar5), 2 < IVar8)) {
      IVar8 = objc_stub::length(IVar5);
      objc_stub::substringFromIndex_(IVar5,IVar8 / 2);
      (*(code *)PTR__objc_release_00124188)(IVar6);
    }
    pcVar7 = (cfstringStruct *)manorH5Url(param_1);
    if (pcVar7 == (cfstringStruct *)0x0) {
      local_148 = &cf_https___66666674_h5app_alipay_com_www_index_html;
    }
    else {
      local_148 = pcVar7;
    }
    uVar9 = (*(code *)PTR__objc_retain_00124190)(local_148);
    (*(code *)PTR__objc_release_00124188)(pcVar7);
    IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    IVar5 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                       &
                       cf____handlerName___rpc___data____operationType___com_alipay_antfarm_enterFarm___showError__false__showLoading__false__requestData_____animalId______cityAdCode___000000___districtAdCode___000000___farmId________masterFarmId______queryLastRecordNum__true__recall__false__requestType___NORMAL___sceneCode___ANTFARM___source___H5___touchRecordId______userId________version___1_8_2302070202_46_____getResponse__true___callbackId___rpc_________
                      );
    objc_stub::_doFlushMessageQueue_url_(self,IVar5,uVar9);
  }
  return;
}

