void AntForestGoddessSettingsPanel::tableView_didSelectRowAtIndexPath_
               (ID param_1,SEL param_2,ID param_3,ID param_4)
{
  IVar1 = sections(param_1);
  IVar2 = objc_stub::section(param_4);
  IVar2 = objc_stub::objectAtIndexedSubscript_(IVar1,IVar2);
  self = objc_stub::objectForKeyedSubscript_(IVar2,&cf_items);
  IVar3 = objc_stub::row(param_4);
  IVar3 = objc_stub::objectAtIndexedSubscript_(self,IVar3);
  IVar1 = objc_stub::objectAtIndexedSubscript_(IVar3,2);
  IVar2 = objc_stub::hasPrefix_(IVar1,&cf_ACTION_);
  if ((IVar2 & 1) != 0) {
    IVar1 = objc_stub::substringFromIndex_(IVar1,7);
    op = (SEL)_NSSelectorFromString();
    uVar4 = _objc_opt_respondsToSelector(param_1,op);
    if ((uVar4 & 1) != 0) {
      _objc_msgSend(param_1,op);
    }
    objc_stub::deselectRowAtIndexPath_animated_(param_3,param_4,1);
  }
  return;
}