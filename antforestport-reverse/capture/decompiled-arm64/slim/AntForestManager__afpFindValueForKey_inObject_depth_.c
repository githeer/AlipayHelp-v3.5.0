ID AntForestManager::afpFindValueForKey_inObject_depth_
             (ID param_1,SEL param_2,ID param_3,ID param_4,int param_5)
{
  local_154 = param_5;
  local_140 = param_2;
  local_138 = param_1;
  if ((3 < (int)param_5) || (param_4 == 0)) {
    local_158 = 1;
    goto LAB_000626a8;
  }
  local_150 = param_4;
  local_148 = param_3;
  uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar3 = _objc_opt_isKindOfClass(param_4,uVar2);
  IVar4 = local_150;
  if ((uVar3 & 1) == 0) {
    uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
    uVar3 = _objc_opt_isKindOfClass(IVar4,uVar2);
    if ((uVar3 & 1) != 0) {
      _memset(auStack_200,0,0x40);
      local_2b0 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar4,auStack_200,auStack_128,0x10);
      if (local_2b0 != 0) {
        lVar7 = *local_1f0;
        do {
          do {
            if (*local_1f0 - lVar7 != 0) {
              _objc_enumerationMutation(*local_1f0 - lVar7,IVar4);
            }
            local_1c0 = *(undefined8 *)(local_1f8 + local_2b8 * 8);
            IVar6 = objc_stub::afpFindValueForKey_inObject_depth_
                              (local_138,local_148,local_1c0,(ulong)(local_154 + 1));
            if (IVar6 != 0) {
            }
            local_158 = (uint)(IVar6 != 0);
            if (local_158 != 0) goto LAB_00062670;
            local_2b8 = local_2b8 + 1;
          } while (local_2b8 < local_2b0);
          local_2b0 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar4,auStack_200,auStack_128,0x10);
        } while (local_2b0 != 0);
      }
LAB_00062670:
      goto joined_r0x00062684;
    }
  }
  else {
    local_168 = objc_stub::objectForKeyedSubscript_(local_160,local_148);
    if (local_168 == 0) {
      _memset(auStack_1b0,0,0x40);
      IVar4 = objc_stub::allKeys(local_160);
      local_248 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar4,auStack_1b0,auStack_a8,0x10);
      if (local_248 != 0) {
        lVar7 = *local_1a0;
        do {
          do {
            if (*local_1a0 - lVar7 != 0) {
              _objc_enumerationMutation(*local_1a0 - lVar7,IVar4);
            }
            self = local_138;
            IVar6 = local_148;
            local_170 = *(undefined8 *)(local_1a8 + local_250 * 8);
            IVar5 = objc_stub::objectForKeyedSubscript_(local_160,local_170);
            local_1b8 = objc_stub::afpFindValueForKey_inObject_depth_
                                  (self,IVar6,IVar5,(ulong)(local_154 + 1));
            bVar1 = local_1b8 != 0;
            if (bVar1) {
            }
            local_158 = (uint)bVar1;
            if (local_158 != 0) goto LAB_00062478;
            local_250 = local_250 + 1;
          } while (local_250 < local_248);
          local_248 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar4,auStack_1b0,auStack_a8,0x10);
        } while (local_248 != 0);
      }
LAB_00062478:
      if (local_158 == 0) {
      }
    }
    else {
      local_158 = 1;
    }
joined_r0x00062684:
    if (local_158 != 0) goto LAB_000626a8;
  }
  local_158 = 1;
LAB_000626a8:
  }
  return local_130;
}