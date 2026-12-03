
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _canReviveFriendBubble(void)

{
  undefined1 uVar1;
  undefined *puVar2;
  bool bVar3;
  ID IVar4;
  undefined8 uVar5;
  ulong uVar6;
  undefined8 uVar7;
  ID IVar8;
  ID IVar9;
  long lVar10;
  ID IVar11;
  long lVar12;
  ulong local_1008;
  ulong local_1000;
  ulong local_fc8;
  ulong local_fc0;
  ID local_f98;
  ID local_f90;
  ulong local_f68;
  ulong local_f60;
  ulong local_f20;
  ulong local_f18;
  ID local_ed0;
  ID local_ec8;
  ulong local_ea0;
  ulong local_e98;
  ID local_e58;
  ID local_e50;
  ulong local_e28;
  ulong local_e20;
  ID local_de0;
  ID local_dd8;
  ulong local_db0;
  ulong local_da8;
  ID local_d68;
  ID local_d60;
  ulong local_d38;
  ulong local_d30;
  uint local_cfc;
  ID local_cf8;
  ID local_ce8;
  uint local_cb4;
  ID local_c78;
  ulong local_c48;
  ulong local_c40;
  ID local_c18;
  uint local_be4;
  uint local_b9c;
  ID local_b90;
  ulong local_b60;
  ulong local_b58;
  ID local_b30;
  ID local_b20;
  undefined1 auStack_ae0 [8];
  long local_ad8;
  long *local_ad0;
  ID local_aa0;
  ID local_a98;
  undefined1 auStack_a90 [8];
  long local_a88;
  long *local_a80;
  undefined8 local_a50;
  bool local_a41;
  ID local_a40;
  undefined8 local_a38;
  undefined1 auStack_a30 [8];
  long local_a28;
  long *local_a20;
  undefined8 local_9f0;
  ID local_9e8;
  undefined1 auStack_9e0 [8];
  long local_9d8;
  long *local_9d0;
  undefined8 local_9a0;
  ID local_998;
  ID local_990;
  undefined1 local_981;
  ID local_980;
  bool local_971;
  ID local_970;
  ID local_968;
  undefined1 auStack_960 [8];
  long local_958;
  long *local_950;
  undefined8 local_920;
  ID local_918;
  undefined1 local_909;
  ID local_908;
  bool local_8f9;
  ID local_8f8;
  ID local_8f0;
  undefined1 auStack_8e8 [8];
  long local_8e0;
  long *local_8d8;
  undefined8 local_8a8;
  ID local_8a0;
  undefined1 local_891;
  ID local_890;
  bool local_881;
  ID local_880;
  ID local_878;
  undefined1 auStack_870 [8];
  long local_868;
  long *local_860;
  undefined8 local_830;
  ID local_828;
  undefined1 local_819;
  ID local_818;
  bool local_809;
  ID local_808;
  ID local_800;
  undefined1 auStack_7f8 [8];
  long local_7f0;
  long *local_7e8;
  undefined8 local_7b8;
  byte local_7a9;
  ID local_7a8;
  byte local_799;
  ID local_798;
  byte local_789;
  ID local_788;
  byte local_779;
  ID local_778;
  byte local_769;
  ID local_768;
  byte local_759;
  ID local_758;
  byte local_749;
  ID local_748;
  byte local_739;
  ID local_738;
  ID local_730;
  byte local_721;
  ID local_720;
  byte local_711;
  ID local_710;
  ID local_708;
  ID local_700;
  undefined1 local_6f1;
  ID local_6f0;
  bool local_6e1;
  ID local_6e0;
  ID local_6d8;
  undefined1 auStack_6d0 [8];
  long local_6c8;
  long *local_6c0;
  ID local_690;
  byte local_681;
  ID local_680;
  undefined8 local_678;
  byte local_669;
  ID local_668;
  byte local_659;
  ID local_658;
  byte local_649;
  ID local_648;
  byte local_639;
  ID local_638;
  byte local_629;
  ID local_628;
  ID local_620;
  ID local_618;
  byte local_609;
  ID local_608;
  undefined1 local_5f9;
  ID local_5f8;
  bool local_5e9;
  ID local_5e8;
  ID local_5e0;
  undefined1 auStack_5d8 [8];
  long local_5d0;
  long *local_5c8;
  ID local_598;
  byte local_589;
  ID local_588;
  undefined8 local_580;
  bool local_571;
  ID local_570;
  ID local_568;
  uint local_55c;
  ID local_558;
  byte local_549;
  undefined **local_548;
  undefined8 *local_540;
  undefined **local_538;
  undefined8 *local_530;
  undefined1 auStack_528 [128];
  undefined1 auStack_4a8 [128];
  undefined1 auStack_428 [128];
  undefined1 auStack_3a8 [128];
  undefined1 auStack_328 [128];
  undefined1 auStack_2a8 [128];
  undefined1 auStack_228 [128];
  undefined1 auStack_1a8 [128];
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  IVar4 = (*(code *)PTR____chkstk_darwin_00124220)();
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_558 = IVar4;
  uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar6 = _objc_opt_isKindOfClass(IVar4,uVar5);
  if ((uVar6 & 1) == 0) {
    local_549 = 0;
    local_55c = 1;
    goto LAB_000d4d24;
  }
  IVar4 = objc_stub::objectForKeyedSubscript_(local_558,&cf_resData);
  uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar6 = _objc_opt_isKindOfClass(IVar4,uVar5);
  local_571 = false;
  bVar3 = (uVar6 & 1) == 0;
  if (bVar3) {
    local_b20 = 0;
  }
  else {
    local_b20 = objc_stub::objectForKeyedSubscript_(local_558,&cf_resData);
    local_570 = local_b20;
  }
  local_571 = !bVar3;
  local_568 = (*(code *)PTR__objc_retain_00124190)(local_b20);
  if ((local_571 & 1U) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_570);
  }
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = objc_stub::objectForKeyedSubscript_(local_558,&cf_wateringBubbles);
  local_589 = 0;
  if (IVar4 == 0) {
    local_b30 = objc_stub::objectForKeyedSubscript_(local_568,&cf_wateringBubbles);
    local_588 = local_b30;
  }
  else {
    local_b30 = IVar4;
  }
  local_589 = IVar4 == 0;
  local_580 = (*(code *)PTR__objc_retain_00124190)(local_b30);
  if ((local_589 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_588);
  }
  (*(code *)PTR__objc_release_00124188)(IVar4);
  uVar5 = local_580;
  uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
  uVar6 = _objc_opt_isKindOfClass(uVar5,uVar7);
  if ((uVar6 & 1) == 0) {
LAB_000d24e0:
    IVar4 = objc_stub::objectForKeyedSubscript_(local_558,&cf_bubbles);
    local_681 = 0;
    if (IVar4 == 0) {
      local_c18 = objc_stub::objectForKeyedSubscript_(local_568,&cf_bubbles);
      local_680 = local_c18;
    }
    else {
      local_c18 = IVar4;
    }
    local_681 = IVar4 == 0;
    local_678 = (*(code *)PTR__objc_retain_00124190)(local_c18);
    if ((local_681 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_680);
    }
    (*(code *)PTR__objc_release_00124188)(IVar4);
    uVar5 = local_678;
    uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
    uVar6 = _objc_opt_isKindOfClass(uVar5,uVar7);
    if ((uVar6 & 1) == 0) {
LAB_000d2c58:
      IVar4 = objc_stub::objectForKeyedSubscript_(local_558,&cf_userEnergy);
      uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      uVar6 = _objc_opt_isKindOfClass(IVar4,uVar5);
      local_739 = 0;
      local_749 = 0;
      if ((uVar6 & 1) == 0) {
        local_748 = objc_stub::objectForKeyedSubscript_(local_568,&cf_userEnergy);
        local_749 = 1;
        if (local_748 == 0) {
          local_cf8 = 0;
        }
        else {
          local_cf8 = local_748;
        }
        local_ce8 = local_cf8;
      }
      else {
        local_ce8 = objc_stub::objectForKeyedSubscript_(local_558,&cf_userEnergy);
        local_739 = 1;
        local_738 = local_ce8;
      }
      local_730 = (*(code *)PTR__objc_retain_00124190)(local_ce8);
      if ((local_749 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_748);
      }
      if ((local_739 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_738);
      }
      (*(code *)PTR__objc_release_00124188)(IVar4);
      if (local_730 == 0) {
LAB_000d310c:
        local_530 = &_canReviveFriendBubble_onceToken;
        local_538 = &___block_literal_global_3806;
        if (_canReviveFriendBubble_onceToken + 1 != 0) {
          _dispatch_once(_canReviveFriendBubble_onceToken + 1,&_canReviveFriendBubble_onceToken,
                         &___block_literal_global_3806);
        }
        local_538 = (undefined **)0x0;
        _memset(auStack_7f8,0,0x40);
        IVar4 = (*(code *)PTR__objc_retain_00124190)(_canReviveFriendBubble_reviveKeys);
        local_d30 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar4,auStack_7f8,auStack_1a8,0x10);
        if (local_d30 != 0) {
          lVar10 = *local_7e8;
          local_d38 = 0;
          do {
            do {
              if (*local_7e8 - lVar10 != 0) {
                _objc_enumerationMutation(*local_7e8 - lVar10,IVar4);
              }
              local_7b8 = *(undefined8 *)(local_7f0 + local_d38 * 8);
              IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_7b8);
              local_809 = false;
              if (IVar11 == 0) {
                bVar3 = local_568 == 0;
                if (bVar3) {
                  local_d68 = 0;
                }
                else {
                  local_d68 = objc_stub::objectForKeyedSubscript_(local_568,local_7b8);
                  local_808 = local_d68;
                }
                local_809 = !bVar3;
                local_d60 = local_d68;
              }
              else {
                local_d60 = IVar11;
              }
              local_800 = (*(code *)PTR__objc_retain_00124190)(local_d60);
              if ((local_809 & 1U) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_808);
              }
              (*(code *)PTR__objc_release_00124188)(IVar11);
              IVar11 = local_800;
              local_819 = 0;
              bVar3 = false;
              uVar1 = local_800 != 0;
              if ((bool)uVar1) {
                local_818 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
                bVar3 = IVar11 != local_818;
                local_819 = uVar1;
                (*(code *)PTR__objc_release_00124188)(local_818);
                uVar1 = local_819;
              }
              local_819 = uVar1;
              if (bVar3) {
                uVar6 = _objc_opt_respondsToSelector(local_800,PTR_s_boolValue_0013f638);
                if (((uVar6 & 1) == 0) ||
                   (IVar11 = objc_stub::boolValue(local_800), (IVar11 & 1) == 0)) {
                  IVar11 = local_800;
                  uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                  uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
                  if ((uVar6 & 1) != 0) {
                    local_828 = (*(code *)PTR__objc_retain_00124190)(local_800);
                    IVar11 = objc_stub::isEqualToString_(local_828,&cf_Y);
                    if ((((IVar11 & 1) == 0) &&
                        (IVar11 = objc_stub::isEqualToString_(local_828,&cf_1), (IVar11 & 1) == 0))
                       && (IVar11 = objc_stub::caseInsensitiveCompare_(local_828,&cf_true),
                          IVar11 != 0)) {
                      local_55c = 0;
                    }
                    else {
                      local_549 = 1;
                      local_55c = 1;
                    }
                    local_828 = 0;
                    if (local_55c != 0) goto LAB_000d34ac;
                  }
                  goto LAB_000d34a4;
                }
                local_549 = 1;
                local_55c = 1;
              }
              else {
LAB_000d34a4:
                local_55c = 0;
              }
LAB_000d34ac:
              local_800 = 0;
              if (local_55c != 0) goto LAB_000d3520;
              local_d38 = local_d38 + 1;
            } while (local_d38 < local_d30);
            local_d30 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar4,auStack_7f8,auStack_1a8,0x10);
            local_d38 = 0;
          } while (local_d30 != 0);
        }
        local_55c = 0;
