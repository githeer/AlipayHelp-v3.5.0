
/* Function Stack Size: 0x10 bytes */

void AntForestManager::openManorTaskPanelOnWebView(ID param_1,SEL param_2)

{
  bool bVar1;
  
  bVar1 = enableAutoManor(param_1);
  if ((bVar1 & 1) != 0) {
    executeManorScriptOnWebView_(param_1,0x12f7d8);
  }
  return;
}

