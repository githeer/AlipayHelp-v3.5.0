
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _AFXExtJSLoanpromo(void)

{
  ID self;
  undefined8 uVar1;
  
  self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
  NSMutableString::appendString_
            (self,&
                  cf_rpc__com_alipay_loanpromoweb_promo_signin_query____cycleCount_7_cycleType__d__extInfo____needContinuous_1_sceneId__loanpromo____function_r__
            );
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_(self,&cf_varsigned_first_r__signed__null__);
  NSMutableString::appendString_(self,&cf_if_signed___null_signed_first_r__todaySigned__null__);
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_
            (self,&
                  cf_if_window___afxExt_allowTrigger___signed___false__signed___0__signed____false___push__com_alipay_loanpromoweb_promo_signin_trigger________
            );
  NSMutableString::appendString_(self,&cf_run___);
  NSMutableString::appendString_(self,&cf____);
  uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
  return uVar1;
}

