
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _AFXExtJSSesame(void)

{
  ID self;
  undefined8 uVar1;
  
  self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
  NSMutableString::appendString_
            (self,&
                  cf_rpc__com_antgroup_zmxy_zmmemberop_biz_rpc_AlchemyRpcManager_queryHome_______function___
            );
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_
            (self,&
                  cf_push__com_antgroup_zmxy_zmmemberop_biz_rpc_AlchemyRpcManager_alchemy____outerNewHand_false____
            );
  NSMutableString::appendString_
            (self,&
                  cf_push__com_antgroup_zmxy_zmmemberop_biz_rpc_AlchemyRpcManager_claimAward________
            );
  NSMutableString::appendString_
            (self,&
                  cf_rpc__com_antgroup_zmxy_zmmemberop_biz_rpc_PointHomeRpcManager_queryTreasureBox_______function_r2__
            );
  NSMutableString::appendString_(self,&cf_varcd_first_r2__countdownSeconds__0__);
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_
            (self,&
                  cf_if__cd__Number_cd_<_0)push(_com_antgroup_zmxy_zmmemberop_biz_rpc_PointHomeRpcManager_openTreasureBox_,[__])_
            );
  NSMutableString::appendString_(self,&cf_run___);
  NSMutableString::appendString_(self,&cf____);
  NSMutableString::appendString_(self,&cf____);
  uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
  return uVar1;
}

