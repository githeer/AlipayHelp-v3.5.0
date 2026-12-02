
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::waterTransferOnce(ID param_1,SEL param_2)

{
  cfstringStruct *pcVar1;
  undefined *puVar2;
  bool bVar3;
  ID IVar4;
  ID IVar5;
  dispatch_time_t dVar6;
  cfstringStruct *local_150;
  cfstringStruct *local_120;
  undefined *local_110;
  undefined4 local_108;
  undefined4 local_104;
  code *local_100;
  undefined *local_f8;
  undefined8 local_f0;
  long local_e8;
  ID local_e0;
  undefined8 local_d8;
  long local_d0;
  SEL local_c8;
  ID local_c0;
  cfstringStruct *local_b8;
  undefined8 local_b0;
  cfstringStruct *local_a8;
  cfstringStruct *local_a0;
  cfstringStruct *local_98;
  cfstringStruct *local_90;
  cfstringStruct *local_88;
  cfstringStruct *local_80;
  cfstringStruct *local_78;
  cfstringStruct *local_70;
  cfstringStruct *local_68;
  ID local_60;
  ID local_58;
  cfstringStruct *local_50;
  cfstringStruct *local_48;
  cfstringStruct *local_40;
  cfstringStruct *local_38;
  cfstringStruct *local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  _waterRequestToken = _waterRequestToken + 1;
  _waterAwaitingLimit = 0;
  _waterAwaitingTransfer = 1;
  local_d0 = _waterRequestToken;
  local_c8 = param_2;
  local_c0 = param_1;
  bVar3 = waterReminderEnabled(param_1);
  pcVar1 = &cf_true;
  if ((bVar3 & 1) == 0) {
    pcVar1 = &cf_false;
  }
  local_d8 = (*(code *)PTR__objc_retain_00124190)(pcVar1);
  puVar2 = PTR__OBJC_CLASS___NSNumber_001417d0;
  local_a8 = &cf_bizNo;
  if (_waterCurrentBizNo == (cfstringStruct *)0x0) {
    local_120 = &cf___;
  }
  else {
    local_120 = _waterCurrentBizNo;
  }
  local_68 = local_120;
  local_a0 = &cf_energyId;
  IVar4 = objc_stub::waterEnergyId(local_c0);
  IVar4 = NSNumber::numberWithInteger_((ID)puVar2,IVar4);
  local_98 = &cf_extInfo;
  local_b8 = &cf_sendChat;
  local_b0 = local_d8;
  local_60 = IVar4;
  IVar5 = NSDictionary::dictionaryWithObjects_forKeys_count_
                    ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_b0,&local_b8,1);
  local_90 = &cf_from;
  local_50 = &cf_friendIndex;
  local_88 = &cf_source;
  local_48 = &cf_chInfo_ch_appcenter__chsub_9patch;
  local_80 = &cf_targetUser;
  if (_waterCurrentUserId == (cfstringStruct *)0x0) {
    local_150 = &cf___;
  }
  else {
    local_150 = _waterCurrentUserId;
  }
  local_40 = local_150;
  local_78 = &cf_transferType;
  local_38 = &cf_WATERING;
  local_70 = &cf_version;
  local_30 = &cf_20241025;
  local_58 = IVar5;
  local_e0 = NSDictionary::dictionaryWithObjects_forKeys_count_
                       ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_68,&local_a8,8);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = local_c0;
  puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
  objc_stub::waterReminderEnabled(local_c0);
  IVar5 = NSString::stringWithFormat_((ID)puVar2,&cf_Gm4l);
  objc_stub::recordStage_(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  objc_stub::waterSendRPC_body_(local_c0,&cf_alipay_antmember_forest_h5_transferEnergy,local_e0);
  dVar6 = _dispatch_time(0,3000000000);
  puVar2 = PTR___dispatch_main_q_00124240;
  local_110 = PTR___NSConcreteStackBlock_00124210;
  local_108 = 0xc2000000;
  local_104 = 0;
  local_100 = ___37__AntForestManager_waterTransferOnce__block_invoke;
  local_f8 = &___block_descriptor_48_e8_32s_e5_v8__0l;
  local_e8 = local_d0;
  local_f0 = (*(code *)PTR__objc_retain_00124190)(local_c0);
  _dispatch_after(dVar6,puVar2,&local_110);
  (*(code *)PTR__objc_release_00124188)(puVar2);
  local_f0 = 0;
  local_e0 = 0;
  local_d8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

