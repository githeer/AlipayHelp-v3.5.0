
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

ID _extractTaskBrowseSeconds(ID param_1,ID param_2,cfstringStruct *param_3)

{
  bool bVar1;
  undefined *self;
  bool bVar2;
  uint uVar3;
  undefined8 uVar4;
  ulong uVar5;
  cfstringStruct *pcVar6;
  ID IVar7;
  ID IVar8;
  ID IVar9;
  ID IVar10;
  undefined8 extraout_x1;
  long lVar11;
  long lVar12;
  uint local_71c;
  ID local_718;
  ID local_6f8;
  ID local_6e8;
  ID local_650;
  ulong local_540;
  ulong local_538;
  uint local_4c4;
  cfstringStruct *local_418;
  cfstringStruct *local_400;
  uint local_3d4;
  cfstringStruct *local_3d0;
  cfstringStruct *local_3b8;
  uint local_38c;
  cfstringStruct *local_388;
  cfstringStruct *local_378;
  cfstringStruct *local_358;
  ID local_320;
  ID local_2f8;
  ulong local_2c8;
  ID local_2a8;
  ID local_2a0;
  ID local_290;
  undefined1 auStack_1e0 [8];
  long local_1d8;
  long *local_1d0;
  ID local_1a0;
  ID local_198;
  byte local_189;
  ID local_188;
  ID local_180;
  char local_171;
  cfstringStruct *local_170;
  byte local_161;
  ID local_160;
  byte local_151;
  ID local_150;
  char local_141;
  cfstringStruct *local_140;
  byte local_131;
  ID local_130;
  byte local_121;
  ID local_120;
  char local_111;
  cfstringStruct *local_110;
  cfstringStruct *local_108;
  ID local_100;
  cfstringStruct *local_f8;
  ID local_f0;
  ID local_e8;
  ID local_e0;
  undefined **local_d8;
  undefined8 *local_d0;
  ID local_c8;
  undefined8 local_c0;
  undefined8 local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  if (param_3 == (cfstringStruct *)0x0) {
    local_358 = &cf___;
  }
  else {
    local_358 = param_3;
  }
  local_f8 = param_3;
  local_f0 = param_2;
  local_e8 = param_1;
  local_100 = (*(code *)PTR__objc_retain_00124190)(local_358);
  local_108 = (cfstringStruct *)(*(code *)PTR__objc_retain_00124190)(&cf___);
  IVar7 = local_e8;
  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
  if ((uVar5 & 1) != 0) {
    pcVar6 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskType);
    local_111 = '\0';
    if (pcVar6 == (cfstringStruct *)0x0) {
      local_110 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskId);
      local_111 = '\x01';
      if (local_110 == (cfstringStruct *)0x0) {
        local_388 = &cf___;
      }
      else {
        local_388 = local_110;
      }
      local_378 = local_388;
    }
    else {
      local_378 = pcVar6;
    }
    local_108 = local_378;
    if (local_111 != '\0') {
      (*(code *)PTR__objc_release_00124188)(local_110);
    }
    (*(code *)PTR__objc_release_00124188)(pcVar6);
    IVar7 = objc_stub::length((ID)local_108);
    local_121 = 0;
    local_38c = 0;
    if (IVar7 == 0) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskBaseInfo);
      local_121 = 1;
      local_120 = IVar7;
      uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      local_38c = _objc_opt_isKindOfClass(IVar7,uVar4);
    }
    if ((local_121 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_120);
    }
    if ((local_38c & 1) != 0) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskBaseInfo);
      pcVar6 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar7,&cf_taskType);
      local_131 = 0;
      local_141 = '\0';
      if (pcVar6 == (cfstringStruct *)0x0) {
        local_130 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskBaseInfo);
        local_131 = 1;
        local_140 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_130,&cf_taskId);
        local_141 = '\x01';
        if (local_140 == (cfstringStruct *)0x0) {
          local_3d0 = &cf___;
        }
        else {
          local_3d0 = local_140;
        }
        local_3b8 = local_3d0;
      }
      else {
        local_3b8 = pcVar6;
      }
      local_108 = local_3b8;
      if (local_141 != '\0') {
        (*(code *)PTR__objc_release_00124188)(local_140);
      }
      if ((local_131 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_130);
      }
      (*(code *)PTR__objc_release_00124188)(pcVar6);
      (*(code *)PTR__objc_release_00124188)(IVar7);
    }
    IVar7 = objc_stub::length((ID)local_108);
    local_151 = 0;
    local_3d4 = 0;
    if (IVar7 == 0) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taobaoTaskParams);
      local_151 = 1;
      local_150 = IVar7;
      uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      local_3d4 = _objc_opt_isKindOfClass(IVar7,uVar4);
    }
    if ((local_151 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_150);
    }
    if ((local_3d4 & 1) != 0) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taobaoTaskParams);
      pcVar6 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar7,&cf_deliveryId);
      local_161 = 0;
      local_171 = '\0';
      if (pcVar6 == (cfstringStruct *)0x0) {
        local_160 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taobaoTaskParams);
        local_161 = 1;
        local_170 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_160,&cf_implId);
        local_171 = '\x01';
        if (local_170 == (cfstringStruct *)0x0) {
          local_418 = &cf___;
        }
        else {
          local_418 = local_170;
        }
        local_400 = local_418;
      }
      else {
        local_400 = pcVar6;
      }
      local_108 = local_400;
      if (local_171 != '\0') {
        (*(code *)PTR__objc_release_00124188)(local_170);
      }
      if ((local_161 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_160);
      }
      (*(code *)PTR__objc_release_00124188)(pcVar6);
      (*(code *)PTR__objc_release_00124188)(IVar7);
    }
  }
  local_180 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  IVar7 = objc_stub::length((ID)local_f8);
  if (IVar7 != 0) {
    objc_stub::addObject_(local_180,local_f8);
  }
  IVar7 = local_f0;
  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
  if ((uVar5 & 1) != 0) {
    IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskContent);
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
    (*(code *)PTR__objc_release_00124188)(IVar7);
    IVar7 = local_180;
    if ((uVar3 & 1) != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskContent);
      objc_stub::addObject_(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskDesc);
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
    (*(code *)PTR__objc_release_00124188)(IVar7);
    IVar7 = local_180;
    if ((uVar3 & 1) != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskDesc);
      objc_stub::addObject_(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_subTitle);
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
    (*(code *)PTR__objc_release_00124188)(IVar7);
    IVar7 = local_180;
    if ((uVar3 & 1) != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_subTitle);
      objc_stub::addObject_(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_desc);
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
    (*(code *)PTR__objc_release_00124188)(IVar7);
    IVar7 = local_180;
    if ((uVar3 & 1) != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_desc);
      objc_stub::addObject_(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_awardTitle);
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
    (*(code *)PTR__objc_release_00124188)(IVar7);
    IVar7 = local_180;
    if ((uVar3 & 1) != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_awardTitle);
      objc_stub::addObject_(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
  }
  IVar7 = local_e8;
  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
  local_189 = 0;
  local_4c4 = 0;
  if ((uVar5 & 1) != 0) {
    IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskDisplayConfig);
    local_189 = 1;
    local_188 = IVar7;
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    local_4c4 = _objc_opt_isKindOfClass(IVar7,uVar4);
  }
  if ((local_189 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_188);
  }
  if ((local_4c4 & 1) != 0) {
    local_198 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskDisplayConfig);
    IVar7 = objc_stub::objectForKeyedSubscript_(local_198,&cf_desc);
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
    (*(code *)PTR__objc_release_00124188)(IVar7);
    IVar7 = local_180;
    if ((uVar3 & 1) != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_198,&cf_desc);
      objc_stub::addObject_(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    IVar7 = objc_stub::objectForKeyedSubscript_(local_198,&cf_title);
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
    (*(code *)PTR__objc_release_00124188)(IVar7);
    IVar7 = local_180;
    if ((uVar3 & 1) != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_198,&cf_title);
      objc_stub::addObject_(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    local_198 = 0;
  }
  local_d0 = &_extractTaskBrowseSeconds_onceToken;
  local_d8 = &___block_literal_global_3689;
  if (_extractTaskBrowseSeconds_onceToken + 1 != 0) {
    _dispatch_once(_extractTaskBrowseSeconds_onceToken + 1,&_extractTaskBrowseSeconds_onceToken,
                   &___block_literal_global_3689);
  }
  local_d8 = (undefined **)0x0;
  _memset(auStack_1e0,0,0x40);
  IVar7 = (*(code *)PTR__objc_retain_00124190)(local_180);
  local_538 = objc_stub::countByEnumeratingWithState_objects_count_
                        (IVar7,auStack_1e0,auStack_a8,0x10);
  if (local_538 != 0) {
    lVar11 = *local_1d0;
    local_540 = 0;
    do {
      do {
        if (*local_1d0 - lVar11 != 0) {
          _objc_enumerationMutation(*local_1d0 - lVar11,IVar7);
        }
        local_1a0 = *(ID *)(local_1d8 + local_540 * 8);
        IVar9 = objc_stub::length(local_1a0);
        IVar10 = local_1a0;
        IVar8 = _extractTaskBrowseSeconds_timeRegex;
        if (IVar9 != 0) {
          local_c8 = objc_stub::length(local_1a0);
          local_c0 = 0;
          local_b8 = 0;
          local_b0 = local_c8;
          IVar8 = objc_stub::firstMatchInString_options_range_(IVar8,IVar10,0,0,local_c8);
          lVar12 = 0;
          if (IVar8 == 0) {
LAB_0008ac5c:
            IVar8 = objc_stub::containsString_(local_1a0,lVar12,&cf_1);
            if (((IVar8 & 1) == 0) &&
               (IVar8 = objc_stub::containsString_(local_1a0,&cf___), (IVar8 & 1) == 0)) {
              bVar2 = false;
            }
            else {
              local_e0 = 0x3c;
              bVar2 = true;
            }
          }
          else {
            IVar9 = objc_stub::numberOfRanges(IVar8);
            IVar10 = local_1a0;
            lVar12 = IVar9 - 1;
            if (IVar9 == 0 || lVar12 == 0) goto LAB_0008ac5c;
            IVar8 = objc_stub::rangeAtIndex_(IVar8,1);
            IVar8 = objc_stub::substringWithRange_(IVar10,IVar8,extraout_x1);
            IVar8 = objc_stub::integerValue(IVar8);
            if (((long)IVar8 < 1) || (0x78 < (long)IVar8)) {
              bVar2 = false;
            }
            else {
              bVar2 = true;
              local_e0 = IVar8;
            }
            if (!bVar2) {
              lVar12 = 0;
              goto LAB_0008ac5c;
            }
          }
          bVar1 = true;
          if (bVar2) goto LAB_0008ad24;
        }
        local_540 = local_540 + 1;
      } while (local_540 < local_538);
      local_538 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar7,auStack_1e0,auStack_a8,0x10);
      local_540 = 0;
    } while (local_538 != 0);
  }
  bVar1 = false;
