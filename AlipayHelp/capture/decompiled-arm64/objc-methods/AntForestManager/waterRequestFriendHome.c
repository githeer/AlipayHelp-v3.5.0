
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::waterRequestFriendHome(ID param_1,SEL param_2)

{
  undefined *puVar1;
  ID IVar2;
  dispatch_time_t dVar3;
  cfstringStruct *local_b8;
  cfstringStruct *local_b0;
  cfstringStruct *local_a8;
  cfstringStruct *local_a0;
  cfstringStruct *local_98;
  cfstringStruct *local_90;
  cfstringStruct *local_88;
  cfstringStruct *local_80;
  cfstringStruct *local_78;
  undefined8 local_70;
  cfstringStruct *local_68;
  cfstringStruct *local_60;
  cfstringStruct *local_58;
  undefined **local_50;
  undefined *local_48;
  undefined *local_40;
  undefined **local_38;
  undefined **local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  _waterRequestToken = _waterRequestToken + 1;
  _waterAwaitingHome = 1;
  _waterAwaitingTransfer = 0;
  _waterAwaitingLimit = 0;
  local_b8 = &cf_userId;
  local_70 = _waterCurrentUserId;
  local_b0 = &cf_version;
  local_68 = &cf_20241025;
  local_a8 = &cf_source;
  local_60 = &cf_chInfo_ch_appcenter__chsub_9patch;
  local_a0 = &cf_fromAct;
  local_58 = &cf_TAKE_LOOK;
  local_98 = &cf_configVersionMap;
  local_50 = &PTR__OBJC_CLASS___NSConstantDictionary_00139758;
  local_90 = &cf_skipWhackMole;
  local_48 = PTR____kCFBooleanFalse_00124338;
  local_88 = &cf_activityParam;
  local_40 = PTR____NSDictionary0__struct_00124330;
  local_80 = &cf_currentEnergy;
  local_38 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_00139a30;
  local_78 = &cf_currentVitalityAmount;
  local_30 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_00139a48;
  IVar2 = NSDictionary::dictionaryWithObjects_forKeys_count_
                    ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_70,&local_b8,9);
  waterSendRPC_body_(param_1,0x12b1b8,IVar2);
  dVar3 = _dispatch_time(0,3000000000);
  puVar1 = PTR___dispatch_main_q_00124240;
  (*(code *)PTR__objc_retain_00124190)(param_1);
  _dispatch_after(dVar3,puVar1);
  (*(code *)PTR__objc_release_00124188)(puVar1);
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

