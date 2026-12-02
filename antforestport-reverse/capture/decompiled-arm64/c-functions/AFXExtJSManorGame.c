
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _AFXExtJSManorGame(void)

{
  ID self;
  undefined8 uVar1;
  
  self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
  NSMutableString::appendString_(self,&cf_varV__1_8_2302070202_46__);
  NSMutableString::appendString_
            (self,&
                  cf_rpc__com_alipay_charitygamecenter_queryGameList____bizType__ANTFARM__commonDegradeFilterRequest__deviceLevel__high__platform__Android__unityDeviceLevel__high___recentAppRecordList____requestType__NORMAL__sceneCode__ANTFARM__source__H5__version_V___function___
            );
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_
            (self,&
                  cf_rpc__com_alipay_charitygamecenter_queryOptionalPlay____bizType__ANTFARM__commonDegradeFilterRequest__appMode__normal__deviceLevel__high__initialized_true_platform__Android__unityDeviceLevel__high___playTypeList___TASK_TRIGGER___TOP_UP_COUPON___recentAppRecordList____requestType__NORMAL__sceneCode__ANTFARM_COMMON__source__H5__version_V___function_r2__
            );
  NSMutableString::appendString_
            (self,&cf_vartimes_Number_first_r2__drawTimes__0___first_r2__remainDrawTimes__0___0__);
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_(self,&cf_run___);
  NSMutableString::appendString_(self,&cf____);
  NSMutableString::appendString_(self,&cf____);
  uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
  return uVar1;
}

