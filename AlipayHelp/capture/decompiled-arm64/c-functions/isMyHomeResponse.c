
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

byte _isMyHomeResponse(undefined8 param_1,ID param_2)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  bool bVar5;
  bool bVar6;
  bool bVar7;
  bool bVar8;
  undefined8 uVar9;
  ulong uVar10;
  ID IVar11;
  ID IVar12;
  ID IVar13;
  ID IVar14;
  ID IVar15;
  byte local_258;
  ID local_250;
  ID local_238;
  ID local_228;
  ID local_218;
  uint local_1dc;
  ID local_1d8;
  undefined8 local_1c0;
  ID local_190;
  ID local_180;
  bool local_171;
  ID local_170;
  bool local_161;
  ID local_160;
  bool local_151;
  ID local_150;
  ID local_140;
  ID local_130;
  ID local_120;
  ID local_110;
  ID local_100;
  ID local_f0;
  ID local_e0;
  ID local_d0;
  ID local_b8;
  ID local_a8;
  ID local_98;
  ID local_88;
  ID local_78;
  bool local_59;
  ID local_58;
  byte local_21;
  
  uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar10 = _objc_opt_isKindOfClass(param_1,uVar9);
  if ((uVar10 & 1) == 0) {
    local_1c0 = 0;
  }
  else {
    local_1c0 = param_1;
  }
  IVar11 = (*(code *)PTR__objc_retain_00124190)(local_1c0);
  if (IVar11 == 0) {
    local_21 = 0;
  }
  else {
    IVar12 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_resData);
    uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar10 = _objc_opt_isKindOfClass(IVar12,uVar9);
    local_59 = (uVar10 & 1) == 0;
    if (local_59) {
      local_1d8 = IVar11;
    }
    else {
      local_58 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_resData);
      local_1d8 = local_58;
    }
    local_59 = !local_59;
    IVar13 = (*(code *)PTR__objc_retain_00124190)(local_1d8);
    if (local_59) {
      (*(code *)PTR__objc_release_00124188)(local_58);
    }
    (*(code *)PTR__objc_release_00124188)(IVar12);
    uVar10 = _isPkOrPvpOrLeaderboardResponse(param_1);
    if ((uVar10 & 1) == 0) {
      IVar12 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_nextAction);
      IVar14 = objc_stub::isEqualToString_(IVar12,&cf_Friend);
      local_1dc = 1;
      if ((IVar14 & 1) == 0) {
        IVar14 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_nextAction);
        IVar15 = objc_stub::isEqualToString_(IVar14,&cf_Friend);
        local_1dc = (uint)IVar15;
        (*(code *)PTR__objc_release_00124188)(IVar14);
      }
      (*(code *)PTR__objc_release_00124188)(IVar12);
      if ((local_1dc & 1) == 0) {
        IVar12 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_userEnergy);
        bVar5 = false;
        bVar4 = false;
        bVar3 = false;
        bVar1 = false;
        bVar2 = false;
        bVar8 = true;
        if (IVar12 == 0) {
          local_78 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_userEnergy);
          bVar5 = true;
          bVar8 = true;
          if (local_78 == 0) {
            local_88 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_bubbles);
            bVar4 = true;
            bVar8 = true;
            if (local_88 == 0) {
              local_98 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_bubbles);
              bVar3 = true;
              bVar8 = true;
              if (local_98 == 0) {
                local_a8 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_wateringBubbles);
                bVar1 = true;
                bVar8 = true;
                if (local_a8 == 0) {
                  local_b8 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_wateringBubbles);
                  bVar2 = true;
                  bVar8 = local_b8 != 0;
                }
              }
            }
          }
        }
        if (bVar2) {
          (*(code *)PTR__objc_release_00124188)(local_b8);
        }
        if (bVar1) {
          (*(code *)PTR__objc_release_00124188)(local_a8);
        }
        if (bVar3) {
          (*(code *)PTR__objc_release_00124188)(local_98);
        }
        if (bVar4) {
          (*(code *)PTR__objc_release_00124188)(local_88);
        }
        if (bVar5) {
          (*(code *)PTR__objc_release_00124188)(local_78);
        }
        (*(code *)PTR__objc_release_00124188)(IVar12);
        if (bVar8) {
          IVar12 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_userBaseInfo);
          uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
          uVar10 = _objc_opt_isKindOfClass(IVar12,uVar9);
          bVar7 = false;
          bVar6 = false;
          bVar8 = false;
          bVar5 = false;
          bVar4 = false;
          bVar3 = false;
          bVar2 = false;
          bVar1 = false;
          local_151 = false;
          local_161 = false;
          local_171 = false;
          if ((uVar10 & 1) == 0) {
            local_e0 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_userBaseInfo);
            bVar6 = true;
            uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
            uVar10 = _objc_opt_isKindOfClass(local_e0,uVar9);
            if ((uVar10 & 1) == 0) {
              local_100 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_loginUserBaseInfo);
              bVar5 = true;
              uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
              uVar10 = _objc_opt_isKindOfClass(local_100,uVar9);
              if ((uVar10 & 1) == 0) {
                local_120 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_combineHandlerVOMap);
                bVar3 = true;
                local_130 = objc_stub::objectForKeyedSubscript_(local_120,&cf_userInfo);
                bVar2 = true;
                local_140 = objc_stub::objectForKeyedSubscript_(local_130,&cf_userBaseInfo);
                bVar1 = true;
                uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                uVar10 = _objc_opt_isKindOfClass(local_140,uVar9);
                local_151 = (uVar10 & 1) == 0;
                if (local_151) {
                  local_250 = 0;
                }
                else {
                  local_150 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_combineHandlerVOMap);
                  local_160 = objc_stub::objectForKeyedSubscript_(local_150,&cf_userInfo);
                  local_250 = objc_stub::objectForKeyedSubscript_(local_160,&cf_userBaseInfo);
                  local_170 = local_250;
                }
                local_161 = !local_151;
                local_171 = !local_151;
                local_151 = !local_151;
                local_238 = local_250;
              }
              else {
                local_238 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_loginUserBaseInfo);
                bVar4 = true;
                local_110 = local_238;
              }
              local_228 = local_238;
            }
            else {
              local_228 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_userBaseInfo);
              bVar8 = true;
              local_f0 = local_228;
            }
            local_218 = local_228;
          }
          else {
            local_218 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_userBaseInfo);
            bVar7 = true;
            local_d0 = local_218;
          }
          IVar11 = (*(code *)PTR__objc_retain_00124190)(local_218);
          if (local_171) {
            (*(code *)PTR__objc_release_00124188)(local_170);
          }
          if (local_161) {
            (*(code *)PTR__objc_release_00124188)(local_160);
          }
          if (local_151) {
            (*(code *)PTR__objc_release_00124188)(local_150);
          }
          if (bVar1) {
            (*(code *)PTR__objc_release_00124188)(local_140);
          }
          if (bVar2) {
            (*(code *)PTR__objc_release_00124188)(local_130);
          }
          if (bVar3) {
            (*(code *)PTR__objc_release_00124188)(local_120);
          }
          if (bVar4) {
            (*(code *)PTR__objc_release_00124188)(local_110);
          }
          if (bVar5) {
            (*(code *)PTR__objc_release_00124188)(local_100);
          }
          if (bVar8) {
            (*(code *)PTR__objc_release_00124188)(local_f0);
          }
          if (bVar6) {
            (*(code *)PTR__objc_release_00124188)(local_e0);
          }
          if (bVar7) {
            (*(code *)PTR__objc_release_00124188)(local_d0);
          }
          (*(code *)PTR__objc_release_00124188)(IVar12);
          IVar12 = objc_stub::myUserId(param_2);
          IVar13 = objc_stub::length(IVar12);
          local_258 = 0;
          if (IVar13 != 0) {
            local_180 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_userId);
            local_190 = objc_stub::myUserId(param_2);
            IVar11 = objc_stub::isEqualToString_(local_180);
            local_258 = (byte)IVar11;
          }
          local_21 = local_258 & 1;
          if (IVar13 != 0) {
            (*(code *)PTR__objc_release_00124188)(local_190);
            (*(code *)PTR__objc_release_00124188)(local_180);
          }
          (*(code *)PTR__objc_release_00124188)(IVar12);
        }
        else {
          local_21 = 0;
        }
      }
      else {
        local_21 = 0;
      }
    }
    else {
      local_21 = 0;
    }
  }
  return local_21;
}

