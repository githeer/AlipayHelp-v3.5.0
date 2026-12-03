
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___isMultiStageTaskFromDict_block_invoke(void)

{
  undefined8 uVar1;
  ID IVar2;
  
  IVar2 = NSRegularExpression::regularExpressionWithPattern_options_error_
                    ((ID)PTR__OBJC_CLASS___NSRegularExpression_001418d0,
                     &cf_canDoTaskTimesLimit___d__,0,0);
  uVar1 = _isMultiStageTaskFromDict_limitRegex;
  _isMultiStageTaskFromDict_limitRegex = IVar2;
  (*(code *)PTR__objc_release_00124188)(uVar1);
  return;
}

