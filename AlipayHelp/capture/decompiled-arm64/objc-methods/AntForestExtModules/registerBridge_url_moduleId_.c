
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x28 bytes */

void AntForestExtModules::registerBridge_url_moduleId_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5)

{
  undefined *self;
  ID IVar1;
  ulong uVar2;
  ID IVar3;
  ID IVar4;
  
  IVar1 = objc_stub::length(param_5);
  if (((IVar1 != 0) && (param_3 != 0)) &&
     ((uVar2 = _objc_opt_respondsToSelector(param_3,PTR_s__doFlushMessageQueue_url__0013f460),
      (uVar2 & 1) != 0 ||
      (uVar2 = _objc_opt_respondsToSelector(param_3,PTR_s_contentView_0013f7e8), (uVar2 & 1) != 0)))
     ) {
    IVar1 = bridges(param_1);
    objc_stub::setObject_forKey_(IVar1,param_3,param_5);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = objc_stub::length(param_4);
    if (IVar1 != 0) {
      IVar1 = urls(param_1);
      objc_stub::setObject_forKeyedSubscript_(IVar1,param_4,param_5);
      (*(code *)PTR__objc_release_00124188)(IVar1);
    }
    IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    self = PTR__OBJC_CLASS___NSString_001416d0;
    IVar3 = titleForModule_((ID)PTR_AntForestExtModules_001418a8,param_5);
    IVar4 = NSString::stringWithFormat_((ID)self,&cf_ibU_);
    AntForestManager::recordStage_(IVar1,IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  return;
}

