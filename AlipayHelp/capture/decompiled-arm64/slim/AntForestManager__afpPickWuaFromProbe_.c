ID AntForestManager::afpPickWuaFromProbe_(ID param_1,SEL param_2,ID param_3)
{
  local_c8 = param_3;
  local_c0 = param_2;
  local_b8 = param_1;
  IVar2 = objc_stub::length(param_3);
  if (IVar2 == 0) {
  }
  else {
    local_d8 = objc_stub::componentsSeparatedByString_(local_c8,&cf_newline_s_);
    _memset(auStack_130,0,0x40);
    local_178 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar2,auStack_130,auStack_a8,0x10);
    if (local_178 != 0) {
      lVar7 = *local_120;
      do {
        do {
          if (*local_120 - lVar7 != 0) {
            _objc_enumerationMutation(*local_120 - lVar7,IVar2);
          }
          local_f0 = *(ID *)(local_128 + local_180 * 8);
          IVar3 = objc_stub::rangeOfString_(local_f0,&cf__);
          if (IVar3 + 0x8000000000000001 != 0) {
            IVar4 = objc_stub::substringToIndex_(local_f0,IVar3 + 0x8000000000000001,IVar3);
            IVar3 = objc_stub::substringFromIndex_(local_f0,IVar3 + 1);
            IVar5 = objc_stub::length(IVar3);
            if (IVar5 < 0x10) {
              local_cc = 3;
            }
            else {
              IVar4 = objc_stub::lowercaseString(IVar4,IVar5 - 0x10);
              IVar5 = objc_stub::containsString_(IVar4,&cf_wua);
              bVar1 = false;
              if ((IVar5 & 1) != 0) {
                IVar5 = objc_stub::length(IVar3);
                IVar6 = objc_stub::length(local_e0);
                bVar1 = IVar6 < IVar5;
              }
              if (bVar1) {
                local_e0 = IVar3;
              }
              IVar4 = objc_stub::length(IVar3);
              IVar5 = objc_stub::length(local_e8);
              if (IVar5 < IVar4) {
                local_e8 = IVar3;
              }
            }
          }
          local_180 = local_180 + 1;
        } while (local_180 < local_178);
        local_178 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar2,auStack_130,auStack_a8,0x10);
      } while (local_178 != 0);
    }
    IVar2 = objc_stub::length(local_e0);
    if (IVar2 == 0) {
      local_1d0 = local_e8;
    }
    else {
      local_1d0 = local_e0;
    }
  }
  local_cc = 1;
  }
  return local_b0;
}