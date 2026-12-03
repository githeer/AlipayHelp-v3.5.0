
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

undefined1 _isPkOrPvpOrLeaderboardResponse(undefined8 param_1)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  bool bVar5;
  undefined *self;
  bool bVar6;
  bool bVar7;
  bool bVar8;
  undefined8 uVar9;
  ulong uVar10;
  ID IVar11;
  ID IVar12;
  ID self_00;
  ID IVar13;
  ID IVar14;
  ID IVar15;
  ID local_2f8;
  ID local_2c8;
  ID local_2b8;
  ID local_2a8;
  ID local_298;
  ID local_288;
  ID local_d8;
  ID local_c0;
  ID local_b0;
  ID local_a0;
  ID local_90;
  ID local_80;
  ID local_70;
  ID local_60;
  bool local_51;
  ID local_50;
  undefined1 local_21;
  
  uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar10 = _objc_opt_isKindOfClass(param_1,uVar9);
  if ((uVar10 & 1) == 0) {
    local_21 = 0;
  }
  else {
    IVar11 = (*(code *)PTR__objc_retain_00124190)(param_1);
    IVar12 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_resData);
    uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar10 = _objc_opt_isKindOfClass(IVar12,uVar9);
    local_51 = (uVar10 & 1) == 0;
    if (local_51) {
      local_2f8 = IVar11;
    }
    else {
      local_50 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_resData);
      local_2f8 = local_50;
    }
    local_51 = !local_51;
    self_00 = (*(code *)PTR__objc_retain_00124190)(local_2f8);
    if (local_51) {
      (*(code *)PTR__objc_release_00124188)(local_50);
    }
    (*(code *)PTR__objc_release_00124188)(IVar12);
    IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_taskInfoList);
    bVar5 = false;
    bVar8 = false;
    bVar4 = false;
    bVar3 = false;
    bVar2 = false;
    bVar1 = false;
    bVar7 = false;
    bVar6 = true;
    if (IVar12 == 0) {
      local_60 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_taskInfoList);
      bVar5 = true;
      bVar6 = true;
      if (local_60 == 0) {
        local_70 = objc_stub::objectForKeyedSubscript_(self_00,&cf_taskList);
        bVar8 = true;
        bVar6 = true;
        if (local_70 == 0) {
          local_80 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_taskList);
          bVar4 = true;
          bVar6 = true;
          if (local_80 == 0) {
            local_90 = objc_stub::objectForKeyedSubscript_(self_00,&cf_antOceanTaskVOList);
            bVar3 = true;
            bVar6 = true;
            if (local_90 == 0) {
              local_a0 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_antOceanTaskVOList);
              bVar2 = true;
              bVar6 = true;
              if (local_a0 == 0) {
                local_b0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_signModel);
                bVar1 = true;
                bVar6 = true;
                if (local_b0 == 0) {
                  local_c0 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_signModel);
                  bVar7 = true;
                  bVar6 = local_c0 != 0;
                }
              }
            }
          }
        }
      }
    }
    if (bVar7) {
      (*(code *)PTR__objc_release_00124188)(local_c0);
    }
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_b0);
    }
    if (bVar2) {
      (*(code *)PTR__objc_release_00124188)(local_a0);
    }
    if (bVar3) {
      (*(code *)PTR__objc_release_00124188)(local_90);
    }
    if (bVar4) {
      (*(code *)PTR__objc_release_00124188)(local_80);
    }
    if (bVar8) {
      (*(code *)PTR__objc_release_00124188)(local_70);
    }
    if (bVar5) {
      (*(code *)PTR__objc_release_00124188)(local_60);
    }
    (*(code *)PTR__objc_release_00124188)(IVar12);
    self = PTR__OBJC_CLASS___NSString_001416d0;
    if (bVar6) {
      local_21 = 0;
    }
    else {
      IVar12 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_operationType);
      if (IVar12 == 0) {
        local_d8 = objc_stub::objectForKeyedSubscript_(self_00,&cf_operationType);
      }
      IVar13 = NSString::stringWithFormat_((ID)self,&cf___);
      if (IVar12 == 0) {
        (*(code *)PTR__objc_release_00124188)(local_d8);
      }
      (*(code *)PTR__objc_release_00124188)(IVar12);
      uVar10 = _isStrictPkOperationName(IVar13);
      if ((uVar10 & 1) == 0) {
        IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_combineHandlerVOMap);
        IVar13 = objc_stub::objectForKeyedSubscript_(IVar12,&cf_energyPvpInfo);
        bVar7 = true;
        if (IVar13 == 0) {
          IVar14 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_combineHandlerVOMap);
          IVar15 = objc_stub::objectForKeyedSubscript_(IVar14,&cf_energyPvpInfo);
          bVar7 = IVar15 != 0;
          (*(code *)PTR__objc_release_00124188)(IVar15);
          (*(code *)PTR__objc_release_00124188)(IVar14);
        }
        (*(code *)PTR__objc_release_00124188)(IVar13);
        (*(code *)PTR__objc_release_00124188)(IVar12);
        if (bVar7) {
          local_21 = 1;
        }
        else {
          IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_combineHandlerVOMap);
          IVar13 = objc_stub::objectForKeyedSubscript_(IVar12,&cf_energyChallengeRank);
          bVar7 = true;
          if (IVar13 == 0) {
            IVar14 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_combineHandlerVOMap);
            IVar15 = objc_stub::objectForKeyedSubscript_(IVar14,&cf_energyChallengeRank);
            bVar7 = IVar15 != 0;
            (*(code *)PTR__objc_release_00124188)(IVar15);
            (*(code *)PTR__objc_release_00124188)(IVar14);
          }
          (*(code *)PTR__objc_release_00124188)(IVar13);
          (*(code *)PTR__objc_release_00124188)(IVar12);
          if (bVar7) {
            local_21 = 1;
          }
          else {
            IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_energyPvpInfo);
            bVar7 = true;
            if (IVar12 == 0) {
              IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_energyPvpInfo);
              bVar7 = IVar13 != 0;
              (*(code *)PTR__objc_release_00124188)(IVar13);
            }
            (*(code *)PTR__objc_release_00124188)(IVar12);
            if (bVar7) {
              local_21 = 1;
            }
            else {
              IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_energyChallengeRank);
              bVar7 = true;
              if (IVar12 == 0) {
                IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_energyChallengeRank);
                bVar7 = IVar13 != 0;
                (*(code *)PTR__objc_release_00124188)(IVar13);
              }
              (*(code *)PTR__objc_release_00124188)(IVar12);
              if (bVar7) {
                local_21 = 1;
              }
              else {
                IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_rankDisplayParamsVO);
                bVar7 = true;
                if (IVar12 == 0) {
                  IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_rankDisplayParamsVO);
                  bVar7 = IVar13 != 0;
                  (*(code *)PTR__objc_release_00124188)(IVar13);
                }
                (*(code *)PTR__objc_release_00124188)(IVar12);
                if (bVar7) {
                  local_21 = 1;
                }
                else {
                  IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_dynamicPromoteVO);
                  bVar7 = true;
                  if (IVar12 == 0) {
                    IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_dynamicPromoteVO);
                    bVar7 = IVar13 != 0;
                    (*(code *)PTR__objc_release_00124188)(IVar13);
                  }
                  (*(code *)PTR__objc_release_00124188)(IVar12);
                  if (bVar7) {
                    local_21 = 1;
                  }
                  else {
                    IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_promoteLineEnergy);
                    bVar7 = true;
                    if (IVar12 == 0) {
                      IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_promoteLineEnergy);
                      bVar7 = IVar13 != 0;
                      (*(code *)PTR__objc_release_00124188)(IVar13);
                    }
                    (*(code *)PTR__objc_release_00124188)(IVar12);
                    if (bVar7) {
                      local_21 = 1;
                    }
                    else {
                      IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_nextRankLevelName);
                      bVar7 = true;
                      if (IVar12 == 0) {
                        IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_nextRankLevelName);
                        bVar7 = IVar13 != 0;
                        (*(code *)PTR__objc_release_00124188)(IVar13);
                      }
                      (*(code *)PTR__objc_release_00124188)(IVar12);
                      if (bVar7) {
                        local_21 = 1;
                      }
                      else {
                        IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_promoteCount);
                        bVar7 = true;
                        if (IVar12 == 0) {
                          IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_promoteCount);
                          bVar7 = IVar13 != 0;
                          (*(code *)PTR__objc_release_00124188)(IVar13);
                        }
                        (*(code *)PTR__objc_release_00124188)(IVar12);
                        if (bVar7) {
                          local_21 = 1;
                        }
                        else {
                          IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_extendInfo);
                          IVar13 = objc_stub::objectForKeyedSubscript_
                                             (IVar12,&cf_rankHeadPortraitVOS);
                          bVar7 = true;
                          if (IVar13 == 0) {
                            IVar14 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_extendInfo);
                            IVar15 = objc_stub::objectForKeyedSubscript_
                                               (IVar14,&cf_rankHeadPortraitVOS);
                            bVar7 = IVar15 != 0;
                            (*(code *)PTR__objc_release_00124188)(IVar15);
                            (*(code *)PTR__objc_release_00124188)(IVar14);
                          }
                          (*(code *)PTR__objc_release_00124188)(IVar13);
                          (*(code *)PTR__objc_release_00124188)(IVar12);
                          if (bVar7) {
                            local_21 = 1;
                          }
                          else {
                            IVar12 = objc_stub::objectForKeyedSubscript_
                                               (self_00,&cf_rankHeadPortraitVOS);
                            bVar7 = true;
                            if (IVar12 == 0) {
                              IVar13 = objc_stub::objectForKeyedSubscript_
                                                 (IVar11,&cf_rankHeadPortraitVOS);
                              bVar7 = IVar13 != 0;
                              (*(code *)PTR__objc_release_00124188)(IVar13);
                            }
                            (*(code *)PTR__objc_release_00124188)(IVar12);
                            if (bVar7) {
                              local_21 = 1;
                            }
                            else {
                              IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_userPkInfo);
                              bVar7 = true;
                              if (IVar12 == 0) {
                                IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_userPkInfo);
                                bVar7 = IVar13 != 0;
                                (*(code *)PTR__objc_release_00124188)(IVar13);
                              }
                              (*(code *)PTR__objc_release_00124188)(IVar12);
                              if (bVar7) {
                                local_21 = 1;
                              }
                              else {
                                IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_pkRanking);
                                bVar7 = true;
                                if (IVar12 == 0) {
                                  IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_pkRanking)
                                  ;
                                  bVar7 = IVar13 != 0;
                                  (*(code *)PTR__objc_release_00124188)(IVar13);
                                }
                                (*(code *)PTR__objc_release_00124188)(IVar12);
                                if (bVar7) {
                                  local_21 = 1;
                                }
                                else {
                                  IVar12 = objc_stub::objectForKeyedSubscript_
                                                     (self_00,&cf_pkRankList);
                                  bVar7 = true;
                                  if (IVar12 == 0) {
                                    IVar13 = objc_stub::objectForKeyedSubscript_
                                                       (IVar11,&cf_pkRankList);
                                    bVar7 = IVar13 != 0;
                                    (*(code *)PTR__objc_release_00124188)(IVar13);
                                  }
                                  (*(code *)PTR__objc_release_00124188)(IVar12);
                                  if (bVar7) {
                                    local_21 = 1;
                                  }
                                  else {
                                    IVar12 = objc_stub::objectForKeyedSubscript_
                                                       (self_00,&cf_pkDatas);
                                    bVar7 = true;
                                    if (IVar12 == 0) {
                                      IVar13 = objc_stub::objectForKeyedSubscript_
                                                         (IVar11,&cf_pkDatas);
                                      bVar7 = IVar13 != 0;
                                      (*(code *)PTR__objc_release_00124188)(IVar13);
                                    }
                                    (*(code *)PTR__objc_release_00124188)(IVar12);
                                    if (bVar7) {
                                      local_21 = 1;
                                    }
                                    else {
                                      IVar12 = objc_stub::objectForKeyedSubscript_
                                                         (self_00,&cf_currentSeasonInfo);
                                      bVar7 = true;
                                      if (IVar12 == 0) {
                                        IVar13 = objc_stub::objectForKeyedSubscript_
                                                           (IVar11,&cf_currentSeasonInfo);
                                        bVar7 = IVar13 != 0;
                                        (*(code *)PTR__objc_release_00124188)(IVar13);
                                      }
                                      (*(code *)PTR__objc_release_00124188)(IVar12);
                                      if (bVar7) {
                                        local_21 = 1;
                                      }
                                      else {
                                        IVar12 = objc_stub::objectForKeyedSubscript_
                                                           (self_00,&cf_seasonInfo);
                                        bVar7 = true;
                                        if (IVar12 == 0) {
                                          IVar13 = objc_stub::objectForKeyedSubscript_
                                                             (IVar11,&cf_seasonInfo);
                                          bVar7 = IVar13 != 0;
                                          (*(code *)PTR__objc_release_00124188)(IVar13);
                                        }
                                        (*(code *)PTR__objc_release_00124188)(IVar12);
                                        if (bVar7) {
                                          local_21 = 1;
                                        }
                                        else {
                                          IVar12 = objc_stub::objectForKeyedSubscript_
                                                             (self_00,&cf_challengeRank);
                                          bVar7 = true;
                                          if (IVar12 == 0) {
                                            IVar13 = objc_stub::objectForKeyedSubscript_
                                                               (IVar11,&cf_challengeRank);
                                            bVar7 = IVar13 != 0;
                                            (*(code *)PTR__objc_release_00124188)(IVar13);
                                          }
                                          (*(code *)PTR__objc_release_00124188)(IVar12);
                                          if (bVar7) {
                                            local_21 = 1;
                                          }
                                          else {
                                            IVar12 = objc_stub::objectForKeyedSubscript_
                                                               (self_00,&cf_pkTaskList);
                                            bVar7 = true;
                                            if (IVar12 == 0) {
                                              IVar13 = objc_stub::objectForKeyedSubscript_
                                                                 (IVar11,&cf_pkTaskList);
                                              bVar7 = IVar13 != 0;
                                              (*(code *)PTR__objc_release_00124188)(IVar13);
                                            }
                                            (*(code *)PTR__objc_release_00124188)(IVar12);
                                            if (bVar7) {
                                              local_21 = 1;
                                            }
                                            else {
                                              IVar12 = objc_stub::objectForKeyedSubscript_
                                                                 (self_00,&cf_pkTasks);
                                              bVar7 = true;
                                              if (IVar12 == 0) {
                                                IVar13 = objc_stub::objectForKeyedSubscript_
                                                                   (IVar11,&cf_pkTasks);
                                                bVar7 = IVar13 != 0;
                                                (*(code *)PTR__objc_release_00124188)(IVar13);
                                              }
                                              (*(code *)PTR__objc_release_00124188)(IVar12);
                                              if (bVar7) {
                                                local_21 = 1;
                                              }
                                              else {
                                                IVar12 = objc_stub::objectForKeyedSubscript_
                                                                   (self_00,&cf_friendRanking);
                                                bVar7 = true;
                                                if (IVar12 == 0) {
                                                  IVar13 = objc_stub::objectForKeyedSubscript_
                                                                     (IVar11,&cf_friendRanking);
                                                  bVar7 = IVar13 != 0;
                                                  (*(code *)PTR__objc_release_00124188)(IVar13);
                                                }
                                                (*(code *)PTR__objc_release_00124188)(IVar12);
                                                if (bVar7) {
                                                  local_21 = 1;
                                                }
                                                else {
                                                  IVar12 = objc_stub::objectForKeyedSubscript_
                                                                     (self_00,&cf_totalDatas);
                                                  bVar7 = true;
                                                  if (IVar12 == 0) {
                                                    IVar13 = objc_stub::objectForKeyedSubscript_
                                                                       (IVar11,&cf_totalDatas);
                                                    bVar7 = IVar13 != 0;
                                                    (*(code *)PTR__objc_release_00124188)(IVar13);
                                                  }
                                                  (*(code *)PTR__objc_release_00124188)(IVar12);
                                                  if (bVar7) {
                                                    local_21 = 1;
                                                  }
                                                  else {
                                                    IVar12 = objc_stub::objectForKeyedSubscript_
                                                                       (self_00,&cf_totalData);
                                                    bVar7 = true;
                                                    if (IVar12 == 0) {
                                                      IVar11 = objc_stub::objectForKeyedSubscript_
                                                                         (IVar11,&cf_totalData);
                                                      bVar7 = IVar11 != 0;
                                                      (*(code *)PTR__objc_release_00124188)(IVar11);
                                                    }
                                                    (*(code *)PTR__objc_release_00124188)(IVar12);
                                                    if (bVar7) {
                                                      local_21 = 1;
                                                    }
                                                    else {
                                                      IVar11 = objc_stub::objectForKeyedSubscript_
                                                                         (self_00,&cf_myself);
                                                      bVar4 = false;
                                                      bVar7 = false;
                                                      bVar3 = false;
                                                      bVar2 = false;
                                                      bVar1 = false;
                                                      bVar8 = false;
                                                      if (IVar11 != 0) {
                                                        local_288 = objc_stub::
                                                                    objectForKeyedSubscript_
                                                                              (self_00,&cf_myself);
                                                        bVar4 = true;
                                                        local_298 = objc_stub::
                                                                    objectForKeyedSubscript_
                                                                              (local_288,&cf_rank);
                                                        bVar7 = true;
                                                        IVar12 = objc_stub::integerValue(local_298);
                                                        bVar8 = false;
                                                        if (0 < (long)IVar12) {
                                                          local_2a8 = objc_stub::
                                                                      objectForKeyedSubscript_
                                                                                (self_00,&cf_bubbles
                                                                                );
                                                          bVar3 = true;
                                                          bVar8 = false;
                                                          if (local_2a8 == 0) {
                                                            local_2b8 = objc_stub::
                                                                        objectForKeyedSubscript_
                                                                                  (self_00,&
                                                  cf_wateringBubbles);
                                                  bVar2 = true;
                                                  bVar8 = false;
                                                  if (local_2b8 == 0) {
                                                    local_2c8 = objc_stub::objectForKeyedSubscript_
                                                                          (self_00,&cf_userBaseInfo)
                                                    ;
                                                    bVar1 = true;
                                                    bVar8 = local_2c8 == 0;
                                                  }
                                                  }
                                                  }
                                                  }
                                                  if (bVar1) {
                                                    (*(code *)PTR__objc_release_00124188)(local_2c8)
                                                    ;
                                                  }
                                                  if (bVar2) {
                                                    (*(code *)PTR__objc_release_00124188)(local_2b8)
                                                    ;
                                                  }
                                                  if (bVar3) {
                                                    (*(code *)PTR__objc_release_00124188)(local_2a8)
                                                    ;
                                                  }
                                                  if (bVar7) {
                                                    (*(code *)PTR__objc_release_00124188)(local_298)
                                                    ;
                                                  }
                                                  if (bVar4) {
                                                    (*(code *)PTR__objc_release_00124188)(local_288)
                                                    ;
                                                  }
                                                  (*(code *)PTR__objc_release_00124188)(IVar11);
                                                  if (bVar8) {
                                                    local_21 = 1;
                                                  }
                                                  else {
                                                    local_21 = 0;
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
  return local_21;
}

