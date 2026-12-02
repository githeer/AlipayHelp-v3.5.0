
/* Function Stack Size: 0x10 bytes */

void AntForestLogPanel::onLogUpdated(ID param_1,SEL param_2)

{
  NSObject::cancelPreviousPerformRequestsWithTarget_selector_object_
            ((ID)PTR__OBJC_CLASS___NSObject_00141818,param_1,PTR_s_refresh_00140200);
  objc_stub::performSelector_withObject_afterDelay_
            (param_1,0x3fc3333333333333,PTR_s_refresh_00140200,0);
  return;
}

