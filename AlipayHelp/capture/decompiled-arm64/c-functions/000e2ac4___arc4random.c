
/* WARNING: Unknown calling convention -- yet parameter storage is locked */

u_int32_t _arc4random(void)

{
  u_int32_t uVar1;
  
                    /* WARNING: Could not recover jumptable at 0x000e2acc. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = (*(code *)PTR__arc4random_00124250)();
  return uVar1;
}

