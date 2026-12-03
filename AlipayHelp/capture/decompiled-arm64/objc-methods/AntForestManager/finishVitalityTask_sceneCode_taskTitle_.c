
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x28 bytes */

void AntForestManager::finishVitalityTask_sceneCode_taskTitle_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5)

{
  bool bVar1;
  byte bVar2;
  byte bVar3;
  byte bVar4;
  bool bVar5;
  bool bVar6;
  bool bVar7;
  bool bVar8;
  bool bVar9;
  undefined *puVar10;
  ID IVar11;
  ID IVar12;
  ID IVar13;
  ID IVar14;
  uint local_30c;
  cfstringStruct *local_308;
  cfstringStruct *local_300;
  cfstringStruct *local_2f8;
  ID local_2b0;
  ID local_2a0;
  ID local_290;
  ID local_280;
  ID local_260;
  ID local_250;
  ID local_240;
  ID local_230;
  byte local_204;
  byte local_200;
  byte local_1fc;
  byte local_1f8;
  uint local_1f4;
  cfstringStruct *local_1f0;
  ID local_1a8;
  ID local_198;
  ID local_188;
  ID local_178;
  ID local_168;
  ID local_158;
  ID local_118;
  ID local_108;
  ID local_f8;
  ID local_e8;
  ID local_d8;
  ID local_c8;
  ID local_b8;
  ID local_a8;
  ID local_98;
  ID local_88;
  ID local_78;
  ID local_68;
  ID local_60;
  
  IVar11 = objc_stub::length(param_4);
  if (IVar11 == 0) {
    local_1f0 = &cf_ANTFOREST_VITALITY_TASK;
  }
  else {
    local_1f0 = (cfstringStruct *)param_4;
  }
  IVar11 = (*(code *)PTR__objc_retain_00124190)(local_1f0);
  IVar12 = objc_stub::containsString_(IVar11,&cf_ANTFARM_FOOD);
  local_1f4 = 1;
  if ((IVar12 & 1) == 0) {
    IVar12 = objc_stub::containsString_(IVar11,&cf_MANOR);
    local_1f4 = (uint)IVar12;
  }
  local_1f8 = 0;
  if ((local_1f4 & 1) == 0) {
    IVar12 = objc_stub::containsString_(IVar11,&cf_FARM);
    local_1fc = 1;
    if ((IVar12 & 1) == 0) {
      IVar12 = objc_stub::containsString_(IVar11,&cf_ORCHARD);
      local_1fc = 1;
      if ((IVar12 & 1) == 0) {
        IVar12 = objc_stub::isEqualToString_(IVar11,&cf_10021);
        local_1fc = 1;
        if ((IVar12 & 1) == 0) {
          IVar12 = objc_stub::isEqualToString_(IVar11,&cf_3646);
          local_1fc = 1;
          if ((IVar12 & 1) == 0) {
            IVar12 = objc_stub::hasPrefix_(IVar11,&cf_BABA_);
            local_1fc = (byte)IVar12;
          }
        }
      }
    }
    local_1f8 = local_1fc;
  }
  local_1f8 = local_1f8 & 1;
  IVar12 = objc_stub::containsString_(IVar11,&cf_MONOPOLY);
  local_200 = 1;
  if ((IVar12 & 1) == 0) {
    IVar12 = objc_stub::containsString_(IVar11,&cf_HSDWY);
    local_200 = (byte)IVar12;
  }
  IVar12 = objc_stub::containsString_(IVar11,&cf_DRAW);
  local_204 = 1;
  if ((IVar12 & 1) == 0) {
    IVar12 = objc_stub::containsString_(IVar11,&cf_LOTTERY);
    local_204 = (byte)IVar12;
  }
  IVar12 = objc_stub::containsString_(IVar11,&cf_RESCUE);
  IVar13 = objc_stub::containsString_(IVar11,&cf_OCEAN);
  bVar3 = 1;
  if ((IVar13 & 1) == 0) {
    bVar3 = (byte)IVar12;
  }
  bVar3 = bVar3 & 1;
  IVar13 = objc_stub::containsString_(IVar11,&cf_AIFISH);
  bVar2 = 0;
  if ((IVar13 & 1) != 0) {
    bVar2 = (byte)IVar12 ^ 1;
  }
  bVar4 = 1;
  if ((((local_204 & 1) == 0) && (bVar4 = 1, (local_200 & 1) == 0)) && (bVar4 = 1, bVar3 == 0)) {
    bVar4 = bVar2 & 1;
  }
  if ((local_1f4 & 1) == 0) {
    if ((bVar2 & 1) != 0) {
      IVar13 = aiFishBridge(param_1);
      bVar6 = false;
      bVar5 = false;
      bVar1 = false;
      if (IVar13 == 0) {
        local_98 = oceanBridge(param_1);
        bVar6 = true;
        if (local_98 == 0) {
          local_a8 = rewardTaskBridge(param_1);
          bVar5 = true;
          bVar1 = local_a8 == 0;
          if (bVar1) {
            local_260 = jsBridge(param_1);
            local_b8 = local_260;
          }
          else {
            local_260 = local_a8;
          }
          local_250 = local_260;
        }
        else {
          local_250 = local_98;
        }
        local_240 = local_250;
      }
      else {
        local_240 = IVar13;
      }
      local_60 = local_240;
      if (bVar1) {
        (*(code *)PTR__objc_release_00124188)(local_b8);
      }
      if (bVar5) {
        (*(code *)PTR__objc_release_00124188)(local_a8);
      }
      if (bVar6) {
        (*(code *)PTR__objc_release_00124188)(local_98);
      }
      (*(code *)PTR__objc_release_00124188)(IVar13);
      goto LAB_00069158;
    }
    if (bVar3 == 0) {
      if (local_1f8 == 0) {
        if ((local_200 & 1) == 0) {
          if ((local_204 & 1) == 0) {
            IVar13 = rewardTaskBridge(param_1);
            if (IVar13 == 0) {
              local_2b0 = jsBridge(param_1);
              local_118 = local_2b0;
            }
            else {
              local_2b0 = IVar13;
            }
            local_60 = local_2b0;
            if (IVar13 == 0) {
              (*(code *)PTR__objc_release_00124188)(local_118);
            }
            (*(code *)PTR__objc_release_00124188)(IVar13);
          }
          else {
            IVar13 = lotteryBridge(param_1);
            bVar5 = false;
            bVar1 = false;
            if (IVar13 == 0) {
              local_f8 = rewardTaskBridge(param_1);
              bVar5 = true;
              bVar1 = local_f8 == 0;
              if (bVar1) {
                local_2a0 = jsBridge(param_1);
                local_108 = local_2a0;
              }
              else {
                local_2a0 = local_f8;
              }
              local_290 = local_2a0;
            }
            else {
              local_290 = IVar13;
            }
            local_60 = local_290;
            if (bVar1) {
              (*(code *)PTR__objc_release_00124188)(local_108);
            }
            if (bVar5) {
              (*(code *)PTR__objc_release_00124188)(local_f8);
            }
            (*(code *)PTR__objc_release_00124188)(IVar13);
          }
        }
        else {
          local_60 = monopolyBridge(param_1);
          (*(code *)PTR__objc_release_00124188)(0);
        }
      }
      else {
        local_60 = farmBridge(param_1);
        (*(code *)PTR__objc_release_00124188)(0);
      }
      goto LAB_00069158;
    }
    IVar13 = oceanBridge(param_1);
    bVar6 = false;
    bVar5 = false;
    bVar1 = false;
    if (IVar13 == 0) {
LAB_00068e58:
      local_280 = 0;
    }
    else {
      local_c8 = oceanBridge(param_1);
      bVar6 = true;
      local_d8 = jsBridge(param_1);
      bVar5 = true;
      if (local_c8 == local_d8) goto LAB_00068e58;
      local_280 = oceanBridge(param_1);
      bVar1 = true;
      local_e8 = local_280;
    }
    local_60 = local_280;
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_e8);
    }
    if (bVar5) {
      (*(code *)PTR__objc_release_00124188)(local_d8);
    }
    if (bVar6) {
      (*(code *)PTR__objc_release_00124188)(local_c8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar13);
    goto LAB_00069158;
  }
  IVar13 = manorBridge(param_1);
  bVar6 = false;
  bVar5 = false;
  bVar1 = false;
  if (IVar13 == 0) {
LAB_00068b24:
    local_230 = 0;
  }
  else {
    local_68 = manorBridge(param_1);
    bVar6 = true;
    local_78 = jsBridge(param_1);
    bVar5 = true;
    if (local_68 == local_78) goto LAB_00068b24;
    local_230 = manorBridge(param_1);
    bVar1 = true;
    local_88 = local_230;
  }
  local_60 = local_230;
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_88);
  }
  if (bVar5) {
    (*(code *)PTR__objc_release_00124188)(local_78);
  }
  if (bVar6) {
    (*(code *)PTR__objc_release_00124188)(local_68);
  }
  (*(code *)PTR__objc_release_00124188)(IVar13);
