
/* Function Stack Size: 0x18 bytes */

void AFStepSimulator::setRecentRandomStepTime_(ID param_1,SEL param_2,double param_3)

{
  *(double *)(param_1 + 0x30) = param_3;
  return;
}

