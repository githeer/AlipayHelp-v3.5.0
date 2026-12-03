
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

void _startSilentRewardContext(ID param_1)

{
  bool bVar1;
  bool bVar2;
  undefined *puVar3;
  bool bVar4;
  ID IVar5;
  ulong uVar6;
  ID IVar7;
  ID IVar8;
  dispatch_time_t dVar9;
  long lVar10;
  byte local_268;
  byte local_264;
  ID local_260;
  ID local_250;
  ID local_240;
  ulong local_220;
  ulong local_218;
  undefined *local_1e8;
  undefined4 local_1e0;
  undefined4 local_1dc;
  code *local_1d8;
  undefined *local_1d0;
  undefined8 local_1c8;
  byte local_1b9;
  undefined8 local_1b8;
  byte local_1a9;
  undefined8 local_1a8;
  byte local_199;
  undefined8 local_198;
  byte local_189;
  undefined8 local_188;
  byte local_179;
  undefined8 local_178;
  byte local_169;
  undefined8 local_168;
  byte local_15a;
  byte local_159;
  ID local_158;
  byte local_149;
  ID local_148;
  ID local_140;
  bool local_131;
  ID local_130;
  long local_128;
  SEL local_120;
  SEL local_118;
  undefined1 auStack_110 [8];
  long local_108;
  long *local_100;
  undefined8 local_d0;
  ID local_c8;
  undefined4 local_bc;
  ID local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_b0 = param_1;
  local_b8 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  bVar4 = AntForestManager::enableAutoRewardTasks(local_b8);
  if ((bVar4 & 1) == 0) {
    local_bc = 1;
  }
  else {
    IVar5 = objc_stub::rewardTaskBridge(local_b8);
    (*(code *)PTR__objc_release_00124188)();
    if (IVar5 == 0) {
      local_c8 = 0;
      _memset(auStack_110,0,0x40);
      IVar5 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001391f0);
      local_218 = NSConstantArray::countByEnumeratingWithState_objects_count_
                            (IVar5,auStack_110,auStack_a8,0x10);
      if (local_218 != 0) {
        lVar10 = *local_100;
        local_220 = 0;
        do {
          do {
            if (*local_100 - lVar10 != 0) {
              _objc_enumerationMutation(*local_100 - lVar10,IVar5);
            }
            local_d0 = *(undefined8 *)(local_108 + local_220 * 8);
            local_118 = (SEL)_NSSelectorFromString(local_d0);
            uVar6 = _objc_opt_respondsToSelector(local_b0,local_118);
            if ((uVar6 & 1) != 0) {
              IVar7 = _objc_msgSend(local_b0,local_118);
              IVar8 = local_c8;
              local_c8 = IVar7;
              (*(code *)PTR__objc_release_00124188)(IVar8);
              if (local_c8 != 0) {
                local_bc = 2;
                goto LAB_0003b6d4;
              }
            }
            local_220 = local_220 + 1;
          } while (local_220 < local_218);
          local_218 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                (IVar5,auStack_110,auStack_a8,0x10);
          local_220 = 0;
        } while (local_218 != 0);
      }
      local_bc = 0;
LAB_0003b6d4:
      (*(code *)PTR__objc_release_00124188)(IVar5);
      local_120 = (SEL)_NSSelectorFromString(&cf_daemonView);
      uVar6 = _objc_opt_respondsToSelector(local_c8,local_120);
      local_131 = false;
      bVar1 = (uVar6 & 1) == 0;
      if (bVar1) {
        local_240 = 0;
      }
      else {
        local_240 = _objc_msgSend(local_c8,local_120);
        local_130 = local_240;
      }
      local_131 = !bVar1;
      local_128 = (*(code *)PTR__objc_retain_00124190)(local_240);
      if ((local_131 & 1U) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_130);
      }
      IVar5 = _rewardBridgeFromController(local_128);
      local_149 = 0;
      local_159 = 0;
      if (IVar5 == 0) {
        local_260 = _forestBridgeFromController(local_b0);
        local_149 = 1;
        local_148 = local_260;
        if (local_260 == 0) {
          local_260 = objc_stub::jsBridge(local_b8);
          local_159 = 1;
          local_158 = local_260;
        }
        local_250 = local_260;
      }
      else {
        local_250 = IVar5;
      }
      local_140 = (*(code *)PTR__objc_retain_00124190)(local_250);
      if ((local_159 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_158);
      }
      if ((local_149 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_148);
      }
      (*(code *)PTR__objc_release_00124188)(IVar5);
      local_264 = 0;
      if (local_140 != 0) {
        uVar6 = _objc_opt_respondsToSelector(local_140,PTR_s_isBridgeReady_00141658);
        local_268 = 1;
        if ((uVar6 & 1) != 0) {
          IVar5 = _objc_msgSend(local_140,PTR_s_isBridgeReady_00141658);
          local_268 = (byte)IVar5;
        }
        local_264 = local_268;
      }
      local_15a = local_264 & 1;
      local_169 = 0;
      bVar1 = local_b0 != 0;
      if (bVar1) {
        _objc_opt_class(local_b0);
        local_168 = _NSStringFromClass();
      }
      local_179 = 0;
      bVar2 = local_c8 != 0;
      local_169 = bVar1;
      if (bVar2) {
        _objc_opt_class(local_c8);
        local_178 = _NSStringFromClass();
      }
      local_189 = 0;
      bVar1 = local_128 != 0;
      local_179 = bVar2;
      if (bVar1) {
        _objc_opt_class(local_128);
        local_188 = _NSStringFromClass();
      }
      local_199 = 0;
      bVar2 = local_140 != 0;
      local_189 = bVar1;
      if (bVar2) {
        _objc_opt_class(local_140);
        local_198 = _NSStringFromClass();
      }
      local_199 = bVar2;
      _NSLog(&
             cf__AntForestPort__RewardSessionProbe_controller___session___daemon___bridge___ready__d
            );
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
      IVar5 = local_b8;
      puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
      local_1a9 = 0;
      bVar1 = local_c8 != 0;
      if (bVar1) {
        _objc_opt_class(local_c8);
        local_1a8 = _NSStringFromClass();
      }
      local_1b9 = 0;
      bVar2 = local_128 != 0;
      local_1a9 = bVar1;
      if (bVar2) {
        _objc_opt_class(local_128);
        local_1b8 = _NSStringFromClass();
      }
      local_1b9 = bVar2;
      IVar8 = NSString::stringWithFormat_((ID)puVar3,&cf_e);
      objc_stub::recordStage_(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar8);
      if ((local_1b9 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_1b8);
      }
      if ((local_1a9 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_1a8);
      }
      if (local_140 != 0) {
        objc_stub::setRewardTaskBridge_(local_b8,local_140);
        objc_stub::recordStage_(local_b8,&cf_e);
        dVar9 = _dispatch_time(0,1000000000);
        puVar3 = PTR___dispatch_main_q_00124240;
        local_1e8 = PTR___NSConcreteStackBlock_00124210;
        local_1e0 = 0xc2000000;
        local_1dc = 0;
        local_1d8 = ___startSilentRewardContext_block_invoke;
        local_1d0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
        local_1c8 = (*(code *)PTR__objc_retain_00124190)(local_b8);
        _dispatch_after(dVar9,puVar3,&local_1e8);
        (*(code *)PTR__objc_release_00124188)(puVar3);
        local_1c8 = 0;
      }
      local_140 = 0;
      local_128 = 0;
      local_c8 = 0;
      local_bc = 0;
    }
    else {
      local_bc = 1;
    }
  }
  local_b8 = 0;
  local_b0 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