LAB_000d3520:
        (*(code *)PTR__objc_release_00124188)(IVar4);
        if (local_55c == 0) {
          _memset(auStack_870,0,0x40);
          IVar4 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001394f0);
          local_da8 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                (IVar4,auStack_870,auStack_228,0x10);
          if (local_da8 != 0) {
            lVar10 = *local_860;
            local_db0 = 0;
            do {
              do {
                if (*local_860 - lVar10 != 0) {
                  _objc_enumerationMutation(*local_860 - lVar10,IVar4);
                }
                local_830 = *(undefined8 *)(local_868 + local_db0 * 8);
                IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_830);
                local_881 = false;
                if (IVar11 == 0) {
                  bVar3 = local_568 == 0;
                  if (bVar3) {
                    local_de0 = 0;
                  }
                  else {
                    local_de0 = objc_stub::objectForKeyedSubscript_(local_568,local_830);
                    local_880 = local_de0;
                  }
                  local_881 = !bVar3;
                  local_dd8 = local_de0;
                }
                else {
                  local_dd8 = IVar11;
                }
                local_878 = (*(code *)PTR__objc_retain_00124190)(local_dd8);
                if ((local_881 & 1U) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_880);
                }
                (*(code *)PTR__objc_release_00124188)(IVar11);
                IVar11 = local_878;
                local_891 = 0;
                bVar3 = false;
                uVar1 = local_878 != 0;
                if ((bool)uVar1) {
                  local_890 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
                  bVar3 = IVar11 != local_890;
                  local_891 = uVar1;
                  (*(code *)PTR__objc_release_00124188)(local_890);
                  uVar1 = local_891;
                }
                local_891 = uVar1;
                if (bVar3) {
                  uVar6 = _objc_opt_respondsToSelector(local_878,PTR_s_integerValue_0013fd28);
                  if (((uVar6 & 1) == 0) ||
                     (IVar11 = objc_stub::integerValue(local_878), IVar11 != 1)) {
                    IVar11 = local_878;
                    uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                    uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
                    if ((uVar6 & 1) != 0) {
                      local_8a0 = (*(code *)PTR__objc_retain_00124190)(local_878);
                      IVar11 = objc_stub::containsString_(local_8a0,&cf_PROTECT);
                      if ((((IVar11 & 1) == 0) &&
                          (IVar11 = objc_stub::containsString_(local_8a0,&cf_REVIVE),
                          (IVar11 & 1) == 0)) &&
                         ((IVar11 = objc_stub::containsString_(local_8a0,&cf_REBORN),
                          (IVar11 & 1) == 0 &&
                          (IVar11 = objc_stub::containsString_(local_8a0,&cf_CAN), (IVar11 & 1) == 0
                          )))) {
                        local_55c = 0;
                      }
                      else {
                        local_549 = 1;
                        local_55c = 1;
                      }
                      local_8a0 = 0;
                      if (local_55c != 0) goto LAB_000d38ac;
                    }
                    goto LAB_000d38a4;
                  }
                  local_549 = 1;
                  local_55c = 1;
                }
                else {
LAB_000d38a4:
                  local_55c = 0;
                }
LAB_000d38ac:
                local_878 = 0;
                if (local_55c != 0) goto LAB_000d3920;
                local_db0 = local_db0 + 1;
              } while (local_db0 < local_da8);
              local_da8 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                    (IVar4,auStack_870,auStack_228,0x10);
              local_db0 = 0;
            } while (local_da8 != 0);
          }
          local_55c = 0;
