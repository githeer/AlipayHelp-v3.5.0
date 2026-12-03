
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

bool AntForestManager::dumpLogSnapshot_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  undefined8 uVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  long lVar6;
  long lVar7;
  ulong local_418;
  ulong local_410;
  ulong local_3c0;
  ulong local_3b8;
  ulong local_340;
  ulong local_338;
  undefined1 auStack_2f8 [8];
  long local_2f0;
  long *local_2e8;
  ID local_2b8;
  ID local_2b0;
  ID local_2a8;
  ID local_2a0;
  undefined1 auStack_298 [8];
  long local_290;
  long *local_288;
  ID local_258;
  ID local_250;
  ID local_248;
  ID local_240;
  ID local_238;
  ID local_230;
  ID local_228;
  undefined1 auStack_220 [8];
  long local_218;
  long *local_210;
  undefined8 local_1e0;
  ID local_1d8;
  int local_1cc;
  ID local_1c8;
  SEL local_1c0;
  ID local_1b8;
  byte local_1a9;
  undefined1 auStack_1a8 [128];
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_1c8 = param_3;
  local_1c0 = param_2;
  local_1b8 = param_1;
  IVar1 = objc_stub::count(param_3);
  if (IVar1 == 0) {
    local_1a9 = 0;
    local_1cc = 1;
  }
  else {
    local_1d8 = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
    NSMutableString::appendString_(local_1d8,&cf__);
    IVar1 = local_1d8;
    uVar2 = _getCurrentDateTimeString();
    objc_stub::appendFormat_(IVar1,&cf__);
    (*(code *)PTR__objc_release_00124188)(uVar2);
    IVar1 = local_1d8;
    objc_stub::count(local_1c8);
    objc_stub::appendFormat_(IVar1,&cf__);
    objc_stub::appendString_
              (local_1d8,&cf______________________________________________________________);
    _memset(auStack_220,0,0x40);
    IVar1 = (*(code *)PTR__objc_retain_00124190)(local_1c8);
    local_338 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar1,auStack_220,auStack_a8,0x10);
    if (local_338 != 0) {
      lVar6 = *local_210;
      local_340 = 0;
      do {
        do {
          if (*local_210 - lVar6 != 0) {
            _objc_enumerationMutation(*local_210 - lVar6,IVar1);
          }
          local_1e0 = *(undefined8 *)(local_218 + local_340 * 8);
          objc_stub::appendFormat_(local_1d8,&cf___);
          local_340 = local_340 + 1;
        } while (local_340 < local_338);
        local_338 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar1,auStack_220,auStack_a8,0x10);
        local_340 = 0;
      } while (local_338 != 0);
    }
    (*(code *)PTR__objc_release_00124188)(IVar1);
    local_228 = (*(code *)PTR__objc_retain_00124190)(local_1d8);
    local_230 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_001418f8);
    local_238 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
    NSMutableArray::addObject_(local_238,&cf__var_mobile_Documents_AntForestPort);
    IVar1 = _NSSearchPathForDirectoriesInDomains(9,1,1);
    local_240 = objc_stub::firstObject(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar3 = objc_stub::length(local_240);
    IVar1 = local_238;
    if (IVar3 != 0) {
      IVar3 = objc_stub::stringByAppendingPathComponent_(local_240,&cf_AntForestPort);
      objc_stub::addObject_(IVar1);
      (*(code *)PTR__objc_release_00124188)(IVar3);
    }
    IVar1 = local_238;
    IVar3 = _NSTemporaryDirectory();
    IVar4 = objc_stub::stringByAppendingPathComponent_(IVar3,&cf_AntForestPort);
    objc_stub::addObject_(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    local_248 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
    NSDateFormatter::setDateFormat_(local_248,&cf_yyyyMMdd_HHmmss);
    IVar1 = local_248;
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    local_250 = objc_stub::stringFromDate_(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    _memset(auStack_298,0,0x40);
    IVar1 = (*(code *)PTR__objc_retain_00124190)(local_238);
    local_3b8 = objc_stub::countByEnumeratingWithState_objects_count_
                          (IVar1,auStack_298,auStack_128,0x10);
    if (local_3b8 != 0) {
      lVar6 = *local_288;
      local_3c0 = 0;
      do {
        do {
          if (*local_288 - lVar6 != 0) {
            _objc_enumerationMutation(*local_288 - lVar6,IVar1);
          }
          local_258 = *(ID *)(local_290 + local_3c0 * 8);
          IVar3 = objc_stub::length(local_258);
          if (IVar3 != 0) {
            IVar3 = objc_stub::fileExistsAtPath_(local_230,local_258);
            if ((IVar3 & 1) == 0) {
              objc_stub::createDirectoryAtPath_withIntermediateDirectories_attributes_error_
                        (local_230,local_258,1,0);
            }
            local_2a0 = objc_stub::stringByAppendingPathComponent_(local_258,&cf_afp_log_latest_txt)
            ;
            IVar4 = objc_stub::writeToFile_atomically_encoding_error_(local_228,local_2a0,1,4,0);
            IVar3 = local_258;
            if ((IVar4 & 1) == 0) {
              local_1cc = 5;
            }
            else {
              IVar4 = NSString::stringWithFormat_
                                ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_afp_log____txt);
              local_2a8 = objc_stub::stringByAppendingPathComponent_(IVar3);
              (*(code *)PTR__objc_release_00124188)(IVar4);
              objc_stub::writeToFile_atomically_encoding_error_(local_228,local_2a8,1,4);
              local_2b0 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
              _memset(auStack_2f8,0,0x40);
              IVar3 = objc_stub::contentsOfDirectoryAtPath_error_(local_230,local_258,0);
              local_410 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar3,auStack_2f8,auStack_1a8,0x10);
              if (local_410 != 0) {
                lVar7 = *local_2e8;
                local_418 = 0;
                do {
                  do {
                    if (*local_2e8 - lVar7 != 0) {
                      _objc_enumerationMutation(*local_2e8 - lVar7,IVar3);
                    }
                    local_2b8 = *(ID *)(local_2f0 + local_418 * 8);
                    IVar4 = objc_stub::hasPrefix_(local_2b8,&cf_afp_log_);
                    if (((IVar4 & 1) != 0) &&
                       (IVar4 = objc_stub::isEqualToString_(local_2b8,&cf_afp_log_latest_txt),
                       (IVar4 & 1) == 0)) {
                      objc_stub::addObject_(local_2b0,local_2b8);
                    }
                    local_418 = local_418 + 1;
                  } while (local_418 < local_410);
                  local_410 = objc_stub::countByEnumeratingWithState_objects_count_
                                        (IVar3,auStack_2f8,auStack_1a8,0x10);
                  local_418 = 0;
                } while (local_410 != 0);
              }
              (*(code *)PTR__objc_release_00124188)(IVar3);
              objc_stub::sortUsingSelector_(local_2b0,PTR_s_compare__001414d0);
              while (IVar5 = objc_stub::count(local_2b0), IVar4 = local_230, IVar3 = local_258,
                    5 < IVar5) {
                IVar5 = objc_stub::firstObject(local_2b0);
                IVar3 = objc_stub::stringByAppendingPathComponent_(IVar3);
                objc_stub::removeItemAtPath_error_(IVar4,IVar3,0);
                (*(code *)PTR__objc_release_00124188)(IVar3);
                (*(code *)PTR__objc_release_00124188)(IVar5);
                objc_stub::removeObjectAtIndex_(local_2b0,0);
              }
              local_1a9 = 1;
              local_1cc = 1;
              local_2b0 = 0;
              local_2a8 = 0;
            }
            local_2a0 = 0;
            if (local_1cc != 5) goto LAB_000aff34;
          }
          local_3c0 = local_3c0 + 1;
        } while (local_3c0 < local_3b8);
        local_3b8 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar1,auStack_298,auStack_128,0x10);
        local_3c0 = 0;
      } while (local_3b8 != 0);
    }
    local_1cc = 0;
LAB_000aff34:
    (*(code *)PTR__objc_release_00124188)(IVar1);
    if (local_1cc == 0) {
      local_1a9 = 0;
      local_1cc = 1;
    }
    local_250 = 0;
    local_248 = 0;
    local_240 = 0;
    local_238 = 0;
    local_230 = 0;
    local_228 = 0;
    local_1d8 = 0;
  }
  local_1c8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_1a9 & 1;
}

