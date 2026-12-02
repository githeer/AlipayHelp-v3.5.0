
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _AFXExtJSNeverland(void)

{
  ID self;
  undefined8 uVar1;
  
  self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
  NSMutableString::appendString_
            (self,&cf_rpc__com_alipay_neverland_biz_rpc_queryBaseinfo_______function___);
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_
            (self,&
                  cf_rpc__com_alipay_neverland_biz_rpc_querySign____source__jkdprizesign____function_r2__
            );
  NSMutableString::appendString_(self,&cf_varsigned_first_r2__signed__null__);
  NSMutableString::appendString_(self,&cf_if_signed___null_signed_first_r2__signStatus__null__);
  NSMutableString::appendString_(self,&cf_if_signed___null_signed_first_r2__hasSign__null__);
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_
            (self,&
                  cf_if_signed___null__signed___false__signed___0__signed____false__push__com_alipay_neverland_biz_rpc_takeSign____signType_3_source__jkdprizesign_____
            );
  NSMutableString::appendString_
            (self,&
                  cf_rpc__com_alipay_neverland_biz_rpc_queryTaskCenter____isAdvertisement_true___function_r3__
            );
  NSMutableString::appendString_(self,&cf_varids_strs_r3__medEnergyBallInfoRecordId__12__);
  NSMutableString::appendString_
            (self,&
                  cf_if_ids_length_push__com_alipay_neverland_biz_rpc_pickBubbleTaskEnergy____medEnergyBallInfoRecordIds_ids_pickAllEnergyBall_false____
            );
  NSMutableString::appendString_
            (self,&
                  cf_elsepush__com_alipay_neverland_biz_rpc_pickBubbleTaskEnergy____pickAllEnergyBall_true____
            );
  NSMutableString::appendString_(self,&cf_run___);
  NSMutableString::appendString_(self,&cf____);
  NSMutableString::appendString_(self,&cf____);
  NSMutableString::appendString_(self,&cf____);
  uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
  return uVar1;
}

