
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

ID CSToastManager::init(ID param_1,SEL param_2)

{
  ID IVar1;
  ID local_30;
  undefined *local_28;
  SEL local_20;
  ID local_18;
  
  local_18 = 0;
  local_28 = PTR_CSToastManager_00141a08;
  local_30 = param_1;
  local_20 = param_2;
  local_18 = NSObject::init((ID)&local_30,PTR_s_init_00141678);
  if (local_18 != 0) {
    IVar1 = _objc_alloc(PTR_CSToastStyle_00141998);
    IVar1 = CSToastStyle::initWithDefaultStyle(IVar1);
    objc_stub::setSharedStyle_(local_18);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    objc_stub::setTapToDismissEnabled_(local_18,1);
    objc_stub::setQueueEnabled_(local_18,0);
    objc_stub::setDefaultDuration_(local_18,0x4008000000000000);
    objc_stub::setDefaultPosition_(local_18,_CSToastPositionBottom);
  }
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_18);
  return IVar1;
}

