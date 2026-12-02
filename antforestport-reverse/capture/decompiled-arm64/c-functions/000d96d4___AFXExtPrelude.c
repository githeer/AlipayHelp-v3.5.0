
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _AFXExtPrelude(undefined8 param_1,cfstringStruct *param_2,byte param_3)

{
  cfstringStruct *pcVar1;
  ID self;
  ID IVar2;
  undefined8 uVar3;
  cfstringStruct *local_60;
  
  self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
  NSMutableString::appendString_(self,&cf__function___);
  NSMutableString::appendString_(self,&cf_varM__);
  NSMutableString::appendString_(self,param_1);
  NSMutableString::appendString_(self,&cf___);
  NSMutableString::appendString_
            (self,&cf_window___afxExt_window___afxExt___log____run____uid____allowTrigger_false__);
  NSMutableString::appendString_(self,&cf_window___afxExt_uid__);
  IVar2 = objc_stub::length((ID)param_2);
  if (IVar2 == 0) {
    local_60 = &cf___;
  }
  else {
    local_60 = param_2;
  }
  NSMutableString::appendString_(self,local_60);
  NSMutableString::appendString_(self,&cf___);
  NSMutableString::appendString_(self,&cf_window___afxExt_allowTrigger_);
  pcVar1 = &cf_true;
  if ((param_3 & 1) == 0) {
    pcVar1 = &cf_false;
  }
  NSMutableString::appendString_(self,pcVar1);
  NSMutableString::appendString_(self,&cf__);
  NSMutableString::appendString_(self,&cf_varLOG_window___afxExt_log_);
  NSMutableString::appendString_
            (self,&
                  cf_functionL_s__try_LOG_push_____M_____s__if_LOG_length>120_LOG_splice_0_LOG_length_120___catch_e____
            );
  NSMutableString::appendString_(self,&cf_i);
  NSMutableString::appendString_(self,&cf_window___afxExt_run_M__1_);
  NSMutableString::appendString_(self,&cf_varB_window_AlipayJSBridge_);
  NSMutableString::appendString_(self,&cf_i);
  NSMutableString::appendString_
            (self,&
                  cf_varH___source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch___
            );
  NSMutableString::appendString_(self,&cf_varQ____IDX_0_GAP_1500_MAXQ_10_STARTED_0_);
  NSMutableString::appendString_(self,&cf_functionwalk_o_key_out_d__);
  NSMutableString::appendString_(self,&cf_if_o__null__d>6_returnout_);
  NSMutableString::appendString_
            (self,&
                  cf_if_Object_prototype_toString_call_o______objectArray____for_vari_0_i<o_length_i__)walk(o[i],key,out,d_1)_returnout__
            );
  NSMutableString::appendString_(self,&cf_if_typeofo____object__returnout_);
  NSMutableString::appendString_
            (self,&
                  cf_for_varkino__if__Object_prototype_hasOwnProperty_call_o_k__continue_if_k___key_out_push_o_k___walk_o_k__key_out_d_1___
            );
  NSMutableString::appendString_(self,&cf_returnout_);
  NSMutableString::appendString_(self);
  NSMutableString::appendString_(self,&cf_functionall_o_key__returnwalk_o_key____0___);
  NSMutableString::appendString_
            (self,&cf_functionfirst_o_key_def__vara_all_o_key__returna_length_a_0__def__);
  NSMutableString::appendString_
            (self,&
                  cf_functionstrs_o_key_lim__vara_all_o_key__r____seen____for_vari_0_i<a_length_i__)_varv_a[i]_if(typeofv____string____v__v_length>120_continue_if_seen_v__continue_seen_v__1_r_push_v__if_lim__r_length>_lim_break__returnr__
            );
  NSMutableString::appendString_(self,&cf_f);
  NSMutableString::appendString_(self,&cf_f);
  NSMutableString::appendString_(self,&cf_functionnext___);
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_(self,&cf_vart_Q_IDX____STARTED___);
  NSMutableString::appendString_(self,&cf_varbrief_String_t_op__split______slice__2__join______);
  NSMutableString::appendString_(self,&cf_L_____IDX____brief__);
  NSMutableString::appendString_(self,&cf_space_s_);
  NSMutableString::appendString_(self,&cf__);
  NSMutableString::appendString_(self,&cf_functionrun___next____);
  uVar3 = (*(code *)PTR__objc_retain_00124190)(self);
  return uVar3;
}

