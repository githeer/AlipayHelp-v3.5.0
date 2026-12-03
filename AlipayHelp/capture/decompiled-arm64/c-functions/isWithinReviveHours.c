
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

bool _isWithinReviveHours(void)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  
  IVar2 = NSCalendar::currentCalendar((ID)PTR__OBJC_CLASS___NSCalendar_00141930);
  IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  IVar2 = NSCalendar::components_fromDate_(IVar2,0x20);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar3 = NSCalendar::hour(IVar2);
  bVar1 = false;
  if (5 < (long)IVar3) {
    IVar2 = NSCalendar::hour(IVar2);
    bVar1 = (long)IVar2 < 0x18;
  }
  return bVar1;
}

