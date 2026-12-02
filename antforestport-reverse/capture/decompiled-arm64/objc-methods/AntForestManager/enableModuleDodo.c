
/* Function Stack Size: 0x10 bytes */

bool AntForestManager::enableModuleDodo(ID param_1,SEL param_2)

{
  return *(byte *)(param_1 + 0x21) & 1;
}

