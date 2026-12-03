
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::ensureBackgroundPulseTimer(ID param_1,SEL param_2)

{
  undefined *local_58;
  undefined4 local_50;
  undefined4 local_4c;
  code *local_48;
  undefined *local_40;
  undefined8 local_38;
  SEL local_30;
  ID local_28;
  undefined **local_20;
  undefined8 *local_18;
  
  local_58 = PTR___NSConcreteStackBlock_00124210;
  local_50 = 0xc2000000;
  local_4c = 0;
  local_48 = ___46__AntForestManager_ensureBackgroundPulseTimer__block_invoke;
  local_40 = &___block_descriptor_40_e8_32s_e5_v8__0l;
  local_30 = param_2;
  local_28 = param_1;
  local_38 = (*(code *)PTR__objc_retain_00124190)(param_1);
  local_18 = &_ensureBackgroundPulseTimer_onceToken;
  if (_ensureBackgroundPulseTimer_onceToken + 1 != 0) {
    local_20 = &local_58;
    _dispatch_once(_ensureBackgroundPulseTimer_onceToken + 1,&_ensureBackgroundPulseTimer_onceToken,
                   &local_58);
  }
  return;
}

