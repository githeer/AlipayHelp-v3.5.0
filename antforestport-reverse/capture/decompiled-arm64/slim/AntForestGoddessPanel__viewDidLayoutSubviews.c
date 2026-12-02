void AntForestGoddessPanel::viewDidLayoutSubviews(ID param_1,SEL param_2)
{
  local_140 = PTR_AntForestGoddessPanel_001419e8;
  local_148 = param_1;
  local_138 = param_2;
  local_130 = param_1;
  UIViewController::viewDidLayoutSubviews((ID)&local_148,PTR_s_viewDidLayoutSubviews_00141620);
  _memset(auStack_190,0,0x40);
  IVar1 = objc_stub::view(local_130);
  self = objc_stub::subviews(IVar1);
  local_250 = objc_stub::countByEnumeratingWithState_objects_count_
                        (self,auStack_190,auStack_a8,0x10);
  if (local_250 != 0) {
    lVar4 = *local_180;
    do {
      do {
        if (*local_180 - lVar4 != 0) {
          _objc_enumerationMutation(*local_180 - lVar4,self);
        }
        local_150 = *(ID *)(local_188 + local_258 * 8);
        _memset(auStack_1d8,0,0x40);
        IVar1 = objc_stub::layer(local_150);
        self_00 = objc_stub::sublayers(IVar1);
        local_298 = objc_stub::countByEnumeratingWithState_objects_count_
                              (self_00,auStack_1d8,auStack_128,0x10);
        if (local_298 != 0) {
          lVar5 = *local_1c8;
          do {
            do {
              if (*local_1c8 - lVar5 != 0) {
                _objc_enumerationMutation(*local_1c8 - lVar5,self_00);
              }
              IVar1 = *(ID *)(local_1d0 + local_2a0 * 8);
              local_198 = IVar1;
              uVar2 = _objc_opt_class(PTR__OBJC_CLASS___CAGradientLayer_00141838);
              uVar3 = _objc_opt_isKindOfClass(IVar1,uVar2);
              if ((uVar3 & 1) != 0) {
                objc_stub::bounds(local_150);
                objc_stub::setFrame_(local_198,extraout_d0);
              }
              local_2a0 = local_2a0 + 1;
            } while (local_2a0 < local_298);
            local_298 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (self_00,auStack_1d8,auStack_128,0x10);
          } while (local_298 != 0);
        }
        local_258 = local_258 + 1;
      } while (local_258 < local_250);
      local_250 = objc_stub::countByEnumeratingWithState_objects_count_
                            (self,auStack_190,auStack_a8,0x10);
    } while (local_250 != 0);
  }
  }
  return;
}