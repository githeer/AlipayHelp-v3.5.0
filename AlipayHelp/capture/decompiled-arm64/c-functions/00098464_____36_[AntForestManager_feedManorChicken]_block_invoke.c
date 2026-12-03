
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___36__AntForestManager_feedManorChicken__block_invoke(long param_1)

{
  undefined *self;
  ID self_00;
  ID IVar1;
  ID IVar2;
  ID IVar3;
  
  self = PTR__OBJC_CLASS___NSString_001416d0;
  self_00 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(self_00);
  IVar1 = NSString::stringWithFormat_((ID)self,&cf__ld);
  IVar2 = AntForestManager::getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
  IVar3 = NSString::stringWithFormat_
                    ((ID)self,&
                              cf____handlerName___rpc___data____operationType___com_alipay_antfarm_syncAnimalStatus___showError__false__showLoading__false__requestData_____farmId________operType___FEEDSYNC___queryFoodStockInfo__false__recall__false__requestType___NORMAL___sceneCode___ANTFARM___source___H5___userId________version___1_8_2302070202_46_____getResponse__true___callbackId___rpc_________
                    );
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  (*(code *)PTR__objc_release_00124188)(self_00);
  objc_stub::_doFlushMessageQueue_url_
            (*(ID *)(param_1 + 0x30),IVar3,*(undefined8 *)(param_1 + 0x38));
  return;
}

