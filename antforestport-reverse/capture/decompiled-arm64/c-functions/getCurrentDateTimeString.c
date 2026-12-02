
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

ID _getCurrentDateTimeString(void)

{
  ID IVar1;
  ID self;
  ID IVar2;
  
  IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  self = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
  IVar2 = NSLocale::localeWithLocaleIdentifier_
                    ((ID)PTR__OBJC_CLASS___NSLocale_00141870,&cf_en_US_POSIX);
  NSDateFormatter::setLocale_(self);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  NSDateFormatter::setDateFormat_(self,&cf_yyyy_MM_ddHH_mm_ss);
  IVar1 = NSDateFormatter::stringFromDate_(self,IVar1);
  return IVar1;
}

