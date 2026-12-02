
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::takeLook(ID param_1,SEL param_2)

{
  bool bVar1;
  undefined *puVar2;
  ID IVar3;
  undefined8 uVar4;
  ID IVar5;
  ID IVar6;
  cfstringStruct *pcVar7;
  long lVar8;
  double extraout_d0;
  cfstringStruct *local_3b8;
  ulong local_360;
  ulong local_358;
  ulong local_2f0;
  ulong local_2e8;
  undefined *local_2c8;
  undefined1 auStack_220 [8];
  long local_218;
  long *local_210;
  undefined8 local_1e0;
  ID local_1d8;
  undefined1 auStack_1d0 [8];
  long local_1c8;
  long *local_1c0;
  ID local_190;
  bool local_181;
  undefined *local_180;
  long local_168;
  ID local_160;
  undefined *local_158;
  ID local_150;
  ID local_148;
  undefined8 local_140;
  SEL local_138;
  ID local_130;
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_138 = param_2;
  local_130 = param_1;
  local_140 = (*(code *)PTR__objc_retain_00124190)(&cf_20231208);
  puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar3);
  local_148 = NSString::stringWithFormat_((ID)puVar2,&cf__ld);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  local_150 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
  local_158 = (undefined *)0x0;
  local_160 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
  IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  local_168 = (long)(extraout_d0 * 1000.0);
  uVar4 = (*(code *)PTR__objc_retain_00124190)(local_130);
  _objc_sync_enter();
  local_181 = false;
  bVar1 = (_takeLookRunning & 1) == 0;
  if (bVar1) {
    local_2c8 = PTR____NSArray0__struct_00124328;
  }
  else {
    local_2c8 = (undefined *)objc_stub::allObjects(_takeLookVisitedFriends);
    local_180 = local_2c8;
  }
  local_181 = !bVar1;
  local_158 = local_2c8;
  if (local_181) {
    (*(code *)PTR__objc_release_00124188)(local_180);
  }
  _memset(auStack_1d0,0,0x40);
  IVar3 = (*(code *)PTR__objc_retain_00124190)(local_158);
  local_2e8 = objc_stub::countByEnumeratingWithState_objects_count_
                        (IVar3,auStack_1d0,auStack_a8,0x10);
  if (local_2e8 != 0) {
    lVar8 = *local_1c0;
    local_2f0 = 0;
    do {
      do {
        if (*local_1c0 - lVar8 != 0) {
          _objc_enumerationMutation(*local_1c0 - lVar8,IVar3);
        }
        local_190 = *(ID *)(local_1c8 + local_2f0 * 8);
        IVar5 = objc_stub::length(local_190);
        if (IVar5 != 0) {
          objc_stub::setObject_forKeyedSubscript_
                    (local_160,PTR____kCFBooleanTrue_00124340,local_190);
        }
        local_2f0 = local_2f0 + 1;
      } while (local_2f0 < local_2e8);
      local_2e8 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar3,auStack_1d0,auStack_a8,0x10);
      local_2f0 = 0;
    } while (local_2e8 != 0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar3 = objc_stub::count(_sShieldedFriendsExpireMs);
  if (IVar3 != 0) {
    IVar3 = objc_stub::allKeys(_sShieldedFriendsExpireMs);
    local_1d8 = objc_stub::copy(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    _memset(auStack_220,0,0x40);
    IVar3 = (*(code *)PTR__objc_retain_00124190)(local_1d8);
    local_358 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar3,auStack_220,auStack_128,0x10);
    if (local_358 != 0) {
      lVar8 = *local_210;
      local_360 = 0;
      do {
        do {
          if (*local_210 - lVar8 != 0) {
            _objc_enumerationMutation(*local_210 - lVar8,IVar3);
          }
          local_1e0 = *(undefined8 *)(local_218 + local_360 * 8);
          IVar5 = objc_stub::objectForKeyedSubscript_(_sShieldedFriendsExpireMs,local_1e0);
          IVar6 = objc_stub::longLongValue(IVar5);
          (*(code *)PTR__objc_release_00124188)(IVar5);
          if (IVar6 - local_168 == 0 || (long)IVar6 < local_168) {
            objc_stub::removeObjectForKey_(_sShieldedFriendsExpireMs,local_1e0);
          }
          else {
            objc_stub::setObject_forKeyedSubscript_
                      (local_160,IVar6 - local_168,PTR____kCFBooleanTrue_00124340,local_1e0);
          }
          local_360 = local_360 + 1;
        } while (local_360 < local_358);
        local_358 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar3,auStack_220,auStack_128,0x10);
        local_360 = 0;
      } while (local_358 != 0);
    }
    (*(code *)PTR__objc_release_00124188)(IVar3);
    local_1d8 = 0;
  }
  _objc_sync_exit(uVar4);
  (*(code *)PTR__objc_release_00124188)(uVar4);
  IVar3 = NSJSONSerialization::dataWithJSONObject_options_error_
                    ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,local_160,0,0);
  IVar5 = _objc_alloc(PTR__OBJC_CLASS___NSString_001416d0);
  pcVar7 = (cfstringStruct *)NSString::initWithData_encoding_(IVar5,IVar3,4);
  if (pcVar7 == (cfstringStruct *)0x0) {
    local_3b8 = &cf___;
  }
  else {
    local_3b8 = pcVar7;
  }
  (*(code *)PTR__objc_retain_00124190)(local_3b8);
  (*(code *)PTR__objc_release_00124188)(pcVar7);
  NSString::stringWithFormat_
            ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_rpc_af_silent_takelook______);
  IVar5 = NSString::stringWithFormat_
                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                     &
                     cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_takeLook___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____skipUsers______version________contactsStatus___N___source___chInfo_ch_appcenter__chsub_9patch_____getResponse__true___callbackId________
                    );
  uVar4 = (*(code *)PTR__objc_retain_00124190)
                    (&
                     cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html___webview_options___bc_3D3194732
                    );
  IVar6 = objc_stub::jsBridge(local_130);
  (*(code *)PTR__objc_release_00124188)();
  IVar3 = local_130;
  puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
  if (IVar6 != 0) {
    objc_stub::count(local_160);
    IVar6 = NSString::stringWithFormat_((ID)puVar2,&::cf_e);
    objc_stub::recordStage_(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    IVar3 = local_130;
    IVar6 = objc_stub::jsBridge(local_130);
    objc_stub::safeFlushBridge_message_url_(IVar3,IVar6,IVar5,uVar4);
    (*(code *)PTR__objc_release_00124188)(IVar6);
  }
  local_160 = 0;
  local_158 = (undefined *)0x0;
  local_150 = 0;
  local_148 = 0;
  local_140 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

