
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::answerManorClassroomQuestion(ID param_1,SEL param_2)

{
  undefined *puVar1;
  bool bVar2;
  ID IVar3;
  dispatch_time_t dVar4;
  undefined *local_60;
  undefined4 local_58;
  undefined4 local_54;
  code *local_50;
  undefined *local_48;
  undefined8 local_40;
  ID local_30;
  undefined8 local_28;
  SEL local_20;
  ID local_18;
  
  local_20 = param_2;
  local_18 = param_1;
  bVar2 = enableAutoManor(param_1);
  if ((bVar2 & 1) != 0) {
    local_28 = _getCurrentDateString();
    IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    local_30 = NSUserDefaults::stringForKey_(IVar3,&cf_lastManorAnswerDate);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = objc_stub::isEqualToString_(local_30,local_28);
    if ((IVar3 & 1) == 0) {
      objc_stub::recordStage_(local_18,&cf__Vck_WeQ_V_XRT_3zb1);
      objc_stub::executeManorScriptOnWebView_(local_18,&::cf__);
      dVar4 = _dispatch_time(0,1200000000);
      puVar1 = PTR___dispatch_main_q_00124240;
      local_60 = PTR___NSConcreteStackBlock_00124210;
      local_58 = 0xc2000000;
      local_54 = 0;
      local_50 = ___48__AntForestManager_answerManorClassroomQuestion__block_invoke;
      local_48 = &___block_descriptor_40_e8_32s_e5_v8__0l;
      local_40 = (*(code *)PTR__objc_retain_00124190)(local_18);
      _dispatch_after(dVar4,puVar1,&local_60);
      (*(code *)PTR__objc_release_00124188)(puVar1);
    }
  }
  return;
}

