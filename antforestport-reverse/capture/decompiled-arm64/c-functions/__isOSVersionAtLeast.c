
bool ___isOSVersionAtLeast(int param_1,int param_2,int param_3)

{
  int iVar1;
  
  if (DAT_00142b10 == -1) {
    iVar1 = __MergedGlobals - param_1;
  }
  else {
    ___isOSVersionAtLeast_cold_1();
    iVar1 = __MergedGlobals - param_1;
  }
  if (param_1 < __MergedGlobals) {
    return true;
  }
  if (iVar1 < 0 != SBORROW4(__MergedGlobals,param_1)) {
    return false;
  }
  if (param_2 < DAT_00142b04) {
    return true;
  }
  if (DAT_00142b04 < param_2) {
    return false;
  }
  return param_3 <= DAT_00142b08;
}

