
void ___34__AntForestManager_sharedInstance__block_invoke_4(void)

{
  ID IVar1;
  
  objc_stub::notifyActiveH5PageToRefresh(_afm);
  IVar1 = objc_stub::enableAutoPatrolNew(_afm);
  if ((IVar1 & 1) != 0) {
    objc_stub::queryMonopolyTaskListWithForce_(_afm,1);
    objc_stub::claimAllVisibleMonopolyRewardsOnWebView(_afm);
  }
  IVar1 = objc_stub::enableAutoAIFish(_afm);
  if ((IVar1 & 1) != 0) {
    objc_stub::queryAIFishTaskListWithForce_(_afm,1);
    objc_stub::claimAllVisibleAIFishRewardsOnWebView(_afm);
  }
  IVar1 = objc_stub::enableAutoOceanTasks(_afm);
  if ((IVar1 & 1) != 0) {
    objc_stub::queryOceanTaskListWithForce_(_afm,1);
  }
  IVar1 = objc_stub::enableAutoRewardTasks(_afm);
  if ((IVar1 & 1) != 0) {
    objc_stub::queryVitalityTaskListWithForce_(_afm,1);
    objc_stub::claimAllVisibleRewardTaskRewardsOnWebView(_afm);
  }
  IVar1 = objc_stub::enableAutoFarmTasks(_afm);
  if ((IVar1 & 1) != 0) {
    objc_stub::queryFarmTaskListWithForce_(_afm,1);
    objc_stub::claimAllVisibleFarmRewardsOnWebView(_afm);
  }
  return;
}

