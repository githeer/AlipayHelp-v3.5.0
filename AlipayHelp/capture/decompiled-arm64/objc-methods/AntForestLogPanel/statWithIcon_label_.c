
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestLogPanel::statWithIcon_label_(ID param_1,SEL param_2,ID param_3,ID param_4)

{
  ID IVar1;
  ID IVar2;
  ID local_28;
  ID local_20;
  long local_18;
  
  local_18 = *(long *)PTR____stack_chk_guard_00124230;
  IVar1 = iconWithName_size_(param_1,param_3,24.0);
  IVar2 = _objc_alloc(PTR__OBJC_CLASS___UIStackView_00141718);
  local_28 = IVar1;
  local_20 = param_4;
  IVar1 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_28,2);
  IVar2 = UIStackView::initWithArrangedSubviews_(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  UIStackView::setSpacing_(IVar2,0x4020000000000000);
  UIStackView::setAlignment_(IVar2,3);
  IVar1 = (*(code *)PTR__objc_retain_00124190)(IVar2);
  if (*(long *)PTR____stack_chk_guard_00124230 - local_18 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_18);
  }
  return IVar1;
}

