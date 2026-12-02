
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestLogPanel::showIntervalSettings(ID param_1,SEL param_2)

{
  ID self;
  ID IVar1;
  ID IVar2;
  ID self_00;
  ID local_20;
  long local_18;
  
  local_18 = *(long *)PTR____stack_chk_guard_00124230;
  self = _objc_alloc_init(PTR_AntForestIntervalPanel_00141820);
  objc_stub::setModalPresentationStyle_(self,1);
  IVar1 = UISheetPresentationControllerDetent::mediumDetent
                    ((ID)PTR__OBJC_CLASS___UISheetPresentationControllerDetent_00141828);
  local_20 = IVar1;
  IVar2 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_20,1);
  self_00 = objc_stub::sheetPresentationController(self);
  objc_stub::setDetents_(self_00,IVar2);
  (*(code *)PTR__objc_release_00124188)(self_00);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  objc_stub::presentViewController_animated_completion_(param_1,self,1);
  if (*(long *)PTR____stack_chk_guard_00124230 - local_18 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_18);
  }
  return;
}

