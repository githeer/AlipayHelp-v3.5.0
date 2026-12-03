
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___portDoFlushMessageQueue_block_invoke_2(void)

{
  undefined8 uVar1;
  ID IVar2;
  
  IVar2 = NSRegularExpression::regularExpressionWithPattern_options_error_
                    ((ID)PTR__OBJC_CLASS___NSRegularExpression_001418d0,
                     &cf_____cleanedUserId_userId___s___s__________,0,0);
  uVar1 = _portDoFlushMessageQueue_userRegex;
  _portDoFlushMessageQueue_userRegex = IVar2;
  (*(code *)PTR__objc_release_00124188)(uVar1);
  return;
}

