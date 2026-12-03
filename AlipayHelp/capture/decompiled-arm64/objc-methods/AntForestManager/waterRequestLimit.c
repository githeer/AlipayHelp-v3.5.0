
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::waterRequestLimit(ID param_1,SEL param_2)

{
  undefined *puVar1;
  ID IVar2;
  dispatch_time_t dVar3;
  cfstringStruct *local_58;
  cfstringStruct *local_50;
  cfstringStruct *local_48;
  cfstringStruct *local_40;
  cfstringStruct *local_38;
  cfstringStruct *local_30;
  undefined8 local_28;
  cfstringStruct *local_20;
  long local_18;
  
  local_18 = *(long *)PTR____stack_chk_guard_00124230;
  _waterRequestToken = _waterRequestToken + 1;
  _waterAwaitingHome = 0;
  _waterAwaitingLimit = 1;
  _waterRetryCount = 0;
  local_58 = &cf_queryBizType;
  local_38 = &cf_waterLimit;
  local_50 = &cf_source;
  local_30 = &cf_SELF_HOME;
  local_48 = &cf_targetUserId;
  local_28 = _waterCurrentUserId;
  local_40 = &cf_version;
  local_20 = &cf_20230501;
  IVar2 = NSDictionary::dictionaryWithObjects_forKeys_count_
                    ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_38,&local_58,4);
  waterSendRPC_body_(param_1,0x12b1f8,IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  dVar3 = _dispatch_time(0,3000000000);
  puVar1 = PTR___dispatch_main_q_00124240;
  (*(code *)PTR__objc_retain_00124190)(param_1);
  _dispatch_after(dVar3,puVar1);
  (*(code *)PTR__objc_release_00124188)(puVar1);
  if (*(long *)PTR____stack_chk_guard_00124230 - local_18 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_18);
  }
  return;
}

