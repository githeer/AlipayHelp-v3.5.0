ID AntForestManager::afpOrchardTaobaoData_(ID param_1,SEL param_2,ID param_3)
{
  uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar2 = _objc_opt_isKindOfClass(param_3,uVar1);
  if ((uVar2 & 1) == 0) {
  }
  else {
    IVar3 = afpFindValueForKey_inObject_depth_(param_1,0x12ca78,param_3,0);
    uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar2 = _objc_opt_isKindOfClass(IVar3,uVar1);
    if ((uVar2 & 1) == 0) {
      uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
      uVar2 = _objc_opt_isKindOfClass(IVar3,uVar1);
      if ((uVar2 & 1) != 0) {
        IVar3 = objc_stub::dataUsingEncoding_(IVar3,4);
        if (IVar3 == 0) {
        }
        else {
          local_88 = NSJSONSerialization::JSONObjectWithData_options_error_
                               ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,IVar3,0,0);
          local_58 = local_88;
        }
        if (IVar3 != 0) {
        }
        uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
        uVar2 = _objc_opt_isKindOfClass(uVar1,uVar4);
        if ((uVar2 & 1) != 0) {
          return IVar3;
        }
      }
    }
    else {
    }
  }
  return local_18;
}