void AntForestExtModules::drainLogForModule_bridge_(ID param_1,SEL param_2,ID param_3,ID param_4)
{
  local_c8 = param_4;
  local_c0 = param_3;
  local_b8 = param_2;
  local_b0 = param_1;
  local_d0 = _AFXExtTargetsFromBridge(param_4);
  IVar2 = objc_stub::count(local_d0);
  if (IVar2 == 0) {
    local_d4 = 1;
  }
  else {
    local_e0 = PTR_s_evaluateJavaScript_completionHan_00141670;
    _memset(auStack_128,0,0x40);
    local_180 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar2,auStack_128,auStack_a8,0x10);
    if (local_180 != 0) {
      lVar4 = *local_118;
      do {
        do {
          if (*local_118 - lVar4 != 0) {
            _objc_enumerationMutation(*local_118 - lVar4,IVar2);
          }
          local_e8 = *(ID *)(local_120 + local_188 * 8);
          uVar1 = _objc_opt_respondsToSelector(local_e8,local_e0);
          op = local_e0;
          self = local_e8;
          if ((uVar1 & 1) != 0) {
            uVar3 = _AFXExtDrainJS();
            _objc_msgSend(self,op,uVar3,&___block_literal_global_70);
          }
          local_188 = local_188 + 1;
        } while (local_188 < local_180);
        local_180 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar2,auStack_128,auStack_a8,0x10);
      } while (local_180 != 0);
    }
  }
  }
  return;
}