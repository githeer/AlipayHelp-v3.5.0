
/* Function Stack Size: 0x10 bytes */

bool CSToastManager::isQueueEnabled(ID param_1,SEL param_2)

{
  return *(byte *)(param_1 + 9) & 1;
}

