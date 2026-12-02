
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined1 _isSafeFarmTask(ID param_1,ID param_2)

{
  ID IVar1;
  ID self;
  ID IVar2;
  cfstringStruct *local_70;
  cfstringStruct *local_48;
  undefined1 local_11;
  
  IVar1 = objc_stub::length(param_1);
  if (IVar1 == 0) {
    local_11 = 0;
  }
  else {
    IVar1 = objc_stub::lowercaseString(param_1);
    if (param_2 == 0) {
      local_70 = &cf___;
    }
    else {
      local_70 = (cfstringStruct *)objc_stub::lowercaseString(param_2);
      local_48 = local_70;
    }
    self = (*(code *)PTR__objc_retain_00124190)(local_70);
    if (param_2 != 0) {
      (*(code *)PTR__objc_release_00124188)(local_48);
    }
    IVar2 = objc_stub::containsString_(IVar1,&cf_collect_manure);
    if ((((IVar2 & 1) == 0) &&
        (IVar2 = objc_stub::containsString_(IVar1,&cf_spread_manure), (IVar2 & 1) == 0)) &&
       (IVar2 = objc_stub::isEqualToString_(IVar1,&cf_antfarm_collect_manure), (IVar2 & 1) == 0)) {
      IVar2 = objc_stub::containsString_(IVar1,&cf_pop);
      if ((((IVar2 & 1) == 0) &&
          (IVar2 = objc_stub::containsString_(IVar1,&cf_migrate), (IVar2 & 1) == 0)) &&
         ((IVar2 = objc_stub::containsString_(IVar1,&cf_dialog), (IVar2 & 1) == 0 &&
          ((IVar2 = objc_stub::containsString_(self,&cf__), (IVar2 & 1) == 0 &&
           (IVar2 = objc_stub::containsString_(self,&cf_y), (IVar2 & 1) == 0)))))) {
        IVar2 = objc_stub::containsString_(IVar1,&cf_zhifu);
        if ((((((((((IVar2 & 1) == 0) &&
                  (IVar2 = objc_stub::containsString_(IVar1,&cf_pay), (IVar2 & 1) == 0)) &&
                 (IVar2 = objc_stub::containsString_(self,&cf__eN), (IVar2 & 1) == 0)) &&
                ((IVar2 = objc_stub::containsString_(self,&cf_N>k), (IVar2 & 1) == 0 &&
                 (IVar2 = objc_stub::containsString_(IVar1,&cf_insure), (IVar2 & 1) == 0)))) &&
               (((((IVar2 = objc_stub::containsString_(IVar1,&cf_baoxian), (IVar2 & 1) == 0 &&
                   ((IVar2 = objc_stub::containsString_(self,&cf_Oi), (IVar2 & 1) == 0 &&
                    (IVar2 = objc_stub::containsString_(IVar1,&cf_loan), (IVar2 & 1) == 0)))) &&
                  ((IVar2 = objc_stub::containsString_(self,&cf_PWT), (IVar2 & 1) == 0 &&
                   ((((((IVar2 = objc_stub::containsString_(self,&cf_WT), (IVar2 & 1) == 0 &&
                        (IVar2 = objc_stub::containsString_(IVar1,&cf_order), (IVar2 & 1) == 0)) &&
                       (IVar2 = objc_stub::containsString_(IVar1,&cf_xiadan), (IVar2 & 1) == 0)) &&
                      ((IVar2 = objc_stub::containsString_(self,&cf_NUS), (IVar2 & 1) == 0 &&
                       (IVar2 = objc_stub::containsString_(self,&cf__pN), (IVar2 & 1) == 0)))) &&
                     (((IVar2 = objc_stub::containsString_(self,&cf_US), (IVar2 & 1) == 0 &&
                       ((IVar2 = objc_stub::containsString_(IVar1,&cf_zadan), (IVar2 & 1) == 0 &&
                        (IVar2 = objc_stub::containsString_(self,&cf_8x), (IVar2 & 1) == 0)))) &&
                      (IVar2 = objc_stub::containsString_(IVar1,&cf_mhxcz), (IVar2 & 1) == 0)))) &&
                    (((IVar2 = objc_stub::containsString_(IVar1,&cf_wzzt), (IVar2 & 1) == 0 &&
                      (IVar2 = objc_stub::containsString_(self,&cf_s_), (IVar2 & 1) == 0)) &&
                     (IVar2 = objc_stub::containsString_(self,&cf_ZP3), (IVar2 & 1) == 0)))))))) &&
                 ((((IVar2 = objc_stub::containsString_(self,&cf_ZPNR), (IVar2 & 1) == 0 &&
                    (IVar2 = objc_stub::containsString_(IVar1,&cf_gaode), (IVar2 & 1) == 0)) &&
                   ((IVar2 = objc_stub::containsString_(self,&cf__), (IVar2 & 1) == 0 &&
                    ((IVar2 = objc_stub::containsString_(self,&cf_N), (IVar2 & 1) == 0 &&
                     (IVar2 = objc_stub::containsString_(self,&cf_RN), (IVar2 & 1) == 0)))))) &&
                  (IVar2 = objc_stub::containsString_(IVar1,&cf_sharer), (IVar2 & 1) == 0)))) &&
                (((((IVar2 = objc_stub::containsString_(IVar1,&cf_p2p), (IVar2 & 1) == 0 &&
                    (IVar2 = objc_stub::containsString_(self,&cf__), (IVar2 & 1) == 0)) &&
                   (IVar2 = objc_stub::containsString_(self,&cf_Ty), (IVar2 & 1) == 0)) &&
                  ((IVar2 = objc_stub::containsString_(self,&cf_____y), (IVar2 & 1) == 0 &&
                   (IVar2 = objc_stub::containsString_(IVar1,&cf_team), (IVar2 & 1) == 0)))) &&
                 ((IVar2 = objc_stub::containsString_(self,&cf_N_), (IVar2 & 1) == 0 &&
                  ((IVar2 = objc_stub::containsString_(IVar1,&cf_caifu), (IVar2 & 1) == 0 &&
                   (IVar2 = objc_stub::containsString_(IVar1,&cf_download), (IVar2 & 1) == 0))))))))
               )) && (((IVar2 = objc_stub::containsString_(self,&cf_xh), (IVar2 & 1) == 0 &&
                       (((IVar2 = objc_stub::containsString_(self,&cf_sQaS), (IVar2 & 1) == 0 &&
                         (IVar2 = objc_stub::containsString_(self,&cf_sQ), (IVar2 & 1) == 0)) &&
                        (IVar2 = objc_stub::containsString_(self,&cf_5), (IVar2 & 1) == 0)))) &&
                      (((IVar2 = objc_stub::containsString_(self,&cf_format_s_), (IVar2 & 1) == 0 &&
                        (IVar2 = objc_stub::containsString_(IVar1,&cf_zh_nlgj), (IVar2 & 1) == 0))
                       && ((IVar2 = objc_stub::containsString_(IVar1,&cf_fkssj), (IVar2 & 1) == 0 &&
                           ((IVar2 = objc_stub::containsString_(self,&cf_P4l), (IVar2 & 1) == 0 &&
                            (IVar2 = objc_stub::containsString_(self,&cf_Q_g), (IVar2 & 1) == 0)))))
                       ))))) &&
             ((IVar2 = objc_stub::containsString_(IVar1,&cf_floatball_app), (IVar2 & 1) == 0 &&
              ((((IVar2 = objc_stub::containsString_(IVar1,&cf_kuaishou), (IVar2 & 1) == 0 &&
                 (IVar2 = objc_stub::containsString_(self,&cf__Kb), (IVar2 & 1) == 0)) &&
                (IVar2 = objc_stub::containsString_(IVar1,&cf_meituan), (IVar2 & 1) == 0)) &&
               (((IVar2 = objc_stub::containsString_(self,&cfstringStruct_001334f8),
                 (IVar2 & 1) == 0 &&
                 (IVar2 = objc_stub::containsString_(IVar1,&cf_taobaochengjiu), (IVar2 & 1) == 0))
                && ((IVar2 = objc_stub::containsString_(self,&cf_m_b1_), (IVar2 & 1) == 0 &&
                    ((IVar2 = objc_stub::containsString_(self,&cf_hT), (IVar2 & 1) == 0 &&
                     (IVar2 = objc_stub::containsString_(IVar1,&cf_jindouduobao), (IVar2 & 1) == 0))
                    )))))))))) &&
            ((IVar2 = objc_stub::containsString_(self,&cf__Y_), (IVar2 & 1) == 0 &&
             ((IVar2 = objc_stub::containsString_(self,&cf_eKb__), (IVar2 & 1) == 0 &&
              (IVar2 = objc_stub::containsString_(IVar1,&cf_group_1_step), (IVar2 & 1) == 0)))))) ||
           ((IVar2 = objc_stub::containsString_(self,&cfstringStruct_001335f8), (IVar2 & 1) != 0 ||
            ((IVar2 = objc_stub::containsString_(IVar1,&cf_wangshang), (IVar2 & 1) != 0 ||
             (IVar2 = objc_stub::containsString_(IVar1,&cf_wsyh), (IVar2 & 1) != 0)))))) {
          IVar2 = objc_stub::isEqualToString_(IVar1,&cf_70000);
          if (((IVar2 & 1) == 0) &&
             (IVar2 = objc_stub::isEqualToString_(IVar1,&cf_104322), (IVar2 & 1) == 0)) {
            IVar2 = objc_stub::containsString_(IVar1,&cf_floatball);
            if ((((((IVar2 & 1) == 0) ||
                  (IVar2 = objc_stub::containsString_(IVar1,&cf_floatball_app), (IVar2 & 1) != 0))
                 && ((((((IVar2 = objc_stub::containsString_(IVar1,&cf_ncly), (IVar2 & 1) == 0 &&
                         (IVar2 = objc_stub::containsString_(IVar1,&cf_star30s), (IVar2 & 1) == 0))
                        && (IVar2 = objc_stub::containsString_(IVar1,&cf_denghuo), (IVar2 & 1) == 0)
                        ) && ((IVar2 = objc_stub::containsString_(IVar1,&cf_chouchoule),
                              (IVar2 & 1) == 0 &&
                              (IVar2 = objc_stub::containsString_(IVar1,&cf_jdly), (IVar2 & 1) == 0)
                              ))) &&
                      (IVar2 = objc_stub::containsString_(IVar1,&cf_qutoutiao), (IVar2 & 1) == 0))
                     && (((IVar2 = objc_stub::isEqualToString_(IVar1,&cf_58298), (IVar2 & 1) == 0 &&
                          (IVar2 = objc_stub::containsString_(IVar1,&cf_defoliation),
                          (IVar2 & 1) == 0)) &&
                         (IVar2 = objc_stub::containsString_(IVar1,&cf_huiyuan), (IVar2 & 1) == 0)))
                     ))) &&
                ((((IVar2 = objc_stub::containsString_(IVar1,&cf_wsyh), (IVar2 & 1) == 0 &&
                   (IVar2 = objc_stub::containsString_(IVar1,&cf_wangshang), (IVar2 & 1) == 0)) &&
                  (IVar2 = objc_stub::containsString_(self,&cfstringStruct_001335f8),
                  (IVar2 & 1) == 0)) &&
                 (((IVar2 = objc_stub::containsString_(self,&cf_OXT), (IVar2 & 1) == 0 &&
                   (IVar2 = objc_stub::containsString_(self,&cf_FPNV), (IVar2 & 1) == 0)) &&
                  ((IVar2 = objc_stub::containsString_(self,&cf_bbPN), (IVar2 & 1) == 0 &&
                   ((IVar2 = objc_stub::containsString_(self,&cf__FUT), (IVar2 & 1) == 0 &&
                    (IVar2 = objc_stub::containsString_(self,&cf_s), (IVar2 & 1) == 0)))))))))) &&
               (((IVar2 = objc_stub::containsString_(self,&cf__8nb), (IVar2 & 1) == 0 &&
                 (((((IVar2 = objc_stub::containsString_(self,&cf__S_YCS), (IVar2 & 1) == 0 &&
                     (IVar2 = objc_stub::containsString_(self,&cf_OkSTeu), (IVar2 & 1) == 0)) &&
                    (IVar2 = objc_stub::containsString_(self,&cf_p0q), (IVar2 & 1) == 0)) &&
                   ((IVar2 = objc_stub::containsString_(self,&cf_jm_oS), (IVar2 & 1) == 0 &&
                    (IVar1 = objc_stub::containsString_(IVar1,&cf_lmct), (IVar1 & 1) == 0)))) &&
                  (((IVar1 = objc_stub::containsString_(self,&cf_N), (IVar1 & 1) == 0 &&
                    ((IVar1 = objc_stub::containsString_(self,&cf_VNLu), (IVar1 & 1) == 0 &&
                     (IVar1 = objc_stub::containsString_(self,&cf_mmm), (IVar1 & 1) == 0)))) &&
                   (IVar1 = objc_stub::containsString_(self,&cf_RQ), (IVar1 & 1) == 0)))))) &&
                ((((IVar1 = objc_stub::containsString_(self,&cf__Y_), (IVar1 & 1) == 0 &&
                   (IVar1 = objc_stub::containsString_(self,&cf__Yir), (IVar1 & 1) == 0)) &&
                  (IVar1 = objc_stub::containsString_(self,&cf_8nb), (IVar1 & 1) == 0)) &&
                 (IVar1 = objc_stub::containsString_(self,&cf_PNV), (IVar1 & 1) == 0)))))) {
              IVar1 = objc_stub::containsString_(self,&cf_w_);
              if ((((IVar1 & 1) == 0) &&
                  (IVar1 = objc_stub::containsString_(self,&cf_Om), (IVar1 & 1) == 0)) &&
                 ((IVar1 = objc_stub::containsString_(self,&cf_format_s_), (IVar1 & 1) == 0 &&
                  (IVar1 = objc_stub::containsString_(self,&cf_w), (IVar1 & 1) == 0)))) {
                local_11 = 0;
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
            local_11 = 0;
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
      local_11 = 0;
    }
  }
  return local_11;
}

