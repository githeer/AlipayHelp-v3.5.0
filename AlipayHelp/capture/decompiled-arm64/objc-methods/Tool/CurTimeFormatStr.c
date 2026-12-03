
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

ID Tool::CurTimeFormatStr(ID param_1,SEL param_2)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = _objc_opt_new(PTR__OBJC_CLASS___NSDateFormatter_00141728);
  objc_stub::setDateFormat_(IVar1,&cf_YYYY_MM_ddHH_mm_ss);
  IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  IVar1 = objc_stub::stringFromDate_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar1 = (*(code *)PTR__objc_retain_00124190)(IVar1);
  return IVar1;
}

