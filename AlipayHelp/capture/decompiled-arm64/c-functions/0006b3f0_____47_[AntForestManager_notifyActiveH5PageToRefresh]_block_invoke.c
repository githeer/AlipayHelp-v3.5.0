
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___47__AntForestManager_notifyActiveH5PageToRefresh__block_invoke(long param_1)

{
  uint uVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  ID self;
  long lVar8;
  double extraout_d0;
  ulong local_488;
  ulong local_480;
  uint local_40c;
  ulong local_3e0;
  ulong local_3d8;
  ID local_3b0;
  ID local_390;
  ID local_370;
  ID local_350;
  ID local_330;
  ID local_310;
  undefined1 auStack_2a8 [8];
  long local_2a0;
  long *local_298;
  ID local_268;
  SEL local_260;
  SEL local_258;
  undefined8 local_250;
  undefined4 local_244;
  ID local_240;
  ID local_238;
  byte local_229;
  ID local_228;
  byte local_219;
  ID local_218;
  byte local_209;
  ID local_208;
  byte local_1f9;
  ID local_1f8;
  byte local_1e9;
  ID local_1e8;
  byte local_1d9;
  ID local_1d8;
  byte local_1c9;
  ID local_1c8;
  undefined1 auStack_1c0 [8];
  long local_1b8;
  long *local_1b0;
  ID local_180;
  ID local_178;
  long local_168;
  long local_160;
  undefined1 auStack_158 [128];
  ID local_d8;
  ID local_d0;
  ID local_c8;
  ID local_c0;
  ID local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_168 = param_1;
  local_160 = param_1;
  IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  if (3.0 <= extraout_d0 - _sLastQueriedSceneCode_block_invoke_lastRefreshTime) {
    _sLastQueriedSceneCode_block_invoke_lastRefreshTime = extraout_d0;
    local_178 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
    _memset(auStack_1c0,0,0x40);
    IVar2 = objc_stub::farmBridge(*(ID *)(param_1 + 0x20));
    local_1c9 = 0;
    if (IVar2 == 0) {
      local_310 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
      local_1c8 = local_310;
    }
    else {
      local_310 = IVar2;
    }
    local_d8 = local_310;
    local_1c9 = IVar2 == 0;
    IVar3 = objc_stub::oceanBridge(*(ID *)(param_1 + 0x20));
    local_1d9 = 0;
    if (IVar3 == 0) {
      local_330 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
      local_1d8 = local_330;
    }
    else {
      local_330 = IVar3;
    }
    local_d0 = local_330;
    local_1d9 = IVar3 == 0;
    IVar4 = objc_stub::aiFishBridge(*(ID *)(param_1 + 0x20));
    local_1e9 = 0;
    if (IVar4 == 0) {
      local_350 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
      local_1e8 = local_350;
    }
    else {
      local_350 = IVar4;
    }
    local_c8 = local_350;
    local_1e9 = IVar4 == 0;
    IVar5 = objc_stub::rewardTaskBridge(*(ID *)(param_1 + 0x20));
    local_1f9 = 0;
    if (IVar5 == 0) {
      local_370 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
      local_1f8 = local_370;
    }
    else {
      local_370 = IVar5;
    }
    local_c0 = local_370;
    local_1f9 = IVar5 == 0;
    IVar6 = objc_stub::lotteryBridge(*(ID *)(param_1 + 0x20));
    local_209 = 0;
    if (IVar6 == 0) {
      local_390 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
      local_208 = local_390;
    }
    else {
      local_390 = IVar6;
    }
    local_b8 = local_390;
    local_209 = IVar6 == 0;
    IVar7 = objc_stub::monopolyBridge(*(ID *)(param_1 + 0x20));
    local_219 = 0;
    if (IVar7 == 0) {
      local_3b0 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
      local_218 = local_3b0;
    }
    else {
      local_3b0 = IVar7;
    }
    local_b0 = local_3b0;
    local_219 = IVar7 == 0;
    self = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_d8,6);
    if ((local_219 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_218);
    }
    (*(code *)PTR__objc_release_00124188)(IVar7);
    if ((local_209 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_208);
    }
    (*(code *)PTR__objc_release_00124188)(IVar6);
    if ((local_1f9 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_1f8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar5);
    if ((local_1e9 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_1e8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar4);
    if ((local_1d9 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_1d8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar3);
    if ((local_1c9 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_1c8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar2);
    local_3d8 = NSArray::countByEnumeratingWithState_objects_count_
                          (self,auStack_1c0,auStack_a8,0x10);
    if (local_3d8 != 0) {
      lVar8 = *local_1b0;
      local_3e0 = 0;
      do {
        do {
          if (*local_1b0 - lVar8 != 0) {
            _objc_enumerationMutation(*local_1b0 - lVar8,self);
          }
          IVar4 = *(ID *)(local_1b8 + local_3e0 * 8);
          local_180 = IVar4;
          IVar3 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
          IVar2 = local_180;
          local_229 = 0;
          local_40c = 0;
          if (IVar4 != IVar3) {
            local_228 = objc_stub::jsBridge(*(ID *)(param_1 + 0x20));
            local_229 = 1;
            local_40c = 0;
            if (IVar2 != local_228) {
              local_40c = _objc_opt_respondsToSelector(local_180,PTR_s_contentView_0013f7e8);
            }
          }
          if ((local_229 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_228);
          }
          (*(code *)PTR__objc_release_00124188)(IVar3);
          if ((local_40c & 1) != 0) {
            local_238 = objc_stub::contentView(local_180);
            if (local_238 != 0) {
              objc_stub::addObject_(local_178,local_238);
            }
            uVar1 = _objc_opt_respondsToSelector(local_238,PTR_s_webView_00141650);
            if ((uVar1 & 1) != 0) {
              local_240 = _objc_msgSend(local_238,PTR_s_webView_00141650);
              if (local_240 != 0) {
                objc_stub::addObject_(local_178,local_240);
              }
              local_240 = 0;
            }
            local_238 = 0;
          }
          local_3e0 = local_3e0 + 1;
        } while (local_3e0 < local_3d8);
        local_3d8 = NSArray::countByEnumeratingWithState_objects_count_
                              (self,auStack_1c0,auStack_a8,0x10);
        local_3e0 = 0;
      } while (local_3d8 != 0);
    }
    (*(code *)PTR__objc_release_00124188)(self);
    IVar2 = objc_stub::count(local_178);
    if (IVar2 == 0) {
      local_244 = 1;
    }
    else {
      local_250 = (*(code *)PTR__objc_retain_00124190)
                            (&
                             cf_____>_try_constevs___pageResume___resume___evs_forEach_t_>_try_document_dispatchEvent_newCustomEvent_t__bubbles_true_cancelable_true_data________catch____try_conste_document_createEvent__HTMLEvents___e_initEvent_t_true_true__document_dispatchEvent_e___catch_______try_window_dispatchEvent_newEvent_t____catch_________catch_____try_if_window_AlipayJSBridge__if_window_AlipayJSBridge_fireEvent__try_window_AlipayJSBridge_fireEvent__pageResume____catch_____try_window_AlipayJSBridge_fireEvent__resume____catch______if_window_AlipayJSBridge_call__try_window_AlipayJSBridge_call__pageResume____catch________catch__________
                            );
      local_258 = PTR_s_evaluateJavaScript_completionHan_00141670;
      local_260 = (SEL)_NSSelectorFromString(&cf_contentViewDidResume);
      _memset(auStack_2a8,0,0x40);
      IVar2 = (*(code *)PTR__objc_retain_00124190)(local_178);
      local_480 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar2,auStack_2a8,auStack_158,0x10);
      if (local_480 != 0) {
        lVar8 = *local_298;
        local_488 = 0;
        do {
          do {
            if (*local_298 - lVar8 != 0) {
              _objc_enumerationMutation(*local_298 - lVar8,IVar2);
            }
            local_268 = *(ID *)(local_2a0 + local_488 * 8);
            uVar1 = _objc_opt_respondsToSelector(local_268,local_260);
            if ((uVar1 & 1) != 0) {
              _objc_msgSend(local_268,local_260);
            }
            uVar1 = _objc_opt_respondsToSelector(local_268,local_258);
            if ((uVar1 & 1) != 0) {
              _objc_msgSend(local_268,local_258,local_250,0);
            }
            local_488 = local_488 + 1;
          } while (local_488 < local_480);
          local_480 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar2,auStack_2a8,auStack_158,0x10);
          local_488 = 0;
        } while (local_480 != 0);
      }
      (*(code *)PTR__objc_release_00124188)(IVar2);
      local_250 = 0;
      local_244 = 0;
    }
    local_178 = 0;
  }
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

