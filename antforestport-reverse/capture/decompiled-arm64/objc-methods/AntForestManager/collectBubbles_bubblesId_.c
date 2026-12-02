
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x20 bytes */

void AntForestManager::collectBubbles_bubblesId_(ID param_1,SEL param_2,ID param_3,ID param_4)

{
  bool bVar1;
  undefined *puVar2;
  u_int32_t uVar3;
  undefined8 uVar4;
  ulong uVar5;
  ID IVar6;
  ID IVar7;
  dispatch_time_t dVar8;
  uint local_12c;
  ID local_118;
  ID local_100;
  undefined *local_e8;
  undefined4 local_e0;
  undefined4 local_dc;
  code *local_d8;
  undefined *local_d0;
  undefined8 local_c8;
  undefined8 local_c0;
  double local_b8;
  undefined8 local_b0;
  ID local_a8;
  ID local_a0;
  ID local_98;
  undefined8 local_90;
  ID local_78;
  uint local_70;
  byte local_69;
  ID local_68;
  ID local_60;
  byte local_51;
  ID local_50;
  ID local_48;
  ID local_40;
  ID local_38;
  SEL local_30;
  ID local_28;
  
  local_40 = param_4;
  local_38 = param_3;
  local_30 = param_2;
  local_28 = param_1;
  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
  uVar5 = _objc_opt_isKindOfClass(param_3,uVar4);
  local_51 = 0;
  bVar1 = (uVar5 & 1) == 0;
  if (bVar1) {
    local_100 = objc_stub::description(local_38);
    local_50 = local_100;
  }
  else {
    local_100 = local_38;
  }
  local_51 = bVar1;
  local_48 = (*(code *)PTR__objc_retain_00124190)(local_100);
  if ((local_51 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_50);
  }
  IVar6 = local_40;
  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
  uVar5 = _objc_opt_isKindOfClass(IVar6,uVar4);
  local_69 = 0;
  bVar1 = (uVar5 & 1) == 0;
  if (bVar1) {
    local_118 = objc_stub::description(local_40);
    local_68 = local_118;
  }
  else {
    local_118 = local_40;
  }
  local_69 = bVar1;
  local_60 = (*(code *)PTR__objc_retain_00124190)(local_118);
  if ((local_69 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_68);
  }
  IVar6 = objc_stub::enableAutoCollect(local_28);
  if ((((IVar6 & 1) != 0) && (IVar6 = objc_stub::length(local_48), IVar6 != 0)) &&
     (IVar6 = objc_stub::length(local_60), IVar6 != 0)) {
    IVar6 = objc_stub::myUserId(local_28);
    IVar7 = objc_stub::length(IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    IVar6 = local_48;
    if (IVar7 == 0) {
      objc_stub::recordStage_(local_28,&::cf_e);
    }
    else {
      IVar7 = objc_stub::myUserId(local_28);
      IVar6 = objc_stub::isEqualToString_(IVar6);
      local_12c = 0;
      if ((IVar6 & 1) != 0) {
        IVar6 = objc_stub::enableSelfCollect(local_28);
        local_12c = (uint)IVar6 ^ 1;
      }
      (*(code *)PTR__objc_release_00124188)(IVar7);
      if ((local_12c & 1) == 0) {
        local_78 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf______);
        uVar4 = (*(code *)PTR__objc_retain_00124190)(local_28);
        _objc_sync_enter();
        IVar6 = objc_stub::containsObject_(_pendingCollectBubbles,local_78);
        bVar1 = (IVar6 & 1) == 0;
        if (bVar1) {
          objc_stub::addObject_(_pendingCollectBubbles,local_78);
        }
        else {
          objc_stub::recordStage_(local_28,&::cf_e);
        }
        local_70 = (uint)!bVar1;
        _objc_sync_exit(uVar4);
        (*(code *)PTR__objc_release_00124188)(uVar4);
        if (local_70 == 0) {
          IVar6 = sharedLock((ID)PTR_AntForestManager_001416e8);
          objc_stub::lock(IVar6);
          (*(code *)PTR__objc_release_00124188)(IVar6);
          local_90 = (*(code *)PTR__objc_retain_00124190)(&cf_20230501);
          puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
          IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
          NSDate::timeIntervalSince1970(IVar6);
          local_98 = NSString::stringWithFormat_((ID)puVar2,&cf__ld);
          (*(code *)PTR__objc_release_00124188)(IVar6);
          local_a0 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
          local_a8 = NSString::stringWithFormat_
                               ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                                &
                                cf____handlerName___rpc___data____operationType___alipay_antmember_forest_h5_collectEnergy___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____userId________bubbleIds________bizType______fromAct___TAKE_LOOK___version________source___chInfo_ch_appcenter__chsub_9patch_____getResponse__true___callbackId___rpc_________
                               );
          local_b0 = (*(code *)PTR__objc_retain_00124190)
                               (&
                                cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html_caprMode_sync___webview_options___bc_3D3194732
                               );
          IVar7 = objc_stub::jsBridge(local_28);
          (*(code *)PTR__objc_release_00124188)();
          IVar6 = local_28;
          puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
          if (IVar7 != 0) {
            objc_stub::count(_pendingCollectBubbles);
            IVar7 = NSString::stringWithFormat_((ID)puVar2,&::cf_e);
            objc_stub::recordStage_(IVar6);
            (*(code *)PTR__objc_release_00124188)(IVar7);
            IVar6 = local_28;
            IVar7 = objc_stub::jsBridge(local_28);
            objc_stub::safeFlushBridge_message_url_(IVar6,IVar7,local_a8,local_b0);
            (*(code *)PTR__objc_release_00124188)(IVar7);
          }
          uVar3 = _arc4random_uniform(100);
          local_b8 = DAT_000ec3d0 + (double)uVar3 / 1000.0;
          NSThread::sleepForTimeInterval_((ID)PTR__OBJC_CLASS___NSThread_00141908,local_b8);
          IVar6 = sharedLock((ID)PTR_AntForestManager_001416e8);
          objc_stub::unlock(IVar6);
          (*(code *)PTR__objc_release_00124188)(IVar6);
          dVar8 = _dispatch_time(0,5000000000);
          puVar2 = PTR___dispatch_main_q_00124240;
          local_e8 = PTR___NSConcreteStackBlock_00124210;
          local_e0 = 0xc2000000;
          local_dc = 0;
          local_d8 = ___45__AntForestManager_collectBubbles_bubblesId___block_invoke;
          local_d0 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
          local_c8 = (*(code *)PTR__objc_retain_00124190)(local_28);
          local_c0 = (*(code *)PTR__objc_retain_00124190)(local_78);
          _dispatch_after(dVar8,puVar2,&local_e8);
          (*(code *)PTR__objc_release_00124188)(puVar2);
        }
      }
      else {
        objc_stub::recordStage_(local_28,&cf___gN);
      }
    }
  }
  return;
}

