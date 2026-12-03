
/* Function Stack Size: 0x10 bytes */

ID AFStepSimulator::reportedAPIs(ID param_1,SEL param_2)

{
  return *(ID *)(param_1 + 0x40);
}

