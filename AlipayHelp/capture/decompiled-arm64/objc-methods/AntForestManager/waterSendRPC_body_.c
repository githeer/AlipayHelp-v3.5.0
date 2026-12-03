
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

void AntForestManager::waterSendRPC_body_(ID param_1,SEL param_2,ID param_3,ID param_4)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  undefined8 uVar5;
  ID local_a8;
  ID local_a0;
  cfstringStruct *local_98;
  cfstringStruct *local_90;
  cfstringStruct *local_88;
  cfstringStruct *local_80;
  ID local_78;
  undefined **local_70;
  ID local_68;
  undefined *local_60;
  cfstringStruct *local_58;
  cfstringStruct *local_50;
  cfstringStruct *local_48;
  cfstringStruct *local_40;
  ID local_38;
  ID local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  IVar2 = jsBridge(param_1);
  (*(code *)PTR__objc_release_00124188)();
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  if (IVar2 == 0) {
    waterStopWithReason_(param_1,0x12b018);
  }
  else {
    IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar2);
    NSString::stringWithFormat_((ID)puVar1,&cf__ld);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    IVar2 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xc);
    IVar3 = NSString::stringWithFormat_((ID)puVar1,&cf_water______);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    local_58 = &cf_handlerName;
    local_40 = &cf_rpc;
    local_50 = &cf_data;
    local_98 = &cf_operationType;
    local_90 = &cf_headers;
    local_70 = &PTR__OBJC_CLASS___NSConstantDictionary_00139730;
    local_88 = &cf_requestData;
    local_a0 = param_4;
    local_78 = param_3;
    IVar2 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_a0);
    local_80 = &cf_getResponse;
    local_60 = PTR____kCFBooleanTrue_00124340;
    local_68 = IVar2;
    IVar4 = NSDictionary::dictionaryWithObjects_forKeys_count_
                      ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_78,&local_98,4);
    local_48 = &cf_callbackId;
    local_38 = IVar4;
    local_30 = IVar3;
    IVar3 = NSDictionary::dictionaryWithObjects_forKeys_count_
                      ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_40,&local_58,3);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    local_a8 = IVar3;
    IVar2 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_a8,1);
    IVar3 = _waterJSONString();
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar2 = objc_stub::length(IVar3);
    if (IVar2 == 0) {
      waterStopWithReason_(param_1,0x12b058);
    }
    else {
      uVar5 = (*(code *)PTR__objc_retain_00124190)
                        (&
                         cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html_caprMode_sync___webview_options___bc_3D3194732
                        );
      IVar2 = jsBridge(param_1);
      objc_stub::_doFlushMessageQueue_url_(IVar2,IVar3,uVar5);
      (*(code *)PTR__objc_release_00124188)(IVar2);
    }
  }
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

