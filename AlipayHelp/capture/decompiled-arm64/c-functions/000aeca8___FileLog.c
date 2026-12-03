
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _FileLog(undefined8 param_1)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  undefined1 uStack0000000000000000;
  ID local_58;
  
  IVar1 = _NSTemporaryDirectory();
  IVar1 = objc_stub::stringByAppendingPathComponent_(IVar1,&cf_alipay_log_txt);
  IVar2 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
  NSDateFormatter::setDateFormat_(IVar2,&cf_yyyy_MM_ddHH_mm_ss);
  IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDateFormatter::stringFromDate_(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar2 = _objc_alloc(PTR__OBJC_CLASS___NSString_001416d0);
  NSString::initWithFormat_arguments_(IVar2,param_1,&uStack0000000000000000);
  IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_______);
  local_58 = NSFileHandle::fileHandleForWritingAtPath_
                       ((ID)PTR__OBJC_CLASS___NSFileHandle_00141958,IVar1);
  if (local_58 == 0) {
    IVar3 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_001418f8);
    NSFileManager::createFileAtPath_contents_attributes_(IVar3,IVar1,0);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    local_58 = NSFileHandle::fileHandleForWritingAtPath_
                         ((ID)PTR__OBJC_CLASS___NSFileHandle_00141958,IVar1);
    (*(code *)PTR__objc_release_00124188)(0);
  }
  NSFileHandle::seekToEndOfFile(local_58);
  IVar1 = NSString::dataUsingEncoding_(IVar2,4);
  NSFileHandle::writeData_(local_58);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  NSFileHandle::closeFile(local_58);
  return;
}

