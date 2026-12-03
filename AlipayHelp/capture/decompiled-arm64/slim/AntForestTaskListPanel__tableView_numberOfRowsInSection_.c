long_long AntForestTaskListPanel::tableView_numberOfRowsInSection_
                    (ID param_1,SEL param_2,ID param_3,long_long param_4)
{
  bVar1 = true;
  if (-1 < (long)param_4) {
    IVar2 = levels(param_1);
    IVar3 = objc_stub::count(IVar2);
    bVar1 = (long)IVar3 <= (long)param_4;
  }
  if (bVar1) {
  }
  else {
    IVar2 = levels(param_1);
    IVar3 = objc_stub::objectAtIndexedSubscript_(IVar2,param_4);
    local_18 = objc_stub::count(IVar3);
  }
  return local_18;
}