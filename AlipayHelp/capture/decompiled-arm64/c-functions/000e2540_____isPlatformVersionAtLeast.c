
void ___isPlatformVersionAtLeast(undefined4 param_1,int param_2,uint param_3,uint param_4)

{
  int iVar1;
  ulong uVar2;
  long lVar3;
  undefined4 local_40;
  uint uStack_3c;
  long local_38;
  
  local_38 = *(long *)PTR____stack_chk_guard_00124230;
  if (DAT_00142b18 != -1) {
    ___isPlatformVersionAtLeast_cold_1();
  }
  if (DAT_00142b20 != 0) {
    uStack_3c = param_2 << 0x10 | (param_3 & 0xff) << 8 | param_4 & 0xff;
    local_40 = param_1;
    uVar2 = __availability_version_check(1,&local_40);
    if (*(long *)PTR____stack_chk_guard_00124230 == local_38) {
      return;
    }
    goto LAB_000e2694;
  }
  if (DAT_00142b10 == -1) {
    iVar1 = __MergedGlobals - param_2;
  }
  else {
    ___isPlatformVersionAtLeast_cold_2();
    iVar1 = __MergedGlobals - param_2;
  }
  if (param_2 < __MergedGlobals) {
LAB_000e2638:
    uVar2 = 1;
    lVar3 = *(long *)PTR____stack_chk_guard_00124230;
  }
  else if (iVar1 < 0 == SBORROW4(__MergedGlobals,param_2)) {
    if ((int)param_3 < DAT_00142b04) goto LAB_000e2638;
    if (DAT_00142b04 < (int)param_3) goto LAB_000e2608;
    uVar2 = (ulong)((int)param_4 <= DAT_00142b08);
    lVar3 = *(long *)PTR____stack_chk_guard_00124230;
  }
  else {
LAB_000e2608:
    uVar2 = 0;
    lVar3 = *(long *)PTR____stack_chk_guard_00124230;
  }
  if (lVar3 == local_38) {
    return;
  }
LAB_000e2694:
                    /* WARNING: Subroutine does not return */
  ___stack_chk_fail(uVar2);
}

