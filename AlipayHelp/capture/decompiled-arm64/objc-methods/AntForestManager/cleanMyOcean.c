
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::cleanMyOcean(ID param_1,SEL param_2)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  undefined *puVar4;
  ulong uVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  ID IVar9;
  cfstringStruct *pcVar10;
  cfstringStruct *local_158;
  cfstringStruct *local_138;
  cfstringStruct *local_128;
  ID local_110;
  cfstringStruct *local_a0;
  cfstringStruct *local_90;
  ID local_80;
  cfstringStruct *local_78;
  ID local_68;
  
  uVar5 = _isWithinTaskActiveHours();
  if ((uVar5 & 1) == 0) {
    return;
  }
  IVar6 = myUserId(param_1);
  IVar7 = objc_stub::length(IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  if (IVar7 == 0) {
    return;
  }
  IVar6 = myUserId(param_1);
  setLastCleanedOceanUserId_(param_1,IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  puVar4 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar6);
  NSString::stringWithFormat_((ID)puVar4,&cf__ld);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
  getNumberRandom_((ID)PTR_AntForestManager_001416e8,0x10);
  NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_rpc_af_silent_ocean______)
  ;
  puVar4 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar6 = myUserId(param_1);
  IVar7 = myUserId(param_1);
  IVar8 = NSString::stringWithFormat_
                    ((ID)puVar4,
                     &
                     cf____handlerName___rpc___data____operationType___alipay_antocean_ocean_h5_cleanOcean___showError__false__showLoading__false__requestData_____cleanedUserId________userId________source___ANT_FOREST___uniqueId____________appName___antocean___facadeName___InteractController___methodName___cleanOcean___getResponse__true___callbackId________
                    );
  (*(code *)PTR__objc_release_00124188)(IVar7);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  IVar6 = oceanBridge(param_1);
  if (IVar6 == 0) {
    local_110 = jsBridge(param_1);
    local_68 = local_110;
  }
  else {
    local_110 = IVar6;
  }
  IVar7 = (*(code *)PTR__objc_retain_00124190)(local_110);
  if (IVar6 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_68);
  }
  (*(code *)PTR__objc_release_00124188)(IVar6);
  IVar6 = oceanBridge(param_1);
  bVar3 = false;
  bVar2 = false;
  bVar1 = false;
  if (IVar7 == IVar6) {
    local_80 = oceanH5Url(param_1);
    bVar3 = true;
    IVar9 = objc_stub::length(local_80);
    if (IVar9 != 0) {
      local_128 = (cfstringStruct *)oceanH5Url(param_1);
      bVar2 = true;
      local_90 = local_128;
      goto LAB_00059cf4;
    }
  }
  local_a0 = (cfstringStruct *)effectiveUrlForBridge_(param_1,IVar7);
  bVar1 = true;
  if (local_a0 == (cfstringStruct *)0x0) {
    local_138 = &cf_https___2021003115672468_h5app_alipay_com_www_index_html;
  }
  else {
    local_138 = local_a0;
  }
  local_128 = local_138;
LAB_00059cf4:
  local_78 = (cfstringStruct *)(*(code *)PTR__objc_retain_00124190)(local_128);
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_a0);
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_90);
  }
  if (bVar3) {
    (*(code *)PTR__objc_release_00124188)(local_80);
  }
  (*(code *)PTR__objc_release_00124188)(IVar6);
  IVar6 = jsBridge(param_1);
  (*(code *)PTR__objc_release_00124188)();
  if (IVar7 == IVar6) {
    pcVar10 = (cfstringStruct *)effectiveUrlForBridge_(param_1,IVar7);
    if (pcVar10 == (cfstringStruct *)0x0) {
      local_158 = &cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html;
    }
    else {
      local_158 = pcVar10;
    }
    local_78 = local_158;
    (*(code *)PTR__objc_release_00124188)(pcVar10);
  }
  if (IVar7 != 0) {
    objc_stub::_doFlushMessageQueue_url_(IVar7,IVar8,local_78);
  }
  return;
}

