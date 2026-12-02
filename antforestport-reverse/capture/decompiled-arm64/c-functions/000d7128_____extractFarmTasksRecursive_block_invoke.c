
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___extractFarmTasksRecursive_block_invoke(long param_1,undefined8 param_2,long param_3)

{
  undefined8 uVar1;
  ulong uVar2;
  
  if ((param_3 != 0) && (param_3 != *(long *)PTR__kCFNull_00124348)) {
    uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar2 = _objc_opt_isKindOfClass(param_3,uVar1);
    if ((uVar2 & 1) == 0) {
      uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
      uVar2 = _objc_opt_isKindOfClass(param_3,uVar1);
      if ((uVar2 & 1) == 0) {
        return;
      }
    }
    _extractFarmTasksRecursive(param_3,*(int *)(param_1 + 0x28) + 1,*(undefined8 *)(param_1 + 0x20))
    ;
  }
  return;
}