LAB_000d3920:
          (*(code *)PTR__objc_release_00124188)(IVar4);
          if (local_55c == 0) {
            _memset(auStack_8e8,0,0x40);
            IVar4 = (*(code *)PTR__objc_retain_00124190)
                              (&PTR__OBJC_CLASS___NSConstantArray_00139508);
            local_e20 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                  (IVar4,auStack_8e8,auStack_2a8,0x10);
            if (local_e20 != 0) {
              lVar10 = *local_8d8;
              local_e28 = 0;
              do {
                do {
                  if (*local_8d8 - lVar10 != 0) {
                    _objc_enumerationMutation(*local_8d8 - lVar10,IVar4);
                  }
                  local_8a8 = *(undefined8 *)(local_8e0 + local_e28 * 8);
                  IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_8a8);
                  local_8f9 = false;
                  if (IVar11 == 0) {
                    bVar3 = local_568 == 0;
                    if (bVar3) {
                      local_e58 = 0;
                    }
                    else {
                      local_e58 = objc_stub::objectForKeyedSubscript_(local_568,local_8a8);
                      local_8f8 = local_e58;
                    }
                    local_8f9 = !bVar3;
                    local_e50 = local_e58;
                  }
                  else {
                    local_e50 = IVar11;
                  }
                  local_8f0 = (*(code *)PTR__objc_retain_00124190)(local_e50);
                  if ((local_8f9 & 1U) != 0) {
                    (*(code *)PTR__objc_release_00124188)(local_8f8);
                  }
                  (*(code *)PTR__objc_release_00124188)(IVar11);
                  IVar11 = local_8f0;
                  local_909 = 0;
                  bVar3 = false;
                  uVar1 = local_8f0 != 0;
                  if ((bool)uVar1) {
                    local_908 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
                    bVar3 = IVar11 != local_908;
                    local_909 = uVar1;
                    (*(code *)PTR__objc_release_00124188)(local_908);
                    uVar1 = local_909;
                  }
                  local_909 = uVar1;
                  if (bVar3) {
                    uVar6 = _objc_opt_respondsToSelector(local_8f0,PTR_s_integerValue_0013fd28);
                    if (((uVar6 & 1) == 0) ||
                       (IVar11 = objc_stub::integerValue(local_8f0), (long)IVar11 < 1)) {
                      IVar11 = local_8f0;
                      uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                      uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
                      if ((uVar6 & 1) != 0) {
                        local_918 = (*(code *)PTR__objc_retain_00124190)(local_8f0);
                        IVar11 = objc_stub::containsString_(local_918,&cf_5);
                        bVar3 = (IVar11 & 1) != 0;
                        if (bVar3) {
                          local_549 = 1;
                        }
                        local_55c = (uint)bVar3;
                        local_918 = 0;
                        if (local_55c != 0) goto LAB_000d3c58;
                      }
                      goto LAB_000d3c50;
                    }
                    local_549 = 1;
                    local_55c = 1;
                  }
                  else {
LAB_000d3c50:
                    local_55c = 0;
                  }
LAB_000d3c58:
                  local_8f0 = 0;
                  if (local_55c != 0) goto LAB_000d3ccc;
                  local_e28 = local_e28 + 1;
                } while (local_e28 < local_e20);
                local_e20 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                      (IVar4,auStack_8e8,auStack_2a8,0x10);
                local_e28 = 0;
              } while (local_e20 != 0);
            }
            local_55c = 0;
