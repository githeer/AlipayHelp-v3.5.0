ID AntForestManager::afpDescribeProbe_(ID param_1,SEL param_2,ID param_3)
{
  local_c8 = param_3;
  local_c0 = param_2;
  local_b8 = param_1;
  local_d0 = objc_stub::componentsSeparatedByString_(param_3,&cf_newline_s_);
  local_d8 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  _memset(auStack_120,0,0x40);
  local_178 = objc_stub::countByEnumeratingWithState_objects_count_
                        (IVar1,auStack_120,auStack_a8,0x10);
  if (local_178 != 0) {
    lVar4 = *local_110;
    do {
      do {
        if (*local_110 - lVar4 != 0) {
          _objc_enumerationMutation(*local_110 - lVar4,IVar1);
        }
        local_e0 = *(ID *)(local_118 + local_180 * 8);
        IVar2 = objc_stub::rangeOfString_(local_e0,&cf__);
        IVar3 = local_d8;
        if (IVar2 != 0x7fffffffffffffff) {
          IVar2 = objc_stub::substringToIndex_(local_e0,IVar2);
          objc_stub::addObject_(IVar3);
        }
        IVar3 = objc_stub::count(local_d8);
        if (2 < IVar3) goto LAB_00064e30;
        local_180 = local_180 + 1;
      } while (local_180 < local_178);
      local_178 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar1,auStack_120,auStack_a8,0x10);
    } while (local_178 != 0);
  }
LAB_00064e30:
  IVar1 = objc_stub::count(local_d8);
  if (IVar1 == 0) {
    local_1b0 = &cf__gw;
  }
  else {
    local_1b0 = (cfstringStruct *)objc_stub::componentsJoinedByString_(local_d8,&cf__);
    local_140 = local_1b0;
  }
  if (IVar1 != 0) {
  }
  }
  return local_b0;
}