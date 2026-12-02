
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x28 bytes */

void AntForestManager::applyVitalityTask_sceneCode_taskTitle_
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
  uint local_26c;
  cfstringStruct *local_268;
  cfstringStruct *local_260;
  ID local_248;
  ID local_238;
  ID local_228;
  ID local_218;
  ID local_1f8;
  ID local_1e8;
  ID local_1d8;
  byte local_1bc;
  byte local_1b8;
  byte local_1b4;
  cfstringStruct *local_1b0;
  ID local_170;
  ID local_160;
  ID local_150;
  ID local_140;
  ID local_130;
  ID local_120;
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
    local_1b0 = &cf_ANTFOREST_VITALITY_TASK;
  }
  else {
    local_1b0 = (cfstringStruct *)param_4;
  }
  IVar11 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
  IVar12 = objc_stub::containsString_(IVar11,&cf_FARM);
  local_1b4 = 1;
  if ((IVar12 & 1) == 0) {
    IVar12 = objc_stub::containsString_(IVar11,&cf_ORCHARD);
    local_1b4 = 1;
    if ((IVar12 & 1) == 0) {
      IVar12 = objc_stub::isEqualToString_(IVar11,&cf_10021);
      local_1b4 = 1;
      if ((IVar12 & 1) == 0) {
        IVar12 = objc_stub::isEqualToString_(IVar11,&cf_3646);
        local_1b4 = 1;
        if ((IVar12 & 1) == 0) {
          IVar12 = objc_stub::hasPrefix_(IVar11,&cf_BABA_);
          local_1b4 = (byte)IVar12;
        }
      }
    }
  }
  local_1b4 = local_1b4 & 1;
  IVar12 = objc_stub::containsString_(IVar11,&cf_MONOPOLY);
  local_1b8 = 1;
  if ((IVar12 & 1) == 0) {
    IVar12 = objc_stub::containsString_(IVar11,&cf_HSDWY);
    local_1b8 = (byte)IVar12;
  }
  IVar12 = objc_stub::containsString_(IVar11,&cf_DRAW);
  local_1bc = 1;
  if ((IVar12 & 1) == 0) {
    IVar12 = objc_stub::containsString_(IVar11,&cf_LOTTERY);
    local_1bc = (byte)IVar12;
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
  if ((((local_1b4 == 0) && (bVar4 = 1, (local_1bc & 1) == 0)) && (bVar4 = 1, (local_1b8 & 1) == 0))
     && (bVar4 = 1, bVar3 == 0)) {
    bVar4 = bVar2 & 1;
  }
  if ((bVar2 & 1) != 0) {
    IVar13 = aiFishBridge(param_1);
    bVar6 = false;
    bVar5 = false;
    bVar1 = false;
    if (IVar13 == 0) {
      local_68 = oceanBridge(param_1);
      bVar6 = true;
      if (local_68 == 0) {
        local_78 = rewardTaskBridge(param_1);
        bVar5 = true;
        bVar1 = local_78 == 0;
        if (bVar1) {
          local_1f8 = jsBridge(param_1);
          local_88 = local_1f8;
        }
        else {
          local_1f8 = local_78;
        }
        local_1e8 = local_1f8;
      }
      else {
        local_1e8 = local_68;
      }
      local_1d8 = local_1e8;
    }
    else {
      local_1d8 = IVar13;
    }
    local_60 = local_1d8;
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
    goto LAB_00067970;
  }
  if (bVar3 == 0) {
    if (local_1b4 == 0) {
      if ((local_1b8 & 1) == 0) {
        if ((local_1bc & 1) == 0) {
          IVar13 = rewardTaskBridge(param_1);
          if (IVar13 == 0) {
            local_248 = jsBridge(param_1);
            local_e8 = local_248;
          }
          else {
            local_248 = IVar13;
          }
          local_60 = local_248;
          if (IVar13 == 0) {
            (*(code *)PTR__objc_release_00124188)(local_e8);
          }
          (*(code *)PTR__objc_release_00124188)(IVar13);
        }
        else {
          IVar13 = lotteryBridge(param_1);
          bVar5 = false;
          bVar1 = false;
          if (IVar13 == 0) {
            local_c8 = rewardTaskBridge(param_1);
            bVar5 = true;
            bVar1 = local_c8 == 0;
            if (bVar1) {
              local_238 = jsBridge(param_1);
              local_d8 = local_238;
            }
            else {
              local_238 = local_c8;
            }
            local_228 = local_238;
          }
          else {
            local_228 = IVar13;
          }
          local_60 = local_228;
          if (bVar1) {
            (*(code *)PTR__objc_release_00124188)(local_d8);
          }
          if (bVar5) {
            (*(code *)PTR__objc_release_00124188)(local_c8);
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
    goto LAB_00067970;
  }
  IVar13 = oceanBridge(param_1);
  bVar6 = false;
  bVar5 = false;
  bVar1 = false;
  if (IVar13 == 0) {
LAB_00067674:
    local_218 = 0;
  }
  else {
    local_98 = oceanBridge(param_1);
    bVar6 = true;
    local_a8 = jsBridge(param_1);
    bVar5 = true;
    if (local_98 == local_a8) goto LAB_00067674;
    local_218 = oceanBridge(param_1);
    bVar1 = true;
    local_b8 = local_218;
  }
  local_60 = local_218;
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
LAB_00067970:
  IVar13 = objc_stub::length(param_3);
  puVar10 = PTR__OBJC_CLASS___NSString_001416d0;
  if ((IVar13 != 0) && (local_60 != 0)) {
    IVar13 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar13);
    NSString::stringWithFormat_((ID)puVar10,&cf__ld);
    (*(code *)PTR__objc_release_00124188)(IVar13);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    IVar13 = urlForSceneCode_bridge_(param_1,IVar11,local_60);
    if (((IVar12 & 1) == 0) && ((bVar2 & 1) == 0)) {
      if (bVar3 == 0) {
        local_268 = &cf_BABA_FARM;
        if (local_1b4 == 0) {
          local_268 = &cf_ANTFOREST;
        }
      }
      else {
        local_268 = &cf_ANT_FOREST;
      }
      local_260 = local_268;
    }
    else {
      local_260 = &cf_ANT_OCEAN;
    }
    (*(code *)PTR__objc_retain_00124190)(local_260);
    IVar12 = objc_stub::lowercaseString(param_3);
    IVar14 = objc_stub::containsString_(IVar12,&cf_daoliu);
    bVar9 = false;
    bVar8 = false;
    bVar7 = false;
    bVar6 = false;
    bVar5 = false;
    bVar1 = false;
    local_26c = 1;
    if ((IVar14 & 1) == 0) {
      local_120 = objc_stub::lowercaseString(param_3);
      bVar9 = true;
      IVar14 = objc_stub::containsString_(local_120,&cf_taobao);
      local_26c = 1;
      if ((IVar14 & 1) == 0) {
        local_130 = objc_stub::lowercaseString(param_3);
        bVar8 = true;
        IVar14 = objc_stub::containsString_(local_130,&cf_tb_);
        local_26c = 1;
        if ((IVar14 & 1) == 0) {
          local_140 = objc_stub::lowercaseString(param_3);
          bVar7 = true;
          IVar14 = objc_stub::containsString_(local_140,&cf_kuaishou);
          local_26c = 1;
          if ((IVar14 & 1) == 0) {
            local_150 = objc_stub::lowercaseString(param_3);
            bVar6 = true;
            IVar14 = objc_stub::containsString_(local_150,&cf_ks_);
            local_26c = 1;
            if ((IVar14 & 1) == 0) {
              local_160 = objc_stub::lowercaseString(param_3);
              bVar5 = true;
              IVar14 = objc_stub::containsString_(local_160,&cf_xianyu);
              local_26c = 1;
              if ((IVar14 & 1) == 0) {
                local_170 = objc_stub::lowercaseString(param_3);
                bVar1 = true;
                IVar14 = objc_stub::containsString_(local_170,&cf_uc);
                local_26c = 1;
                if ((IVar14 & 1) == 0) {
                  IVar14 = objc_stub::containsString_(param_5,&cf_m_);
                  local_26c = 1;
                  if ((IVar14 & 1) == 0) {
                    IVar14 = objc_stub::containsString_(param_5,&cf_format_s_);
                    local_26c = 1;
                    if ((IVar14 & 1) == 0) {
                      IVar14 = objc_stub::containsString_(param_5,&cf_d);
                      local_26c = (uint)IVar14;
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
      (*(code *)PTR__objc_release_00124188)(local_170);
    }
    if (bVar5) {
      (*(code *)PTR__objc_release_00124188)(local_160);
    }
    if (bVar6) {
      (*(code *)PTR__objc_release_00124188)(local_150);
    }
    if (bVar7) {
      (*(code *)PTR__objc_release_00124188)(local_140);
    }
    if (bVar8) {
      (*(code *)PTR__objc_release_00124188)(local_130);
    }
    if (bVar9) {
      (*(code *)PTR__objc_release_00124188)(local_120);
    }
    (*(code *)PTR__objc_release_00124188)(IVar12);
    if ((bVar4 == 0) && ((local_26c & 1) == 0)) {
      IVar12 = NSString::stringWithFormat_
                         ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                          &
                          cf____handlerName___rpc___data____operationType___com_alipay_antiep_applyTask___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                         );
      safeFlushBridge_message_url_(param_1,local_60,IVar12,IVar13);
      IVar12 = objc_stub::containsString_(IVar11,&cf_VITALITY);
      if (((IVar12 & 1) != 0) ||
         (IVar11 = objc_stub::containsString_(IVar11,&cf_FOREST), (IVar11 & 1) != 0)) {
        puVar10 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar11 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        IVar12 = NSString::stringWithFormat_
                           ((ID)puVar10,
                            &
                            cf____handlerName___rpc___data____operationType___com_alipay_antieptask_applyTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                           );
        (*(code *)PTR__objc_release_00124188)(IVar11);
        safeFlushBridge_message_url_(param_1,local_60,IVar12,IVar13);
      }
    }
    else if (local_1b4 == 0) {
      IVar11 = NSString::stringWithFormat_
                         ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                          &
                          cf____handlerName___rpc___data____operationType___com_alipay_antieptask_applyTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________taskType________requestType___RPC___source__________getResponse__true___callbackId___rpc_________
                         );
      safeFlushBridge_message_url_(param_1,local_60,IVar11,IVar13);
    }
  }
  return;
}