LAB_000d3ccc:
            (*(code *)PTR__objc_release_00124188)(IVar4);
            if (local_55c == 0) {
              _memset(auStack_960,0,0x40);
              IVar4 = (*(code *)PTR__objc_retain_00124190)
                                (&PTR__OBJC_CLASS___NSConstantArray_00139520);
              local_e98 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                    (IVar4,auStack_960,auStack_328,0x10);
              if (local_e98 != 0) {
                lVar10 = *local_950;
                local_ea0 = 0;
                do {
                  do {
                    if (*local_950 - lVar10 != 0) {
                      _objc_enumerationMutation(*local_950 - lVar10,IVar4);
                    }
                    local_920 = *(undefined8 *)(local_958 + local_ea0 * 8);
                    IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_920);
                    local_971 = false;
                    if (IVar11 == 0) {
                      bVar3 = local_568 == 0;
                      if (bVar3) {
                        local_ed0 = 0;
                      }
                      else {
                        local_ed0 = objc_stub::objectForKeyedSubscript_(local_568,local_920);
                        local_970 = local_ed0;
                      }
                      local_971 = !bVar3;
                      local_ec8 = local_ed0;
                    }
                    else {
                      local_ec8 = IVar11;
                    }
                    local_968 = (*(code *)PTR__objc_retain_00124190)(local_ec8);
                    if ((local_971 & 1U) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_970);
                    }
                    (*(code *)PTR__objc_release_00124188)(IVar11);
                    IVar11 = local_968;
                    local_981 = 0;
                    bVar3 = false;
                    uVar1 = local_968 != 0;
                    if ((bool)uVar1) {
                      local_980 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
                      bVar3 = IVar11 != local_980;
                      local_981 = uVar1;
                      (*(code *)PTR__objc_release_00124188)(local_980);
                      uVar1 = local_981;
                    }
                    local_981 = uVar1;
                    IVar11 = local_968;
                    if (bVar3) {
                      uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                      uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
                      IVar11 = local_968;
                      if ((uVar6 & 1) == 0) {
                        uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                        uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
                        if ((uVar6 & 1) != 0) {
                          local_998 = (*(code *)PTR__objc_retain_00124190)(local_968);
                          _memset(auStack_9e0,0,0x40);
                          IVar11 = objc_stub::allValues(local_998);
                          local_f18 = objc_stub::countByEnumeratingWithState_objects_count_
                                                (IVar11,auStack_9e0,auStack_3a8,0x10);
                          if (local_f18 != 0) {
                            lVar12 = *local_9d0;
                            local_f20 = 0;
                            do {
                              do {
                                if (*local_9d0 - lVar12 != 0) {
                                  _objc_enumerationMutation(*local_9d0 - lVar12,IVar11);
                                }
                                uVar7 = *(undefined8 *)(local_9d8 + local_f20 * 8);
                                local_9a0 = uVar7;
                                uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                                uVar6 = _objc_opt_isKindOfClass(uVar7,uVar5);
                                if ((uVar6 & 1) != 0) {
                                  local_9e8 = (*(code *)PTR__objc_retain_00124190)(local_9a0);
                                  IVar8 = objc_stub::containsString_(local_9e8,&cf__5g);
                                  if (((((IVar8 & 1) == 0) &&
                                       (IVar8 = objc_stub::containsString_(local_9e8,&cf__5G),
                                       (IVar8 & 1) == 0)) &&
                                      (IVar8 = objc_stub::containsString_(local_9e8,&cf_5g),
                                      (IVar8 & 1) == 0)) &&
                                     (((IVar8 = objc_stub::containsString_(local_9e8,&cf_Y_m),
                                       (IVar8 & 1) == 0 &&
                                       (IVar8 = objc_stub::containsString_(local_9e8,&cf_reborn),
                                       (IVar8 & 1) == 0)) &&
                                      (IVar8 = objc_stub::containsString_(local_9e8,&cf_protect),
                                      (IVar8 & 1) == 0)))) {
                                    local_55c = 0;
                                  }
                                  else {
                                    local_549 = 1;
                                    local_55c = 1;
                                  }
                                  local_9e8 = 0;
                                  if (local_55c != 0) goto LAB_000d42a4;
                                }
                                local_f20 = local_f20 + 1;
                              } while (local_f20 < local_f18);
                              local_f18 = objc_stub::countByEnumeratingWithState_objects_count_
                                                    (IVar11,auStack_9e0,auStack_3a8,0x10);
                              local_f20 = 0;
                            } while (local_f18 != 0);
                          }
                          local_55c = 0;
LAB_000d42a4:
                          (*(code *)PTR__objc_release_00124188)(IVar11);
                          if (local_55c == 0) {
                            local_55c = 0;
                          }
                          local_998 = 0;
                          if (local_55c != 0) goto LAB_000d42f8;
                        }
                        goto LAB_000d42f0;
                      }
                      local_990 = (*(code *)PTR__objc_retain_00124190)(local_968);
                      IVar11 = objc_stub::containsString_(local_990,&cf__5g);
                      if ((((IVar11 & 1) == 0) &&
                          (IVar11 = objc_stub::containsString_(local_990,&cf__5G), (IVar11 & 1) == 0
                          )) && ((IVar11 = objc_stub::containsString_(local_990,&cf_5g),
                                 (IVar11 & 1) == 0 &&
                                 (((IVar11 = objc_stub::containsString_(local_990,&cf_Y_m),
                                   (IVar11 & 1) == 0 &&
                                   (IVar11 = objc_stub::containsString_(local_990,&cf_reborn),
                                   (IVar11 & 1) == 0)) &&
                                  (IVar11 = objc_stub::containsString_(local_990,&cf_protect),
                                  (IVar11 & 1) == 0)))))) {
                        local_55c = 0;
                      }
                      else {
                        local_549 = 1;
                        local_55c = 1;
                      }
                      local_990 = 0;
                      if (local_55c == 0) goto LAB_000d42f0;
                    }
                    else {
LAB_000d42f0:
                      local_55c = 0;
                    }
LAB_000d42f8:
                    local_968 = 0;
                    if (local_55c != 0) goto LAB_000d436c;
                    local_ea0 = local_ea0 + 1;
                  } while (local_ea0 < local_e98);
                  local_e98 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                        (IVar4,auStack_960,auStack_328,0x10);
                  local_ea0 = 0;
                } while (local_e98 != 0);
              }
              local_55c = 0;
