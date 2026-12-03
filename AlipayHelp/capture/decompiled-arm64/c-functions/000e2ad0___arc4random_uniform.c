
/* WARNING: Unknown calling convention -- yet parameter storage is locked */

u_int32_t _arc4random_uniform(u_int32_t param_1)

{
  u_int32_t uVar1;
  
                    /* WARNING: Could not recover jumptable at 0x000e2ad8. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  uVar1 = (*(code *)PTR__arc4random_uniform_00124258)(param_1);
  return uVar1;
}

