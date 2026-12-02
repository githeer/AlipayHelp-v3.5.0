
/* Function Stack Size: 0x14 bytes */

void AntForestManager::setEnableScheduledCollect_(ID param_1,SEL param_2,bool param_3)

{
  *(byte *)(param_1 + 0xe) = (byte)param_3 & 1;
  return;
}

