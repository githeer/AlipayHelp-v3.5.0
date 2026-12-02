
void ___43__AntForestManager_executeNextVitalityTask__block_invoke_7(long param_1)

{
  objc_stub::queryVitalityTaskListWithForce_(*(ID *)(param_1 + 0x20),1);
  objc_stub::claimAllVisibleRewardTaskRewardsOnWebView(*(ID *)(param_1 + 0x20));
  objc_stub::notifyActiveH5PageToRefresh(*(ID *)(param_1 + 0x20));
  return;
}

