
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___scheduleButtonCollapse_block_invoke(long param_1)

{
  bool bVar1;
  ID IVar2;
  ID self;
  ID IVar3;
  
  IVar2 = objc_stub::superview(*(ID *)(param_1 + 0x20));
  bVar1 = false;
  if (IVar2 != 0) {
    self = _objc_getAssociatedObject
                     (*(undefined8 *)(param_1 + 0x20),_AntForestButtonCollapseTokenKey);
    IVar3 = objc_stub::integerValue(self);
    bVar1 = IVar3 == *(ID *)(param_1 + 0x28);
    (*(code *)PTR__objc_release_00124188)(self);
  }
  (*(code *)PTR__objc_release_00124188)(IVar2);
  if (bVar1) {
    _setButtonCollapsed(*(undefined8 *)(param_1 + 0x20),1,1);
  }
  return;
}

