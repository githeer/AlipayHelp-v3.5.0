
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID Tool::extractTitleFromXMLString_(ID param_1,SEL param_2,ID param_3)

{
  ID self;
  ID IVar1;
  undefined8 extraout_x1;
  undefined8 local_68;
  ID local_60;
  undefined8 local_58;
  ID local_50;
  SEL local_48;
  ID local_40;
  ID local_30;
  undefined8 local_28;
  undefined8 local_20;
  ID local_18;
  
  local_58 = 0;
  local_68 = 0;
  local_50 = param_3;
  local_48 = param_2;
  local_40 = param_1;
  self = NSRegularExpression::regularExpressionWithPattern_options_error_
                   ((ID)PTR__OBJC_CLASS___NSRegularExpression_001418d0,&cf_<title>_____<_title>,1,
                    &local_68);
  IVar1 = local_50;
  local_58 = local_68;
  if (self != 0) {
    local_60 = self;
    local_30 = objc_stub::length(local_50);
    local_28 = 0;
    local_20 = 0;
    local_18 = local_30;
    IVar1 = NSRegularExpression::firstMatchInString_options_range_(self,IVar1,0,0,local_30);
    if (IVar1 != 0) {
      IVar1 = NSRegularExpression::rangeAtIndex_(IVar1,1);
      IVar1 = objc_stub::substringWithRange_(local_50,IVar1,extraout_x1);
      IVar1 = (*(code *)PTR__objc_retain_00124190)(IVar1);
      return IVar1;
    }
  }
  return 0;
}

