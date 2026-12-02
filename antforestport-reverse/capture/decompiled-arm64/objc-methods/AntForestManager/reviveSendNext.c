
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::reviveSendNext(ID param_1,SEL param_2)

{
  undefined *puVar1;
  ulong uVar2;
  ID IVar3;
  long lVar4;
  ID IVar5;
  cfstringStruct *pcVar6;
  ID IVar7;
  ID IVar8;
  dispatch_time_t dVar9;
  cfstringStruct *local_1c8;
  undefined *local_160;
  undefined4 local_158;
  undefined4 local_154;
  code *local_150;
  undefined *local_148;
  undefined8 local_140;
  undefined8 local_138;
  long local_130;
  undefined8 local_128;
  undefined4 local_11c;
  ID local_118;
  ID local_110;
  ID local_108;
  undefined8 local_100;
  ID local_f8;
  long local_f0;
  SEL local_e8;
  ID local_e0;
  ID local_d8;
  ID local_d0;
  cfstringStruct *local_c8;
  cfstringStruct *local_c0;
  cfstringStruct *local_b8;
  cfstringStruct *local_b0;
  cfstringStruct *local_a8;
  undefined **local_a0;
  ID local_98;
  undefined *local_90;
  cfstringStruct *local_88;
  cfstringStruct *local_80;
  cfstringStruct *local_78;
  cfstringStruct *local_70;
  ID local_68;
  ID local_60;
  cfstringStruct *local_58;
  cfstringStruct *local_50;
  cfstringStruct *local_48;
  ID local_40;
  cfstringStruct *local_38;
  cfstringStruct *local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_e8 = param_2;
  local_e0 = param_1;
  uVar2 = _isWithinReviveHours();
  if ((uVar2 & 1) == 0) {
    _reviveRunning = 0;
    _reviveCurrentUserId = 0;
  }
  else {
    IVar3 = objc_stub::enableAutoRevive(local_e0);
    if ((IVar3 & 1) == 0) {
      if ((_reviveRunning & 1) != 0) {
        objc_stub::reviveStopWithReason_(local_e0,&cf_NR__Pbk);
      }
    }
    else {
      IVar3 = objc_stub::jsBridge(local_e0);
      (*(code *)PTR__objc_release_00124188)();
      if (IVar3 == 0) {
        objc_stub::probeAndRestoreBridges(local_e0);
        IVar3 = objc_stub::jsBridge(local_e0);
        (*(code *)PTR__objc_release_00124188)();
        if (IVar3 == 0) {
          _reviveRunning = 0;
          _reviveCurrentUserId = 0;
          goto LAB_0004902c;
        }
      }
      lVar4 = _reviveDailyCount();
      if (lVar4 < 6) {
        IVar3 = objc_stub::count(_reviveQueue);
        if (IVar3 == 0) {
          _reviveRunning = 0;
          _reviveCurrentUserId = 0;
          objc_stub::reviveRefreshRewardIfNeeded(local_e0);
        }
        else {
          _reviveRunning = 1;
          IVar5 = objc_stub::firstObject(_reviveQueue);
          IVar3 = _reviveCurrentUserId;
          _reviveCurrentUserId = IVar5;
          (*(code *)PTR__objc_release_00124188)(IVar3);
          objc_stub::removeObjectAtIndex_(_reviveQueue,0);
          puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
          _reviveRequestToken = _reviveRequestToken + 1;
          local_f0 = _reviveRequestToken;
          IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
          NSDate::timeIntervalSince1970(IVar3);
          local_f8 = NSString::stringWithFormat_((ID)puVar1,&cf__ld);
          (*(code *)PTR__objc_release_00124188)(IVar3);
          puVar1 = PTR_AntForestManager_001416e8;
          IVar3 = objc_stub::friendsName(local_e0);
          IVar5 = objc_stub::objectForKeyedSubscript_(IVar3,_reviveCurrentUserId);
          pcVar6 = (cfstringStruct *)extractNameFromDictionary_((ID)puVar1,IVar5);
          if (pcVar6 == (cfstringStruct *)0x0) {
            local_1c8 = &cf__YS;
          }
          else {
            local_1c8 = pcVar6;
          }
          local_100 = (*(code *)PTR__objc_retain_00124190)(local_1c8);
          (*(code *)PTR__objc_release_00124188)(pcVar6);
          (*(code *)PTR__objc_release_00124188)(IVar5);
          (*(code *)PTR__objc_release_00124188)(IVar3);
          local_58 = &cf_targetUserId;
          local_40 = _reviveCurrentUserId;
          local_50 = &cf_version;
          local_38 = &cf_20241025;
          local_48 = &cf_source;
          local_30 = &cf_chInfo_ch_appcenter__chsub_9patch;
          local_108 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_40,&local_58);
          local_88 = &cf_handlerName;
          local_70 = &cf_rpc;
          local_80 = &cf_data;
          local_c8 = &cf_operationType;
          local_a8 = &cf_alipay_antforest_forest_h5_protectBubble;
          local_c0 = &cf_headers;
          local_a0 = &PTR__OBJC_CLASS___NSConstantDictionary_00139708;
          local_b8 = &cf_requestData;
          local_d0 = local_108;
          IVar3 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_d0)
          ;
          local_b0 = &cf_getResponse;
          local_90 = PTR____kCFBooleanTrue_00124340;
          local_98 = IVar3;
          IVar5 = NSDictionary::dictionaryWithObjects_forKeys_count_
                            ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_a8,&local_c8,4);
          puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
          local_78 = &cf_callbackId;
          local_68 = IVar5;
          IVar7 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xc);
          IVar8 = NSString::stringWithFormat_((ID)puVar1,&cf_revive______);
          local_60 = IVar8;
          local_110 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_70,&local_88,3);
          (*(code *)PTR__objc_release_00124188)(IVar8);
          (*(code *)PTR__objc_release_00124188)(IVar7);
          (*(code *)PTR__objc_release_00124188)(IVar5);
          (*(code *)PTR__objc_release_00124188)(IVar3);
          local_d8 = local_110;
          IVar3 = NSArray::arrayWithObjects_count_
                            ((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_d8,1);
          local_118 = _waterJSONString();
          (*(code *)PTR__objc_release_00124188)(IVar3);
          IVar3 = objc_stub::length(local_118);
          if (IVar3 == 0) {
            IVar3 = objc_stub::length(_reviveCurrentUserId);
            if (IVar3 != 0) {
              objc_stub::addObject_(_reviveQueuedIds,_reviveCurrentUserId);
            }
            _reviveRunning = 0;
            _reviveCurrentUserId = 0;
            IVar3 = objc_stub::count(_reviveQueue);
            if (IVar3 != 0) {
              objc_stub::reviveSendNext(local_e0,IVar3);
            }
            local_11c = 1;
          }
          else {
            local_128 = (*(code *)PTR__objc_retain_00124190)
                                  (&
                                   cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html
                                  );
            IVar3 = local_e0;
            IVar5 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Y_m);
            objc_stub::recordStage_(IVar3);
            (*(code *)PTR__objc_release_00124188)(IVar5);
            IVar3 = local_e0;
            IVar5 = objc_stub::jsBridge(local_e0);
            objc_stub::safeFlushBridge_message_url_(IVar3,IVar5,local_118,local_128);
            (*(code *)PTR__objc_release_00124188)(IVar5);
            dVar9 = _dispatch_time(0,6000000000);
            puVar1 = PTR___dispatch_main_q_00124240;
            local_160 = PTR___NSConcreteStackBlock_00124210;
            local_158 = 0xc2000000;
            local_154 = 0;
            local_150 = ___34__AntForestManager_reviveSendNext__block_invoke;
            local_148 = &___block_descriptor_56_e8_32s40s_e5_v8__0l;
            local_130 = local_f0;
            local_140 = (*(code *)PTR__objc_retain_00124190)(local_e0);
            local_138 = (*(code *)PTR__objc_retain_00124190)(local_100);
            _dispatch_after(dVar9,puVar1,&local_160);
            (*(code *)PTR__objc_release_00124188)(puVar1);
            local_138 = 0;
            local_140 = 0;
            local_128 = 0;
            local_11c = 0;
          }
          local_118 = 0;
          local_110 = 0;
          local_108 = 0;
          local_100 = 0;
          local_f8 = 0;
        }
      }
      else {
        IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
        NSUserDefaults::setInteger_forKey_(IVar3,6,&cf_autoReviveCount);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        objc_stub::recordStage_(local_e0,&cf_Y_m);
        _reviveRunning = 0;
        _reviveCurrentUserId = 0;
        objc_stub::removeAllObjects(_reviveQueue);
      }
    }
  }
LAB_0004902c:
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