LAB_00069158:
  IVar13 = objc_stub::length(param_3);
  puVar10 = PTR__OBJC_CLASS___NSString_001416d0;
  if ((IVar13 != 0) && (local_60 != 0)) {
    IVar13 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar13);
    NSString::stringWithFormat_((ID)puVar10,&cf__ld);
    (*(code *)PTR__objc_release_00124188)(IVar13);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    puVar10 = PTR__OBJC_CLASS___NSString_001416d0;
    IVar13 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,6);
    NSString::stringWithFormat_((ID)puVar10,&cf_________);
    (*(code *)PTR__objc_release_00124188)(IVar13);
    IVar13 = urlForSceneCode_bridge_(param_1,IVar11,local_60);
    if ((local_1f4 & 1) == 0) {
      if (((IVar12 & 1) == 0) && ((bVar2 & 1) == 0)) {
        if (bVar3 == 0) {
          local_308 = &cf_BABA_FARM;
          if (local_1f8 == 0) {
            local_308 = &cf_ANTFOREST;
          }
        }
        else {
          local_308 = &cf_ANT_FOREST;
        }
        local_300 = local_308;
      }
      else {
        local_300 = &cf_ANT_OCEAN;
      }
      local_2f8 = local_300;
    }
    else {
      local_2f8 = &cf_antfarm;
    }
    (*(code *)PTR__objc_retain_00124190)(local_2f8);
    IVar12 = objc_stub::lowercaseString(param_3);
    IVar14 = objc_stub::containsString_(IVar12,&cf_daoliu);
    bVar9 = false;
    bVar8 = false;
    bVar7 = false;
    bVar6 = false;
    bVar5 = false;
    bVar1 = false;
    local_30c = 1;
    if ((IVar14 & 1) == 0) {
      local_158 = objc_stub::lowercaseString(param_3);
      bVar9 = true;
      IVar14 = objc_stub::containsString_(local_158,&cf_taobao);
      local_30c = 1;
      if ((IVar14 & 1) == 0) {
        local_168 = objc_stub::lowercaseString(param_3);
        bVar8 = true;
        IVar14 = objc_stub::containsString_(local_168,&cf_tb_);
        local_30c = 1;
        if ((IVar14 & 1) == 0) {
          local_178 = objc_stub::lowercaseString(param_3);
          bVar7 = true;
          IVar14 = objc_stub::containsString_(local_178,&cf_kuaishou);
          local_30c = 1;
          if ((IVar14 & 1) == 0) {
            local_188 = objc_stub::lowercaseString(param_3);
            bVar6 = true;
            IVar14 = objc_stub::containsString_(local_188,&cf_ks_);
            local_30c = 1;
            if ((IVar14 & 1) == 0) {
              local_198 = objc_stub::lowercaseString(param_3);
              bVar5 = true;
              IVar14 = objc_stub::containsString_(local_198,&cf_xianyu);
              local_30c = 1;
              if ((IVar14 & 1) == 0) {
                local_1a8 = objc_stub::lowercaseString(param_3);
                bVar1 = true;
                IVar14 = objc_stub::containsString_(local_1a8,&cf_uc);
                local_30c = 1;
                if ((IVar14 & 1) == 0) {
                  IVar14 = objc_stub::containsString_(param_5,&cf_m_);
                  local_30c = 1;
                  if ((IVar14 & 1) == 0) {
                    IVar14 = objc_stub::containsString_(param_5,&cf_format_s_);
                    local_30c = 1;
                    if ((IVar14 & 1) == 0) {
                      IVar14 = objc_stub::containsString_(param_5,&cf_d);
                      local_30c = (uint)IVar14;
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_1a8);
    }
    if (bVar5) {
      (*(code *)PTR__objc_release_00124188)(local_198);
    }
    if (bVar6) {
      (*(code *)PTR__objc_release_00124188)(local_188);
    }
    if (bVar7) {
      (*(code *)PTR__objc_release_00124188)(local_178);
    }
    if (bVar8) {
      (*(code *)PTR__objc_release_00124188)(local_168);
    }
    if (bVar9) {
      (*(code *)PTR__objc_release_00124188)(local_158);
    }
    (*(code *)PTR__objc_release_00124188)(IVar12);
    if ((bVar4 == 0) && ((local_30c & 1) == 0)) {
      IVar12 = NSString::stringWithFormat_
                         ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                          &
                          cf____handlerName___rpc___data____operationType___com_alipay_antiep_finishTask___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________outBizNo________requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                         );
      safeFlushBridge_message_url_(param_1,local_60,IVar12,IVar13);
      if ((local_1f8 != 0) &&
         (IVar12 = objc_stub::isEqualToString_(IVar11,&cf_ANTFARM_ORCHARD_TASK_V2),
         (IVar12 & 1) == 0)) {
        IVar11 = objc_stub::isEqualToString_(IVar11,&cf_ORCHARD_LIMITED_TIME_CHALLENGE);
        puVar10 = PTR__OBJC_CLASS___NSString_001416d0;
        if ((IVar11 & 1) == 0) {
          IVar11 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
          IVar12 = NSString::stringWithFormat_
                             ((ID)puVar10,
                              &
                              cf____handlerName___rpc___data____operationType___com_alipay_antiep_finishTask___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode___ANTFARM_ORCHARD_TASK_V2___taskType________outBizNo______v2___requestType___RPC___source___BABA_FARM_____getResponse__true___callbackId___rpc_________
                             );
          (*(code *)PTR__objc_release_00124188)(IVar11);
          safeFlushBridge_message_url_(param_1,local_60,IVar12,IVar13);
        }
      }
      puVar10 = PTR__OBJC_CLASS___NSString_001416d0;
      IVar11 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
      IVar12 = NSString::stringWithFormat_
                         ((ID)puVar10,
                          &
                          cf____handlerName___rpc___data____operationType___com_alipay_antieptask_finishTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________outBizNo______og___requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                         );
      (*(code *)PTR__objc_release_00124188)(IVar11);
      safeFlushBridge_message_url_(param_1,local_60,IVar12,IVar13);
    }
    else {
      IVar11 = NSString::stringWithFormat_
                         ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                          &
                          cf____handlerName___rpc___data____operationType___com_alipay_antieptask_finishTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________outBizNo______og___requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                         );
      safeFlushBridge_message_url_(param_1,local_60,IVar11,IVar13);
    }
  }
  return;
}

