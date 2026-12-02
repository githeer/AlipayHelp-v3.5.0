
/* Function Stack Size: 0x10 bytes */

long_long AntForestManager::waterGrams(ID param_1,SEL param_2)

{
  long_long lVar1;
  long_long local_18;
  
  lVar1 = waterEnergyId(param_1);
  if (lVar1 == 0x28) {
    local_18 = 0x12;
  }
  else if (lVar1 == 0x29) {
    local_18 = 0x21;
  }
  else if (lVar1 == 0x2a) {
    local_18 = 0x42;
  }
  else {
    local_18 = 10;
  }
  return local_18;
}

