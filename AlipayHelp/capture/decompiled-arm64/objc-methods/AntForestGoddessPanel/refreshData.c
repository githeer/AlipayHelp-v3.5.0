
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* Function Stack Size: 0x10 bytes */

void AntForestGoddessPanel::refreshData(ID param_1,SEL param_2)

{
  undefined *puVar1;
  undefined *puVar2;
  undefined *self;
  bool bVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  undefined8 uVar8;
  ulong uVar9;
  ID IVar10;
  long_long lVar11;
  long_long lVar12;
  ID IVar13;
  ID IVar14;
  ID IVar15;
  cfstringStruct *local_358;
  uint local_340;
  uint local_33c;
  ID local_198;
  ID local_170;
  long local_130;
  ID local_118;
  ID local_d0;
  undefined8 local_88;
  undefined8 local_80;
  ID local_78;
  ID local_70;
  undefined8 local_68;
  undefined8 local_60;
  ID local_58;
  ID local_50;
  undefined8 local_48;
  undefined8 local_40;
  ID local_38;
  ID local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar5 = AntForestManager::logRecord(IVar4);
  IVar6 = objc_stub::count(IVar5);
  local_d0 = IVar6;
  while (local_d0 = local_d0 - 1, -1 < (long)local_d0) {
    IVar7 = objc_stub::objectAtIndexedSubscript_(IVar5,local_d0);
    uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar9 = _objc_opt_isKindOfClass(IVar7,uVar8);
    if ((uVar9 & 1) != 0) {
      classifyLog_(param_1,IVar7);
    }
  }
  IVar7 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  local_118 = IVar6;
  local_198 = IVar6;
  if (200 < (long)IVar6) {
    local_198 = 200;
  }
LAB_0002ba04:
  do {
    local_118 = local_118 - 1;
    if ((long)local_118 < (long)(IVar6 - local_198) || (long)local_118 < 0) {
      lVar11 = logCategory(param_1);
      if (((lVar11 != 3) && (IVar10 = NSMutableArray::count(IVar7), IVar10 < 5)) &&
         ((long)local_198 < (long)IVar6)) {
        local_130 = IVar6 - local_198;
        while( true ) {
          local_130 = local_130 + -1;
          bVar3 = false;
          if (-1 < local_130) {
            IVar6 = NSMutableArray::count(IVar7);
            bVar3 = IVar6 < 0x50;
          }
          if (!bVar3) break;
          IVar6 = objc_stub::objectAtIndexedSubscript_(IVar5,local_130);
          uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
          uVar9 = _objc_opt_isKindOfClass(IVar6,uVar8);
          if ((uVar9 & 1) != 0) {
            IVar6 = (*(code *)PTR__objc_retain_00124190)(IVar6);
            lVar11 = classifyLog_(param_1,IVar6);
            lVar12 = logCategory(param_1);
            if (lVar11 == lVar12) {
              NSMutableArray::addObject_(IVar7,IVar6);
            }
          }
        }
      }
      IVar5 = logs(param_1);
      IVar6 = objc_stub::count(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar5);
      IVar5 = logs(param_1);
      local_358 = (cfstringStruct *)objc_stub::firstObject(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar5);
      setLogs_(param_1,IVar7);
      IVar5 = _objc_alloc(PTR__OBJC_CLASS___NSMutableAttributedString_00141740);
      puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
      AntForestManager::todayCollectedEnergy(IVar4);
      IVar10 = NSString::stringWithFormat_((ID)puVar1,&cf__ld);
      puVar1 = PTR__NSFontAttributeName_00124030;
      local_48 = *(undefined8 *)PTR__NSFontAttributeName_00124030;
      IVar13 = UIFont::systemFontOfSize_weight_
                         ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4041000000000000,
                          *(undefined8 *)PTR__UIFontWeightBold_00124060);
      puVar2 = PTR__NSForegroundColorAttributeName_00124038;
      local_40 = *(undefined8 *)PTR__NSForegroundColorAttributeName_00124038;
      local_38 = IVar13;
      IVar14 = UIColor::blackColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
      local_30 = IVar14;
      IVar15 = NSDictionary::dictionaryWithObjects_forKeys_count_
                         ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_38,&local_48);
      IVar5 = NSMutableAttributedString::initWithString_attributes_(IVar5,IVar10);
      (*(code *)PTR__objc_release_00124188)(IVar15);
      (*(code *)PTR__objc_release_00124188)(IVar14);
      (*(code *)PTR__objc_release_00124188)(IVar13);
      (*(code *)PTR__objc_release_00124188)(IVar10);
      IVar10 = _objc_alloc(PTR__OBJC_CLASS___NSAttributedString_00141750);
      local_68 = *(undefined8 *)puVar1;
      IVar13 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402a000000000000);
      local_60 = *(undefined8 *)puVar2;
      local_58 = IVar13;
      IVar14 = UIColor::grayColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
      local_50 = IVar14;
      IVar15 = NSDictionary::dictionaryWithObjects_forKeys_count_
                         ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_58,&local_68,2);
      IVar10 = NSAttributedString::initWithString_attributes_(IVar10,&cf_g);
      NSMutableAttributedString::appendAttributedString_(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar10);
      (*(code *)PTR__objc_release_00124188)(IVar15);
      (*(code *)PTR__objc_release_00124188)(IVar14);
      (*(code *)PTR__objc_release_00124188)(IVar13);
      IVar10 = _objc_alloc(PTR__OBJC_CLASS___NSAttributedString_00141750);
      self = PTR__OBJC_CLASS___NSString_001416d0;
      AntForestManager::totalCollectedEnergy(IVar4);
      IVar4 = NSString::stringWithFormat_((ID)self,&cf___);
      local_88 = *(undefined8 *)puVar1;
      IVar13 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4028000000000000);
      local_80 = *(undefined8 *)puVar2;
      local_78 = IVar13;
      IVar14 = UIColor::grayColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
      local_70 = IVar14;
      IVar15 = NSDictionary::dictionaryWithObjects_forKeys_count_
                         ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_78,&local_88,2);
      IVar10 = NSAttributedString::initWithString_attributes_(IVar10,IVar4);
      NSMutableAttributedString::appendAttributedString_(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar10);
      (*(code *)PTR__objc_release_00124188)(IVar15);
      (*(code *)PTR__objc_release_00124188)(IVar14);
      (*(code *)PTR__objc_release_00124188)(IVar13);
      (*(code *)PTR__objc_release_00124188)(IVar4);
      uVar8 = (*(code *)PTR__objc_retain_00124190)(IVar5);
      IVar4 = statLabel(param_1);
      objc_stub::setAttributedText_(IVar4,uVar8);
      (*(code *)PTR__objc_release_00124188)(IVar4);
      (*(code *)PTR__objc_release_00124188)(uVar8);
      IVar4 = NSMutableArray::count(IVar7);
      IVar5 = emptyLabel(param_1);
      objc_stub::setHidden_(IVar5,(ulong)(IVar4 != 0));
      (*(code *)PTR__objc_release_00124188)(IVar5);
      IVar4 = NSMutableArray::count(IVar7);
      if (IVar4 == 0) {
        lVar11 = logCategory(param_1);
        if (lVar11 == 1) {
          IVar4 = emptyLabel(param_1);
          objc_stub::setText_(IVar4,&cf_fe_Ve_);
          (*(code *)PTR__objc_release_00124188)(IVar4);
        }
        else {
          lVar11 = logCategory(param_1);
          if (lVar11 == 2) {
            IVar4 = emptyLabel(param_1);
            objc_stub::setText_(IVar4,&cf_feQ_We_);
            (*(code *)PTR__objc_release_00124188)(IVar4);
          }
          else {
            lVar11 = logCategory(param_1);
            if (lVar11 == 0) {
              IVar4 = emptyLabel(param_1);
              objc_stub::setText_(IVar4,&cf_fehge_);
              (*(code *)PTR__objc_release_00124188)(IVar4);
            }
            else {
              IVar4 = emptyLabel(param_1);
              objc_stub::setText_(IVar4,&cf_fee_);
              (*(code *)PTR__objc_release_00124188)(IVar4);
            }
          }
        }
      }
      IVar4 = NSMutableArray::count(IVar7);
      bVar3 = false;
      local_33c = 1;
      if (IVar4 == IVar6) {
        IVar4 = NSMutableArray::count(IVar7);
        local_340 = 0;
        if (IVar4 != 0) {
          local_170 = NSMutableArray::firstObject(IVar7);
          bVar3 = true;
          if (local_358 == (cfstringStruct *)0x0) {
            local_358 = &cf___;
          }
          IVar4 = NSMutableArray::isEqualToString_(local_170,local_358);
          local_340 = (uint)IVar4 ^ 1;
        }
        local_33c = local_340;
      }
      if (bVar3) {
        (*(code *)PTR__objc_release_00124188)(local_170);
      }
      if ((local_33c & 1) != 0) {
        IVar4 = logTable(param_1);
        objc_stub::reloadData(IVar4);
        (*(code *)PTR__objc_release_00124188)(IVar4);
      }
      if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
        ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
      }
      return;
    }
    IVar10 = objc_stub::objectAtIndexedSubscript_(IVar5,local_118);
    uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar9 = _objc_opt_isKindOfClass(IVar10,uVar8);
  } while ((uVar9 & 1) == 0);
  IVar10 = (*(code *)PTR__objc_retain_00124190)(IVar10);
  lVar11 = logCategory(param_1);
  if (lVar11 != 3) goto LAB_0002bad4;
  goto LAB_0002bb10;
LAB_0002bad4:
  lVar11 = classifyLog_(param_1,IVar10);
  lVar12 = logCategory(param_1);
  if (lVar11 == lVar12) {
LAB_0002bb10:
    IVar13 = NSMutableArray::count(IVar7);
    if (IVar13 < 0x50) {
      NSMutableArray::addObject_(IVar7,IVar10);
    }
  }
  goto LAB_0002ba04;
}

