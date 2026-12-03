bool AntForestManager::isManorResponse_(ID param_1,SEL param_2,ID param_3)
{
  uVar17 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar18 = _objc_opt_isKindOfClass(param_3,uVar17);
  if ((uVar18 & 1) == 0) {
  }
  else {
    IVar20 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_resData);
    uVar17 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar18 = _objc_opt_isKindOfClass(IVar20,uVar17);
    local_61 = (uVar18 & 1) == 0;
    if (local_61) {
      local_1d8 = IVar19;
    }
    else {
      local_60 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_resData);
      local_1d8 = local_60;
    }
    local_61 = !local_61;
    if (local_61) {
    }
    IVar20 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_bubbles);
    bVar14 = false;
    bVar13 = false;
    bVar12 = false;
    bVar11 = false;
    bVar10 = false;
    bVar9 = false;
    bVar8 = false;
    bVar7 = false;
    bVar6 = false;
    bVar5 = false;
    bVar4 = false;
    bVar3 = false;
    bVar2 = false;
    bVar1 = false;
    bVar16 = false;
    bVar15 = true;
    if (IVar20 == 0) {
      local_70 = objc_stub::objectForKeyedSubscript_(self_00,&cf_bubbles);
      bVar14 = true;
      bVar15 = true;
      if (local_70 == 0) {
        local_80 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_wateringBubbles);
        bVar13 = true;
        bVar15 = true;
        if (local_80 == 0) {
          local_90 = objc_stub::objectForKeyedSubscript_(self_00,&cf_wateringBubbles);
          bVar12 = true;
          bVar15 = true;
          if (local_90 == 0) {
            local_a0 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_totalDatas);
            bVar11 = true;
            bVar15 = true;
            if (local_a0 == 0) {
              local_b0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_totalDatas);
              bVar10 = true;
              bVar15 = true;
              if (local_b0 == 0) {
                local_c0 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_friendRanking);
                bVar9 = true;
                bVar15 = true;
                if (local_c0 == 0) {
                  local_d0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_friendRanking);
                  bVar8 = true;
                  bVar15 = true;
                  if (local_d0 == 0) {
                    local_e0 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_combineHandlerVOMap);
                    bVar7 = true;
                    bVar15 = true;
                    if (local_e0 == 0) {
                      local_f0 = objc_stub::objectForKeyedSubscript_
                                           (self_00,&cf_combineHandlerVOMap);
                      bVar6 = true;
                      bVar15 = true;
                      if (local_f0 == 0) {
                        local_100 = objc_stub::objectForKeyedSubscript_
                                              (IVar19,&cf_limitedTimeChallenge);
                        bVar5 = true;
                        bVar15 = true;
                        if (local_100 == 0) {
                          local_110 = objc_stub::objectForKeyedSubscript_
                                                (self_00,&cf_limitedTimeChallenge);
                          bVar4 = true;
                          bVar15 = true;
                          if (local_110 == 0) {
                            local_120 = objc_stub::objectForKeyedSubscript_
                                                  (IVar19,&cf_manureFactory);
                            bVar3 = true;
                            bVar15 = true;
                            if (local_120 == 0) {
                              local_130 = objc_stub::objectForKeyedSubscript_
                                                    (self_00,&cf_manureFactory);
                              bVar2 = true;
                              bVar15 = true;
                              if (local_130 == 0) {
                                local_140 = objc_stub::objectForKeyedSubscript_
                                                      (IVar19,&cf_subplotsActivityList);
                                bVar1 = true;
                                bVar15 = true;
                                if (local_140 == 0) {
                                  local_150 = objc_stub::objectForKeyedSubscript_
                                                        (self_00,&cf_subplotsActivityList);
                                  bVar16 = true;
                                  bVar15 = local_150 != 0;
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
    if (bVar16) {
    }
    if (bVar1) {
    }
    if (bVar2) {
    }
    if (bVar3) {
    }
    if (bVar4) {
    }
    if (bVar5) {
    }
    if (bVar6) {
    }
    if (bVar7) {
    }
    if (bVar8) {
    }
    if (bVar9) {
    }
    if (bVar10) {
    }
    if (bVar11) {
    }
    if (bVar12) {
    }
    if (bVar13) {
    }
    if (bVar14) {
    }
    self = PTR__OBJC_CLASS___NSString_001416d0;
    if (bVar15) {
    }
    else {
      IVar20 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_operationType);
      if (IVar20 == 0) {
        local_168 = objc_stub::objectForKeyedSubscript_(self_00,&cf_operationType);
      }
      IVar21 = NSString::stringWithFormat_((ID)self,&cf___);
      if (IVar20 == 0) {
      }
      IVar20 = NSString::containsString_(IVar21,&cf_com_alipay_antfarm);
      if (((IVar20 & 1) == 0) &&
         (IVar20 = NSString::containsString_(IVar21,&cf_antfarm_), (IVar20 & 1) == 0)) {
        IVar20 = objc_stub::objectForKeyedSubscript_(self_00,&cf_subFarmVO);
        bVar16 = true;
        if (IVar20 == 0) {
          IVar21 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_subFarmVO);
          bVar16 = IVar21 != 0;
        }
        if (bVar16) {
          local_21 = 1;
        }
        else {
          IVar20 = objc_stub::objectForKeyedSubscript_(self_00,&cf_dynamicGlobalConfig);
          bVar16 = true;
          if (IVar20 == 0) {
            IVar21 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_dynamicGlobalConfig);
            bVar16 = IVar21 != 0;
          }
          if (bVar16) {
            local_21 = 1;
          }
          else {
            IVar20 = objc_stub::objectForKeyedSubscript_(self_00,&cf_farmTaskList);
            bVar16 = true;
            if (IVar20 == 0) {
              IVar21 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_farmTaskList);
              bVar16 = IVar21 != 0;
            }
            if (bVar16) {
              local_21 = 1;
            }
            else {
              IVar20 = objc_stub::objectForKeyedSubscript_(self_00,&cf_antfarmP2POfflineTime);
              bVar16 = true;
              if (IVar20 == 0) {
                IVar19 = objc_stub::objectForKeyedSubscript_(IVar19,&cf_antfarmP2POfflineTime);
                bVar16 = IVar19 != 0;
              }
              if (bVar16) {
                local_21 = 1;
              }
              else {
              }
            }
          }
        }
      }
      else {
        local_21 = 1;
      }
    }
  }
  return (uint)local_21;
}