
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

bool _isWithinTaskActiveHours(void)

{
  ID IVar1;
  ID IVar2;
  ID local_30;
  ID local_28;
  
  IVar1 = _getTaskActiveStartTimeString();
  IVar1 = objc_stub::componentsSeparatedByString_(IVar1,&cf__);
  local_28 = 7;
  local_30 = 0;
  IVar2 = objc_stub::count(IVar1);
  if (IVar2 < 2) {
    IVar2 = objc_stub::count(IVar1,IVar2 - 2);
    if (IVar2 == 1) {
      IVar1 = objc_stub::objectAtIndexedSubscript_(IVar1,0,0);
      local_28 = objc_stub::integerValue(IVar1);
      (*(code *)PTR__objc_release_00124188)(IVar1);
    }
  }
  else {
    IVar2 = objc_stub::objectAtIndexedSubscript_(IVar1,0);
    local_28 = objc_stub::integerValue(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar1 = objc_stub::objectAtIndexedSubscript_(IVar1,1);
    local_30 = objc_stub::integerValue(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  IVar1 = NSCalendar::currentCalendar((ID)PTR__OBJC_CLASS___NSCalendar_00141930);
  IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  IVar1 = NSCalendar::components_fromDate_(IVar1,0x60);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = NSCalendar::hour(IVar1);
  IVar1 = NSCalendar::minute(IVar1);
  return (long)(local_28 * 0x3c + local_30) <= (long)(IVar2 * 0x3c + IVar1);
}