LAB_000d436c:
              (*(code *)PTR__objc_release_00124188)(IVar4);
              if (local_55c == 0) {
                _memset(auStack_a30,0,0x40);
                IVar4 = (*(code *)PTR__objc_retain_00124190)
                                  (&PTR__OBJC_CLASS___NSConstantArray_00139538);
                local_f60 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                      (IVar4,auStack_a30,auStack_428,0x10);
                if (local_f60 != 0) {
                  lVar10 = *local_a20;
                  local_f68 = 0;
                  do {
                    do {
                      if (*local_a20 - lVar10 != 0) {
                        _objc_enumerationMutation(*local_a20 - lVar10,IVar4);
                      }
                      local_9f0 = *(undefined8 *)(local_a28 + local_f68 * 8);
                      IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_9f0);
                      local_a41 = false;
                      if (IVar11 == 0) {
                        bVar3 = local_568 == 0;
                        if (bVar3) {
                          local_f98 = 0;
                        }
                        else {
                          local_f98 = objc_stub::objectForKeyedSubscript_(local_568,local_9f0);
                          local_a40 = local_f98;
                        }
                        local_a41 = !bVar3;
                        local_f90 = local_f98;
                      }
                      else {
                        local_f90 = IVar11;
                      }
                      local_a38 = (*(code *)PTR__objc_retain_00124190)(local_f90);
                      if ((local_a41 & 1U) != 0) {
                        (*(code *)PTR__objc_release_00124188)(local_a40);
                      }
                      (*(code *)PTR__objc_release_00124188)(IVar11);
                      uVar5 = local_a38;
                      uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
                      uVar6 = _objc_opt_isKindOfClass(uVar5,uVar7);
                      if ((uVar6 & 1) == 0) {
LAB_000d4780:
                        local_55c = 0;
                      }
                      else {
                        _memset(auStack_a90,0,0x40);
                        IVar11 = (*(code *)PTR__objc_retain_00124190)(local_a38);
                        local_fc0 = objc_stub::countByEnumeratingWithState_objects_count_
                                              (IVar11,auStack_a90,auStack_4a8,0x10);
                        if (local_fc0 != 0) {
                          lVar12 = *local_a80;
                          local_fc8 = 0;
                          do {
                            do {
                              if (*local_a80 - lVar12 != 0) {
                                _objc_enumerationMutation(*local_a80 - lVar12,IVar11);
                              }
                              local_a50 = *(undefined8 *)(local_a88 + local_fc8 * 8);
                              local_a98 = NSString::stringWithFormat_
                                                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf___)
                              ;
                              IVar8 = NSString::containsString_(local_a98,&cf_protect);
                              if ((((IVar8 & 1) == 0) &&
                                  (IVar8 = objc_stub::containsString_(local_a98,&cf_reborn),
                                  (IVar8 & 1) == 0)) &&
                                 (((IVar8 = objc_stub::containsString_(local_a98,&cf_revive),
                                   (IVar8 & 1) == 0 &&
                                   ((IVar8 = objc_stub::containsString_(local_a98,&cf_fuhuo),
                                    (IVar8 & 1) == 0 &&
                                    (IVar8 = objc_stub::containsString_(local_a98,&cf_5g),
                                    (IVar8 & 1) == 0)))) &&
                                  (IVar8 = objc_stub::containsString_(local_a98,&cf_5G),
                                  (IVar8 & 1) == 0)))) {
                                local_55c = 0;
                              }
                              else {
                                local_549 = 1;
                                local_55c = 1;
                              }
                              local_a98 = 0;
                              if (local_55c != 0) goto LAB_000d475c;
                              local_fc8 = local_fc8 + 1;
                            } while (local_fc8 < local_fc0);
                            local_fc0 = objc_stub::countByEnumeratingWithState_objects_count_
                                                  (IVar11,auStack_a90,auStack_4a8,0x10);
                            local_fc8 = 0;
                          } while (local_fc0 != 0);
                        }
                        local_55c = 0;
LAB_000d475c:
                        (*(code *)PTR__objc_release_00124188)(IVar11);
                        if (local_55c == 0) goto LAB_000d4780;
                      }
                      local_a38 = 0;
                      if (local_55c != 0) goto LAB_000d47fc;
                      local_f68 = local_f68 + 1;
                    } while (local_f68 < local_f60);
                    local_f60 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                          (IVar4,auStack_a30,auStack_428,0x10);
                    local_f68 = 0;
                  } while (local_f60 != 0);
                }
                local_55c = 0;
