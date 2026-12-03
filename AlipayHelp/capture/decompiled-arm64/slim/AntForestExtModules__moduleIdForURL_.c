ID AntForestExtModules::moduleIdForURL_(ID param_1,SEL param_2,ID param_3)
{
  local_140 = param_2;
  local_138 = param_1;
  if (param_3 == 0) {
    local_14c = 1;
  }
  else {
    local_148 = param_3;
    IVar2 = objc_stub::absoluteString(param_3);
    pcVar3 = (cfstringStruct *)objc_stub::lowercaseString(IVar2);
    if (pcVar3 == (cfstringStruct *)0x0) {
      local_210 = &cf___;
    }
    else {
      local_210 = pcVar3;
    }
    IVar2 = objc_stub::length(local_158);
    if (IVar2 == 0) {
      local_14c = 1;
    }
    else {
      IVar2 = objc_stub::containsString_(local_158,&cf_180020010001247580);
      if (((IVar2 & 1) == 0) &&
         (IVar2 = objc_stub::containsString_(local_158,&cf_60000002), (IVar2 & 1) == 0)) {
        IVar2 = objc_stub::containsString_(local_158,&cf_antocean);
        if (((IVar2 & 1) == 0) &&
           (IVar2 = objc_stub::containsString_(local_158,&cf_2021003115672468), (IVar2 & 1) == 0)) {
          bVar1 = AntForestManager::isManorURL_((ID)PTR_AntForestManager_001416e8,local_148);
          if ((bVar1 & 1) == 0) {
            IVar2 = objc_stub::containsString_(local_158,&cf_antforest);
            if (((IVar2 & 1) == 0) &&
               (IVar2 = objc_stub::containsString_(local_158,&cf_antmember_forest), (IVar2 & 1) == 0
               )) {
              _memset(auStack_1a0,0,0x40);
              IVar2 = _AFXExtOrder();
              local_230 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar2,auStack_1a0,auStack_a8,0x10);
              if (local_230 != 0) {
                lVar7 = *local_190;
                do {
                  do {
                    if (*local_190 - lVar7 != 0) {
                      _objc_enumerationMutation(*local_190 - lVar7,IVar2);
                    }
                    local_160 = *(undefined8 *)(local_198 + local_238 * 8);
                    IVar4 = _AFXExtMeta();
                    local_1a8 = objc_stub::objectForKeyedSubscript_(IVar4,local_160);
                    _memset(auStack_1f0,0,0x40);
                    IVar4 = objc_stub::objectForKeyedSubscript_(local_1a8,&cf_urlKeys);
                    local_278 = objc_stub::countByEnumeratingWithState_objects_count_
                                          (IVar4,auStack_1f0,auStack_128,0x10);
                    if (local_278 != 0) {
                      lVar8 = *local_1e0;
                      do {
                        do {
                          if (*local_1e0 - lVar8 != 0) {
                            _objc_enumerationMutation(*local_1e0 - lVar8,IVar4);
                          }
                          IVar6 = local_158;
                          local_1b0 = *(ID *)(local_1e8 + local_280 * 8);
                          IVar5 = objc_stub::lowercaseString(local_1b0);
                          IVar6 = objc_stub::containsString_(IVar6);
                          if ((IVar6 & 1) != 0) {
                            local_14c = 1;
                            goto LAB_000d7c8c;
                          }
                          local_280 = local_280 + 1;
                        } while (local_280 < local_278);
                        local_278 = objc_stub::countByEnumeratingWithState_objects_count_
                                              (IVar4,auStack_1f0,auStack_128,0x10);
                      } while (local_278 != 0);
                    }
LAB_000d7c8c:
                    if (local_14c == 0) {
                    }
                    if (local_14c != 0) goto LAB_000d7d28;
                    local_238 = local_238 + 1;
                  } while (local_238 < local_230);
                  local_230 = objc_stub::countByEnumeratingWithState_objects_count_
                                        (IVar2,auStack_1a0,auStack_a8,0x10);
                } while (local_230 != 0);
              }
LAB_000d7d28:
              if (local_14c == 0) {
                local_14c = 1;
              }
            }
            else {
              local_14c = 1;
            }
          }
          else {
            local_14c = 1;
          }
        }
        else {
          local_14c = 1;
        }
      }
      else {
        local_14c = 1;
      }
    }
  }
  }
  return local_130;
}