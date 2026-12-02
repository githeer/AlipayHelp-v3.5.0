void AntForestExtModules::markRunForModule_now_(ID param_1,SEL param_2,ID param_3,double param_4)
{
  IVar1 = NSNumber::numberWithDouble_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,param_4);
  IVar2 = lastRun(param_1);
  objc_stub::setObject_forKeyedSubscript_(IVar2,IVar1,param_3);
  IVar1 = todayKey(param_1);
  IVar2 = daily(param_1);
  IVar3 = objc_stub::objectForKeyedSubscript_(IVar2,param_3);
  IVar2 = objc_stub::objectForKeyedSubscript_(IVar3,&cf_day);
  IVar4 = objc_stub::isEqualToString_(IVar2,IVar1);
  local_89 = (IVar4 & 1) == 0;
  if (local_89) {
    local_c8 = 1;
  }
  else {
    local_88 = objc_stub::objectForKeyedSubscript_(IVar3,&cf_count);
    IVar3 = objc_stub::integerValue(local_88);
    local_c8 = IVar3 + 1;
  }
  local_89 = !local_89;
  if (local_89) {
  }
  local_48 = &cf_day;
  local_40 = &cf_count;
  local_38 = IVar1;
  IVar1 = NSNumber::numberWithInteger_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,local_c8);
  local_30 = IVar1;
  IVar2 = NSDictionary::dictionaryWithObjects_forKeys_count_
                    ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_38,&local_48,2);
  IVar3 = daily(param_1);
  objc_stub::setObject_forKeyedSubscript_(IVar3,IVar2,param_3);
  }
  return;
}