
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* Function Stack Size: 0x10 bytes */

void AntForestSettingsPanel::exportLog(ID param_1,SEL param_2)

{
  bool bVar1;
  undefined *puVar2;
  undefined8 uVar3;
  ID IVar4;
  ID self;
  long lVar5;
  ID local_320;
  ulong local_2f0;
  ulong local_2e8;
  ulong local_2b0;
  ulong local_2a8;
  undefined *local_268;
  undefined *local_258;
  ID local_230;
  ID local_220;
  ID local_210;
  undefined1 auStack_1e8 [8];
  long local_1e0;
  long *local_1d8;
  undefined8 local_1a8;
  undefined1 auStack_1a0 [8];
  long local_198;
  long *local_190;
  undefined8 local_160;
  ID local_158;
  ID local_150;
  ID local_148;
  ID local_140;
  SEL local_138;
  ID local_130;
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_138 = param_2;
  local_130 = param_1;
  local_140 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  puVar2 = (undefined *)AntForestManager::logRecord(local_140);
  if (puVar2 == (undefined *)0x0) {
    local_258 = PTR____NSArray0__struct_00124328;
  }
  else {
    local_258 = puVar2;
  }
  local_148 = (*(code *)PTR__objc_retain_00124190)(local_258);
  (*(code *)PTR__objc_release_00124188)(puVar2);
  puVar2 = (undefined *)objc_stub::probeRecords(local_140);
  if (puVar2 == (undefined *)0x0) {
    local_268 = PTR____NSArray0__struct_00124328;
  }
  else {
    local_268 = puVar2;
  }
  local_150 = (*(code *)PTR__objc_retain_00124190)(local_268);
  (*(code *)PTR__objc_release_00124188)(puVar2);
  local_158 = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
  NSMutableString::appendString_(local_158,&cf__);
  IVar4 = local_158;
  uVar3 = _getCurrentDateTimeString();
  objc_stub::appendFormat_(IVar4,&cf__);
  (*(code *)PTR__objc_release_00124188)(uVar3);
  IVar4 = local_158;
  objc_stub::count(local_148);
  objc_stub::count(local_150);
  objc_stub::appendFormat_(IVar4,&cf__);
  objc_stub::appendString_
            (local_158,&cf______________________________________________________________);
  _memset(auStack_1a0,0,0x40);
  IVar4 = (*(code *)PTR__objc_retain_00124190)(local_148);
  local_2a8 = objc_stub::countByEnumeratingWithState_objects_count_
                        (IVar4,auStack_1a0,auStack_a8,0x10);
  if (local_2a8 != 0) {
    lVar5 = *local_190;
    local_2b0 = 0;
    do {
      do {
        if (*local_190 - lVar5 != 0) {
          _objc_enumerationMutation(*local_190 - lVar5,IVar4);
        }
        local_160 = *(undefined8 *)(local_198 + local_2b0 * 8);
        objc_stub::appendFormat_(local_158,&cf___);
        local_2b0 = local_2b0 + 1;
      } while (local_2b0 < local_2a8);
      local_2a8 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar4,auStack_1a0,auStack_a8,0x10);
      local_2b0 = 0;
    } while (local_2a8 != 0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = objc_stub::count(local_150);
  if (IVar4 != 0) {
    objc_stub::appendString_(local_158,&cf_newline_s_);
    _memset(auStack_1e8,0,0x40);
    IVar4 = (*(code *)PTR__objc_retain_00124190)(local_150);
    local_2e8 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar4,auStack_1e8,auStack_128,0x10);
    if (local_2e8 != 0) {
      lVar5 = *local_1d8;
      local_2f0 = 0;
      do {
        do {
          if (*local_1d8 - lVar5 != 0) {
            _objc_enumerationMutation(*local_1d8 - lVar5,IVar4);
          }
          local_1a8 = *(undefined8 *)(local_1e0 + local_2f0 * 8);
          objc_stub::appendFormat_(local_158,&cf___);
          local_2f0 = local_2f0 + 1;
        } while (local_2f0 < local_2e8);
        local_2e8 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar4,auStack_1e8,auStack_128,0x10);
        local_2f0 = 0;
      } while (local_2e8 != 0);
    }
    (*(code *)PTR__objc_release_00124188)(IVar4);
  }
  uVar3 = (*(code *)PTR__objc_retain_00124190)(local_158);
  IVar4 = UIPasteboard::generalPasteboard((ID)PTR__OBJC_CLASS___UIPasteboard_001417e8);
  UIPasteboard::setString_(IVar4,uVar3);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = objc_stub::dumpLogToFixedPath(local_140);
  (*(code *)PTR__objc_retain_00124190)(&cf__var_mobile_Documents_AntForestPort_afp_log_latest_txt);
  puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
  bVar1 = (IVar4 & 1) == 0;
  if (bVar1) {
    objc_stub::count(local_148);
    local_320 = NSString::stringWithFormat_((ID)puVar2,&cf__Y6R);
    local_220 = local_320;
  }
  else {
    objc_stub::count(local_148);
    local_320 = NSString::stringWithFormat_((ID)puVar2,&cf___Q);
    local_210 = local_320;
  }
  uVar3 = (*(code *)PTR__objc_retain_00124190)(local_320);
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_220);
  }
  else {
    (*(code *)PTR__objc_release_00124188)(local_210);
  }
  self = objc_stub::view(local_130);
  objc_stub::makeToast_duration_position_(self,0x400c000000000000,uVar3,_CSToastPositionCenter);
  (*(code *)PTR__objc_release_00124188)(self);
  puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
  objc_stub::count(local_148);
  bVar1 = (IVar4 & 1) != 0;
  if (bVar1) {
    local_230 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&::cf_space_s_);
  }
  IVar4 = NSString::stringWithFormat_((ID)puVar2,&cfstringStruct_00127358);
  objc_stub::recordStage_(local_140);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_230);
  }
  local_158 = 0;
  local_150 = 0;
  local_148 = 0;
  local_140 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

