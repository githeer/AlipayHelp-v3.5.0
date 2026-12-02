
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _AFXExtJSAntstall(void)

{
  ID self;
  undefined8 uVar1;
  
  self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
  NSMutableString::appendString_(self,&cf_varV__0_1_2409191354_26__S__ch_appcenter__chsub_9patch__);
  NSMutableString::appendString_
            (self,&
                  cf_rpc__com_alipay_antstall_sign_today____source_S_systemType__android__version_V___function___
            );
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_
            (self,&
                  cf_rpc__com_alipay_antstall_task_list____source_S_systemType__android__version_V___function_r2__
            );
  NSMutableString::appendString_(self,&cf_vartypes_strs_r2__taskType__8__);
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_(self,&cf_for_vari_0_i<types_length_i__)_);
  NSMutableString::appendString_(self,&cf__function_t__);
  NSMutableString::appendString_
            (self,&
                  cf_push__com_alipay_antstall_task_finish____source_S_systemType__android__taskType_t_version_V___function_r3__
            );
  NSMutableString::appendString_
            (self,&
                  cf_varpid_first_r3__prizeId______varamt_first_r3__amount__0__if__amt_amt_first_r3__prizeAmount__0__
            );
  NSMutableString::appendString_
            (self,&
                  cf_if_pid_push__com_alipay_antstall_task_award____amount_String_amt__1__prizeId_String_pid__source_S_systemType__android__taskType_t_version_V____
            );
  NSMutableString::appendString_(self,&cf____);
  NSMutableString::appendString_(self,&cf____types_i___);
  NSMutableString::appendString_(self,&cf__);
  NSMutableString::appendString_
            (self,&
                  cf_push__com_alipay_antstall_manure_collectManure____source_S_systemType__android__version_V____
            );
  NSMutableString::appendString_(self,&cf_run___);
  NSMutableString::appendString_(self,&cf____);
  NSMutableString::appendString_(self,&cf____);
  uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
  return uVar1;
}

