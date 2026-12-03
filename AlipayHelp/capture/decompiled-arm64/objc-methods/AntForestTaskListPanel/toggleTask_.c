
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestTaskListPanel::toggleTask_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  long lVar2;
  long lVar3;
  undefined *puVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  cfstringStruct *local_d8;
  cfstringStruct *local_78;
  
  IVar5 = objc_stub::tag(param_3);
  lVar2 = (long)IVar5 / 1000;
  IVar5 = objc_stub::tag(param_3);
  lVar3 = (long)IVar5 % 1000;
  bVar1 = true;
  if (-1 < lVar2) {
    IVar5 = levels(param_1);
    IVar6 = objc_stub::count(IVar5);
    bVar1 = (long)IVar6 <= lVar2;
    (*(code *)PTR__objc_release_00124188)(IVar5);
  }
  if (!bVar1) {
    IVar5 = levels(param_1);
    IVar6 = objc_stub::objectAtIndexedSubscript_(IVar5,lVar2);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    if (-1 < lVar3) {
      IVar5 = objc_stub::count(IVar6);
      if (lVar3 < (long)IVar5) {
        IVar5 = objc_stub::objectAtIndexedSubscript_(IVar6,lVar3 - IVar5,lVar3);
        IVar6 = objc_stub::count(IVar5);
        lVar2 = IVar6 - 1;
        if (IVar6 == 0 || lVar2 == 0) {
          local_d8 = &cf___;
        }
        else {
          local_d8 = (cfstringStruct *)objc_stub::objectAtIndexedSubscript_(IVar5,lVar2,1);
          local_78 = local_d8;
        }
        IVar7 = (*(code *)PTR__objc_retain_00124190)(local_d8);
        if (IVar6 != 0 && lVar2 != 0) {
          (*(code *)PTR__objc_release_00124188)(local_78);
        }
        IVar6 = objc_stub::length(IVar7);
        if (IVar6 != 0) {
          IVar6 = NSUserDefaults::standardUserDefaults
                            ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
          IVar8 = objc_stub::isOn(param_3);
          NSUserDefaults::setBool_forKey_(IVar6,IVar8,IVar7);
          (*(code *)PTR__objc_release_00124188)(IVar6);
          IVar6 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
          puVar4 = PTR__OBJC_CLASS___NSNumber_001417d0;
          IVar8 = objc_stub::isOn(param_3);
          IVar8 = NSNumber::numberWithBool_((ID)puVar4,IVar8 & 0xffffffff);
          objc_stub::setValue_forKey_(IVar6,IVar8,IVar7);
          (*(code *)PTR__objc_release_00124188)(IVar8);
          (*(code *)PTR__objc_release_00124188)(IVar6);
          IVar6 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
          puVar4 = PTR__OBJC_CLASS___NSString_001416d0;
          IVar5 = objc_stub::objectAtIndexedSubscript_(IVar5,0);
          objc_stub::isOn(param_3);
          IVar7 = NSString::stringWithFormat_((ID)puVar4,&cfstringStruct_00126d98);
          AntForestManager::recordStage_(IVar6,IVar7);
          (*(code *)PTR__objc_release_00124188)(IVar7);
          (*(code *)PTR__objc_release_00124188)(IVar5);
          (*(code *)PTR__objc_release_00124188)(IVar6);
        }
      }
    }
  }
  return;
}

