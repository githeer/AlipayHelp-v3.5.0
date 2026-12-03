
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x18 bytes */

long_long AFStepSimulator::simulatedStepForRealStep_(ID param_1,SEL param_2,long_long param_3)

{
  uint uVar1;
  undefined *self;
  bool bVar2;
  bool bVar3;
  long_long lVar4;
  long_long lVar5;
  undefined8 uVar6;
  ID IVar7;
  ID IVar8;
  ID self_00;
  u_int32_t uVar9;
  double extraout_d0;
  double dVar10;
  byte *local_80;
  uint local_74;
  long_long local_28;
  
  bVar3 = enabled(param_1);
  if (((bVar3 & 1) != 0) && (lVar4 = minStep(param_1), 0 < (long)lVar4)) {
    lVar4 = maxStep(param_1);
    lVar5 = minStep(param_1);
    if (((long)lVar5 <= (long)lVar4) && (lVar4 = maxStep(param_1), (long)lVar4 < 0xf4241)) {
      lVar4 = maxStep(param_1);
      lVar5 = minStep(param_1);
      uVar9 = ((int)lVar4 - (int)lVar5) + 1;
      lVar4 = mode(param_1);
      if (lVar4 == 1) {
        uVar6 = (*(code *)PTR__objc_retain_00124190)(param_1);
        _objc_sync_enter();
        NSDate::timeIntervalSinceReferenceDate((ID)PTR__OBJC_CLASS___NSDate_00141768);
        lVar4 = recentRandomStep(param_1);
        if ((lVar4 == 0) || (dVar10 = recentRandomStepTime(param_1), 1.0 <= extraout_d0 - dVar10)) {
          lVar4 = minStep(param_1);
          uVar9 = _arc4random_uniform(uVar9);
          setRecentRandomStep_(param_1,lVar4 + uVar9);
          setRecentRandomStepTime_(param_1,extraout_d0);
          local_28 = recentRandomStep(param_1);
        }
        else {
          local_28 = recentRandomStep(param_1);
        }
        _objc_sync_exit(uVar6);
        (*(code *)PTR__objc_release_00124188)(uVar6);
        return local_28;
      }
      IVar7 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
      NSDateFormatter::setDateFormat_(IVar7,&cf_yyyy_MM_dd);
      IVar8 = NSLocale::localeWithLocaleIdentifier_
                        ((ID)PTR__OBJC_CLASS___NSLocale_00141870,&cf_en_US_POSIX);
      NSDateFormatter::setLocale_(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar8);
      IVar8 = NSTimeZone::localTimeZone((ID)PTR__OBJC_CLASS___NSTimeZone_00141968);
      NSDateFormatter::setTimeZone_(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar8);
      self = PTR__OBJC_CLASS___NSString_001416d0;
      IVar8 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      IVar7 = NSDateFormatter::stringFromDate_(IVar7);
      minStep(param_1);
      maxStep(param_1);
      self_00 = NSString::stringWithFormat_((ID)self,&cf_____ld__ld);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar8);
      local_74 = 0x811c9dc5;
      _objc_retainAutorelease();
      local_80 = (byte *)NSString::UTF8String(self_00);
      while( true ) {
        bVar2 = false;
        if (local_80 != (byte *)0x0) {
          bVar2 = *local_80 != 0;
        }
        if (!bVar2) break;
        local_74 = (local_74 ^ *local_80) * 0x1000193;
        local_80 = local_80 + 1;
      }
      lVar4 = minStep(param_1);
      uVar1 = 0;
      if (uVar9 != 0) {
        uVar1 = local_74 / uVar9;
      }
      return lVar4 + (local_74 - uVar1 * uVar9);
    }
  }
  return param_3;
}

