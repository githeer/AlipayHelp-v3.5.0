
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestManager::effectiveUrlForSceneCode_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  cfstringStruct *pcVar2;
  cfstringStruct *local_b0;
  cfstringStruct *local_a0;
  cfstringStruct *local_90;
  cfstringStruct *local_80;
  cfstringStruct *local_70;
  cfstringStruct *local_60;
  cfstringStruct *local_50;
  ID local_18;
  
  IVar1 = objc_stub::containsString_(param_3,&cf_RESCUE);
  if ((((IVar1 & 1) == 0) &&
      (IVar1 = objc_stub::containsString_(param_3,&cf_ANTOCEAN), (IVar1 & 1) == 0)) &&
     (IVar1 = objc_stub::containsString_(param_3,&cf_OCEAN), (IVar1 & 1) == 0)) {
    IVar1 = objc_stub::containsString_(param_3,&cf_AIFISH);
    if (((IVar1 & 1) == 0) &&
       (IVar1 = objc_stub::containsString_(param_3,&cf_ANTAIFISH), (IVar1 & 1) == 0)) {
      IVar1 = objc_stub::containsString_(param_3,&cf_ANTFARM_FOOD);
      if (((IVar1 & 1) == 0) &&
         (IVar1 = objc_stub::containsString_(param_3,&cf_MANOR), (IVar1 & 1) == 0)) {
        IVar1 = objc_stub::containsString_(param_3,&cf_FARM);
        if (((((IVar1 & 1) == 0) &&
             (IVar1 = objc_stub::containsString_(param_3,&cf_ORCHARD), (IVar1 & 1) == 0)) &&
            (IVar1 = objc_stub::isEqualToString_(param_3,&cf_10021), (IVar1 & 1) == 0)) &&
           ((IVar1 = objc_stub::isEqualToString_(param_3,&cf_3646), (IVar1 & 1) == 0 &&
            (IVar1 = objc_stub::hasPrefix_(param_3,&cf_BABA_), (IVar1 & 1) == 0)))) {
          IVar1 = objc_stub::containsString_(param_3,&cf_MONOPOLY);
          if (((IVar1 & 1) == 0) &&
             (IVar1 = objc_stub::containsString_(param_3,&cf_HSDWY), (IVar1 & 1) == 0)) {
            IVar1 = objc_stub::containsString_(param_3,&cf_ACTIVITY_DRAW);
            if ((IVar1 & 1) == 0) {
              IVar1 = objc_stub::containsString_(param_3,&cf_DRAW);
              if ((((IVar1 & 1) == 0) &&
                  (IVar1 = objc_stub::containsString_(param_3,&cf_LOTTERY), (IVar1 & 1) == 0)) &&
                 (IVar1 = objc_stub::containsString_(param_3,&cf_VITALITY_EXCHANGE),
                 (IVar1 & 1) == 0)) {
                local_18 = (*(code *)PTR__objc_retain_00124190)
                                     (&
                                      cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html
                                     );
              }
              else {
                pcVar2 = (cfstringStruct *)lotteryH5Url(param_1);
                if (pcVar2 == (cfstringStruct *)0x0) {
                  local_b0 = &
                             cf_https___render_alipay_com_p_yuyan_180020010001279274_lotteryMachine_html_caprMode_sync_sceneCode_ANTFOREST_NORMAL_DRAW_source_task_entry_chInfo_task_entry
                  ;
                }
                else {
                  local_b0 = pcVar2;
                }
                local_18 = (*(code *)PTR__objc_retain_00124190)(local_b0);
                (*(code *)PTR__objc_release_00124188)(pcVar2);
              }
            }
            else {
              pcVar2 = (cfstringStruct *)lotteryH5Url(param_1);
              if (pcVar2 == (cfstringStruct *)0x0) {
                local_a0 = &
                           cf_https___render_alipay_com_p_yuyan_180020010001279274_lotteryMachine_html_caprMode_sync_sceneCode_ANTFOREST_ACTIVITY_DRAW_source_task_entry_chInfo_task_entry
                ;
              }
              else {
                local_a0 = pcVar2;
              }
              local_18 = (*(code *)PTR__objc_retain_00124190)(local_a0);
              (*(code *)PTR__objc_release_00124188)(pcVar2);
            }
          }
          else {
            pcVar2 = (cfstringStruct *)monopolyH5Url(param_1);
            if (pcVar2 == (cfstringStruct *)0x0) {
              local_90 = &
                         cf_https___render_alipay_com_p_yuyan_180020010001293606_index_html_caprMode_sync
              ;
            }
            else {
              local_90 = pcVar2;
            }
            local_18 = (*(code *)PTR__objc_retain_00124190)(local_90);
            (*(code *)PTR__objc_release_00124188)(pcVar2);
          }
        }
        else {
          pcVar2 = (cfstringStruct *)farmH5Url(param_1);
          if (pcVar2 == (cfstringStruct *)0x0) {
            local_80 = &
                       cf_https___render_alipay_com_p_yuyan_180020010001263018_game_html_caprMode_sync
            ;
          }
          else {
            local_80 = pcVar2;
          }
          local_18 = (*(code *)PTR__objc_retain_00124190)(local_80);
          (*(code *)PTR__objc_release_00124188)(pcVar2);
        }
      }
      else {
        pcVar2 = (cfstringStruct *)manorH5Url(param_1);
        if (pcVar2 == (cfstringStruct *)0x0) {
          local_70 = &cf_https___66666674_h5app_alipay_com_www_index_html;
        }
        else {
          local_70 = pcVar2;
        }
        local_18 = (*(code *)PTR__objc_retain_00124190)(local_70);
        (*(code *)PTR__objc_release_00124188)(pcVar2);
      }
    }
    else {
      pcVar2 = (cfstringStruct *)aiFishH5Url(param_1);
      if (pcVar2 == (cfstringStruct *)0x0) {
        local_60 = &
                   cf_https___render_alipay_com_p_yuyan_180020010001290531_index_html_caprMode_sync_source_ANT_OCEAN
        ;
      }
      else {
        local_60 = pcVar2;
      }
      local_18 = (*(code *)PTR__objc_retain_00124190)(local_60);
      (*(code *)PTR__objc_release_00124188)(pcVar2);
    }
  }
  else {
    pcVar2 = (cfstringStruct *)oceanH5Url(param_1);
    if (pcVar2 == (cfstringStruct *)0x0) {
      local_50 = &
                 cf_https___2021003115672468_h5app_alipay_com_www_index_html_source_ANT_FOREST_showTaskPanel_yes
      ;
    }
    else {
      local_50 = pcVar2;
    }
    local_18 = (*(code *)PTR__objc_retain_00124190)(local_50);
    (*(code *)PTR__objc_release_00124188)(pcVar2);
  }
  return local_18;
}

