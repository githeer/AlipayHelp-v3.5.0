
/* Function Stack Size: 0x18 bytes */

void AFStepSimulator::setMaxStep_(ID param_1,SEL param_2,long_long param_3)

{
  *(long_long *)(param_1 + 0x18) = param_3;
  return;
}

