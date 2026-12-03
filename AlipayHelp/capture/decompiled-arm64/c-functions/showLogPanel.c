
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _showLogPanel(undefined8 param_1)

{
  int iVar1;
  undefined8 uVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  ID self;
  double in_d3;
  uint local_8c;
  ID local_58;
  ID local_50;
  ID local_40;
  ID local_38;
  ID local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_50 = (*(code *)PTR__objc_retain_00124190)(param_1);
  while( true ) {
    local_8c = 0;
    if (local_50 != 0) {
      uVar2 = _objc_opt_class(PTR__OBJC_CLASS___UIViewController_00141778);
      local_8c = _objc_opt_isKindOfClass(local_50,uVar2);
      local_8c = local_8c ^ 1;
    }
    if ((local_8c & 1) == 0) break;
    IVar3 = objc_stub::nextResponder(local_50);
    (*(code *)PTR__objc_release_00124188)(local_50);
    local_50 = IVar3;
  }
  local_58 = (*(code *)PTR__objc_retain_00124190)(local_50);
  if (local_58 == 0) {
    IVar3 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
    IVar4 = UIApplication::keyWindow(IVar3);
    local_58 = UIApplication::rootViewController(IVar4);
    (*(code *)PTR__objc_release_00124188)(0);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  while( true ) {
    IVar3 = objc_stub::presentedViewController(local_58);
    (*(code *)PTR__objc_release_00124188)();
    if (IVar3 == 0) break;
    IVar3 = objc_stub::presentedViewController(local_58);
    (*(code *)PTR__objc_release_00124188)(local_58);
    local_58 = IVar3;
  }
  if (local_58 != 0) {
    IVar3 = _objc_alloc_init(PTR_AntForestGoddessPanel_001418b8);
    objc_stub::setModalPresentationStyle_(IVar3,1);
    iVar1 = ___isPlatformVersionAtLeast(2,0x10,0);
    if (iVar1 == 0) {
      IVar4 = UISheetPresentationControllerDetent::mediumDetent
                        ((ID)PTR__OBJC_CLASS___UISheetPresentationControllerDetent_00141828);
      local_40 = IVar4;
      IVar5 = UISheetPresentationControllerDetent::largeDetent
                        ((ID)PTR__OBJC_CLASS___UISheetPresentationControllerDetent_00141828);
      local_38 = IVar5;
      IVar6 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_40,2);
      self = objc_stub::sheetPresentationController(IVar3);
      objc_stub::setDetents_(self,IVar6);
      (*(code *)PTR__objc_release_00124188)(self);
      (*(code *)PTR__objc_release_00124188)(IVar6);
      (*(code *)PTR__objc_release_00124188)(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar4);
      IVar4 = UIScreen::mainScreen((ID)PTR__OBJC_CLASS___UIScreen_00141840);
      UIScreen::bounds(IVar4);
      (*(code *)PTR__objc_release_00124188)(IVar4);
      if (in_d3 <= 736.0) {
        uVar2 = *(undefined8 *)PTR__UISheetPresentationControllerDetentIdentifierLarge_00124080;
        IVar4 = objc_stub::sheetPresentationController(IVar3);
        objc_stub::setSelectedDetentIdentifier_(IVar4,uVar2);
        (*(code *)PTR__objc_release_00124188)(IVar4);
      }
    }
    else {
      IVar4 = UISheetPresentationControllerDetent::customDetentWithIdentifier_resolver_
                        ((ID)PTR__OBJC_CLASS___UISheetPresentationControllerDetent_00141828,&cf_log,
                         &___block_literal_global_2014);
      local_30 = IVar4;
      IVar5 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_30,1);
      IVar6 = objc_stub::sheetPresentationController(IVar3);
      objc_stub::setDetents_(IVar6,IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar6);
      (*(code *)PTR__objc_release_00124188)(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar4);
    }
    objc_stub::presentViewController_animated_completion_(local_58,IVar3,1);
  }
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

