void AntForestManager::doAwardCenter(ID param_1,SEL param_2)
{
  bVar1 = enableAutoFarmTasks(param_1);
  if ((bVar1 & 1) != 0) {
    IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar2);
    if (300.0 <= extraout_d0 - _doAwardCenter_lastAwardTime) {
      _doAwardCenter_lastAwardTime = extraout_d0;
      executeFarmScriptOnWebView_(param_1,IVar2);
    }
  }
  return;
}