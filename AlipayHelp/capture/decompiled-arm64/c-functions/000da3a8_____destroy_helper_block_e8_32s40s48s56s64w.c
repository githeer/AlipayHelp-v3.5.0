
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___destroy_helper_block_e8_32s40s48s56s64w(long param_1)

{
  _objc_destroyWeak(param_1 + 0x40);
  *(undefined8 *)(param_1 + 0x38) = 0;
  *(undefined8 *)(param_1 + 0x30) = 0;
  *(undefined8 *)(param_1 + 0x28) = 0;
  *(undefined8 *)(param_1 + 0x20) = 0;
  return;
}

