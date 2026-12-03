ID AntForestExtModules::statusSummary(ID param_1,SEL param_2)
{
  local_b8 = param_2;
  local_b0 = param_1;
  local_c0 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  _memset(auStack_108,0,0x40);
  IVar1 = _AFXExtOrder();
  local_140 = objc_stub::countByEnumeratingWithState_objects_count_
                        (IVar1,auStack_108,auStack_a8,0x10);
  if (local_140 != 0) {
    lVar3 = *local_f8;
    do {
      do {
        if (*local_f8 - lVar3 != 0) {
          _objc_enumerationMutation(*local_f8 - lVar3,IVar1);
        }
        local_c8 = *(ID *)(local_100 + local_148 * 8);
        titleForModule_((ID)PTR_AntForestExtModules_001418a8,local_c8);
        objc_stub::enabledForModule_(local_b0,local_c8);
        objc_stub::hasBridgeForModule_(local_b0,local_c8);
        self = local_c0;
        IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_______);
        objc_stub::addObject_(self);
        local_148 = local_148 + 1;
      } while (local_148 < local_140);
      local_140 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar1,auStack_108,auStack_a8,0x10);
    } while (local_140 != 0);
  }
  IVar1 = objc_stub::componentsJoinedByString_(local_c0,&cf__);
  }
  return IVar1;
}