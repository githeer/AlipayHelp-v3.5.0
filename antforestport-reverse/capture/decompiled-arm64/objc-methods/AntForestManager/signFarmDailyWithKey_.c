
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::signFarmDailyWithKey_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = objc_stub::isEqualToString_(_signFarmDailyWithKey__lastSignKey,param_3);
  if ((IVar1 & 1) == 0) {
    IVar2 = objc_stub::copy(param_3);
    IVar1 = _signFarmDailyWithKey__lastSignKey;
    _signFarmDailyWithKey__lastSignKey = IVar2;
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Q_Wck_WgbLke___0R_);
    recordStage_(param_1,IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  return;
}

