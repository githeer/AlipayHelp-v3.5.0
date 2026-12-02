
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestGoddessPanel::applyButtonHighlight(ID param_1,SEL param_2)

{
  bool bVar1;
  ID self;
  ID IVar2;
  ID IVar3;
  undefined8 uVar4;
  ulong uVar5;
  long lVar6;
  long lVar7;
  long lVar8;
  ID IVar9;
  double dVar10;
  ID local_3e0;
  ID local_3d0;
  ulong local_3a8;
  ulong local_3a0;
  ulong local_360;
  ulong local_358;
  ID local_328;
  ulong local_300;
  ulong local_2f8;
  undefined1 auStack_2c0 [8];
  long local_2b8;
  long *local_2b0;
  ID local_280;
  undefined1 auStack_278 [8];
  long local_270;
  long *local_268;
  ID local_238;
  byte local_229;
  ID local_228;
  byte local_219;
  undefined1 auStack_218 [8];
  long local_210;
  long *local_208;
  ID local_1d8;
  ID local_1d0;
  ID local_1c8;
  ID local_1c0;
  SEL local_1b8;
  ID local_1b0;
  undefined1 auStack_1a8 [128];
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_1b8 = param_2;
  local_1b0 = param_1;
  local_1c0 = UIColor::colorWithRed_green_blue_alpha_
                        ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec368,DAT_000ec360,
                         DAT_000ec358);
  local_1c8 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  local_1d0 = UIColor::colorWithRed_green_blue_alpha_
                        ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec390,DAT_000ec388,
                         DAT_000ec380,0x3ff0000000000000);
  _memset(auStack_218,0,0x40);
  self = objc_stub::buttons(local_1b0);
  local_2f8 = objc_stub::countByEnumeratingWithState_objects_count_
                        (self,auStack_218,auStack_a8,0x10);
  if (local_2f8 != 0) {
    lVar6 = *local_208;
    local_300 = 0;
    do {
      do {
        if (*local_208 - lVar6 != 0) {
          _objc_enumerationMutation(*local_208 - lVar6,self);
        }
        local_1d8 = *(ID *)(local_210 + local_300 * 8);
        IVar2 = objc_stub::tag(local_1d8);
        IVar3 = objc_stub::logCategory(local_1b0);
        local_219 = IVar2 == IVar3;
        local_229 = 0;
        bVar1 = !(bool)local_219;
        if (bVar1) {
          local_328 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
          local_228 = local_328;
        }
        else {
          local_328 = local_1c0;
        }
        local_229 = bVar1;
        objc_stub::setBackgroundColor_(local_1d8,local_328);
        if ((local_229 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_228);
        }
        dVar10 = DAT_000ec250;
        if ((local_219 & 1) == 0) {
          dVar10 = DAT_000ec318;
        }
        IVar2 = objc_stub::layer(local_1d8,(ulong)(local_219 & 1));
        objc_stub::setShadowOpacity_(IVar2,(ulong)(uint)(float)dVar10);
        (*(code *)PTR__objc_release_00124188)(IVar2);
        _memset(auStack_278,0,0x40);
        IVar2 = objc_stub::subviews(local_1d8);
        local_358 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar2,auStack_278,auStack_128,0x10);
        if (local_358 != 0) {
          lVar7 = *local_268;
          local_360 = 0;
          do {
            do {
              if (*local_268 - lVar7 != 0) {
                _objc_enumerationMutation(*local_268 - lVar7,IVar2);
              }
              IVar3 = *(ID *)(local_270 + local_360 * 8);
              local_238 = IVar3;
              uVar4 = _objc_opt_class(PTR__OBJC_CLASS___UIStackView_00141718);
              uVar5 = _objc_opt_isKindOfClass(IVar3,uVar4);
              if ((uVar5 & 1) != 0) {
                _memset(auStack_2c0,0,0x40);
                IVar3 = objc_stub::arrangedSubviews(local_238);
                local_3a0 = objc_stub::countByEnumeratingWithState_objects_count_
                                      (IVar3,auStack_2c0,auStack_1a8,0x10);
                if (local_3a0 != 0) {
                  lVar8 = *local_2b0;
                  local_3a8 = 0;
                  do {
                    do {
                      if (*local_2b0 - lVar8 != 0) {
                        _objc_enumerationMutation(*local_2b0 - lVar8,IVar3);
                      }
                      IVar9 = *(ID *)(local_2b8 + local_3a8 * 8);
                      local_280 = IVar9;
                      uVar4 = _objc_opt_class(PTR__OBJC_CLASS___UILabel_001416b0);
                      uVar5 = _objc_opt_isKindOfClass(IVar9,uVar4);
                      IVar9 = local_280;
                      if ((uVar5 & 1) == 0) {
                        uVar4 = _objc_opt_class(PTR__OBJC_CLASS___UIImageView_001417a0);
                        uVar5 = _objc_opt_isKindOfClass(IVar9,uVar4);
                        if ((uVar5 & 1) != 0) {
                          if ((local_219 & 1) == 0) {
                            local_3e0 = local_1c0;
                          }
                          else {
                            local_3e0 = local_1c8;
                          }
                          objc_stub::setTintColor_(local_280,local_3e0);
                        }
                      }
                      else {
                        if ((local_219 & 1) == 0) {
                          local_3d0 = local_1d0;
                        }
                        else {
                          local_3d0 = local_1c8;
                        }
                        objc_stub::setTextColor_(local_280,local_3d0);
                      }
                      local_3a8 = local_3a8 + 1;
                    } while (local_3a8 < local_3a0);
                    local_3a0 = objc_stub::countByEnumeratingWithState_objects_count_
                                          (IVar3,auStack_2c0,auStack_1a8,0x10);
                    local_3a8 = 0;
                  } while (local_3a0 != 0);
                }
                (*(code *)PTR__objc_release_00124188)(IVar3);
              }
              local_360 = local_360 + 1;
            } while (local_360 < local_358);
            local_358 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar2,auStack_278,auStack_128,0x10);
            local_360 = 0;
          } while (local_358 != 0);
        }
        (*(code *)PTR__objc_release_00124188)(IVar2);
        local_300 = local_300 + 1;
      } while (local_300 < local_2f8);
      local_2f8 = objc_stub::countByEnumeratingWithState_objects_count_
                            (self,auStack_218,auStack_a8,0x10);
      local_300 = 0;
    } while (local_2f8 != 0);
  }
  (*(code *)PTR__objc_release_00124188)(self);
  local_1d0 = 0;
  local_1c8 = 0;
  local_1c0 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

