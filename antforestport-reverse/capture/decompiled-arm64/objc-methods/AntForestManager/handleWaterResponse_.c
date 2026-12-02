
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::handleWaterResponse_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  undefined *puVar2;
  undefined8 uVar3;
  ulong uVar4;
  undefined8 uVar5;
  ID IVar6;
  long lVar7;
  ID IVar8;
  dispatch_time_t dVar9;
  ID IVar10;
  undefined8 local_130;
  undefined *local_118;
  undefined4 local_110;
  undefined4 local_10c;
  code *local_108;
  undefined *local_100;
  undefined8 local_f8;
  ID local_f0;
  ID local_e8;
  undefined *local_e0;
  undefined4 local_d8;
  undefined4 local_d4;
  code *local_d0;
  undefined *local_c8;
  undefined8 local_c0;
  double local_b8;
  ID local_b0;
  ID local_a8;
  bool local_99;
  undefined8 local_98;
  ID local_90;
  undefined4 local_84;
  ID local_80;
  SEL local_78;
  ID local_70;
  cfstringStruct *local_68;
  cfstringStruct *local_60;
  cfstringStruct *local_58;
  cfstringStruct *local_50;
  ID local_48;
  cfstringStruct *local_40;
  cfstringStruct *local_38;
  cfstringStruct *local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_78 = param_2;
  local_70 = param_1;
  if ((_waterRunning & 1) != 0) {
    local_80 = param_3;
    uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar4 = _objc_opt_isKindOfClass(param_3,uVar3);
    IVar6 = local_70;
    puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
    if ((uVar4 & 1) != 0) {
      if ((_waterAwaitingHome & 1) == 0) {
        if ((_waterAwaitingLimit & 1) == 0) {
          if ((_waterAwaitingTransfer & 1) == 0) {
            local_84 = 1;
          }
          else {
            uVar3 = _waterResponseSummary(local_80);
            IVar8 = NSString::stringWithFormat_((ID)puVar2,&cf_Gm4l);
            objc_stub::recordStage_(IVar6);
            (*(code *)PTR__objc_release_00124188)(IVar8);
            (*(code *)PTR__objc_release_00124188)(uVar3);
            uVar4 = _waterResponseSucceeded(local_80);
            if ((uVar4 & 1) == 0) {
              local_a8 = _waterResponseCode(local_80);
              IVar6 = objc_stub::isEqualToString_(local_a8,&cf_WATERING_TIMES_LIMIT);
              if ((IVar6 & 1) == 0) {
                IVar6 = objc_stub::isEqualToString_(local_a8,&cf_WATER_NOT_GET_LOCK);
                if (((IVar6 & 1) == 0) &&
                   (IVar6 = objc_stub::isEqualToString_(local_a8,&cf_PARAM_ILLEGAL),
                   (IVar6 & 1) == 0)) {
                  uVar4 = _waterResponseInsufficient(local_80);
                  if ((uVar4 & 1) != 0) {
                    objc_stub::waterStopWithReason_(local_70,&cf_N);
                  }
                }
                else {
                  IVar6 = local_70;
                  _waterAwaitingTransfer = 0;
                  _waterRequestToken = _waterRequestToken + 1;
                  if (_waterTransferRetryCount == 0) {
                    _waterTransferRetryCount = _waterTransferRetryCount + 1;
                    IVar8 = objc_stub::isEqualToString_(local_a8);
                    IVar6 = local_70;
                    puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
                    local_b8 = 2.0;
                    if ((IVar8 & 1) == 0) {
                      local_b8 = 1.5;
                    }
                    objc_stub::isEqualToString_(local_a8,&cf_WATER_NOT_GET_LOCK);
                    IVar8 = NSString::stringWithFormat_((ID)puVar2,&cf_Gm4l);
                    objc_stub::recordStage_(IVar6);
                    (*(code *)PTR__objc_release_00124188)(IVar8);
                    dVar9 = _dispatch_time(0,(long)(local_b8 * 1000000000.0));
                    puVar2 = PTR___dispatch_main_q_00124240;
                    local_e0 = PTR___NSConcreteStackBlock_00124210;
                    local_d8 = 0xc2000000;
                    local_d4 = 0;
                    local_d0 = ___40__AntForestManager_handleWaterResponse___block_invoke;
                    local_c8 = &___block_descriptor_40_e8_32s_e5_v8__0l;
                    local_c0 = (*(code *)PTR__objc_retain_00124190)(local_70);
                    _dispatch_after(dVar9,puVar2,&local_e0);
                    (*(code *)PTR__objc_release_00124188)(puVar2);
                    local_c0 = 0;
                  }
                  else {
                    _waterTransferRetryCount = _waterTransferRetryCount + 1;
                    IVar8 = NSString::stringWithFormat_
                                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf___);
                    objc_stub::waterFinishCurrentFriendWithStatus_(IVar6);
                    (*(code *)PTR__objc_release_00124188)(IVar8);
                  }
                }
              }
              else {
                local_b0 = _waterDailyCounts();
                objc_stub::setObject_forKeyedSubscript_
                          (local_b0,&PTR__OBJC_CLASS___NSConstantIntegerNumber_00139a60,
                           _waterCurrentUserId);
                _saveWaterDailyCounts(local_b0);
                objc_stub::waterFinishCurrentFriendWithStatus_(local_70,&cf_gRznxNe_Gmn);
                local_b0 = 0;
              }
              local_84 = 1;
              local_a8 = 0;
            }
            else {
              _waterAwaitingTransfer = 0;
              _waterRetryCount = 0;
              _waterTransferRetryCount = 0;
              _waterSucceededCount = _waterSucceededCount + 1;
              local_e8 = _waterDailyCounts();
              puVar2 = PTR__OBJC_CLASS___NSNumber_001417d0;
              IVar6 = objc_stub::objectForKeyedSubscript_(local_e8,_waterCurrentUserId);
              IVar8 = objc_stub::integerValue(IVar6);
              IVar8 = NSNumber::numberWithInteger_((ID)puVar2,IVar8 + 1);
              objc_stub::setObject_forKeyedSubscript_(local_e8,IVar8,_waterCurrentUserId);
              (*(code *)PTR__objc_release_00124188)(IVar8);
              (*(code *)PTR__objc_release_00124188)(IVar6);
              _saveWaterDailyCounts(local_e8);
              IVar6 = local_70;
              puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
              IVar8 = objc_stub::waterDisplayNameForUser_(local_70,_waterCurrentUserId);
              objc_stub::waterGrams(local_70);
              IVar10 = NSString::stringWithFormat_((ID)puVar2,&cf_Gm4l);
              objc_stub::recordStage_(IVar6);
              (*(code *)PTR__objc_release_00124188)(IVar10);
              (*(code *)PTR__objc_release_00124188)(IVar8);
              IVar6 = objc_stub::waterReminderEnabled(local_70);
              if (((IVar6 & 1) != 0) && (IVar6 = objc_stub::length(_waterCurrentUserId), IVar6 != 0)
                 ) {
                local_68 = &cf_targetUserId;
                local_48 = _waterCurrentUserId;
                local_60 = &cf_bizType;
                local_40 = &cf_WATERING;
                local_58 = &cf_source;
                local_38 = &cf_chInfo_ch_appcenter__chsub_9patch;
                local_50 = &cf_version;
                local_30 = &cf_20230501;
                local_f0 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                     ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_48,
                                      &local_68,4);
                objc_stub::waterSendRPC_body_
                          (local_70,&cf_alipay_antmember_forest_h5_waterReminder,local_f0);
                local_f0 = 0;
              }
              if (_waterSucceededCount < _waterTargetCount) {
                dVar9 = _dispatch_time(0,1500000000);
                puVar2 = PTR___dispatch_main_q_00124240;
                local_118 = PTR___NSConcreteStackBlock_00124210;
                local_110 = 0xc2000000;
                local_10c = 0;
                local_108 = ___40__AntForestManager_handleWaterResponse___block_invoke_2;
                local_100 = &___block_descriptor_40_e8_32s_e5_v8__0l;
                local_f8 = (*(code *)PTR__objc_retain_00124190)(local_70);
                _dispatch_after(dVar9,puVar2,&local_118);
                (*(code *)PTR__objc_release_00124188)(puVar2);
                local_f8 = 0;
              }
              else {
                objc_stub::waterFinishCurrentFriendWithStatus_
                          (local_70,_waterSucceededCount - _waterTargetCount,&cf__g_k_b);
              }
              local_e8 = 0;
              local_84 = 0;
            }
          }
        }
        else {
          lVar7 = _waterFindValue(local_80,&cf_waterLimit,0);
          (*(code *)PTR__objc_release_00124188)();
          if (lVar7 == 0) {
            local_84 = 1;
          }
          else {
            objc_stub::recordStage_(local_70,&cf_Gm4l);
            objc_stub::waterTransferOnce(local_70);
            local_84 = 1;
          }
        }
      }
      else {
        uVar3 = _waterFindValue(local_80,&cf_bizNo,0);
        uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
        uVar4 = _objc_opt_isKindOfClass(uVar3,uVar5);
        local_99 = false;
        bVar1 = (uVar4 & 1) == 0;
        if (bVar1) {
          local_130 = 0;
        }
        else {
          local_130 = _waterFindValue(local_80,&cf_bizNo,0);
          local_98 = local_130;
        }
        local_99 = !bVar1;
        local_90 = (*(code *)PTR__objc_retain_00124190)(local_130);
        if ((local_99 & 1U) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_98);
        }
        (*(code *)PTR__objc_release_00124188)(uVar3);
        IVar6 = objc_stub::length(local_90);
        if (IVar6 != 0) {
          _waterCurrentBizNo = local_90;
          objc_stub::recordStage_(local_70,&cf_Gm4l);
          objc_stub::waterRequestLimit(local_70);
        }
        local_84 = 1;
        local_90 = 0;
      }
      goto LAB_0004dbdc;
    }
  }
  local_84 = 1;
LAB_0004dbdc:
  local_80 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

