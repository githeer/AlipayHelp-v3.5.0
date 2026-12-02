
/* Function Stack Size: 0x10 bytes */

void AntForestManager::runManorTasks(ID param_1,SEL param_2)

{
  bool bVar1;
  
  bVar1 = enableAutoManor(param_1);
  if ((bVar1 & 1) != 0) {
    queryManorFarmTasks(param_1);
    executeManorTaskProcessScript(param_1);
  }
  return;
}

