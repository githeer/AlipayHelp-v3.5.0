
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::queryOceanFriendList(ID param_1,SEL param_2)

{
  undefined *puVar1;
  ulong uVar2;
  ID IVar3;
  undefined8 uVar4;
  ID IVar5;
  cfstringStruct *pcVar6;
  ID IVar7;
  ID IVar8;
  ID IVar9;
  double extraout_d0;
  cfstringStruct *local_188;
  cfstringStruct *local_168;
  ID local_150;
  undefined *local_d0;
  undefined4 local_c8;
  undefined4 local_c4;
  code *local_c0;
  undefined *local_b8;
  undefined8 local_b0;
  byte local_a1;
  cfstringStruct *local_a0;
  byte local_91;
  ID local_90;
  cfstringStruct *local_88;
  byte local_79;
  ID local_78;
  ID local_70;
  ID local_68;
  ID local_60;
  ID local_58;
  ID local_50;
  ID local_48;
  undefined8 local_40;
  SEL local_30;
  ID local_28;
  
  local_30 = param_2;
  local_28 = param_1;
  uVar2 = _isWithinTaskActiveHours();
  if ((uVar2 & 1) == 0) {
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = local_28;
    puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    if (extraout_d0 - _queryOceanFriendList_sLastSilentOceanLog <= 1800.0) {
      return;
    }
    _queryOceanFriendList_sLastSilentOceanLog = extraout_d0;
    uVar4 = _getTaskActiveStartTimeString();
    IVar5 = NSString::stringWithFormat_((ID)puVar1,&cf__yGYwmmS_MRYNYgwmWW>WbSNntI__);
    objc_stub::recordStage_(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    (*(code *)PTR__objc_release_00124188)(uVar4);
    return;
  }
  IVar3 = objc_stub::enableCleanOcean(local_28);
  if ((IVar3 & 1) == 0) {
    return;
  }
  local_40 = _getCurrentDateString();
  local_48 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar3 = NSUserDefaults::stringForKey_(local_48,&cf_oceanCleanedDate);
  IVar5 = NSUserDefaults::isEqualToString_(IVar3,local_40);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  if ((IVar5 & 1) == 0) {
    objc_stub::setObject_forKey_(local_48,local_40,&cf_oceanCleanedDate);
    objc_stub::setObject_forKey_
              (local_48,PTR____NSArray0__struct_00124328,&cf_oceanCleanedFriendsToday);
    objc_stub::setBool_forKey_(local_48,0,&cf_oceanLimitReachedToday);
  }
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar3);
  local_50 = NSString::stringWithFormat_((ID)puVar1,&cf__ld);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  local_58 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
  local_60 = NSString::stringWithFormat_
                       ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_rpc_af_ocean_qfriend______);
  local_68 = NSString::stringWithFormat_
                       ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                        &
                        cf____handlerName___rpc___data____operationType___alipay_antocean_ocean_h5_queryFriendList___showError__false__showLoading__false__requestData_____source___ANT_FOREST___uniqueId____________appName___antocean___facadeName___InteractController___methodName___queryFriendList___getResponse__true___callbackId________
                       );
  IVar3 = objc_stub::oceanBridge(local_28);
  local_79 = 0;
  if (IVar3 == 0) {
    local_150 = objc_stub::jsBridge(local_28);
    local_78 = local_150;
  }
  else {
    local_150 = IVar3;
  }
  local_79 = IVar3 == 0;
  local_70 = (*(code *)PTR__objc_retain_00124190)(local_150);
  if ((local_79 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_78);
  }
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar3 = local_70;
  IVar5 = objc_stub::oceanBridge(local_28);
  local_91 = 0;
  local_a1 = 0;
  if (IVar3 == IVar5) {
    local_90 = objc_stub::oceanH5Url(local_28,0);
    local_91 = 1;
    IVar3 = objc_stub::length(local_90);
    if (IVar3 != 0) {
      local_168 = (cfstringStruct *)objc_stub::oceanH5Url(local_28);
      local_a1 = 1;
      local_a0 = local_168;
      goto LAB_0005a82c;
    }
  }
  local_168 = &cf_https___2021003115672468_h5app_alipay_com_www_index_html;
LAB_0005a82c:
  local_88 = (cfstringStruct *)(*(code *)PTR__objc_retain_00124190)(local_168);
  if ((local_a1 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_a0);
  }
  if ((local_91 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_90);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar3 = local_70;
  IVar5 = objc_stub::jsBridge(local_28);
  (*(code *)PTR__objc_release_00124188)();
  if (IVar3 == IVar5) {
    pcVar6 = (cfstringStruct *)objc_stub::effectiveUrlForBridge_(local_28,0,local_70);
    if (pcVar6 == (cfstringStruct *)0x0) {
      local_188 = &cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html;
    }
    else {
      local_188 = pcVar6;
    }
    local_88 = local_188;
    (*(code *)PTR__objc_release_00124188)(pcVar6);
  }
  if (local_70 != 0) {
    objc_stub::recordStage_(local_28,&cf_Bl_yGYwmm_YSRh);
    objc_stub::_doFlushMessageQueue_url_(local_70,local_68,local_88);
    uVar4 = _globalSerialQueueQuery;
    local_d0 = PTR___NSConcreteStackBlock_00124210;
    local_c8 = 0xc2000000;
    local_c4 = 0;
    local_c0 = ___40__AntForestManager_queryOceanFriendList__block_invoke;
    local_b8 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_b0 = (*(code *)PTR__objc_retain_00124190)(local_28);
    _dispatch_async(uVar4,&local_d0);
    local_b0 = 0;
  }
  IVar3 = objc_stub::friendsRank(local_28);
  IVar5 = NSMutableOrderedSet::orderedSet((ID)PTR__OBJC_CLASS___NSMutableOrderedSet_001418a0);
  IVar7 = objc_stub::allKeys(IVar3);
  IVar8 = objc_stub::count(IVar7);
  (*(code *)PTR__objc_release_00124188)(IVar7);
  if (IVar8 != 0) {
    IVar7 = objc_stub::allKeys(IVar3);
    NSMutableOrderedSet::addObjectsFromArray_(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar7);
  }
  IVar7 = objc_stub::friendsName(local_28);
  IVar8 = objc_stub::allKeys(IVar7);
  IVar9 = objc_stub::count(IVar8);
  (*(code *)PTR__objc_release_00124188)(IVar8);
  (*(code *)PTR__objc_release_00124188)(IVar7);
  if (IVar9 != 0) {
    IVar7 = objc_stub::friendsName(local_28);
    IVar8 = objc_stub::allKeys(IVar7);
    NSMutableOrderedSet::addObjectsFromArray_(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar8);
    (*(code *)PTR__objc_release_00124188)(IVar7);
  }
  IVar8 = NSMutableOrderedSet::count(IVar5);
  IVar7 = local_28;
  if (IVar8 == 0) {
    IVar5 = objc_stub::allKeys(IVar3,0);
    IVar7 = objc_stub::count(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    IVar5 = local_28;
    if (IVar7 != 0) {
      IVar3 = objc_stub::allKeys(IVar3);
      objc_stub::scanOceanForFriends_(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar3);
    }
  }
  else {
    IVar3 = NSMutableOrderedSet::array(IVar5);
    objc_stub::scanOceanForFriends_(IVar7);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  return;
}

