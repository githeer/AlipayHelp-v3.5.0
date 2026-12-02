
void ___33__AntForestManager_oceanSendNext__block_invoke_2(long param_1)

{
  ID IVar1;
  
  IVar1 = objc_stub::enableCleanOcean(*(ID *)(param_1 + 0x20));
  if ((IVar1 & 1) != 0) {
    objc_stub::oceanSendNext(*(ID *)(param_1 + 0x20));
  }
  return;
}

