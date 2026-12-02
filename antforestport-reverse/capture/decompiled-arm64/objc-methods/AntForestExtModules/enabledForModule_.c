
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

bool AntForestExtModules::enabledForModule_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  byte local_11;
  
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar3 = objc_stub::isEqualToString_(param_3,&cf_goldenbean);
  if ((IVar3 & 1) == 0) {
    IVar3 = objc_stub::isEqualToString_(param_3,&cf_antstall);
    if ((IVar3 & 1) == 0) {
      IVar3 = objc_stub::isEqualToString_(param_3,&cf_sports);
      if ((IVar3 & 1) == 0) {
        IVar3 = objc_stub::isEqualToString_(param_3,&cf_neverland);
        if ((IVar3 & 1) == 0) {
          IVar3 = objc_stub::isEqualToString_(param_3,&cf_loanpromo);
          if ((IVar3 & 1) == 0) {
            IVar3 = objc_stub::isEqualToString_(param_3,&cf_reading);
            if ((IVar3 & 1) == 0) {
              IVar3 = objc_stub::isEqualToString_(param_3,&cf_dodo);
              if ((IVar3 & 1) == 0) {
                IVar3 = objc_stub::isEqualToString_(param_3,&cf_sesame);
                if ((IVar3 & 1) == 0) {
                  IVar3 = objc_stub::isEqualToString_(param_3,&cf_manor_game);
                  if ((IVar3 & 1) == 0) {
                    local_11 = 0;
                  }
                  else {
                    bVar1 = AntForestManager::enableAutoManor(IVar2);
                    local_11 = (byte)bVar1 & 1;
                  }
                }
                else {
                  bVar1 = AntForestManager::enableModuleSesame(IVar2);
                  local_11 = (byte)bVar1 & 1;
                }
              }
              else {
                bVar1 = AntForestManager::enableModuleDodo(IVar2);
                local_11 = (byte)bVar1 & 1;
              }
            }
            else {
              bVar1 = AntForestManager::enableModuleReading(IVar2);
              local_11 = (byte)bVar1 & 1;
            }
          }
          else {
            bVar1 = AntForestManager::enableModuleLoanpromo(IVar2);
            local_11 = (byte)bVar1 & 1;
          }
        }
        else {
          bVar1 = AntForestManager::enableModuleNeverland(IVar2);
          local_11 = (byte)bVar1 & 1;
        }
      }
      else {
        bVar1 = AntForestManager::enableModuleSports(IVar2);
        local_11 = (byte)bVar1 & 1;
      }
    }
    else {
      bVar1 = AntForestManager::enableModuleAntstall(IVar2);
      local_11 = (byte)bVar1 & 1;
    }
  }
  else {
    bVar1 = AntForestManager::enableModuleGoldenbean(IVar2);
    local_11 = (byte)bVar1 & 1;
  }
  return (uint)local_11;
}

