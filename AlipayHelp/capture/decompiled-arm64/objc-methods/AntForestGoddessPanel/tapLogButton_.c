
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestGoddessPanel::tapLogButton_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  ID local_58;
  
  IVar1 = objc_stub::tag(param_3);
  setLogCategory_(param_1,IVar1);
  applyButtonHighlight(param_1);
  refreshData(param_1);
  local_58 = objc_stub::tag(param_3);
  if (2 < (long)local_58) {
    local_58 = 3;
  }
  NSConstantArray::objectAtIndexedSubscript_(0x138e90,local_58);
  IVar1 = objc_stub::view(param_1);
  IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_>f_y_);
  objc_stub::makeToast_duration_position_(IVar1,0x3ff3333333333333,IVar2,_CSToastPositionBottom);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