LAB_0008ad24:
  (*(code *)PTR__objc_release_00124188)(IVar7);
  IVar7 = local_f0;
  if (bVar1) goto LAB_0008c194;
  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
  if ((uVar5 & 1) != 0) {
    IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseSeconds);
    bVar2 = false;
    if (IVar7 != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseSeconds);
      IVar10 = objc_stub::integerValue(IVar8);
      bVar2 = 0 < (long)IVar10;
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar7);
    if (bVar2) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseSeconds);
      local_e0 = objc_stub::integerValue(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      goto LAB_0008c194;
    }
    IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseTime);
    bVar2 = false;
    if (IVar7 != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseTime);
      IVar10 = objc_stub::integerValue(IVar8);
      bVar2 = 0 < (long)IVar10;
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar7);
    if (bVar2) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseTime);
      local_e0 = objc_stub::integerValue(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      goto LAB_0008c194;
    }
    IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_staySeconds);
    bVar2 = false;
    if (IVar7 != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_staySeconds);
      IVar10 = objc_stub::integerValue(IVar8);
      bVar2 = 0 < (long)IVar10;
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar7);
    if (bVar2) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_staySeconds);
      local_e0 = objc_stub::integerValue(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      goto LAB_0008c194;
    }
    IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_stayTime);
    bVar2 = false;
    if (IVar7 != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_stayTime);
      IVar10 = objc_stub::integerValue(IVar8);
      bVar2 = 0 < (long)IVar10;
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar7);
    if (bVar2) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_stayTime);
      local_e0 = objc_stub::integerValue(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      goto LAB_0008c194;
    }
    IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_duration);
    bVar2 = false;
    if (IVar7 != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_duration);
      IVar10 = objc_stub::integerValue(IVar8);
      bVar2 = 0 < (long)IVar10;
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar7);
    if (bVar2) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_duration);
      local_e0 = objc_stub::integerValue(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      goto LAB_0008c194;
    }
  }
  IVar7 = local_e8;
  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
  if ((uVar5 & 1) != 0) {
    IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_browseSeconds);
    bVar2 = false;
    if (IVar7 != 0) {
      IVar8 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_browseSeconds);
      IVar10 = objc_stub::integerValue(IVar8);
      bVar2 = 0 < (long)IVar10;
      (*(code *)PTR__objc_release_00124188)(IVar8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar7);
    if (bVar2) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_browseSeconds);
      local_e0 = objc_stub::integerValue(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      goto LAB_0008c194;
    }
  }
  IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_prodPlayParam);
  if (IVar7 == 0) {
    local_650 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_prodPlayParam);
    local_290 = local_650;
  }
  else {
    local_650 = IVar7;
  }
  IVar8 = (*(code *)PTR__objc_retain_00124190)(local_650);
  if (IVar7 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_290);
  }
  (*(code *)PTR__objc_release_00124188)(IVar7);
  local_2a0 = 0;
  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
  uVar5 = _objc_opt_isKindOfClass(IVar8,uVar4);
  self = PTR__OBJC_CLASS___NSJSONSerialization_001418c8;
  if ((uVar5 & 1) == 0) {
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar5 = _objc_opt_isKindOfClass(IVar8,uVar4);
    if ((uVar5 & 1) != 0) {
      local_2a0 = IVar8;
    }
  }
  else {
    IVar7 = objc_stub::dataUsingEncoding_(IVar8,4);
    local_2a0 = NSJSONSerialization::JSONObjectWithData_options_error_((ID)self,IVar7,0,0);
    (*(code *)PTR__objc_release_00124188)(0);
    (*(code *)PTR__objc_release_00124188)(IVar7);
  }
  local_2a8 = 0;
  IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskRights);
  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
  (*(code *)PTR__objc_release_00124188)(IVar7);
  if ((uVar3 & 1) != 0) {
    IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskRights);
    IVar8 = objc_stub::objectForKeyedSubscript_(IVar7,&cf_rightsTimes);
    local_2a8 = objc_stub::integerValue(IVar8);
    (*(code *)PTR__objc_release_00124188)(IVar8);
    (*(code *)PTR__objc_release_00124188)(IVar7);
  }
  bVar2 = false;
  if ((long)local_2a8 < 1) {
    IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_rightsTimes);
    bVar2 = IVar7 != 0;
    (*(code *)PTR__objc_release_00124188)(IVar7);
  }
  if (bVar2) {
    IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_rightsTimes);
    local_2a8 = objc_stub::integerValue(IVar7);
    (*(code *)PTR__objc_release_00124188)(IVar7);
  }
  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar5 = _objc_opt_isKindOfClass(local_2a0,uVar4);
  if ((uVar5 & 1) != 0) {
    IVar7 = objc_stub::objectForKeyedSubscript_(local_2a0,&cf_miniGameMultiVisitFloatBallConfigList)
    ;
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
    uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
    if (((uVar5 & 1) == 0) || (IVar8 = objc_stub::count(IVar7), IVar8 == 0)) {
LAB_0008ba08:
      bVar2 = false;
    }
    else {
      local_2c8 = local_2a8;
      if ((long)local_2a8 < 0) {
        local_2c8 = 0;
      }
      IVar8 = objc_stub::count(IVar7);
      if (IVar8 <= local_2c8) {
        IVar8 = objc_stub::count(IVar7,local_2c8 - IVar8);
        local_2c8 = IVar8 - 1;
      }
      IVar7 = objc_stub::objectAtIndexedSubscript_(IVar7,local_2c8);
      uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
      bVar2 = false;
      if ((uVar5 & 1) != 0) {
        IVar8 = objc_stub::objectForKeyedSubscript_(IVar7,&cf_timeCount);
        bVar2 = IVar8 != 0;
        (*(code *)PTR__objc_release_00124188)(IVar8);
      }
      if (bVar2) {
        IVar7 = objc_stub::objectForKeyedSubscript_(IVar7,&cf_timeCount);
        local_6e8 = objc_stub::integerValue(IVar7);
        (*(code *)PTR__objc_release_00124188)(IVar7);
        if ((long)local_6e8 < 1) goto LAB_0008b9e4;
        if (0x41 < (long)local_6e8) {
          local_6e8 = 0x41;
        }
        local_e0 = local_6e8;
        bVar2 = true;
      }
      else {
LAB_0008b9e4:
        bVar2 = false;
      }
      if (!bVar2) goto LAB_0008ba08;
    }
    if (bVar2) goto LAB_0008c194;
  }
  IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_floatBallConfig);
  if (IVar7 == 0) {
    local_6f8 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_floatBallConfig);
    local_2f8 = local_6f8;
  }
  else {
    local_6f8 = IVar7;
  }
  IVar8 = (*(code *)PTR__objc_retain_00124190)(local_6f8);
  if (IVar7 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_2f8);
  }
  (*(code *)PTR__objc_release_00124188)(IVar7);
  uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar5 = _objc_opt_isKindOfClass(IVar8,uVar4);
  if ((uVar5 & 1) != 0) {
    IVar7 = objc_stub::objectForKeyedSubscript_(IVar8,&cf_floatBallDuration);
    local_718 = objc_stub::integerValue(IVar7);
    (*(code *)PTR__objc_release_00124188)(IVar7);
    if (0 < (long)local_718) {
      if (0x41 < (long)local_718) {
        local_718 = 0x41;
      }
      local_e0 = local_718;
      goto LAB_0008c194;
    }
  }
  IVar7 = objc_stub::uppercaseString((ID)local_108);
  IVar8 = objc_stub::containsString_(IVar7,&cf_FLOATBALL);
  bVar2 = false;
  local_71c = 1;
  if ((IVar8 & 1) == 0) {
    IVar8 = objc_stub::containsString_(IVar7,&cf_NCLY);
    local_71c = 1;
    if ((IVar8 & 1) == 0) {
      local_320 = objc_stub::objectForKey_(local_e8,&cf_actionType);
      bVar2 = true;
      IVar8 = objc_stub::isEqualToString_(local_320,&cf_MULTI_STAGE);
      local_71c = (uint)IVar8;
    }
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_320);
  }
  if ((local_71c & 1) == 0) {
    IVar8 = objc_stub::containsString_(local_100,&cf_VNLu);
    if (((IVar8 & 1) == 0) &&
       (IVar8 = objc_stub::containsString_(local_100,&cf_bvVNLu), (IVar8 & 1) == 0)) {
      IVar8 = objc_stub::containsString_(local_100,&cf_s8nb);
      if (((IVar8 & 1) == 0) &&
         ((IVar8 = objc_stub::containsString_(local_100,&cf__8nb), (IVar8 & 1) == 0 &&
          (IVar8 = objc_stub::containsString_((ID)local_108,&cf_GAME), (IVar8 & 1) == 0)))) {
        IVar8 = objc_stub::containsString_(local_100,&cf_TP8_);
        if (((IVar8 & 1) == 0) &&
           (IVar8 = objc_stub::containsString_((ID)local_108,&cf_JSKP), (IVar8 & 1) == 0)) {
          IVar8 = objc_stub::uppercaseString(local_100);
          IVar10 = objc_stub::containsString_(IVar7,&cf_TAOBAO);
          if (((((IVar10 & 1) == 0) &&
               (IVar10 = objc_stub::containsString_(IVar7,&cf_TB_), (IVar10 & 1) == 0)) &&
              (IVar10 = objc_stub::containsString_(IVar7,&cf_TB), (IVar10 & 1) == 0)) &&
             (((IVar10 = objc_stub::containsString_(IVar8,&cf_m_), (IVar10 & 1) == 0 &&
               (IVar10 = objc_stub::containsString_(IVar8,&cf_Sm_), (IVar10 & 1) == 0)) &&
              ((IVar10 = objc_stub::containsString_(IVar7,&cf_QIANDAO), (IVar10 & 1) == 0 &&
               (IVar10 = objc_stub::containsString_(IVar8,&cf___0R_S), (IVar10 & 1) == 0)))))) {
            IVar10 = objc_stub::containsString_(IVar7,&cf_XIANYU);
            if (((((IVar10 & 1) == 0) &&
                 (IVar10 = objc_stub::containsString_(IVar7,&cf_BBNC), (IVar10 & 1) == 0)) &&
                (IVar10 = objc_stub::containsString_(IVar7,&cf_SHENQIYUTANG), (IVar10 & 1) == 0)) &&
               ((((((((IVar10 = objc_stub::containsString_(IVar7,&cf_SQYT), (IVar10 & 1) == 0 &&
                      (IVar7 = objc_stub::containsString_(IVar7,&cf_XLIGHT), (IVar7 & 1) == 0)) &&
                     (IVar7 = objc_stub::containsString_(IVar8,&cf_UC), (IVar7 & 1) == 0)) &&
                    ((IVar7 = objc_stub::containsString_(IVar8,&cf_Q_W), (IVar7 & 1) == 0 &&
                     (IVar7 = objc_stub::containsString_(IVar8,&cf_e), (IVar7 & 1) == 0)))) &&
                   ((IVar7 = objc_stub::containsString_(IVar8,&cfstringStruct_001348f8),
                    (IVar7 & 1) == 0 &&
                    ((IVar7 = objc_stub::containsString_(IVar8,&cf__), (IVar7 & 1) == 0 &&
                     (IVar7 = objc_stub::containsString_(IVar8,&cf__s), (IVar7 & 1) == 0)))))) &&
                  (IVar7 = objc_stub::containsString_(IVar8,&cf__), (IVar7 & 1) == 0)) &&
                 (((IVar7 = objc_stub::containsString_(IVar8,&cf__), (IVar7 & 1) == 0 &&
                   (IVar7 = objc_stub::containsString_(IVar8,&cf__XX), (IVar7 & 1) == 0)) &&
                  (IVar7 = objc_stub::containsString_(IVar8,&cf_format_s_), (IVar7 & 1) == 0)))) &&
                (IVar7 = objc_stub::containsString_(IVar8,&cf_Sww), (IVar7 & 1) == 0)))) {
              local_e0 = 0;
            }
            else {
              local_e0 = 2;
            }
          }
          else {
            local_e0 = 6;
          }
        }
        else {
          local_e0 = 0xf;
        }
      }
      else {
        local_e0 = 0x1e;
      }
    }
    else {
      local_e0 = 0x1e;
    }
  }
  else if ((long)local_2a8 < 3) {
    local_e0 = 0xf;
  }
  else if (local_2a8 == 3) {
    local_e0 = 0x1e;
  }
  else if (((long)local_2a8 < 4) || (6 < (long)local_2a8)) {
    if ((long)local_2a8 < 7) {
      local_e0 = 0xf;
    }
    else {
      local_e0 = 0x41;
    }
  }
  else {
    local_e0 = 0x3c;
  }
LAB_0008c194:
  local_180 = 0;
  local_108 = (cfstringStruct *)0x0;
  local_100 = 0;
  local_f8 = (cfstringStruct *)0x0;
  local_f0 = 0;
  local_e8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_e0;
}

