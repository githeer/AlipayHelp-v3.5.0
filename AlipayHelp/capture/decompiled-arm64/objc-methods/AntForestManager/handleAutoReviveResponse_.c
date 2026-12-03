
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::handleAutoReviveResponse_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  u_int32_t uVar2;
  undefined8 uVar3;
  ulong uVar4;
  ID IVar5;
  ID IVar6;
  cfstringStruct *pcVar7;
  undefined *puVar8;
  dispatch_time_t dVar9;
  uint local_304;
  ID local_248;
  undefined *local_220;
  uint local_204;
  cfstringStruct *local_200;
  ID local_1d8;
  undefined *local_1b0;
  undefined4 local_1a8;
  undefined4 local_1a4;
  code *local_1a0;
  undefined *local_198;
  undefined8 local_190;
  double local_188;
  byte local_17a;
  byte local_179;
  ID local_178;
  ID local_170;
  undefined *local_168;
  undefined4 local_160;
  undefined4 local_15c;
  code *local_158;
  undefined *local_150;
  undefined8 local_148;
  double local_140;
  ID local_138;
  undefined *local_130;
  undefined4 local_128;
  undefined4 local_124;
  code *local_120;
  undefined *local_118;
  undefined8 local_110;
  double local_108;
  ID local_100;
  ID local_f8;
  undefined8 local_f0;
  ID local_e8;
  ID local_e0;
  ID local_d8;
  byte local_c9;
  ID local_c8;
  byte local_b9;
  ID local_b8;
  byte local_a9;
  ID local_a8;
  byte local_99;
  ID local_98;
  byte local_89;
  ID local_88;
  byte local_79;
  ID local_78;
  byte local_69;
  undefined8 local_68;
  bool local_59;
  ID local_58;
  ID local_50;
  ID local_48;
  ID local_38;
  SEL local_30;
  ID local_28;
  
  if ((_reviveRunning & 1) != 0) {
    local_38 = param_3;
    local_30 = param_2;
    local_28 = param_1;
    uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar4 = _objc_opt_isKindOfClass(param_3,uVar3);
    if ((uVar4 & 1) != 0) {
      local_48 = (*(code *)PTR__objc_retain_00124190)(local_38);
      IVar5 = objc_stub::objectForKeyedSubscript_(local_48,&cf_resData);
      uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      uVar4 = _objc_opt_isKindOfClass(IVar5,uVar3);
      local_59 = false;
      bVar1 = (uVar4 & 1) == 0;
      if (bVar1) {
        local_1d8 = local_48;
      }
      else {
        local_1d8 = objc_stub::objectForKeyedSubscript_(local_48,&cf_resData);
        local_58 = local_1d8;
      }
      local_59 = !bVar1;
      local_50 = (*(code *)PTR__objc_retain_00124190)(local_1d8);
      if ((local_59 & 1U) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_58);
      }
      (*(code *)PTR__objc_release_00124188)(IVar5);
      puVar8 = PTR_AntForestManager_001416e8;
      if (local_50 != 0) {
        IVar5 = objc_stub::friendsName(local_28);
        IVar6 = objc_stub::objectForKeyedSubscript_(IVar5,_reviveCurrentUserId);
        pcVar7 = (cfstringStruct *)extractNameFromDictionary_((ID)puVar8,IVar6);
        if (pcVar7 == (cfstringStruct *)0x0) {
          local_200 = &cf__YS;
        }
        else {
          local_200 = pcVar7;
        }
        local_68 = (*(code *)PTR__objc_retain_00124190)(local_200);
        (*(code *)PTR__objc_release_00124188)(pcVar7);
        (*(code *)PTR__objc_release_00124188)(IVar6);
        (*(code *)PTR__objc_release_00124188)(IVar5);
        uVar4 = _waterResponseSucceeded(local_50);
        local_79 = 0;
        local_89 = 0;
        local_99 = 0;
        local_a9 = 0;
        local_b9 = 0;
        local_c9 = 0;
        local_204 = 1;
        if ((uVar4 & 1) == 0) {
          uVar4 = _waterResponseSucceeded(local_48);
          local_204 = 1;
          if ((uVar4 & 1) == 0) {
            local_78 = objc_stub::objectForKeyedSubscript_(local_50,&cf_success);
            local_79 = 1;
            IVar5 = objc_stub::boolValue(local_78);
            local_204 = 1;
            if ((IVar5 & 1) == 0) {
              local_88 = objc_stub::objectForKeyedSubscript_(local_48,&cf_success);
              local_89 = 1;
              IVar5 = objc_stub::boolValue(local_88);
              local_204 = 1;
              if ((IVar5 & 1) == 0) {
                local_98 = objc_stub::objectForKeyedSubscript_(local_50,&cf_resultCode);
                local_99 = 1;
                local_a8 = objc_stub::description(local_98);
                local_a9 = 1;
                IVar5 = objc_stub::isEqualToString_(local_a8,&cf_SUCCESS);
                local_204 = 1;
                if ((IVar5 & 1) == 0) {
                  local_b8 = objc_stub::objectForKeyedSubscript_(local_48,&cf_resultCode);
                  local_b9 = 1;
                  local_c8 = objc_stub::description(local_b8);
                  local_c9 = 1;
                  IVar5 = objc_stub::isEqualToString_(local_c8,&cf_SUCCESS);
                  local_204 = (uint)IVar5;
                }
              }
            }
          }
        }
        if ((local_c9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_c8);
        }
        if ((local_b9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_b8);
        }
        if ((local_a9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_a8);
        }
        if ((local_99 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_98);
        }
        if ((local_89 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_88);
        }
        if ((local_79 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_78);
        }
        local_69 = (byte)local_204 & 1;
        if ((local_204 & 1) == 0) {
          local_138 = _waterResponseCode(local_50);
          IVar5 = objc_stub::isEqualToString_(local_138,&cf_TARGET_USER_PROTECT_BY_ENERGY_SHIELD);
          puVar8 = PTR__OBJC_CLASS___NSString_001416d0;
          if ((IVar5 & 1) == 0) {
            IVar5 = objc_stub::objectForKeyedSubscript_(local_50,&cf_resultDesc);
            IVar6 = objc_stub::objectForKeyedSubscript_(local_50,&cf_memo);
            local_179 = 0;
            if (IVar6 == 0) {
              local_178 = objc_stub::objectForKeyedSubscript_(local_48,&cf_memo);
            }
            local_179 = IVar6 == 0;
            local_170 = NSString::stringWithFormat_((ID)puVar8,&cf_____);
            if ((local_179 & 1) != 0) {
              (*(code *)PTR__objc_release_00124188)(local_178);
            }
            (*(code *)PTR__objc_release_00124188)(IVar6);
            (*(code *)PTR__objc_release_00124188)(IVar5);
            IVar5 = objc_stub::isEqualToString_(local_138,&cf_PROTECT_REBORN_TIRED);
            local_304 = 1;
            if ((IVar5 & 1) == 0) {
              IVar5 = objc_stub::isEqualToString_(local_138,&cf_DAILY_PROTECT_LIMIT);
              local_304 = 1;
              if ((IVar5 & 1) == 0) {
                IVar5 = objc_stub::isEqualToString_(local_138,&cf_TODAY_PROTECT_LIMIT);
                local_304 = 1;
                if ((IVar5 & 1) == 0) {
                  IVar5 = objc_stub::isEqualToString_(local_138,&cf_USER_DAILY_PROTECT_LIMIT);
                  local_304 = 1;
                  if ((IVar5 & 1) == 0) {
                    IVar5 = objc_stub::isEqualToString_(local_138,&cf_DAILY_LIMIT_EXCEEDED);
                    local_304 = 1;
                    if ((IVar5 & 1) == 0) {
                      IVar5 = objc_stub::containsString_(local_170,&cf_N_Y__RY_m_kpe_NP);
                      local_304 = 1;
                      if ((IVar5 & 1) == 0) {
                        IVar5 = objc_stub::containsString_(local_170,&cf_Ne__RY_m_kpe_NP);
                        local_304 = 1;
                        if ((IVar5 & 1) == 0) {
                          IVar5 = objc_stub::containsString_(local_170,&cf_NeY_m_kpe_NP);
                          local_304 = 1;
                          if ((IVar5 & 1) == 0) {
                            IVar5 = objc_stub::containsString_(local_170,&cf_N_YY_m_kpe_NP);
                            local_304 = 1;
                            if ((IVar5 & 1) == 0) {
                              IVar5 = objc_stub::containsString_(local_170,&cf_ke);
                              local_304 = (uint)IVar5;
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
            local_17a = (byte)local_304 & 1;
            if ((local_304 & 1) == 0) {
              IVar5 = objc_stub::length(_reviveCurrentUserId);
              if (IVar5 != 0) {
                objc_stub::addObject_(_reviveQueuedIds,_reviveCurrentUserId);
              }
              IVar5 = local_28;
              puVar8 = PTR__OBJC_CLASS___NSString_001416d0;
              uVar3 = _waterResponseSummary(local_50);
              IVar6 = NSString::stringWithFormat_((ID)puVar8,&cf_Y_m);
              objc_stub::recordStage_(IVar5);
              (*(code *)PTR__objc_release_00124188)(IVar6);
              (*(code *)PTR__objc_release_00124188)(uVar3);
              _reviveRunning = 0;
              _reviveCurrentUserId = 0;
              _reviveRequestToken = _reviveRequestToken + 1;
              uVar2 = _arc4random_uniform(800);
              local_188 = (double)uVar2 / 1000.0 + 1.0;
              dVar9 = _dispatch_time(0,(long)(local_188 * 1000000000.0));
              puVar8 = PTR___dispatch_main_q_00124240;
              local_1b0 = PTR___NSConcreteStackBlock_00124210;
              local_1a8 = 0xc2000000;
              local_1a4 = 0;
              local_1a0 = ___45__AntForestManager_handleAutoReviveResponse___block_invoke_3;
              local_198 = &___block_descriptor_40_e8_32s_e5_v8__0l;
              local_190 = (*(code *)PTR__objc_retain_00124190)(local_28);
              _dispatch_after(dVar9,puVar8,&local_1b0);
              (*(code *)PTR__objc_release_00124188)(puVar8);
            }
            else {
              IVar5 = NSUserDefaults::standardUserDefaults
                                ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
              NSUserDefaults::setBool_forKey_(IVar5,1,&cf_autoReviveLimitReachedToday);
              (*(code *)PTR__objc_release_00124188)(IVar5);
              IVar5 = NSUserDefaults::standardUserDefaults
                                ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
              NSUserDefaults::setInteger_forKey_(IVar5,6,&cf_autoReviveCount);
              (*(code *)PTR__objc_release_00124188)(IVar5);
              IVar5 = NSUserDefaults::standardUserDefaults
                                ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
              NSUserDefaults::synchronize(IVar5);
              (*(code *)PTR__objc_release_00124188)(IVar5);
              objc_stub::recordStage_(local_28,&cf_Y_m);
              _reviveRunning = 0;
              _reviveCurrentUserId = 0;
              _reviveRequestToken = _reviveRequestToken + 1;
              objc_stub::removeAllObjects(_reviveQueue);
            }
          }
          else {
            IVar5 = objc_stub::length(_reviveCurrentUserId);
            if (IVar5 != 0) {
              objc_stub::addObject_(_reviveQueuedIds,_reviveCurrentUserId);
            }
            IVar5 = local_28;
            IVar6 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Y_m);
            objc_stub::recordStage_(IVar5);
            (*(code *)PTR__objc_release_00124188)(IVar6);
            _reviveRunning = 0;
            _reviveCurrentUserId = 0;
            _reviveRequestToken = _reviveRequestToken + 1;
            uVar2 = _arc4random_uniform(800);
            local_140 = (double)uVar2 / 1000.0 + 1.0;
            dVar9 = _dispatch_time(0,(long)(local_140 * 1000000000.0));
            puVar8 = PTR___dispatch_main_q_00124240;
            local_168 = PTR___NSConcreteStackBlock_00124210;
            local_160 = 0xc2000000;
            local_15c = 0;
            local_158 = ___45__AntForestManager_handleAutoReviveResponse___block_invoke_2;
            local_150 = &___block_descriptor_40_e8_32s_e5_v8__0l;
            local_148 = (*(code *)PTR__objc_retain_00124190)(local_28);
            _dispatch_after(dVar9,puVar8,&local_168);
            (*(code *)PTR__objc_release_00124188)(puVar8);
          }
        }
        else {
          local_d8 = NSUserDefaults::standardUserDefaults
                               ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
          puVar8 = (undefined *)
                   NSUserDefaults::arrayForKey_(local_d8,&cf_autoReviveSuccessFriendsToday);
          if (puVar8 == (undefined *)0x0) {
            local_220 = PTR____NSArray0__struct_00124328;
          }
          else {
            local_220 = puVar8;
          }
          local_e0 = objc_stub::mutableCopy((ID)local_220);
          (*(code *)PTR__objc_release_00124188)(puVar8);
          IVar5 = objc_stub::length(_reviveCurrentUserId);
          if ((IVar5 != 0) &&
             (IVar5 = objc_stub::containsObject_(local_e0,_reviveCurrentUserId), (IVar5 & 1) == 0))
          {
            objc_stub::addObject_(local_e0,_reviveCurrentUserId);
            objc_stub::setObject_forKey_(local_d8,local_e0,&cf_autoReviveSuccessFriendsToday);
            IVar5 = local_d8;
            IVar6 = objc_stub::count(local_e0);
            objc_stub::setInteger_forKey_(IVar5,IVar6,&cf_autoReviveCount);
          }
          IVar5 = objc_stub::length(_reviveCurrentUserId);
          if (IVar5 != 0) {
            objc_stub::addObject_(_reviveQueuedIds,_reviveCurrentUserId);
          }
          local_f8 = objc_stub::count(local_e0);
          IVar5 = local_28;
          local_f0 = 6;
          if ((long)local_f8 < 7) {
            local_248 = local_f8;
          }
          else {
            local_248 = 6;
          }
          local_100 = local_248;
          local_e8 = local_f8;
          IVar6 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Y_m);
          objc_stub::recordStage_(IVar5);
          (*(code *)PTR__objc_release_00124188)(IVar6);
          _reviveRewardRefreshNeeded = 1;
          _reviveRunning = 0;
          _reviveCurrentUserId = 0;
          _reviveRequestToken = _reviveRequestToken + 1;
          uVar2 = _arc4random_uniform(1000);
          local_108 = (double)uVar2 / 1000.0 + 1.2;
          dVar9 = _dispatch_time(0,(long)(local_108 * 1000000000.0));
          puVar8 = PTR___dispatch_main_q_00124240;
          local_130 = PTR___NSConcreteStackBlock_00124210;
          local_128 = 0xc2000000;
          local_124 = 0;
          local_120 = ___45__AntForestManager_handleAutoReviveResponse___block_invoke;
          local_118 = &___block_descriptor_40_e8_32s_e5_v8__0l;
          local_110 = (*(code *)PTR__objc_retain_00124190)(local_28);
          _dispatch_after(dVar9,puVar8,&local_130);
          (*(code *)PTR__objc_release_00124188)(puVar8);
        }
      }
    }
  }
  return;
}

