
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestTaskListPanel::badgeColorForLevel_(ID param_1,SEL param_2,long_long param_3)

{
  ID local_18;
  
  if (param_3 == 0) {
    local_18 = UIColor::colorWithRed_green_blue_alpha_
                         ((ID)PTR__OBJC_CLASS___UIColor_001416a8,0,DAT_000ec270,DAT_000ec298,
                          0x3ff0000000000000);
  }
  else if (param_3 == 1) {
    local_18 = UIColor::colorWithRed_green_blue_alpha_
                         ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec280,DAT_000ec298,
                          DAT_000ec278,0x3ff0000000000000);
  }
  else if (param_3 == 2) {
    local_18 = UIColor::colorWithRed_green_blue_alpha_
                         ((ID)PTR__OBJC_CLASS___UIColor_001416a8,0x3feb333333333333,DAT_000ec290,
                          DAT_000ec288,0x3ff0000000000000);
  }
  else if (param_3 == 3) {
    local_18 = UIColor::systemGrayColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  }
  else {
    local_18 = UIColor::colorWithRed_green_blue_alpha_
                         ((ID)PTR__OBJC_CLASS___UIColor_001416a8,0x3fe6666666666666,
                          0x3fd3333333333333,0x3fd0000000000000,0x3ff0000000000000);
  }
  return local_18;
}

