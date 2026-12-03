long_long AntForestGoddessPanel::classifyLog_(ID param_1,SEL param_2,ID param_3)
{
  local_248 = param_3;
  local_240 = param_2;
  local_238 = param_1;
  IVar1 = objc_stub::length(param_3);
  if (IVar1 == 0) {
    local_230 = 3;
    local_24c = 1;
  }
  else {
    _memset(auStack_2a0,0,0x40);
    local_3b8 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar1,auStack_2a0,auStack_a8,0x10);
    if (local_3b8 != 0) {
      lVar3 = *local_290;
      do {
        do {
          if (*local_290 - lVar3 != 0) {
            _objc_enumerationMutation(*local_290 - lVar3,IVar1);
          }
          local_260 = *(undefined8 *)(local_298 + local_3c0 * 8);
          IVar2 = objc_stub::containsString_(local_248,local_260);
          if ((IVar2 & 1) != 0) {
            local_230 = 3;
            local_24c = 1;
            goto LAB_0002c7ec;
          }
          local_3c0 = local_3c0 + 1;
        } while (local_3c0 < local_3b8);
        local_3b8 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar1,auStack_2a0,auStack_a8,0x10);
      } while (local_3b8 != 0);
    }
LAB_0002c7ec:
    if (local_24c == 0) {
      _memset(auStack_2f0,0,0x40);
      local_3f8 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar1,auStack_2f0,auStack_128,0x10);
      if (local_3f8 != 0) {
        lVar3 = *local_2e0;
        do {
          do {
            if (*local_2e0 - lVar3 != 0) {
              _objc_enumerationMutation(*local_2e0 - lVar3,IVar1);
            }
            local_2b0 = *(undefined8 *)(local_2e8 + local_400 * 8);
            IVar2 = objc_stub::containsString_(local_248,local_2b0);
            if ((IVar2 & 1) != 0) {
              local_230 = 2;
              local_24c = 1;
              goto LAB_0002c958;
            }
            local_400 = local_400 + 1;
          } while (local_400 < local_3f8);
          local_3f8 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar1,auStack_2f0,auStack_128,0x10);
        } while (local_3f8 != 0);
      }
LAB_0002c958:
      if (local_24c == 0) {
                              (&PTR__OBJC_CLASS___NSConstantArray_00138e60);
        _memset(auStack_340,0,0x40);
        local_438 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar1,auStack_340,auStack_1a8,0x10);
        if (local_438 != 0) {
          lVar3 = *local_330;
          do {
            do {
              if (*local_330 - lVar3 != 0) {
                _objc_enumerationMutation(*local_330 - lVar3,IVar1);
              }
              local_300 = *(undefined8 *)(local_338 + local_440 * 8);
              IVar2 = objc_stub::containsString_(local_248,local_300);
              if ((IVar2 & 1) != 0) {
                local_230 = 1;
                local_24c = 1;
                goto LAB_0002cac4;
              }
              local_440 = local_440 + 1;
            } while (local_440 < local_438);
            local_438 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar1,auStack_340,auStack_1a8,0x10);
          } while (local_438 != 0);
        }
LAB_0002cac4:
        if (local_24c == 0) {
                                (&PTR__OBJC_CLASS___NSConstantArray_00138e78);
          _memset(auStack_390,0,0x40);
          local_478 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar1,auStack_390,auStack_228,0x10);
          if (local_478 != 0) {
            lVar3 = *local_380;
            do {
              do {
                if (*local_380 - lVar3 != 0) {
                  _objc_enumerationMutation(*local_380 - lVar3,IVar1);
                }
                local_350 = *(undefined8 *)(local_388 + local_480 * 8);
                IVar2 = objc_stub::containsString_(local_248,local_350);
                if ((IVar2 & 1) != 0) {
                  local_24c = 1;
                  goto LAB_0002cc2c;
                }
                local_480 = local_480 + 1;
              } while (local_480 < local_478);
              local_478 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar1,auStack_390,auStack_228,0x10);
            } while (local_478 != 0);
          }
LAB_0002cc2c:
          if (local_24c == 0) {
            local_230 = 3;
            local_24c = 1;
          }
        }
      }
    }
  }
  }
  return local_230;
}