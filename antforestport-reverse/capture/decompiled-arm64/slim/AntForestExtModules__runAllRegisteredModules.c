void AntForestExtModules::runAllRegisteredModules(ID param_1,SEL param_2)
{
  local_b8 = param_2;
  local_b0 = param_1;
  _memset(auStack_108,0,0x40);
  IVar1 = _AFXExtOrder();
  local_130 = objc_stub::countByEnumeratingWithState_objects_count_
                        (IVar1,auStack_108,auStack_a8,0x10);
  if (local_130 != 0) {
    lVar3 = *local_f8;
    do {
      do {
        if (*local_f8 - lVar3 != 0) {
          _objc_enumerationMutation(*local_f8 - lVar3,IVar1);
        }
        local_c8 = *(undefined8 *)(local_100 + local_138 * 8);
        IVar2 = objc_stub::hasBridgeForModule_(local_b0,local_c8);
        if ((IVar2 & 1) != 0) {
          objc_stub::runModule_(local_b0,local_c8);
          local_c0 = local_c0 + 1;
        }
        local_138 = local_138 + 1;
      } while (local_138 < local_130);
      local_130 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar1,auStack_108,auStack_a8,0x10);
    } while (local_130 != 0);
  }
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_ibU_);
  AntForestManager::recordStage_(IVar1,IVar2);
  }
  return;
}