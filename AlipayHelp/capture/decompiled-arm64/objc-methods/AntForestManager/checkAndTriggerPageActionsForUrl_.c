
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::checkAndTriggerPageActionsForUrl_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  double extraout_d0;
  
  IVar2 = objc_stub::length(param_3);
  if (IVar2 != 0) {
    IVar2 = objc_stub::lowercaseString(param_3);
    IVar3 = objc_stub::containsString_(IVar2,&cf_pvphome);
    if (((((IVar3 & 1) == 0) &&
         (IVar3 = objc_stub::containsString_(IVar2,&cf_pvp), (IVar3 & 1) == 0)) &&
        (IVar3 = objc_stub::containsString_(IVar2,&cf_pkcontest), (IVar3 & 1) == 0)) &&
       (((IVar3 = objc_stub::containsString_(IVar2,&cf_pkfind), (IVar3 & 1) == 0 &&
         (IVar3 = objc_stub::containsString_(IVar2,&cf_challenge), (IVar3 & 1) == 0)) &&
        ((IVar3 = objc_stub::containsString_(IVar2,&cf_arena), (IVar3 & 1) == 0 &&
         (IVar3 = objc_stub::containsString_(IVar2,&cf_listrank), (IVar3 & 1) == 0)))))) {
      IVar3 = objc_stub::containsString_(IVar2,&cf_180020010001293606);
      if ((((IVar3 & 1) == 0) &&
          (IVar3 = objc_stub::containsString_(IVar2,&cf_monopoly), (IVar3 & 1) == 0)) &&
         ((IVar3 = objc_stub::containsString_(IVar2,&cf_hsdwy), (IVar3 & 1) == 0 &&
          ((IVar3 = objc_stub::containsString_(IVar2,&cf_patrol), (IVar3 & 1) == 0 &&
           (IVar3 = objc_stub::containsString_(IVar2,&cf_guardian), (IVar3 & 1) == 0)))))) {
        IVar3 = objc_stub::containsString_(IVar2,&cf_180020010001290531);
        if ((((IVar3 & 1) == 0) &&
            (IVar3 = objc_stub::containsString_(IVar2,&cf_aifish), (IVar3 & 1) == 0)) &&
           (IVar3 = objc_stub::containsString_(IVar2,&cf_antaifish), (IVar3 & 1) == 0)) {
          IVar3 = objc_stub::containsString_(IVar2,&cf_180020010001263018);
          if ((((IVar3 & 1) == 0) &&
              (IVar3 = objc_stub::containsString_(IVar2,&cf_farm), (IVar3 & 1) == 0)) &&
             (IVar3 = objc_stub::containsString_(IVar2,&cf_orchard), (IVar3 & 1) == 0)) {
            IVar3 = objc_stub::containsString_(IVar2,&cf_2021003115672468);
            if (((IVar3 & 1) == 0) &&
               (IVar3 = objc_stub::containsString_(IVar2,&cf_ocean), (IVar3 & 1) == 0)) {
              IVar3 = objc_stub::containsString_(IVar2,&cf_180020010001247580);
              if ((((((IVar3 & 1) != 0) &&
                    (IVar3 = objc_stub::containsString_(IVar2,&cf_home_html), (IVar3 & 1) != 0)) ||
                   (IVar3 = objc_stub::containsString_(IVar2,&cf_vitality), (IVar3 & 1) != 0)) ||
                  (IVar2 = objc_stub::containsString_(IVar2,&cf_reward), (IVar2 & 1) != 0)) &&
                 (bVar1 = enableAutoRewardTasks(param_1), (bVar1 & 1) != 0)) {
                queryVitalityTaskListWithForce_(param_1,1);
                claimAllVisibleRewardTaskRewardsOnWebView(param_1);
              }
            }
            else {
              bVar1 = enableAutoOceanTasks(param_1);
              if ((bVar1 & 1) != 0) {
                queryOceanTaskListWithForce_(param_1,1);
              }
            }
          }
          else {
            bVar1 = enableAutoFarmTasks(param_1);
            if ((bVar1 & 1) != 0) {
              queryFarmTaskListWithForce_(param_1,1);
              claimAllVisibleFarmRewardsOnWebView(param_1);
            }
          }
        }
        else {
          bVar1 = enableAutoAIFish(param_1);
          if ((bVar1 & 1) != 0) {
            queryAIFishTaskListWithForce_(param_1,1);
            claimAllVisibleAIFishRewardsOnWebView(param_1);
          }
        }
      }
      else {
        bVar1 = enableAutoPatrolNew(param_1);
        if ((bVar1 & 1) != 0) {
          queryMonopolyTaskListWithForce_(param_1,1);
          claimAllVisibleMonopolyRewardsOnWebView(param_1);
        }
      }
    }
    else {
      IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar2);
      setLastPkInteractionTime_(param_1,extraout_d0);
      (*(code *)PTR__objc_release_00124188)(IVar2);
    }
  }
  return;
}