LAB_000d47fc:
                (*(code *)PTR__objc_release_00124188)(IVar4);
                if (local_55c == 0) {
                  local_540 = &_canReviveFriendBubble_onceExclude;
                  local_548 = &___block_literal_global_3911;
                  if (_canReviveFriendBubble_onceExclude + 1 != 0) {
                    _dispatch_once(_canReviveFriendBubble_onceExclude + 1,
                                   &_canReviveFriendBubble_onceExclude,&___block_literal_global_3911
                                  );
                  }
                  local_548 = (undefined **)0x0;
                  _memset(auStack_ae0,0,0x40);
                  IVar4 = (*(code *)PTR__objc_retain_00124190)(local_558);
                  local_1000 = objc_stub::countByEnumeratingWithState_objects_count_
                                         (IVar4,auStack_ae0,auStack_528,0x10);
                  if (local_1000 != 0) {
                    lVar10 = *local_ad0;
                    local_1008 = 0;
                    do {
                      do {
                        if (*local_ad0 - lVar10 != 0) {
                          _objc_enumerationMutation(*local_ad0 - lVar10,IVar4);
                        }
                        local_aa0 = *(ID *)(local_ad8 + local_1008 * 8);
                        IVar11 = objc_stub::containsObject_
                                           (_canReviveFriendBubble_excludedNameKeys,local_aa0);
                        if ((IVar11 & 1) == 0) {
                          IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_aa0);
                          uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                          uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
                          if ((uVar6 & 1) == 0) {
                            uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSNumber_001417d0);
                            uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
                            if ((uVar6 & 1) != 0) {
                              IVar8 = objc_stub::lowercaseString(local_aa0);
                              IVar9 = objc_stub::containsString_(IVar8,&cf_reborn);
                              if (((((IVar9 & 1) == 0) &&
                                   (IVar9 = objc_stub::containsString_(IVar8,&cf_fuhuo),
                                   (IVar9 & 1) == 0)) &&
                                  ((IVar9 = objc_stub::containsString_(IVar8,&cf_protect),
                                   (IVar9 & 1) == 0 ||
                                   (IVar8 = objc_stub::containsString_(IVar8,&cf_shield),
                                   (IVar8 & 1) != 0)))) ||
                                 (IVar11 = objc_stub::boolValue(IVar11), (IVar11 & 1) == 0)) {
                                local_55c = 0;
                              }
                              else {
                                local_549 = 1;
                                local_55c = 1;
                              }
                              if (local_55c != 0) goto LAB_000d4c34;
                            }
LAB_000d4c2c:
                            local_55c = 0;
                          }
                          else {
                            IVar11 = (*(code *)PTR__objc_retain_00124190)(IVar11);
                            IVar8 = objc_stub::containsString_(IVar11,&cf__5g);
                            if (((IVar8 & 1) == 0) &&
                               (IVar8 = objc_stub::containsString_(IVar11,&cf__5G), (IVar8 & 1) == 0
                               )) {
                              IVar8 = objc_stub::lowercaseString(local_aa0);
                              IVar9 = objc_stub::containsString_(IVar8,&cf_reborn);
                              if (((((IVar9 & 1) == 0) &&
                                   (IVar9 = objc_stub::containsString_(IVar8,&cf_fuhuo),
                                   (IVar9 & 1) == 0)) &&
                                  ((IVar9 = objc_stub::containsString_(IVar8,&cf_protect),
                                   (IVar9 & 1) == 0 ||
                                   (IVar8 = objc_stub::containsString_(IVar8,&cf_shield),
                                   (IVar8 & 1) != 0)))) ||
                                 ((((IVar8 = objc_stub::isEqualToString_(IVar11,&cf_Y),
                                    (IVar8 & 1) == 0 &&
                                    (IVar8 = objc_stub::isEqualToString_(IVar11,&cf_1),
                                    (IVar8 & 1) == 0)) &&
                                   (IVar8 = objc_stub::caseInsensitiveCompare_(IVar11,&cf_true),
                                   IVar8 != 0)) &&
                                  (IVar11 = objc_stub::containsString_(IVar11,&cf_CAN),
                                  (IVar11 & 1) == 0)))) {
                                local_55c = 0;
                              }
                              else {
                                local_549 = 1;
                                local_55c = 1;
                              }
                            }
                            else {
                              local_549 = 1;
                              local_55c = 1;
                            }
                            if (local_55c == 0) goto LAB_000d4c2c;
                          }
LAB_000d4c34:
                          if (local_55c != 0) goto LAB_000d4ca8;
                        }
                        local_1008 = local_1008 + 1;
                      } while (local_1008 < local_1000);
                      local_1000 = objc_stub::countByEnumeratingWithState_objects_count_
                                             (IVar4,auStack_ae0,auStack_528,0x10);
                      local_1008 = 0;
                    } while (local_1000 != 0);
                  }
                  local_55c = 0;
