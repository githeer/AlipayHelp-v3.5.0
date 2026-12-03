
/* Function Stack Size: 0x10 bytes */

bool AntForestManager::enableModuleNeverland(ID param_1,SEL param_2)

{
  return *(byte *)(param_1 + 0x1e) & 1;
}

