ID AntForestManager::extractUserIdFromDictionary_(ID param_1,SEL param_2,ID param_3)
{
  local_148 = param_3;
  local_140 = param_2;
  local_138 = param_1;
  uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar2 = _objc_opt_isKindOfClass(param_3,uVar1);
  if ((uVar2 & 1) == 0) {
    local_14c = 1;
  }
  else {
    _memset(auStack_198,0,0x40);
    local_228 = NSConstantArray::countByEnumeratingWithState_objects_count_
                          (IVar3,auStack_198,auStack_a8,0x10);
    if (local_228 != 0) {
      lVar6 = *local_188;
      do {
        do {
          if (*local_188 - lVar6 != 0) {
            _objc_enumerationMutation(*local_188 - lVar6,IVar3);
          }
          local_158 = *(undefined8 *)(local_190 + local_230 * 8);
          IVar4 = objc_stub::objectForKeyedSubscript_(local_148,local_158);
          local_1a0 = IVar4;
          uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
          uVar2 = _objc_opt_isKindOfClass(IVar4,uVar1);
          if (((uVar2 & 1) == 0) || (IVar4 = objc_stub::length(local_1a0), IVar4 == 0)) {
            IVar4 = local_1a0;
            uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSNumber_001417d0);
            uVar2 = _objc_opt_isKindOfClass(IVar4,uVar1);
            if ((uVar2 & 1) == 0) {
            }
            else {
              local_130 = objc_stub::stringValue(local_1a0);
              local_14c = 1;
            }
          }
          else {
            local_14c = 1;
          }
          if (local_14c != 0) goto LAB_00047874;
          local_230 = local_230 + 1;
        } while (local_230 < local_228);
        local_228 = NSConstantArray::countByEnumeratingWithState_objects_count_
                              (IVar3,auStack_198,auStack_a8,0x10);
      } while (local_228 != 0);
    }
LAB_00047874:
    if (local_14c == 0) {
      _memset(auStack_1e8,0,0x40);
      local_278 = NSConstantArray::countByEnumeratingWithState_objects_count_
                            (IVar3,auStack_1e8,auStack_128,0x10);
      if (local_278 != 0) {
        lVar6 = *local_1d8;
        do {
          do {
            if (*local_1d8 - lVar6 != 0) {
              _objc_enumerationMutation(*local_1d8 - lVar6,IVar3);
            }
            local_1a8 = *(undefined8 *)(local_1e0 + local_280 * 8);
            IVar4 = objc_stub::objectForKeyedSubscript_(local_148,local_1a8);
            uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
            uVar2 = _objc_opt_isKindOfClass(IVar4,uVar1);
            if ((uVar2 & 1) == 0) {
LAB_00047a00:
            }
            else {
              IVar4 = objc_stub::extractUserIdFromDictionary_(local_138,IVar4);
              IVar5 = objc_stub::length(IVar4);
              if (IVar5 != 0) {
              }
              local_14c = (uint)(IVar5 != 0);
              if (local_14c == 0) goto LAB_00047a00;
            }
            if (local_14c != 0) goto LAB_00047a7c;
            local_280 = local_280 + 1;
          } while (local_280 < local_278);
          local_278 = NSConstantArray::countByEnumeratingWithState_objects_count_
                                (IVar3,auStack_1e8,auStack_128,0x10);
        } while (local_278 != 0);
      }
LAB_00047a7c:
      if (local_14c == 0) {
        local_14c = 1;
      }
    }
  }
  }
  return local_130;
}