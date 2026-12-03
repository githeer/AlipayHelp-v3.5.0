
/* WARNING: Function: _objc_loadWeakRetained replaced with injection: _objc_load_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

ID _findAnyForestController(void)

{
  bool bVar1;
  uint uVar2;
  ulong uVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  long lVar7;
  ID IVar8;
  undefined8 uVar9;
  long lVar10;
  ID local_240;
  ulong local_220;
  ulong local_218;
  ID local_1e0;
  uint local_1b8;
  ID local_1b0;
  bool local_189;
  ID local_188;
  undefined1 auStack_160 [8];
  long local_158;
  long *local_150;
  ID local_120;
  ID local_118;
  bool local_109;
  ID local_108;
  long local_100;
  ID local_f8;
  byte local_e9;
  ID local_e8;
  ID local_e0;
  int local_d8;
  bool local_d1;
  ID local_d0;
  byte local_c1;
  ID local_c0;
  long local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  IVar4 = _currentForestHomeController;
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  (*(code *)PTR__objc_release_00124188)();
  IVar5 = _currentForestHomeController;
  if (IVar4 != 0) {
    uVar3 = _objc_opt_respondsToSelector(_currentForestHomeController,PTR_s_url_00140e80);
    local_c1 = 0;
    local_d1 = false;
    bVar1 = (uVar3 & 1) == 0;
    if (bVar1) {
      local_1b0 = 0;
    }
    else {
      local_c0 = _currentForestHomeController;
      local_c1 = 1;
      local_1b0 = _objc_msgSend(_currentForestHomeController,PTR_s_url_00140e80);
      local_d0 = local_1b0;
    }
    local_d1 = !bVar1;
    local_b8 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
    if ((local_d1 & 1U) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_d0);
    }
    if ((local_c1 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_c0);
    }
    (*(code *)PTR__objc_release_00124188)(IVar5);
    if ((local_b8 == 0) || (uVar3 = _isSelfForestHomeURL(local_b8), (uVar3 & 1) != 0)) {
      local_b0 = _currentForestHomeController;
      local_d8 = 1;
    }
    else {
      local_d8 = 0;
    }
    local_b8 = 0;
    if (local_d8 != 0) goto LAB_0003a80c;
  }
  local_e0 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar4 = AntForestManager::jsBridge(local_e0);
  local_e9 = 0;
  local_1b8 = 0;
  if (IVar4 != 0) {
    local_e8 = objc_stub::jsBridge(local_e0);
    local_e9 = 1;
    local_1b8 = _isForestBridgeAlive();
  }
  if ((local_e9 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_e8);
  }
  (*(code *)PTR__objc_release_00124188)(IVar4);
  if ((local_1b8 & 1) == 0) {
LAB_0003a248:
    local_118 = 0;
    IVar4 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
    uVar2 = _objc_opt_respondsToSelector(IVar4,PTR_s_windows_00140f48);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    if ((uVar2 & 1) != 0) {
      IVar5 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
      IVar6 = UIApplication::windows(IVar5);
      IVar4 = local_118;
      local_118 = IVar6;
      (*(code *)PTR__objc_release_00124188)(IVar4);
      (*(code *)PTR__objc_release_00124188)(IVar5);
    }
    _memset(auStack_160,0,0x40);
    IVar4 = (*(code *)PTR__objc_retain_00124190)(local_118);
    local_218 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar4,auStack_160,auStack_a8,0x10);
    if (local_218 != 0) {
      lVar10 = *local_150;
      local_220 = 0;
      do {
        do {
          if (*local_150 - lVar10 != 0) {
            _objc_enumerationMutation(*local_150 - lVar10,IVar4);
          }
          local_120 = *(ID *)(local_158 + local_220 * 8);
          IVar5 = objc_stub::rootViewController(local_120);
          if (IVar5 == 0) {
            local_d8 = 3;
          }
          else {
            IVar5 = NSMutableArray::arrayWithObject_
                              ((ID)PTR__OBJC_CLASS___NSMutableArray_00141730,IVar5);
            do {
              IVar6 = NSMutableArray::count(IVar5);
              if (IVar6 == 0) {
                local_d8 = 0;
                break;
              }
              IVar6 = NSMutableArray::firstObject(IVar5);
              NSMutableArray::removeObjectAtIndex_(IVar5,0);
              if (IVar6 == 0) {
                local_d8 = 4;
              }
              else {
                uVar3 = _objc_opt_respondsToSelector(IVar6,PTR_s_url_00140e80);
                local_189 = (uVar3 & 1) == 0;
                if (local_189) {
                  local_240 = 0;
                }
                else {
                  local_240 = NSMutableArray::url(IVar6,PTR_s_url_00140e80);
                  local_188 = local_240;
                }
                local_189 = !local_189;
                lVar7 = (*(code *)PTR__objc_retain_00124190)(local_240);
                if (local_189) {
                  (*(code *)PTR__objc_release_00124188)(local_188);
                }
                if ((lVar7 == 0) || (uVar3 = _isSelfForestHomeURL(lVar7), (uVar3 & 1) == 0)) {
                  IVar8 = NSMutableArray::presentedViewController(IVar6);
                  (*(code *)PTR__objc_release_00124188)();
                  if (IVar8 != 0) {
                    IVar8 = NSMutableArray::presentedViewController(IVar6);
                    NSMutableArray::addObject_(IVar5);
                    (*(code *)PTR__objc_release_00124188)(IVar8);
                  }
                  uVar9 = _objc_opt_class(PTR__OBJC_CLASS___UINavigationController_001417f8);
                  uVar3 = _objc_opt_isKindOfClass(IVar6,uVar9);
                  if ((uVar3 & 1) != 0) {
                    IVar8 = NSMutableArray::viewControllers(IVar6);
                    NSMutableArray::addObjectsFromArray_(IVar5);
                    (*(code *)PTR__objc_release_00124188)(IVar8);
                  }
                  uVar9 = _objc_opt_class(PTR__OBJC_CLASS___UITabBarController_00141898);
                  uVar3 = _objc_opt_isKindOfClass(IVar6,uVar9);
                  if ((uVar3 & 1) != 0) {
                    IVar8 = NSMutableArray::viewControllers(IVar6);
                    NSMutableArray::addObjectsFromArray_(IVar5);
                    (*(code *)PTR__objc_release_00124188)(IVar8);
                  }
                  IVar6 = NSMutableArray::childViewControllers(IVar6);
                  NSMutableArray::addObjectsFromArray_(IVar5);
                  (*(code *)PTR__objc_release_00124188)(IVar6);
                  local_d8 = 0;
                }
                else {
                  local_b0 = (*(code *)PTR__objc_retain_00124190)(IVar6);
                  local_d8 = 1;
                }
              }
            } while ((local_d8 == 0) || (local_d8 == 4));
          }
          if ((local_d8 != 0) && (local_d8 != 3)) goto LAB_0003a7b4;
          local_220 = local_220 + 1;
        } while (local_220 < local_218);
        local_218 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar4,auStack_160,auStack_a8,0x10);
        local_220 = 0;
      } while (local_218 != 0);
    }
    local_d8 = 0;
LAB_0003a7b4:
    (*(code *)PTR__objc_release_00124188)(IVar4);
    if (local_d8 == 0) {
      local_b0 = 0;
      local_d8 = 1;
    }
    local_118 = 0;
  }
  else {
    IVar4 = objc_stub::jsBridge(local_e0);
    local_f8 = _forestControllerForBridge();
    (*(code *)PTR__objc_release_00124188)(IVar4);
    if (local_f8 == 0) {
LAB_0003a21c:
      local_d8 = 0;
    }
    else {
      uVar3 = _objc_opt_respondsToSelector(local_f8,PTR_s_url_00140e80);
      local_109 = false;
      bVar1 = (uVar3 & 1) == 0;
      if (bVar1) {
        local_1e0 = 0;
      }
      else {
        local_1e0 = _objc_msgSend(local_f8,PTR_s_url_00140e80);
        local_108 = local_1e0;
      }
      local_109 = !bVar1;
      local_100 = (*(code *)PTR__objc_retain_00124190)(local_1e0);
      if ((local_109 & 1U) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_108);
      }
      if ((local_100 == 0) || (uVar3 = _isSelfForestHomeURL(local_100), (uVar3 & 1) != 0)) {
        local_b0 = (*(code *)PTR__objc_retain_00124190)(local_f8);
        local_d8 = 1;
      }
      else {
        local_d8 = 0;
      }
      local_100 = 0;
      if (local_d8 == 0) goto LAB_0003a21c;
    }
    local_f8 = 0;
    if (local_d8 == 0) goto LAB_0003a248;
  }
  local_e0 = 0;
LAB_0003a80c:
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_b0;
}

