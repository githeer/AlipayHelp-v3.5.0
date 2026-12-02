
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined1 _isSafeRewardTask(ID param_1,ID param_2)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  uint local_8c;
  uint local_88;
  uint local_84;
  cfstringStruct *local_80;
  cfstringStruct *local_48;
  undefined1 local_11;
  
  IVar1 = objc_stub::length(param_1);
  if (IVar1 == 0) {
    local_11 = 0;
  }
  else {
    IVar1 = objc_stub::isEqualToString_(param_1,&cf_ZHRW_haoyibaomzx_202601);
    if ((((((IVar1 & 1) == 0) &&
          (IVar1 = objc_stub::isEqualToString_(param_1,&cf_ZHRW_haoyibaoseyl_202512),
          (IVar1 & 1) == 0)) &&
         (IVar1 = objc_stub::isEqualToString_(param_1,&cf_FOREST_CONTINUOUS_COLLECT_ENERGY_7),
         (IVar1 & 1) == 0)) &&
        ((IVar1 = objc_stub::isEqualToString_(param_1,&cf_ENERGYRAIN), (IVar1 & 1) == 0 &&
         (IVar1 = objc_stub::isEqualToString_(param_1,&cf_ENERGY_XUANJIAO), (IVar1 & 1) == 0)))) &&
       ((((IVar1 = objc_stub::isEqualToString_(param_1,&cf_TEST_LEAF_TASK), (IVar1 & 1) == 0 &&
          ((IVar1 = objc_stub::isEqualToString_(param_1,&cf_TEST_LEAF_CONVERT_TASK),
           (IVar1 & 1) == 0 &&
           (IVar1 = objc_stub::isEqualToString_(param_1,&cf_widget_0511), (IVar1 & 1) == 0)))) &&
         (IVar1 = objc_stub::isEqualToString_(param_1,&cf_ONE_CLICK_WATERING_V1), (IVar1 & 1) == 0))
        && ((IVar1 = objc_stub::containsString_(param_1,&cf_10THjiaoshui), (IVar1 & 1) == 0 &&
            (IVar1 = objc_stub::containsString_(param_1,&cf_10ZN_JS), (IVar1 & 1) == 0)))))) {
      IVar1 = objc_stub::lowercaseString(param_1);
      if (param_2 == 0) {
        local_80 = &cf___;
      }
      else {
        local_80 = (cfstringStruct *)objc_stub::lowercaseString(param_2);
        local_48 = local_80;
      }
      IVar2 = (*(code *)PTR__objc_retain_00124190)(local_80);
      if (param_2 != 0) {
        (*(code *)PTR__objc_release_00124188)(local_48);
      }
      IVar3 = objc_stub::containsString_(IVar2,&cf_eHrOb0W);
      if (((IVar3 & 1) == 0) &&
         (IVar3 = objc_stub::containsString_(IVar2,&cf_eQeHrOb0W), (IVar3 & 1) == 0)) {
        IVar3 = objc_stub::hasPrefix_(IVar1,&cf_acc_);
        if (((((IVar3 & 1) == 0) &&
             (IVar3 = objc_stub::containsString_(IVar1,&cf__acc_), (IVar3 & 1) == 0)) &&
            (IVar3 = objc_stub::containsString_(IVar1,&cf_acc_), (IVar3 & 1) == 0)) &&
           ((IVar3 = objc_stub::containsString_(IVar1,&cf_stage_), (IVar3 & 1) == 0 &&
            (IVar3 = objc_stub::containsString_(IVar1,&cf_ladder), (IVar3 & 1) == 0)))) {
          IVar3 = objc_stub::containsString_(IVar1,&cf_aifish);
          if ((((IVar3 & 1) == 0) &&
              (IVar3 = objc_stub::containsString_(IVar1,&cf_touch_fish), (IVar3 & 1) == 0)) &&
             (IVar3 = objc_stub::containsString_(IVar2,&cf_xd_), (IVar3 & 1) == 0)) {
            IVar3 = objc_stub::containsString_(IVar1,&cf_zhongshugongyilin);
            if (((IVar3 & 1) == 0) &&
               (IVar3 = objc_stub::containsString_(IVar2,&cf_lQvg), (IVar3 & 1) == 0)) {
              IVar3 = objc_stub::containsString_(IVar1,&cf_huiyuan);
              if (((IVar3 & 1) == 0) &&
                 (IVar3 = objc_stub::containsString_(IVar2,&cf_OXT_N_), (IVar3 & 1) == 0)) {
                IVar3 = objc_stub::containsString_(IVar2,&cf__S);
                if (((IVar3 & 1) == 0) &&
                   (IVar3 = objc_stub::containsString_(IVar1,&cf_leaf), (IVar3 & 1) == 0)) {
                  IVar3 = objc_stub::stringByReplacingOccurrencesOfString_withString_
                                    (IVar2,&cf__eN_,&cf___);
                  IVar4 = objc_stub::containsString_(IVar3,&cf__eN);
                  local_84 = 1;
                  if ((IVar4 & 1) == 0) {
                    IVar4 = objc_stub::containsString_(IVar3,&cf_N>k);
                    local_84 = 1;
                    if ((IVar4 & 1) == 0) {
                      IVar4 = objc_stub::containsString_(IVar3,&cf__pN);
                      local_84 = 1;
                      if ((IVar4 & 1) == 0) {
                        IVar4 = objc_stub::containsString_(IVar3,&cf_NUS);
                        local_84 = 1;
                        if ((IVar4 & 1) == 0) {
                          IVar4 = objc_stub::containsString_(IVar3,&cf___);
                          local_84 = 1;
                          if ((IVar4 & 1) == 0) {
                            IVar4 = objc_stub::containsString_(IVar3,&cf_RaS);
                            local_84 = 1;
                            if ((IVar4 & 1) == 0) {
                              IVar4 = objc_stub::containsString_(IVar3,&cf_PWT);
                              local_84 = 1;
                              if ((IVar4 & 1) == 0) {
                                IVar4 = objc_stub::containsString_(IVar3,&cf_WT);
                                local_84 = 1;
                                if ((IVar4 & 1) == 0) {
                                  IVar4 = objc_stub::containsString_(IVar3,&cf_O_uaS);
                                  local_84 = 1;
                                  if ((IVar4 & 1) == 0) {
                                    IVar4 = objc_stub::containsString_(IVar3,&cf_t_);
                                    local_84 = 1;
                                    if ((IVar4 & 1) == 0) {
                                      IVar4 = objc_stub::containsString_(IVar3,&cf_W);
                                      local_84 = 1;
                                      if ((IVar4 & 1) == 0) {
                                        IVar4 = objc_stub::containsString_(IVar3,&cf_EQ<P);
                                        local_84 = 1;
                                        if ((IVar4 & 1) == 0) {
                                          IVar4 = objc_stub::containsString_
                                                            (IVar3,&cfstringStruct_00133fb8);
                                          local_84 = 1;
                                          if ((IVar4 & 1) == 0) {
                                            IVar4 = objc_stub::containsString_(IVar3,&cf_QL);
                                            local_84 = 1;
                                            if ((IVar4 & 1) == 0) {
                                              IVar4 = objc_stub::containsString_(IVar3,&cf_Sbf);
                                              local_84 = 1;
                                              if ((IVar4 & 1) == 0) {
                                                IVar4 = objc_stub::containsString_(IVar3,&cf_YVS);
                                                local_84 = 1;
                                                if ((IVar4 & 1) == 0) {
                                                  IVar4 = objc_stub::containsString_(IVar3,&cf___og)
                                                  ;
                                                  local_84 = 1;
                                                  if ((IVar4 & 1) == 0) {
                                                    IVar4 = objc_stub::containsString_
                                                                      (IVar3,&cf_Gm4l);
                                                    local_84 = 1;
                                                    if ((IVar4 & 1) == 0) {
                                                      IVar4 = objc_stub::containsString_
                                                                        (IVar3,&cf___);
                                                      local_84 = 1;
                                                      if ((IVar4 & 1) == 0) {
                                                        IVar4 = objc_stub::containsString_
                                                                          (IVar3,&cf_mR_N);
                                                        local_84 = 1;
                                                        if ((IVar4 & 1) == 0) {
                                                          IVar4 = objc_stub::containsString_
                                                                            (IVar3,&cf___g_YS);
                                                          local_84 = (uint)IVar4;
                                                        }
                                                      }
                                                    }
                                                  }
                                                }
                                              }
                                            }
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                  IVar4 = objc_stub::containsString_(IVar2,&cf_d);
                  local_88 = 1;
                  if ((IVar4 & 1) == 0) {
                    IVar4 = objc_stub::containsString_(IVar2,&cf_Sww);
                    local_88 = 1;
                    if ((IVar4 & 1) == 0) {
                      IVar4 = objc_stub::containsString_(IVar2,&cf_b1);
                      local_88 = 1;
                      if ((IVar4 & 1) == 0) {
                        IVar4 = objc_stub::containsString_(IVar2,&cf_format_s_);
                        local_88 = 1;
                        if ((IVar4 & 1) == 0) {
                          IVar2 = objc_stub::containsString_(IVar2,&cf_m_);
                          local_88 = 1;
                          if ((IVar2 & 1) == 0) {
                            IVar2 = objc_stub::containsString_(IVar1,&cf_search);
                            local_88 = 1;
                            if ((IVar2 & 1) == 0) {
                              IVar2 = objc_stub::containsString_(IVar1,&cf_taobao);
                              local_88 = 1;
                              if ((IVar2 & 1) == 0) {
                                IVar2 = objc_stub::hasPrefix_(IVar1,&cf_daoliu_);
                                local_88 = 1;
                                if ((IVar2 & 1) == 0) {
                                  IVar2 = objc_stub::containsString_(IVar1,&cf_daoliu);
                                  local_88 = (uint)IVar2;
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                  if (((local_88 & 1) == 0) || ((local_84 & 1) != 0)) {
                    IVar2 = objc_stub::containsString_(IVar1,&cf_haoyibao);
                    if ((((((IVar2 & 1) == 0) &&
                          ((((IVar2 = objc_stub::containsString_(IVar1,&cf_insure), (IVar2 & 1) == 0
                             && (IVar2 = objc_stub::containsString_(IVar1,&cf_baoxian),
                                (IVar2 & 1) == 0)) &&
                            (IVar2 = objc_stub::containsString_(IVar1,&cf_jiebei), (IVar2 & 1) == 0)
                            ) && ((IVar2 = objc_stub::containsString_(IVar1,&cf_huabei),
                                  (IVar2 & 1) == 0 &&
                                  (IVar2 = objc_stub::containsString_(IVar1,&cf_hebao),
                                  (IVar2 & 1) == 0)))))) &&
                         ((IVar2 = objc_stub::containsString_(IVar1,&cf_xiaohebao), (IVar2 & 1) == 0
                          && ((((IVar2 = objc_stub::containsString_(IVar1,&cf_jiaofei),
                                (IVar2 & 1) == 0 &&
                                (IVar2 = objc_stub::containsString_(IVar1,&cf_chuxing),
                                (IVar2 & 1) == 0)) &&
                               ((IVar2 = objc_stub::containsString_(IVar1,&cf_jiaoshui),
                                (IVar2 & 1) == 0 &&
                                (((IVar2 = objc_stub::containsString_(IVar1,&cf_continuous_collect),
                                  (IVar2 & 1) == 0 &&
                                  (IVar2 = objc_stub::containsString_(IVar1,&cf_energy_xuanjiao),
                                  (IVar2 & 1) == 0)) &&
                                 (IVar2 = objc_stub::containsString_(IVar1,&cf_widget_),
                                 (IVar2 & 1) == 0)))))) &&
                              ((IVar2 = objc_stub::containsString_(IVar1,&cf_mhjlr),
                               (IVar2 & 1) == 0 &&
                               (IVar2 = objc_stub::containsString_(IVar1,&cf_zhxf), (IVar2 & 1) == 0
                               )))))))) &&
                        (IVar2 = objc_stub::containsString_(IVar1,&cf_yxzy), (IVar2 & 1) == 0)) &&
                       (IVar2 = objc_stub::containsString_(IVar1,&cf__zhwufu), (IVar2 & 1) == 0)) {
                      IVar2 = objc_stub::containsString_(IVar3,&cf_O);
                      if ((((IVar2 & 1) == 0) &&
                          (IVar2 = objc_stub::containsString_(IVar3,&cf_Oi), (IVar2 & 1) == 0)) &&
                         ((IVar2 = objc_stub::containsString_(IVar3,&cf__Y_SO), (IVar2 & 1) == 0 &&
                          (((IVar2 = objc_stub::containsString_(IVar3,&cf_wS), (IVar2 & 1) == 0 &&
                            (IVar2 = objc_stub::containsString_(IVar3,&cf_YNwS), (IVar2 & 1) == 0))
                           && ((local_84 & 1) == 0)))))) {
                        IVar2 = objc_stub::containsString_(IVar3,&cf_Om);
                        local_8c = 1;
                        if ((IVar2 & 1) == 0) {
                          IVar2 = objc_stub::containsString_(IVar3,&cf_30s);
                          local_8c = 1;
                          if ((IVar2 & 1) == 0) {
                            IVar2 = objc_stub::containsString_(IVar3,&cf_15s);
                            local_8c = 1;
                            if ((IVar2 & 1) == 0) {
                              IVar2 = objc_stub::containsString_(IVar3,&cf_y);
                              local_8c = 1;
                              if ((IVar2 & 1) == 0) {
                                IVar2 = objc_stub::containsString_(IVar3,&cf_format_s_);
                                local_8c = 1;
                                if ((IVar2 & 1) == 0) {
                                  IVar2 = objc_stub::containsString_(IVar3,&cf_ww);
                                  local_8c = 1;
                                  if ((IVar2 & 1) == 0) {
                                    IVar2 = objc_stub::containsString_(IVar3,&cf_m_);
                                    local_8c = 1;
                                    if ((IVar2 & 1) == 0) {
                                      IVar2 = objc_stub::containsString_(IVar3,&cf__XX);
                                      local_8c = 1;
                                      if ((IVar2 & 1) == 0) {
                                        IVar2 = objc_stub::containsString_(IVar3,&cf_TP8_);
                                        local_8c = 1;
                                        if ((IVar2 & 1) == 0) {
                                          IVar2 = objc_stub::containsString_(IVar3,&cf_VNLu);
                                          local_8c = 1;
                                          if ((IVar2 & 1) == 0) {
                                            IVar2 = objc_stub::containsString_(IVar3,&cf__);
                                            local_8c = (uint)IVar2;
                                          }
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                        if ((local_8c & 1) == 0) {
                          IVar2 = objc_stub::containsString_(IVar3,&cf_s8nb_);
                          if ((((((IVar2 & 1) == 0) ||
                                (IVar2 = objc_stub::containsString_(IVar3,&cf__gO), (IVar2 & 1) != 0
                                )) || ((IVar2 = objc_stub::containsString_(IVar1,&cf_daoliu),
                                       (IVar2 & 1) != 0 ||
                                       (IVar1 = objc_stub::containsString_(IVar1,&cf_draw),
                                       (IVar1 & 1) != 0)))) &&
                              ((((IVar1 = objc_stub::containsString_(IVar3,&cf_E_lUS),
                                 (IVar1 & 1) == 0 &&
                                 (IVar1 = objc_stub::containsString_(IVar3,&cf_GS__Q_),
                                 (IVar1 & 1) == 0)) &&
                                (IVar1 = objc_stub::containsString_(IVar3,&cf_sQ), (IVar1 & 1) == 0)
                                ) && (((((IVar1 = objc_stub::containsString_(IVar3,&cf_1),
                                         (IVar1 & 1) == 0 &&
                                         (IVar1 = objc_stub::containsString_(IVar3,&cf_h___tN),
                                         (IVar1 & 1) == 0)) &&
                                        (IVar1 = objc_stub::containsString_(IVar3,&cf_SN_),
                                        (IVar1 & 1) == 0)) &&
                                       ((IVar1 = objc_stub::containsString_(IVar3,&cf_nfbW),
                                        (IVar1 & 1) == 0 &&
                                        (IVar1 = objc_stub::containsString_(IVar3,&cf_V_G),
                                        (IVar1 & 1) == 0)))) &&
                                      (IVar1 = objc_stub::containsString_(IVar3,&cf_eQeHrOb0W),
                                      (IVar1 & 1) == 0)))))) &&
                             (((IVar1 = objc_stub::containsString_(IVar3,&cf__), (IVar1 & 1) == 0 &&
                               (IVar1 = objc_stub::containsString_(IVar3,&cf_W>W), (IVar1 & 1) == 0)
                               ) && (IVar1 = objc_stub::containsString_(IVar3,&cf____YSnt),
                                    (IVar1 & 1) == 0)))) {
                            local_11 = 1;
                          }
                          else {
                            local_11 = 0;
                          }
                        }
                        else {
                          local_11 = 1;
                        }
                      }
                      else {
                        local_11 = 0;
                      }
                    }
                    else {
                      local_11 = 0;
                    }
                  }
                  else {
                    local_11 = 1;
                  }
                }
                else {
                  local_11 = 0;
                }
              }
              else {
                local_11 = 1;
              }
            }
            else {
              local_11 = 1;
            }
          }
          else {
            IVar3 = objc_stub::containsString_(IVar1,&cf_kuaishou);
            if ((((((IVar3 & 1) == 0) &&
                  (IVar3 = objc_stub::containsString_(IVar2,&cf__Kb), (IVar3 & 1) == 0)) &&
                 (IVar3 = objc_stub::containsString_(IVar1,&cf_zhuanhua), (IVar3 & 1) == 0)) &&
                ((IVar1 = objc_stub::containsString_(IVar1,&cf_cnxdy), (IVar1 & 1) == 0 &&
                 (IVar1 = objc_stub::containsString_(IVar2,&cf_Q_), (IVar1 & 1) == 0)))) &&
               ((IVar1 = objc_stub::containsString_(IVar2,&cf_Sb__), (IVar1 & 1) == 0 &&
                (IVar1 = objc_stub::containsString_(IVar2,&cf_s), (IVar1 & 1) == 0)))) {
              local_11 = 1;
            }
            else {
              local_11 = 0;
            }
          }
        }
        else {
          local_11 = 1;
        }
      }
      else {
        local_11 = 0;
      }
    }
    else {
      local_11 = 0;
    }
  }
  return local_11;
}

