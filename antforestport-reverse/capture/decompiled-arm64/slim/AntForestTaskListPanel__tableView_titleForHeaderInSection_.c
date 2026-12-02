ID AntForestTaskListPanel::tableView_titleForHeaderInSection_
             (ID param_1,SEL param_2,ID param_3,long_long param_4)
{
  bVar1 = true;
  if (-1 < (long)param_4) {
    IVar2 = levels(param_1);
    IVar3 = objc_stub::count(IVar2);
    bVar1 = (long)IVar3 <= (long)param_4;
  }
  self = PTR__OBJC_CLASS___NSString_001416d0;
  if (bVar1) {
  }
  else {
    IVar2 = levelTitles(param_1);
    IVar3 = objc_stub::objectAtIndexedSubscript_(IVar2,param_4);
    self_00 = levels(param_1);
    self_01 = objc_stub::objectAtIndexedSubscript_(self_00,param_4);
    objc_stub::count(self_01);
    local_18 = NSString::stringWithFormat_((ID)self,&::cf__);
  }
  return local_18;
}