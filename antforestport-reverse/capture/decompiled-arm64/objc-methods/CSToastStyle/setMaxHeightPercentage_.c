
/* Function Stack Size: 0x18 bytes */

void CSToastStyle::setMaxHeightPercentage_(ID param_1,SEL param_2,double param_3)

{
  double local_58;
  double local_50;
  
  if (1.0 <= param_3) {
    local_50 = 1.0;
  }
  else {
    local_50 = param_3;
  }
  if (0.0 <= local_50) {
    local_58 = local_50;
  }
  else {
    local_58 = 0.0;
  }
  *(double *)(param_1 + 0x30) = local_58;
  return;
}