LAB_000d4ca8:
                  (*(code *)PTR__objc_release_00124188)(IVar4);
                  if (local_55c == 0) {
                    local_549 = 0;
                    local_55c = 1;
                  }
                }
              }
            }
          }
        }
      }
      else {
        IVar4 = objc_stub::objectForKeyedSubscript_(local_730,&cf_canProtectBubble);
        IVar11 = objc_stub::boolValue(IVar4);
        local_759 = 0;
        local_769 = 0;
        local_779 = 0;
        local_789 = 0;
        local_799 = 0;
        local_7a9 = 0;
        local_cfc = 1;
        if ((IVar11 & 1) == 0) {
          local_758 = objc_stub::objectForKeyedSubscript_(local_730,&cf_canReviveBubble);
          local_759 = 1;
          IVar11 = objc_stub::boolValue(local_758);
          local_cfc = 1;
          if ((IVar11 & 1) == 0) {
            local_768 = objc_stub::objectForKeyedSubscript_(local_730,&cf_canProtect);
            local_769 = 1;
            IVar11 = objc_stub::boolValue(local_768);
            local_cfc = 1;
            if ((IVar11 & 1) == 0) {
              local_778 = objc_stub::objectForKeyedSubscript_(local_730,&cf_canRebornBubble);
              local_779 = 1;
              IVar11 = objc_stub::boolValue(local_778);
              local_cfc = 1;
              if ((IVar11 & 1) == 0) {
                local_788 = objc_stub::objectForKeyedSubscript_(local_730,&cf_canReborn);
                local_789 = 1;
                IVar11 = objc_stub::boolValue(local_788);
                local_cfc = 1;
                if ((IVar11 & 1) == 0) {
                  local_798 = objc_stub::objectForKeyedSubscript_(local_730,&cf_hasProtectBubble);
                  local_799 = 1;
                  IVar11 = objc_stub::boolValue(local_798);
                  local_cfc = 1;
                  if ((IVar11 & 1) == 0) {
                    local_7a8 = objc_stub::objectForKeyedSubscript_(local_730,&cf_hasRebornBubble);
                    local_7a9 = 1;
                    IVar11 = objc_stub::boolValue(local_7a8);
                    local_cfc = (uint)IVar11;
                  }
                }
              }
            }
          }
        }
        if ((local_7a9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_7a8);
        }
        if ((local_799 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_798);
        }
        if ((local_789 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_788);
        }
        if ((local_779 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_778);
        }
        if ((local_769 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_768);
        }
        if ((local_759 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_758);
        }
        (*(code *)PTR__objc_release_00124188)(IVar4);
        if ((local_cfc & 1) == 0) goto LAB_000d310c;
        local_549 = 1;
        local_55c = 1;
      }
      local_730 = 0;
    }
    else {
      _memset(auStack_6d0,0,0x40);
      IVar4 = (*(code *)PTR__objc_retain_00124190)(local_678);
      local_c40 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar4,auStack_6d0,auStack_128,0x10);
      if (local_c40 != 0) {
        lVar10 = *local_6c0;
        local_c48 = 0;
        do {
          do {
            if (*local_6c0 - lVar10 != 0) {
              _objc_enumerationMutation(*local_6c0 - lVar10,IVar4);
            }
            IVar11 = *(ID *)(local_6c8 + local_c48 * 8);
            local_690 = IVar11;
            uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
            uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
            if ((uVar6 & 1) != 0) {
              IVar11 = objc_stub::objectForKeyedSubscript_(local_690,&cf_extInfo);
              uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
              uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
              local_6e1 = false;
              bVar3 = (uVar6 & 1) == 0;
              if (bVar3) {
                local_c78 = 0;
              }
              else {
                local_c78 = objc_stub::objectForKeyedSubscript_(local_690,&cf_extInfo);
                local_6e0 = local_c78;
              }
              local_6e1 = !bVar3;
              local_6d8 = (*(code *)PTR__objc_retain_00124190)(local_c78);
              if ((local_6e1 & 1U) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_6e0);
              }
              (*(code *)PTR__objc_release_00124188)(IVar11);
              local_6f1 = 0;
              bVar3 = false;
              uVar1 = local_6d8 != 0;
              if ((bool)uVar1) {
                local_6f0 = objc_stub::objectForKeyedSubscript_(local_6d8,&cf_notProtectReason);
                bVar3 = local_6f0 != 0;
                local_6f1 = uVar1;
                (*(code *)PTR__objc_release_00124188)(local_6f0);
                uVar1 = local_6f1;
              }
              local_6f1 = uVar1;
              puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
              if (bVar3) {
                local_55c = 5;
              }
              else {
                IVar11 = objc_stub::objectForKeyedSubscript_(local_690,&cf_bizType);
                local_700 = NSString::stringWithFormat_((ID)puVar2,&cf___);
                (*(code *)PTR__objc_release_00124188)(IVar11);
                puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
                IVar11 = objc_stub::objectForKeyedSubscript_(local_690,&cf_subBizType);
                local_708 = NSString::stringWithFormat_((ID)puVar2,&cf___);
                (*(code *)PTR__objc_release_00124188)(IVar11);
                IVar11 = objc_stub::objectForKeyedSubscript_(local_690,&cf_canProtect);
                IVar8 = objc_stub::boolValue(IVar11);
                local_711 = 0;
                local_721 = 0;
                local_cb4 = 1;
                if ((IVar8 & 1) == 0) {
                  local_710 = objc_stub::objectForKeyedSubscript_(local_690,&cf_canRevive);
                  local_711 = 1;
                  IVar8 = objc_stub::boolValue(local_710);
                  local_cb4 = 1;
                  if ((IVar8 & 1) == 0) {
                    local_720 = objc_stub::objectForKeyedSubscript_(local_690,&cf_canReborn);
                    local_721 = 1;
                    IVar8 = objc_stub::boolValue(local_720);
                    local_cb4 = 1;
                    if ((IVar8 & 1) == 0) {
                      IVar8 = objc_stub::isEqualToString_(local_700,&cf_fuhuo);
                      local_cb4 = 1;
                      if ((IVar8 & 1) == 0) {
                        IVar8 = objc_stub::containsString_(local_700,&cf_protect);
                        local_cb4 = 1;
                        if ((IVar8 & 1) == 0) {
                          IVar8 = objc_stub::containsString_(local_700,&cf_reborn);
                          local_cb4 = 1;
                          if ((IVar8 & 1) == 0) {
                            IVar8 = objc_stub::isEqualToString_(local_708,&cf_fuhuo);
                            local_cb4 = 1;
                            if ((IVar8 & 1) == 0) {
                              IVar8 = objc_stub::containsString_(local_708,&cf_protect);
                              local_cb4 = 1;
                              if ((IVar8 & 1) == 0) {
                                IVar8 = objc_stub::containsString_(local_708,&cf_reborn);
                                local_cb4 = (uint)IVar8;
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
                if ((local_721 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_720);
                }
                if ((local_711 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_710);
                }
                (*(code *)PTR__objc_release_00124188)(IVar11);
                bVar3 = (local_cb4 & 1) != 0;
                if (bVar3) {
                  local_549 = 1;
                }
                local_55c = (uint)bVar3;
                local_708 = 0;
                local_700 = 0;
              }
              local_6d8 = 0;
              if ((local_55c != 0) && (local_55c != 5)) goto LAB_000d2c34;
            }
            local_c48 = local_c48 + 1;
          } while (local_c48 < local_c40);
          local_c40 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar4,auStack_6d0,auStack_128,0x10);
          local_c48 = 0;
        } while (local_c40 != 0);
      }
      local_55c = 0;
LAB_000d2c34:
      (*(code *)PTR__objc_release_00124188)(IVar4);
      if (local_55c == 0) goto LAB_000d2c58;
    }
    local_678 = 0;
  }
  else {
    _memset(auStack_5d8,0,0x40);
    IVar4 = (*(code *)PTR__objc_retain_00124190)(local_580);
    local_b58 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar4,auStack_5d8,auStack_a8,0x10);
    if (local_b58 != 0) {
      lVar10 = *local_5c8;
      local_b60 = 0;
      do {
        do {
          if (*local_5c8 - lVar10 != 0) {
            _objc_enumerationMutation(*local_5c8 - lVar10,IVar4);
          }
          IVar11 = *(ID *)(local_5d0 + local_b60 * 8);
          local_598 = IVar11;
          uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
          uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
          if ((uVar6 & 1) != 0) {
            IVar11 = objc_stub::objectForKeyedSubscript_(local_598,&cf_extInfo);
            uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
            uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
            local_5e9 = false;
            bVar3 = (uVar6 & 1) == 0;
            if (bVar3) {
              local_b90 = 0;
            }
            else {
              local_b90 = objc_stub::objectForKeyedSubscript_(local_598,&cf_extInfo);
              local_5e8 = local_b90;
            }
            local_5e9 = !bVar3;
            local_5e0 = (*(code *)PTR__objc_retain_00124190)(local_b90);
            if ((local_5e9 & 1U) != 0) {
              (*(code *)PTR__objc_release_00124188)(local_5e8);
            }
            (*(code *)PTR__objc_release_00124188)(IVar11);
            local_5f9 = 0;
            bVar3 = false;
            uVar1 = local_5e0 != 0;
            if ((bool)uVar1) {
              local_5f8 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_notProtectReason);
              bVar3 = local_5f8 != 0;
              local_5f9 = uVar1;
              (*(code *)PTR__objc_release_00124188)(local_5f8);
              uVar1 = local_5f9;
            }
            local_5f9 = uVar1;
            if (bVar3) {
              local_55c = 3;
            }
            else {
              IVar11 = objc_stub::objectForKeyedSubscript_(local_598,&cf_canProtect);
              local_609 = 0;
              local_b9c = 0;
              if (IVar11 != 0) {
                local_608 = objc_stub::objectForKeyedSubscript_(local_598,&cf_canProtect);
                local_609 = 1;
                IVar8 = objc_stub::boolValue(local_608);
                local_b9c = (uint)IVar8 ^ 1;
              }
              if ((local_609 & 1) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_608);
              }
              (*(code *)PTR__objc_release_00124188)(IVar11);
              puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
              if ((local_b9c & 1) == 0) {
                IVar11 = objc_stub::objectForKeyedSubscript_(local_598,&cf_bizType);
                local_618 = NSString::stringWithFormat_((ID)puVar2,&cf___);
                (*(code *)PTR__objc_release_00124188)(IVar11);
                puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
                IVar11 = objc_stub::objectForKeyedSubscript_(local_598,&cf_subBizType);
                local_620 = NSString::stringWithFormat_((ID)puVar2,&cf___);
                (*(code *)PTR__objc_release_00124188)(IVar11);
                IVar11 = objc_stub::objectForKeyedSubscript_(local_598,&cf_canProtect);
                IVar8 = objc_stub::boolValue(IVar11);
                local_629 = 0;
                local_639 = 0;
                local_649 = 0;
                local_659 = 0;
                local_669 = 0;
                local_be4 = 1;
                if ((IVar8 & 1) == 0) {
                  local_628 = objc_stub::objectForKeyedSubscript_(local_598,&cf_canRevive);
                  local_629 = 1;
                  IVar8 = objc_stub::boolValue(local_628);
                  local_be4 = 1;
                  if ((IVar8 & 1) == 0) {
                    local_638 = objc_stub::objectForKeyedSubscript_(local_598,&cf_canReborn);
                    local_639 = 1;
                    IVar8 = objc_stub::boolValue(local_638);
                    local_be4 = 1;
                    if ((IVar8 & 1) == 0) {
                      local_648 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_canProtect);
                      local_649 = 1;
                      IVar8 = objc_stub::boolValue(local_648);
                      local_be4 = 1;
                      if ((IVar8 & 1) == 0) {
                        local_658 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_canRevive);
                        local_659 = 1;
                        IVar8 = objc_stub::boolValue(local_658);
                        local_be4 = 1;
                        if ((IVar8 & 1) == 0) {
                          local_668 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_canReborn);
                          local_669 = 1;
                          IVar8 = objc_stub::boolValue(local_668);
                          local_be4 = 1;
                          if ((IVar8 & 1) == 0) {
                            IVar8 = objc_stub::isEqualToString_(local_618,&cf_fuhuo);
                            local_be4 = 1;
                            if ((IVar8 & 1) == 0) {
                              IVar8 = objc_stub::containsString_(local_618,&cf_protect);
                              local_be4 = 1;
                              if ((IVar8 & 1) == 0) {
                                IVar8 = objc_stub::containsString_(local_618,&cf_reborn);
                                local_be4 = 1;
                                if ((IVar8 & 1) == 0) {
                                  IVar8 = objc_stub::isEqualToString_(local_620,&cf_fuhuo);
                                  local_be4 = 1;
                                  if ((IVar8 & 1) == 0) {
                                    IVar8 = objc_stub::containsString_(local_620,&cf_protect);
                                    local_be4 = 1;
                                    if ((IVar8 & 1) == 0) {
                                      IVar8 = objc_stub::containsString_(local_620,&cf_reborn);
                                      local_be4 = (uint)IVar8;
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
                if ((local_669 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_668);
                }
                if ((local_659 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_658);
                }
                if ((local_649 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_648);
                }
                if ((local_639 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_638);
                }
                if ((local_629 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_628);
                }
                (*(code *)PTR__objc_release_00124188)(IVar11);
                bVar3 = (local_be4 & 1) != 0;
                if (bVar3) {
                  local_549 = 1;
                }
                local_55c = (uint)bVar3;
                local_620 = 0;
                local_618 = 0;
              }
              else {
                local_55c = 3;
              }
            }
            local_5e0 = 0;
            if ((local_55c != 0) && (local_55c != 3)) goto LAB_000d24bc;
          }
          local_b60 = local_b60 + 1;
        } while (local_b60 < local_b58);
        local_b58 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar4,auStack_5d8,auStack_a8,0x10);
        local_b60 = 0;
      } while (local_b58 != 0);
    }
    local_55c = 0;
LAB_000d24bc:
    (*(code *)PTR__objc_release_00124188)(IVar4);
    if (local_55c == 0) goto LAB_000d24e0;
  }
  local_580 = 0;
  local_568 = 0;
LAB_000d4d24:
  local_558 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_549 & 1;
}

