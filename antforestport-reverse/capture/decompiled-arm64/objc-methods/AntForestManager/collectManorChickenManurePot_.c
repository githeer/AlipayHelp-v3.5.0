
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::collectManorChickenManurePot_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  ID IVar5;
  ID self;
  ID IVar6;
  cfstringStruct *pcVar7;
  undefined8 uVar8;
  double extraout_d0;
  double extraout_d0_00;
  cfstringStruct *local_148;
  ID local_108;
  ID local_b8;
  ID local_a8;
  ID local_80;
  ID local_70;
  ID local_60;
  
  bVar4 = enableAutoManor(param_1);
  if ((bVar4 & 1) == 0) {
    return;
  }
  IVar5 = objc_stub::length(param_3);
  if (IVar5 == 0) {
    return;
  }
  IVar5 = manorBridge(param_1);
  bVar2 = false;
  bVar1 = false;
  bVar3 = false;
  if (IVar5 != 0) {
    local_60 = manorBridge(param_1);
    bVar2 = true;
    local_70 = jsBridge(param_1);
    bVar1 = true;
    if (local_60 != local_70) {
      local_108 = manorBridge(param_1);
      bVar3 = true;
      local_80 = local_108;
      goto LAB_000987c8;
    }
  }
  local_108 = 0;
LAB_000987c8:
  self = (*(code *)PTR__objc_retain_00124190)(local_108);
  if (bVar3) {
    (*(code *)PTR__objc_release_00124188)(local_80);
  }
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_70);
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_60);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  if (self != 0) {
    if (_collectManorChickenManurePot__sPotOnce + 1 != 0) {
      _dispatch_once(_collectManorChickenManurePot__sPotOnce + 1,
                     &_collectManorChickenManurePot__sPotOnce,&___block_literal_global_1718);
    }
    IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    IVar5 = _getCurrentDateString();
    objc_stub::lock(_collectManorChickenManurePot__sPotLock);
    IVar6 = objc_stub::isEqualToString_(_collectManorChickenManurePot__sPotDay,IVar5);
    if ((IVar6 & 1) == 0) {
      IVar6 = objc_stub::copy(IVar5);
      IVar5 = _collectManorChickenManurePot__sPotDay;
      _collectManorChickenManurePot__sPotDay = IVar6;
      (*(code *)PTR__objc_release_00124188)(IVar5);
      objc_stub::removeAllObjects(_collectManorChickenManurePot__sPotDoneToday);
      objc_stub::removeAllObjects(_collectManorChickenManurePot__sPotLastCollect);
    }
    IVar5 = objc_stub::containsObject_(_collectManorChickenManurePot__sPotDoneToday,param_3);
    bVar2 = false;
    bVar1 = false;
    bVar3 = true;
    if ((IVar5 & 1) == 0) {
      local_a8 = objc_stub::objectForKeyedSubscript_
                           (_collectManorChickenManurePot__sPotLastCollect,param_3);
      bVar2 = true;
      bVar3 = false;
      if (local_a8 != 0) {
        local_b8 = objc_stub::objectForKeyedSubscript_
                             (_collectManorChickenManurePot__sPotLastCollect,param_3);
        bVar1 = true;
        objc_stub::doubleValue(local_b8);
        bVar3 = extraout_d0 - extraout_d0_00 < 60.0;
      }
    }
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_b8);
    }
    if (bVar2) {
      (*(code *)PTR__objc_release_00124188)(local_a8);
    }
    if (!bVar3) {
      objc_stub::addObject_(_collectManorChickenManurePot__sPotDoneToday,param_3);
      IVar5 = NSNumber::numberWithDouble_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,extraout_d0);
      objc_stub::setObject_forKeyedSubscript_
                (_collectManorChickenManurePot__sPotLastCollect,IVar5,param_3);
      (*(code *)PTR__objc_release_00124188)(IVar5);
    }
    objc_stub::unlock(_collectManorChickenManurePot__sPotLock);
    if (!bVar3) {
      NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
      getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
      pcVar7 = (cfstringStruct *)manorH5Url(param_1);
      if (pcVar7 == (cfstringStruct *)0x0) {
        local_148 = &cf_https___66666674_h5app_alipay_com_www_index_html;
      }
      else {
        local_148 = pcVar7;
      }
      uVar8 = (*(code *)PTR__objc_retain_00124190)(local_148);
      (*(code *)PTR__objc_release_00124188)(pcVar7);
      IVar5 = NSString::stringWithFormat_
                        ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                         &
                         cf____handlerName___rpc___data____operationType___com_alipay_antfarm_collectManurePot___showError__false__showLoading__false__requestData_____manurePotNOs________requestType___NORMAL___sceneCode___ANTFARM___source___H5___version___1_8_2302070202_46_____getResponse__true___callbackId___rpc_________
                        );
      objc_stub::_doFlushMessageQueue_url_(self,IVar5,uVar8);
    }
  }
  return;
}

