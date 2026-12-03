
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___canReviveFriendBubble_block_invoke_2(void)

{
  undefined8 uVar1;
  ID IVar2;
  
  IVar2 = NSSet::setWithObjects_((ID)PTR__OBJC_CLASS___NSSet_00141878,&cf_userId);
  uVar1 = _canReviveFriendBubble_excludedNameKeys;
  _canReviveFriendBubble_excludedNameKeys = IVar2;
  (*(code *)PTR__objc_release_00124188)(uVar1);
  return;
}

