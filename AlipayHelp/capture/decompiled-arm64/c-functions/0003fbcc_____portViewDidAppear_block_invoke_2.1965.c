
void ___portViewDidAppear_block_invoke_2_1965(long param_1)

{
  ID IVar1;
  
  objc_stub::queryMonopolyTaskListWithForce_(*(ID *)(param_1 + 0x20),1);
  IVar1 = objc_stub::monopolyDrawerOpened(*(ID *)(param_1 + 0x20));
  if ((IVar1 & 1) == 0) {
    objc_stub::openMonopolyTaskPanelOnWebView(*(ID *)(param_1 + 0x20));
  }
  return;
}

