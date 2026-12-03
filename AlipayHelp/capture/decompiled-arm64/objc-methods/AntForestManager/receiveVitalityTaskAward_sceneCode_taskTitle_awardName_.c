
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x30 bytes */

void AntForestManager::receiveVitalityTaskAward_sceneCode_taskTitle_awardName_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5,ID param_6)

{
  byte bVar1;
  byte bVar2;
  byte bVar3;
  bool bVar4;
  bool bVar5;
  bool bVar6;
  bool bVar7;
  bool bVar8;
  undefined *puVar9;
  bool bVar10;
  ID IVar11;
  ID IVar12;
  ID IVar13;
  ID IVar14;
  ID IVar15;
  ID IVar16;
  uint local_31c;
  cfstringStruct *local_310;
  cfstringStruct *local_308;
  cfstringStruct *local_300;
  ID local_2e8;
  ID local_2d8;
  ID local_2c8;
  ID local_2b8;
  ID local_298;
  ID local_288;
  ID local_278;
  ID local_268;
  byte local_23c;
  byte local_238;
  byte local_234;
  byte local_230;
  uint local_22c;
  cfstringStruct *local_228;
  ID local_1c0;
  ID local_1b0;
  ID local_1a0;
  ID local_190;
  ID local_180;
  ID local_170;
  ID local_150;
  ID local_120;
  ID local_110;
  ID local_100;
  ID local_f0;
  ID local_e0;
  ID local_d0;
  ID local_c0;
  ID local_b0;
  ID local_a0;
  ID local_90;
  ID local_80;
  ID local_70;
  ID local_68;
  
  IVar11 = objc_stub::length(param_4);
  if (IVar11 == 0) {
    local_228 = &cf_ANTFOREST_VITALITY_TASK;
  }
  else {
    local_228 = (cfstringStruct *)param_4;
  }
  IVar11 = (*(code *)PTR__objc_retain_00124190)(local_228);
  IVar12 = objc_stub::containsString_(IVar11,&cf_ANTFARM_FOOD);
  local_22c = 1;
  if ((IVar12 & 1) == 0) {
    IVar12 = objc_stub::containsString_(IVar11,&cf_MANOR);
    local_22c = (uint)IVar12;
  }
  local_230 = 0;
  if ((local_22c & 1) == 0) {
    IVar12 = objc_stub::containsString_(IVar11,&cf_FARM);
    local_234 = 1;
    if ((IVar12 & 1) == 0) {
      IVar12 = objc_stub::containsString_(IVar11,&cf_ORCHARD);
      local_234 = 1;
      if ((IVar12 & 1) == 0) {
        IVar12 = objc_stub::isEqualToString_(IVar11,&cf_10021);
        local_234 = 1;
        if ((IVar12 & 1) == 0) {
          IVar12 = objc_stub::isEqualToString_(IVar11,&cf_3646);
          local_234 = 1;
          if ((IVar12 & 1) == 0) {
            IVar12 = objc_stub::hasPrefix_(IVar11,&cf_BABA_);
            local_234 = (byte)IVar12;
          }
        }
      }
    }
    local_230 = local_234;
  }
  local_230 = local_230 & 1;
  IVar12 = objc_stub::containsString_(IVar11,&cf_MONOPOLY);
  local_238 = 1;
  if ((IVar12 & 1) == 0) {
    IVar12 = objc_stub::containsString_(IVar11,&cf_HSDWY);
    local_238 = (byte)IVar12;
  }
  IVar12 = objc_stub::containsString_(IVar11,&cf_DRAW);
  local_23c = 1;
  if ((IVar12 & 1) == 0) {
    IVar12 = objc_stub::containsString_(IVar11,&cf_LOTTERY);
    local_23c = (byte)IVar12;
  }
  IVar12 = objc_stub::containsString_(IVar11,&cf_RESCUE);
  IVar13 = objc_stub::containsString_(IVar11,&cf_OCEAN);
  bVar2 = 1;
  if ((IVar13 & 1) == 0) {
    bVar2 = (byte)IVar12;
  }
  bVar2 = bVar2 & 1;
  IVar13 = objc_stub::containsString_(IVar11,&cf_AIFISH);
  bVar1 = 0;
  if ((IVar13 & 1) != 0) {
    bVar1 = (byte)IVar12 ^ 1;
  }
  bVar3 = 1;
  if ((((local_23c & 1) == 0) && (bVar3 = 1, (local_238 & 1) == 0)) && (bVar3 = 1, bVar2 == 0)) {
    bVar3 = bVar1 & 1;
  }
  if ((local_22c & 1) == 0) {
    if ((bVar1 & 1) != 0) {
      IVar13 = aiFishBridge(param_1);
      bVar5 = false;
      bVar4 = false;
      bVar10 = false;
      if (IVar13 == 0) {
        local_a0 = oceanBridge(param_1);
        bVar5 = true;
        if (local_a0 == 0) {
          local_b0 = rewardTaskBridge(param_1);
          bVar4 = true;
          bVar10 = local_b0 == 0;
          if (bVar10) {
            local_298 = jsBridge(param_1);
            local_c0 = local_298;
          }
          else {
            local_298 = local_b0;
          }
          local_288 = local_298;
        }
        else {
          local_288 = local_a0;
        }
        local_278 = local_288;
      }
      else {
        local_278 = IVar13;
      }
      local_68 = local_278;
      if (bVar10) {
        (*(code *)PTR__objc_release_00124188)(local_c0);
      }
      if (bVar4) {
        (*(code *)PTR__objc_release_00124188)(local_b0);
      }
      if (bVar5) {
        (*(code *)PTR__objc_release_00124188)(local_a0);
      }
      (*(code *)PTR__objc_release_00124188)(IVar13);
      goto LAB_0006a56c;
    }
    if (bVar2 == 0) {
      if (local_230 == 0) {
        if ((local_238 & 1) == 0) {
          if ((local_23c & 1) == 0) {
            IVar13 = rewardTaskBridge(param_1);
            if (IVar13 == 0) {
              local_2e8 = jsBridge(param_1);
              local_120 = local_2e8;
            }
            else {
              local_2e8 = IVar13;
            }
            local_68 = local_2e8;
            if (IVar13 == 0) {
              (*(code *)PTR__objc_release_00124188)(local_120);
            }
            (*(code *)PTR__objc_release_00124188)(IVar13);
          }
          else {
            IVar13 = lotteryBridge(param_1);
            bVar4 = false;
            bVar10 = false;
            if (IVar13 == 0) {
              local_100 = rewardTaskBridge(param_1);
              bVar4 = true;
              bVar10 = local_100 == 0;
              if (bVar10) {
                local_2d8 = jsBridge(param_1);
                local_110 = local_2d8;
              }
              else {
                local_2d8 = local_100;
              }
              local_2c8 = local_2d8;
            }
            else {
              local_2c8 = IVar13;
            }
            local_68 = local_2c8;
            if (bVar10) {
              (*(code *)PTR__objc_release_00124188)(local_110);
            }
            if (bVar4) {
              (*(code *)PTR__objc_release_00124188)(local_100);
            }
            (*(code *)PTR__objc_release_00124188)(IVar13);
          }
        }
        else {
          local_68 = monopolyBridge(param_1);
          (*(code *)PTR__objc_release_00124188)(0);
        }
      }
      else {
        local_68 = farmBridge(param_1);
        (*(code *)PTR__objc_release_00124188)(0);
      }
      goto LAB_0006a56c;
    }
    IVar13 = oceanBridge(param_1);
    bVar5 = false;
    bVar4 = false;
    bVar10 = false;
    if (IVar13 == 0) {
LAB_0006a26c:
      local_2b8 = 0;
    }
    else {
      local_d0 = oceanBridge(param_1);
      bVar5 = true;
      local_e0 = jsBridge(param_1);
      bVar4 = true;
      if (local_d0 == local_e0) goto LAB_0006a26c;
      local_2b8 = oceanBridge(param_1);
      bVar10 = true;
      local_f0 = local_2b8;
    }
    local_68 = local_2b8;
    if (bVar10) {
      (*(code *)PTR__objc_release_00124188)(local_f0);
    }
    if (bVar4) {
      (*(code *)PTR__objc_release_00124188)(local_e0);
    }
    if (bVar5) {
      (*(code *)PTR__objc_release_00124188)(local_d0);
    }
    (*(code *)PTR__objc_release_00124188)(IVar13);
    goto LAB_0006a56c;
  }
  IVar13 = manorBridge(param_1);
  bVar5 = false;
  bVar4 = false;
  bVar10 = false;
  if (IVar13 == 0) {
LAB_00069f38:
    local_268 = 0;
  }
  else {
    local_70 = manorBridge(param_1);
    bVar5 = true;
    local_80 = jsBridge(param_1);
    bVar4 = true;
    if (local_70 == local_80) goto LAB_00069f38;
    local_268 = manorBridge(param_1);
    bVar10 = true;
    local_90 = local_268;
  }
  local_68 = local_268;
  if (bVar10) {
    (*(code *)PTR__objc_release_00124188)(local_90);
  }
  if (bVar4) {
    (*(code *)PTR__objc_release_00124188)(local_80);
  }
  if (bVar5) {
    (*(code *)PTR__objc_release_00124188)(local_70);
  }
  (*(code *)PTR__objc_release_00124188)(IVar13);
LAB_0006a56c:
  IVar13 = objc_stub::length(param_3);
  puVar9 = PTR__OBJC_CLASS___NSString_001416d0;
  if ((IVar13 != 0) && (local_68 != 0)) {
    IVar13 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar13);
    NSString::stringWithFormat_((ID)puVar9,&cf__ld);
    (*(code *)PTR__objc_release_00124188)(IVar13);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    IVar13 = urlForSceneCode_bridge_(param_1,IVar11,local_68);
    if ((local_22c & 1) == 0) {
      if (((IVar12 & 1) == 0) && ((bVar1 & 1) == 0)) {
        if (bVar2 == 0) {
          local_310 = &cf_BABA_FARM;
          if (local_230 == 0) {
            local_310 = &cf_ANTFOREST;
          }
        }
        else {
          local_310 = &cf_ANT_FOREST;
        }
        local_308 = local_310;
      }
      else {
        local_308 = &cf_ANT_OCEAN;
      }
      local_300 = local_308;
    }
    else {
      local_300 = &cf_antfarm;
    }
    (*(code *)PTR__objc_retain_00124190)(local_300);
    IVar12 = (*(code *)PTR__objc_retain_00124190)(param_3);
    IVar14 = objc_stub::containsString_(param_3,&cf__);
    local_150 = IVar12;
    if ((IVar14 & 1) != 0) {
      IVar14 = objc_stub::componentsSeparatedByString_(param_3,&cf__);
      IVar15 = objc_stub::count(IVar14);
      bVar10 = false;
      if (1 < IVar15) {
        IVar15 = objc_stub::lastObject(IVar14);
        IVar16 = objc_stub::length(IVar15);
        bVar10 = IVar16 != 0;
        (*(code *)PTR__objc_release_00124188)(IVar15);
      }
      if (bVar10) {
        local_150 = objc_stub::lastObject(IVar14);
        (*(code *)PTR__objc_release_00124188)(IVar12);
      }
    }
    IVar12 = objc_stub::lowercaseString(param_3);
    IVar14 = objc_stub::containsString_(IVar12,&cf_daoliu);
    bVar8 = false;
    bVar7 = false;
    bVar6 = false;
    bVar5 = false;
    bVar4 = false;
    bVar10 = false;
    local_31c = 1;
    if ((IVar14 & 1) == 0) {
      local_170 = objc_stub::lowercaseString(param_3);
      bVar8 = true;
      IVar14 = objc_stub::containsString_(local_170,&cf_taobao);
      local_31c = 1;
      if ((IVar14 & 1) == 0) {
        local_180 = objc_stub::lowercaseString(param_3);
        bVar7 = true;
        IVar14 = objc_stub::containsString_(local_180,&cf_tb_);
        local_31c = 1;
        if ((IVar14 & 1) == 0) {
          local_190 = objc_stub::lowercaseString(param_3);
          bVar6 = true;
          IVar14 = objc_stub::containsString_(local_190,&cf_kuaishou);
          local_31c = 1;
          if ((IVar14 & 1) == 0) {
            local_1a0 = objc_stub::lowercaseString(param_3);
            bVar5 = true;
            IVar14 = objc_stub::containsString_(local_1a0,&cf_ks_);
            local_31c = 1;
            if ((IVar14 & 1) == 0) {
              local_1b0 = objc_stub::lowercaseString(param_3);
              bVar4 = true;
              IVar14 = objc_stub::containsString_(local_1b0,&cf_xianyu);
              local_31c = 1;
              if ((IVar14 & 1) == 0) {
                local_1c0 = objc_stub::lowercaseString(param_3);
                bVar10 = true;
                IVar14 = objc_stub::containsString_(local_1c0,&cf_uc);
                local_31c = 1;
                if ((IVar14 & 1) == 0) {
                  IVar14 = objc_stub::containsString_(param_5,&cf_m_);
                  local_31c = 1;
                  if ((IVar14 & 1) == 0) {
                    IVar14 = objc_stub::containsString_(param_5,&cf_format_s_);
                    local_31c = 1;
                    if ((IVar14 & 1) == 0) {
                      IVar14 = objc_stub::containsString_(param_5,&cf_d);
                      local_31c = (uint)IVar14;
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
    if (bVar10) {
      (*(code *)PTR__objc_release_00124188)(local_1c0);
    }
    if (bVar4) {
      (*(code *)PTR__objc_release_00124188)(local_1b0);
    }
    if (bVar5) {
      (*(code *)PTR__objc_release_00124188)(local_1a0);
    }
    if (bVar6) {
      (*(code *)PTR__objc_release_00124188)(local_190);
    }
    if (bVar7) {
      (*(code *)PTR__objc_release_00124188)(local_180);
    }
    if (bVar8) {
      (*(code *)PTR__objc_release_00124188)(local_170);
    }
    (*(code *)PTR__objc_release_00124188)(IVar12);
    if ((bVar3 == 0) && ((local_31c & 1) == 0)) {
      IVar12 = NSString::stringWithFormat_
                         ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                          &
                          cf____handlerName___rpc___data____operationType___com_alipay_antiep_receiveTaskAward___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________ignoreLimit__false__requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                         );
      objc_stub::_doFlushMessageQueue_url_(local_68,IVar12,IVar13);
      IVar12 = objc_stub::isEqualToString_(local_150,param_3);
      puVar9 = PTR__OBJC_CLASS___NSString_001416d0;
      if ((IVar12 & 1) == 0) {
        IVar12 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        IVar14 = NSString::stringWithFormat_
                           ((ID)puVar9,
                            &
                            cf____handlerName___rpc___data____operationType___com_alipay_antiep_receiveTaskAward___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________ignoreLimit__false__requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                           );
        (*(code *)PTR__objc_release_00124188)(IVar12);
        objc_stub::_doFlushMessageQueue_url_(local_68,IVar14,IVar13);
      }
      if (local_230 != 0) {
        IVar11 = objc_stub::isEqualToString_(IVar11,&cf_ANTFARM_ORCHARD_TASK_V2);
        puVar9 = PTR__OBJC_CLASS___NSString_001416d0;
        if ((IVar11 & 1) == 0) {
          IVar11 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
          IVar12 = NSString::stringWithFormat_
                             ((ID)puVar9,
                              &
                              cf____handlerName___rpc___data____operationType___com_alipay_antiep_receiveTaskAward___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode___ANTFARM_ORCHARD_TASK_V2___taskType________ignoreLimit__false__requestType___RPC___source___BABA_FARM_____getResponse__true___callbackId___rpc_________
                             );
          (*(code *)PTR__objc_release_00124188)(IVar11);
          objc_stub::_doFlushMessageQueue_url_(local_68,IVar12,IVar13);
        }
      }
      puVar9 = PTR__OBJC_CLASS___NSString_001416d0;
      IVar11 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
      IVar12 = NSString::stringWithFormat_
                         ((ID)puVar9,
                          &
                          cf____handlerName___rpc___data____operationType___com_alipay_antieptask_receiveTaskAwardopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________ignoreLimit__false__requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                         );
      (*(code *)PTR__objc_release_00124188)(IVar11);
      objc_stub::_doFlushMessageQueue_url_(local_68,IVar12,IVar13);
      IVar11 = objc_stub::isEqualToString_(local_150,param_3);
      puVar9 = PTR__OBJC_CLASS___NSString_001416d0;
      if ((IVar11 & 1) == 0) {
        IVar11 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        IVar12 = NSString::stringWithFormat_
                           ((ID)puVar9,
                            &
                            cf____handlerName___rpc___data____operationType___com_alipay_antieptask_receiveTaskAwardopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________ignoreLimit__false__requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                           );
        (*(code *)PTR__objc_release_00124188)(IVar11);
        objc_stub::_doFlushMessageQueue_url_(local_68,IVar12,IVar13);
      }
    }
    else {
      IVar11 = NSString::stringWithFormat_
                         ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                          &
                          cf____handlerName___rpc___data____operationType___com_alipay_antieptask_receiveTaskAwardopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________ignoreLimit__false__requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                         );
      safeFlushBridge_message_url_(param_1,local_68,IVar11,IVar13);
      IVar11 = objc_stub::isEqualToString_(local_150,param_3);
      puVar9 = PTR__OBJC_CLASS___NSString_001416d0;
      if ((IVar11 & 1) == 0) {
        IVar11 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        IVar12 = NSString::stringWithFormat_
                           ((ID)puVar9,
                            &
                            cf____handlerName___rpc___data____operationType___com_alipay_antieptask_receiveTaskAwardopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________ignoreLimit__false__requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                           );
        (*(code *)PTR__objc_release_00124188)(IVar11);
        safeFlushBridge_message_url_(param_1,local_68,IVar12,IVar13);
      }
    }
  }
  return;
}

