
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _extractFarmTasksRecursive(long param_1,int param_2,ID param_3)

{
  bool bVar1;
  ID IVar2;
  undefined8 uVar3;
  ulong uVar4;
  ID IVar5;
  ID IVar6;
  long lVar7;
  undefined8 uVar8;
  uint local_2dc;
  uint local_28c;
  uint local_274;
  ulong local_250;
  ulong local_248;
  undefined *local_200;
  undefined4 local_1f8;
  undefined4 local_1f4;
  code *local_1f0;
  undefined *local_1e8;
  undefined8 local_1e0;
  int local_1d8;
  byte local_1d1;
  ID local_1d0;
  ID local_1c8;
  byte local_1b9;
  ID local_1b8;
  byte local_1a9;
  ID local_1a8;
  byte local_199;
  ID local_198;
  byte local_189;
  ID local_188;
  byte local_179;
  ID local_178;
  byte local_169;
  ID local_168;
  byte local_159;
  ID local_158;
  byte local_149;
  ID local_148;
  byte local_139;
  ID local_138;
  byte local_129;
  ID local_128;
  ID local_120;
  undefined1 auStack_118 [8];
  long local_110;
  long *local_108;
  undefined8 local_d8;
  undefined8 local_d0;
  uint local_c4;
  ID local_c0;
  int local_b4;
  long local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_b4 = param_2;
  if ((param_2 < 7) && (param_1 != 0)) {
    local_c0 = param_3;
    local_b0 = param_1;
    IVar2 = objc_stub::count(param_3);
    lVar7 = local_b0;
    if (IVar2 < 0x96) {
      uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
      uVar4 = _objc_opt_isKindOfClass(lVar7,uVar3);
      lVar7 = local_b0;
      if ((uVar4 & 1) == 0) {
        uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
        uVar4 = _objc_opt_isKindOfClass(lVar7,uVar3);
        if ((uVar4 & 1) != 0) {
          local_1c8 = (*(code *)PTR__objc_retain_00124190)(local_b0);
          IVar2 = objc_stub::objectForKeyedSubscript_(local_1c8,&cf_ongoing);
          local_1d1 = 0;
          local_2dc = 0;
          if (IVar2 != 0) {
            local_1d0 = objc_stub::objectForKeyedSubscript_(local_1c8,&cf_ongoing);
            local_1d1 = 1;
            IVar5 = objc_stub::boolValue(local_1d0);
            local_2dc = (uint)IVar5 ^ 1;
          }
          if ((local_1d1 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_1d0);
          }
          (*(code *)PTR__objc_release_00124188)(IVar2);
          IVar2 = local_1c8;
          bVar1 = (local_2dc & 1) == 0;
          if (bVar1) {
            local_200 = PTR___NSConcreteStackBlock_00124210;
            local_1f8 = 0xc2000000;
            local_1f4 = 0;
            local_1f0 = ___extractFarmTasksRecursive_block_invoke;
            local_1e8 = &___block_descriptor_44_e8_32s_e15_v32__0_8_16_B24l;
            local_1d8 = local_b4;
            local_1e0 = (*(code *)PTR__objc_retain_00124190)(local_c0);
            objc_stub::enumerateKeysAndObjectsUsingBlock_(IVar2,&local_200);
            local_1e0 = 0;
          }
          local_c4 = (uint)!bVar1;
          local_1c8 = 0;
          if (local_c4 != 0) goto LAB_000a9c7c;
        }
      }
      else {
        local_d0 = (*(code *)PTR__objc_retain_00124190)(local_b0);
        _memset(auStack_118,0,0x40);
        IVar2 = (*(code *)PTR__objc_retain_00124190)(local_d0);
        local_248 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar2,auStack_118,auStack_a8,0x10);
        if (local_248 != 0) {
          lVar7 = *local_108;
          local_250 = 0;
          do {
            do {
              if (*local_108 - lVar7 != 0) {
                _objc_enumerationMutation(*local_108 - lVar7,IVar2);
              }
              uVar8 = *(undefined8 *)(local_110 + local_250 * 8);
              local_d8 = uVar8;
              uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
              uVar4 = _objc_opt_isKindOfClass(uVar8,uVar3);
              uVar3 = local_d8;
              if ((uVar4 & 1) == 0) {
                uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
                uVar4 = _objc_opt_isKindOfClass(uVar3,uVar8);
                if ((uVar4 & 1) != 0) {
                  _extractFarmTasksRecursive(local_d8,local_b4 + 1,local_c0);
                }
              }
              else {
                local_120 = (*(code *)PTR__objc_retain_00124190)(local_d8);
                IVar5 = objc_stub::objectForKeyedSubscript_(local_120,&cf_ongoing);
                local_129 = 0;
                local_274 = 0;
                if (IVar5 != 0) {
                  local_128 = objc_stub::objectForKeyedSubscript_(local_120,&cf_ongoing);
                  local_129 = 1;
                  IVar6 = objc_stub::boolValue(local_128);
                  local_274 = (uint)IVar6 ^ 1;
                }
                if ((local_129 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_128);
                }
                (*(code *)PTR__objc_release_00124188)(IVar5);
                if ((local_274 & 1) == 0) {
                  IVar5 = objc_stub::objectForKeyedSubscript_(local_120,&cf_taskBaseInfo);
                  local_139 = 0;
                  local_28c = 0;
                  if (IVar5 != 0) {
                    IVar6 = objc_stub::objectForKeyedSubscript_(local_120,&cf_taskBaseInfo);
                    local_139 = 1;
                    local_138 = IVar6;
                    uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                    local_28c = _objc_opt_isKindOfClass(IVar6,uVar3);
                  }
                  if ((local_139 & 1) != 0) {
                    (*(code *)PTR__objc_release_00124188)(local_138);
                  }
                  (*(code *)PTR__objc_release_00124188)(IVar5);
                  if ((local_28c & 1) == 0) {
                    IVar5 = objc_stub::objectForKeyedSubscript_(local_120,&cf_taskType);
                    local_149 = 0;
                    local_159 = 0;
                    local_169 = 0;
                    local_179 = 0;
                    local_189 = 0;
                    local_199 = 0;
                    local_1a9 = 0;
                    local_1b9 = 0;
                    bVar1 = true;
                    if (IVar5 == 0) {
                      local_148 = objc_stub::objectForKeyedSubscript_(local_120,&cf_taskId);
                      local_149 = 1;
                      bVar1 = true;
                      if (local_148 == 0) {
                        local_158 = objc_stub::objectForKeyedSubscript_(local_120,&cf_iepTaskId);
                        local_159 = 1;
                        bVar1 = true;
                        if (local_158 == 0) {
                          local_168 = objc_stub::objectForKeyedSubscript_(local_120,&cf_deliveryId);
                          local_169 = 1;
                          bVar1 = true;
                          if (local_168 == 0) {
                            local_178 = objc_stub::objectForKeyedSubscript_
                                                  (local_120,&cf_actionType);
                            local_179 = 1;
                            bVar1 = false;
                            if (local_178 != 0) {
                              local_188 = objc_stub::objectForKeyedSubscript_
                                                    (local_120,&cf_awardCount);
                              local_189 = 1;
                              bVar1 = true;
                              if (local_188 == 0) {
                                local_198 = objc_stub::objectForKeyedSubscript_
                                                      (local_120,&cf_bizInfo);
                                local_199 = 1;
                                bVar1 = true;
                                if (local_198 == 0) {
                                  local_1a8 = objc_stub::objectForKeyedSubscript_
                                                        (local_120,&cf_awardNum);
                                  local_1a9 = 1;
                                  bVar1 = true;
                                  if (local_1a8 == 0) {
                                    local_1b8 = objc_stub::objectForKeyedSubscript_
                                                          (local_120,&cf_taskDisplayConfig);
                                    local_1b9 = 1;
                                    bVar1 = local_1b8 != 0;
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                    if ((local_1b9 & 1) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_1b8);
                    }
                    if ((local_1a9 & 1) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_1a8);
                    }
                    if ((local_199 & 1) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_198);
                    }
                    if ((local_189 & 1) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_188);
                    }
                    if ((local_179 & 1) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_178);
                    }
                    if ((local_169 & 1) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_168);
                    }
                    if ((local_159 & 1) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_158);
                    }
                    if ((local_149 & 1) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_148);
                    }
                    (*(code *)PTR__objc_release_00124188)(IVar5);
                    if ((bVar1) &&
                       (IVar5 = objc_stub::containsObject_(local_c0,local_120), (IVar5 & 1) == 0)) {
                      objc_stub::addObject_(local_c0,local_120);
                    }
                  }
                  else {
                    IVar5 = objc_stub::containsObject_(local_c0,local_120);
                    if ((IVar5 & 1) == 0) {
                      objc_stub::addObject_(local_c0,local_120);
                    }
                  }
                  _extractFarmTasksRecursive(local_120,local_b4 + 1,local_c0);
                  local_c4 = 0;
                }
                else {
                  local_c4 = 3;
                }
                local_120 = 0;
              }
              local_250 = local_250 + 1;
            } while (local_250 < local_248);
            local_248 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar2,auStack_118,auStack_a8,0x10);
            local_250 = 0;
          } while (local_248 != 0);
        }
        (*(code *)PTR__objc_release_00124188)(IVar2);
        local_d0 = 0;
      }
      local_c4 = 0;
      goto LAB_000a9c7c;
    }
  }
  local_c4 = 1;
LAB_000a9c7c:
  local_c0 = 0;
  local_b0 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

