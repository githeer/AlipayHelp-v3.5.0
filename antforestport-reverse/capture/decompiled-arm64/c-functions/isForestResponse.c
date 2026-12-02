
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

byte _isForestResponse(undefined8 param_1)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  bool bVar5;
  bool bVar6;
  bool bVar7;
  bool bVar8;
  byte bVar9;
  undefined8 uVar10;
  ulong uVar11;
  ID self;
  ID IVar12;
  ID self_00;
  ID local_160;
  ID local_130;
  ID local_120;
  ID local_110;
  ID local_100;
  ID local_f0;
  ID local_e0;
  ID local_d0;
  ID local_c0;
  ID local_b0;
  ID local_a0;
  ID local_90;
  ID local_80;
  ID local_70;
  ID local_60;
  bool local_51;
  ID local_50;
  byte local_21;
  
  uVar10 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar11 = _objc_opt_isKindOfClass(param_1,uVar10);
  if ((uVar11 & 1) == 0) {
    local_21 = 0;
  }
  else {
    self = (*(code *)PTR__objc_retain_00124190)(param_1);
    IVar12 = objc_stub::objectForKeyedSubscript_(self,&cf_resData);
    uVar10 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar11 = _objc_opt_isKindOfClass(IVar12,uVar10);
    local_51 = (uVar11 & 1) == 0;
    if (local_51) {
      local_160 = 0;
    }
    else {
      local_160 = objc_stub::objectForKeyedSubscript_(self,&cf_resData);
      local_50 = local_160;
    }
    local_51 = !local_51;
    self_00 = (*(code *)PTR__objc_retain_00124190)(local_160);
    if (local_51) {
      (*(code *)PTR__objc_release_00124188)(local_50);
    }
    (*(code *)PTR__objc_release_00124188)(IVar12);
    IVar12 = objc_stub::objectForKeyedSubscript_(self,&cf_bubbles);
    bVar3 = false;
    bVar2 = false;
    bVar1 = false;
    bVar7 = true;
    if (IVar12 == 0) {
      local_60 = objc_stub::objectForKeyedSubscript_(self,&cf_wateringBubbles);
      bVar3 = true;
      bVar7 = true;
      if (local_60 == 0) {
        local_70 = objc_stub::objectForKeyedSubscript_(self_00,&cf_bubbles);
        bVar2 = true;
        bVar7 = true;
        if (local_70 == 0) {
          local_80 = objc_stub::objectForKeyedSubscript_(self_00,&cf_wateringBubbles);
          bVar1 = true;
          bVar7 = local_80 != 0;
        }
      }
    }
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_80);
    }
    if (bVar2) {
      (*(code *)PTR__objc_release_00124188)(local_70);
    }
    if (bVar3) {
      (*(code *)PTR__objc_release_00124188)(local_60);
    }
    (*(code *)PTR__objc_release_00124188)(IVar12);
    IVar12 = objc_stub::objectForKeyedSubscript_(self,&cf_userBaseInfo);
    bVar6 = false;
    bVar5 = false;
    bVar4 = false;
    bVar3 = false;
    bVar2 = false;
    bVar1 = false;
    bVar8 = true;
    if (IVar12 == 0) {
      local_90 = objc_stub::objectForKeyedSubscript_(self,&cf_loginUserBaseInfo);
      bVar6 = true;
      bVar8 = true;
      if (local_90 == 0) {
        local_a0 = objc_stub::objectForKeyedSubscript_(self,&cf_userEnergy);
        bVar5 = true;
        bVar8 = true;
        if (local_a0 == 0) {
          local_b0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_userBaseInfo);
          bVar4 = true;
          bVar8 = true;
          if (local_b0 == 0) {
            local_c0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_loginUserBaseInfo);
            bVar3 = true;
            bVar8 = true;
            if (local_c0 == 0) {
              local_d0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_userEnergy);
              bVar2 = true;
              bVar8 = true;
              if (local_d0 == 0) {
                local_e0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_combineHandlerVOMap);
                bVar1 = true;
                bVar8 = local_e0 != 0;
              }
            }
          }
        }
      }
    }
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_e0);
    }
    if (bVar2) {
      (*(code *)PTR__objc_release_00124188)(local_d0);
    }
    if (bVar3) {
      (*(code *)PTR__objc_release_00124188)(local_c0);
    }
    if (bVar4) {
      (*(code *)PTR__objc_release_00124188)(local_b0);
    }
    if (bVar5) {
      (*(code *)PTR__objc_release_00124188)(local_a0);
    }
    if (bVar6) {
      (*(code *)PTR__objc_release_00124188)(local_90);
    }
    (*(code *)PTR__objc_release_00124188)(IVar12);
    bVar9 = _isPkOrPvpOrLeaderboardResponse(param_1);
    bVar5 = false;
    bVar4 = false;
    bVar3 = false;
    bVar2 = false;
    bVar1 = false;
    if ((!bVar7) || (local_21 = 1, !bVar8)) {
      local_f0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_totalDatas);
      bVar5 = true;
      local_21 = 1;
      if (local_f0 == 0) {
        local_100 = objc_stub::objectForKeyedSubscript_(self_00,&cf_friendRanking);
        bVar4 = true;
        local_21 = 1;
        if (local_100 == 0) {
          local_110 = objc_stub::objectForKeyedSubscript_(self_00,&cf_myself);
          bVar3 = true;
          local_21 = 1;
          if (local_110 == 0) {
            local_120 = objc_stub::objectForKeyedSubscript_(self_00,&cf_friendId);
            bVar2 = true;
            local_21 = 1;
            if (local_120 == 0) {
              local_130 = objc_stub::objectForKeyedSubscript_(self_00,&cf_combineHandlerVOMap);
              bVar1 = true;
              local_21 = 1;
              if (local_130 == 0) {
                local_21 = bVar9;
              }
            }
          }
        }
      }
    }
    local_21 = local_21 & 1;
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_130);
    }
    if (bVar2) {
      (*(code *)PTR__objc_release_00124188)(local_120);
    }
    if (bVar3) {
      (*(code *)PTR__objc_release_00124188)(local_110);
    }
    if (bVar4) {
      (*(code *)PTR__objc_release_00124188)(local_100);
    }
    if (bVar5) {
      (*(code *)PTR__objc_release_00124188)(local_f0);
    }
  }
  return local_21;
}

