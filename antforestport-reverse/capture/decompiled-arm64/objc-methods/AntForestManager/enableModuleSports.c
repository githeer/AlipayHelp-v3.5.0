
/* Function Stack Size: 0x10 bytes */

bool AntForestManager::enableModuleSports(ID param_1,SEL param_2)

{
  return *(byte *)(param_1 + 0x1d) & 1;
}

