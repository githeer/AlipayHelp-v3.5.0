
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::handleManorResponse_(ID param_1,SEL param_2,ID param_3)

{
  undefined1 uVar1;
  undefined *puVar2;
  bool bVar3;
  bool bVar4;
  bool bVar5;
  uint uVar6;
  undefined8 uVar7;
  ID IVar8;
  ID IVar9;
  ID IVar10;
  ID IVar11;
  ID IVar12;
  long lVar13;
  undefined8 uVar14;
  double extraout_d0;
  double extraout_d0_00;
  double extraout_d0_01;
  uint local_139c;
  uint local_1304;
  int local_1278;
  ID local_1268;
  ID local_1238;
  ID local_11d8;
  ID local_11b8;
  ID local_1188;
  ID local_10f0;
  ulong local_1070;
  ulong local_1068;
  ID local_1040;
  ID local_1010;
  ID local_fe0;
  ulong local_f38;
  ulong local_f30;
  ID local_f08;
  ID local_e58;
  double local_e50;
  ID local_e00;
  ID local_dd8;
  ID local_c50;
  uint local_b7c;
  ulong local_b08;
  ulong local_b00;
  ID local_ae0;
  ID local_a28;
  ID local_9f0;
  ID local_9c0;
  ID local_988;
  uint local_92c;
  ID local_928;
  uint local_8cc;
  ID local_8c8;
  uint local_86c;
  ID local_868;
  ulong local_7f8;
  ulong local_7f0;
  ID local_7d0;
  ID local_760;
  ID local_738;
  ID local_720;
  ID local_6e8;
  ID local_6d8;
  bool local_6b9;
  ID local_6b8;
  bool local_6a9;
  ID local_6a8;
  ID local_698;
  ID local_688;
  ID local_668;
  bool local_651;
  ID local_650;
  ID local_640;
  ID local_630;
  undefined1 auStack_620 [8];
  long local_618;
  long *local_610;
  ID local_5e0;
  ID local_5d8;
  ID local_5d0;
  byte local_5c1;
  ID local_5c0;
  byte local_5b1;
  ID local_5b0;
  undefined8 local_5a8;
  byte local_599;
  ID local_598;
  byte local_589;
  ID local_588;
  byte local_579;
  ID local_578;
  ID local_570;
  ID local_568;
  ID local_560;
  undefined1 auStack_558 [8];
  long local_550;
  long *local_548;
  ID local_518;
  ID local_510;
  byte local_501;
  ID local_500;
  ID local_4f8;
  ID local_4f0;
  double local_4e8;
  double local_4e0;
  double local_4d8;
  byte local_4cb;
  byte local_4ca;
  undefined1 local_4c9;
  ID local_4c8;
  byte local_4b9;
  ID local_4b8;
  byte local_4a9;
  ID local_4a8;
  byte local_499;
  ID local_498;
  ID local_490;
  ID local_488;
  byte local_479;
  ID local_478;
  ID local_470;
  ID local_468;
  double local_460;
  double local_458;
  ID local_450;
  byte local_441;
  ID local_440;
  ID local_438;
  undefined1 auStack_430 [8];
  long local_428;
  long *local_420;
  ID local_3f0;
  ID local_3e8;
  byte local_3d9;
  ID local_3d8;
  ID local_3d0;
  byte local_3c1;
  ID local_3c0;
  byte local_3b1;
  ID local_3b0;
  ID local_3a8;
  byte local_399;
  ID local_398;
  byte local_389;
  ID local_388;
  byte local_379;
  ID local_378;
  ID local_370;
  byte local_361;
  ID local_360;
  ID local_358;
  byte local_349;
  ID local_348;
  byte local_339;
  ID local_338;
  ID local_330;
  byte local_321;
  ID local_320;
  byte local_311;
  ID local_310;
  ID local_308;
  byte local_2f9;
  ID local_2f8;
  byte local_2e9;
  ID local_2e8;
  ID local_2e0;
  ID local_2d8;
  undefined1 auStack_2d0 [8];
  long local_2c8;
  long *local_2c0;
  undefined8 local_290;
  ID local_288;
  byte local_279;
  ID local_278;
  ID local_260;
  int local_254;
  ID local_250;
  SEL local_248;
  ID local_240;
  undefined1 auStack_238 [128];
  undefined1 auStack_1b8 [128];
  undefined1 auStack_138 [128];
  ID local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_250 = param_3;
  local_248 = param_2;
  local_240 = param_1;
  bVar5 = enableAutoManor(param_1);
  IVar8 = local_250;
  if ((bVar5 & 1) == 0) {
    local_254 = 1;
  }
  else {
    uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar6 = _objc_opt_isKindOfClass(IVar8,uVar7);
    if ((uVar6 & 1) == 0) {
      local_254 = 1;
    }
    else {
      local_279 = 0;
      IVar8 = objc_stub::objectForKeyedSubscript_(local_250,&cf_resData);
      uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      uVar6 = _objc_opt_isKindOfClass(IVar8,uVar7);
      if ((uVar6 & 1) == 0) {
        local_7d0 = local_250;
      }
      else {
        local_7d0 = objc_stub::objectForKeyedSubscript_(local_250,&cf_resData);
        local_279 = 1;
        local_278 = local_7d0;
      }
      local_260 = (*(code *)PTR__objc_retain_00124190)(local_7d0);
      if ((local_279 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_278);
      }
      (*(code *)PTR__objc_release_00124188)(IVar8);
      local_288 = 0;
      _memset(auStack_2d0,0,0x40);
      local_b8 = local_260;
      local_b0 = local_250;
      IVar8 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_b8,2);
      local_7f0 = NSArray::countByEnumeratingWithState_objects_count_
                            (IVar8,auStack_2d0,auStack_a8,0x10);
      if (local_7f0 != 0) {
        lVar13 = *local_2c0;
        local_7f8 = 0;
        do {
          do {
            if (*local_2c0 - lVar13 != 0) {
              _objc_enumerationMutation(*local_2c0 - lVar13,IVar8);
            }
            uVar14 = *(undefined8 *)(local_2c8 + local_7f8 * 8);
            local_290 = uVar14;
            uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
            uVar6 = _objc_opt_isKindOfClass(uVar14,uVar7);
            if ((uVar6 & 1) != 0) {
              local_2d8 = (*(code *)PTR__objc_retain_00124190)(local_290);
              local_2e9 = 0;
              IVar9 = objc_stub::objectForKeyedSubscript_(local_2d8,&cf_subFarmVO);
              uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
              uVar6 = _objc_opt_isKindOfClass(IVar9,uVar7);
              if ((uVar6 & 1) == 0) {
                local_868 = 0;
              }
              else {
                local_868 = objc_stub::objectForKeyedSubscript_(local_2d8,&cf_subFarmVO);
                local_2e9 = 1;
                local_2e8 = local_868;
              }
              local_2e0 = (*(code *)PTR__objc_retain_00124190)(local_868);
              if ((local_2e9 & 1) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_2e8);
              }
              (*(code *)PTR__objc_release_00124188)(IVar9);
              local_2f9 = 0;
              local_86c = 0;
              if (local_2e0 == 0) {
                IVar9 = objc_stub::objectForKeyedSubscript_(local_2d8,&cf_farmVO);
                local_2f9 = 1;
                local_2f8 = IVar9;
                uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                local_86c = _objc_opt_isKindOfClass(IVar9,uVar7);
              }
              if ((local_2f9 & 1) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_2f8);
              }
              if ((local_86c & 1) != 0) {
                local_308 = objc_stub::objectForKeyedSubscript_(local_2d8,&cf_farmVO);
                local_311 = 0;
                IVar9 = objc_stub::objectForKeyedSubscript_(local_308,&cf_subFarmVO);
                uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                uVar6 = _objc_opt_isKindOfClass(IVar9,uVar7);
                if ((uVar6 & 1) == 0) {
                  local_8c8 = 0;
                }
                else {
                  local_8c8 = objc_stub::objectForKeyedSubscript_(local_308,&cf_subFarmVO);
                  local_311 = 1;
                  local_310 = local_8c8;
                }
                local_2e0 = local_8c8;
                if ((local_311 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_310);
                }
                (*(code *)PTR__objc_release_00124188)(IVar9);
                local_308 = 0;
              }
              local_321 = 0;
              local_8cc = 0;
              if (local_2e0 == 0) {
                IVar9 = objc_stub::objectForKeyedSubscript_(local_2d8,&cf_data);
                local_321 = 1;
                local_320 = IVar9;
                uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                local_8cc = _objc_opt_isKindOfClass(IVar9,uVar7);
              }
              if ((local_321 & 1) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_320);
              }
              if ((local_8cc & 1) != 0) {
                local_330 = objc_stub::objectForKeyedSubscript_(local_2d8,&cf_data);
                local_339 = 0;
                IVar9 = objc_stub::objectForKeyedSubscript_(local_330,&cf_subFarmVO);
                uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                uVar6 = _objc_opt_isKindOfClass(IVar9,uVar7);
                if ((uVar6 & 1) == 0) {
                  local_928 = 0;
                }
                else {
                  local_928 = objc_stub::objectForKeyedSubscript_(local_330,&cf_subFarmVO);
                  local_339 = 1;
                  local_338 = local_928;
                }
                local_2e0 = local_928;
                if ((local_339 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_338);
                }
                (*(code *)PTR__objc_release_00124188)(IVar9);
                local_349 = 0;
                local_92c = 0;
                if (local_2e0 == 0) {
                  IVar9 = objc_stub::objectForKeyedSubscript_(local_330,&cf_farmVO);
                  local_349 = 1;
                  local_348 = IVar9;
                  uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                  local_92c = _objc_opt_isKindOfClass(IVar9,uVar7);
                }
                if ((local_349 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_348);
                }
                if ((local_92c & 1) != 0) {
                  local_358 = objc_stub::objectForKeyedSubscript_(local_330,&cf_farmVO);
                  local_361 = 0;
                  IVar9 = objc_stub::objectForKeyedSubscript_(local_358,&cf_subFarmVO);
                  uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                  uVar6 = _objc_opt_isKindOfClass(IVar9,uVar7);
                  if ((uVar6 & 1) == 0) {
                    local_988 = 0;
                  }
                  else {
                    local_988 = objc_stub::objectForKeyedSubscript_(local_358,&cf_subFarmVO);
                    local_361 = 1;
                    local_360 = local_988;
                  }
                  local_2e0 = local_988;
                  if ((local_361 & 1) != 0) {
                    (*(code *)PTR__objc_release_00124188)(local_360);
                  }
                  (*(code *)PTR__objc_release_00124188)(IVar9);
                  local_358 = 0;
                }
                local_330 = 0;
              }
              if (local_2e0 == 0) {
                local_254 = 0;
              }
              else {
                local_288 = local_2e0;
                local_254 = 3;
              }
              local_2e0 = 0;
              local_2d8 = 0;
              if (local_254 != 0) goto LAB_00099f48;
            }
            local_7f8 = local_7f8 + 1;
          } while (local_7f8 < local_7f0);
          local_7f0 = NSArray::countByEnumeratingWithState_objects_count_
                                (IVar8,auStack_2d0,auStack_a8,0x10);
          local_7f8 = 0;
        } while (local_7f0 != 0);
      }
      local_254 = 0;
LAB_00099f48:
      (*(code *)PTR__objc_release_00124188)(IVar8);
      local_379 = 0;
      local_389 = 0;
      local_399 = 0;
      IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_ownAnimal);
      uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      uVar6 = _objc_opt_isKindOfClass(IVar8,uVar7);
      if ((uVar6 & 1) == 0) {
        IVar9 = objc_stub::objectForKeyedSubscript_(local_250,&cf_ownAnimal);
        local_389 = 1;
        local_388 = IVar9;
        uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
        uVar6 = _objc_opt_isKindOfClass(IVar9,uVar7);
        if ((uVar6 & 1) == 0) {
          local_9f0 = 0;
        }
        else {
          local_9f0 = objc_stub::objectForKeyedSubscript_(local_250,&cf_ownAnimal);
          local_399 = 1;
          local_398 = local_9f0;
        }
        local_9c0 = local_9f0;
      }
      else {
        local_9c0 = objc_stub::objectForKeyedSubscript_(local_260,&cf_ownAnimal);
        local_379 = 1;
        local_378 = local_9c0;
      }
      local_370 = (*(code *)PTR__objc_retain_00124190)(local_9c0);
      if ((local_399 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_398);
      }
      if ((local_389 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_388);
      }
      if ((local_379 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_378);
      }
      (*(code *)PTR__objc_release_00124188)(IVar8);
      local_3b1 = 0;
      local_3c1 = 0;
      IVar8 = objc_stub::objectForKeyedSubscript_(local_288,&cf_farmId);
      uVar6 = _objc_opt_respondsToSelector(IVar8,PTR_s_description_0013f8d8);
      puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
      if ((uVar6 & 1) == 0) {
        local_a28 = 0;
      }
      else {
        local_3b0 = objc_stub::objectForKeyedSubscript_(local_288,&cf_farmId);
        local_3b1 = 1;
        local_a28 = NSString::stringWithFormat_((ID)puVar2,&cf___);
        local_3c1 = 1;
        local_3c0 = local_a28;
      }
      local_3a8 = (*(code *)PTR__objc_retain_00124190)(local_a28);
      if ((local_3c1 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_3c0);
      }
      if ((local_3b1 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_3b0);
      }
      (*(code *)PTR__objc_release_00124188)(IVar8);
      IVar8 = objc_stub::length(local_3a8);
      if (IVar8 == 0) {
        IVar8 = objc_stub::objectForKeyedSubscript_(local_370,&cf_farmId);
        (*(code *)PTR__objc_release_00124188)();
        puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
        if (IVar8 == 0) {
          IVar8 = objc_stub::objectForKeyedSubscript_(local_370,&cf_masterFarmId);
          (*(code *)PTR__objc_release_00124188)();
          puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
          if (IVar8 != 0) {
            IVar8 = objc_stub::objectForKeyedSubscript_(local_370,&cf_masterFarmId);
            IVar9 = NSString::stringWithFormat_((ID)puVar2,&cf___);
            objc_stub::setLastManorFarmId_(local_240);
            (*(code *)PTR__objc_release_00124188)(IVar9);
            (*(code *)PTR__objc_release_00124188)(IVar8);
          }
        }
        else {
          IVar8 = objc_stub::objectForKeyedSubscript_(local_370,&cf_farmId);
          IVar9 = NSString::stringWithFormat_((ID)puVar2,&cf___);
          objc_stub::setLastManorFarmId_(local_240);
          (*(code *)PTR__objc_release_00124188)(IVar9);
          (*(code *)PTR__objc_release_00124188)(IVar8);
        }
      }
      else {
        objc_stub::setLastManorFarmId_(local_240,local_3a8);
      }
      IVar8 = objc_stub::length(local_3a8);
      if (IVar8 == 0) {
        IVar9 = objc_stub::lastManorFarmId(local_240);
        IVar8 = local_3a8;
        local_3a8 = IVar9;
        (*(code *)PTR__objc_release_00124188)(IVar8);
      }
      local_3d9 = 0;
      IVar8 = objc_stub::objectForKeyedSubscript_(local_288,&cf_animals);
      uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
      uVar6 = _objc_opt_isKindOfClass(IVar8,uVar7);
      if ((uVar6 & 1) == 0) {
        local_ae0 = 0;
      }
      else {
        local_ae0 = objc_stub::objectForKeyedSubscript_(local_288,&cf_animals);
        local_3d9 = 1;
        local_3d8 = local_ae0;
      }
      local_3d0 = (*(code *)PTR__objc_retain_00124190)(local_ae0);
      if ((local_3d9 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_3d8);
      }
      (*(code *)PTR__objc_release_00124188)(IVar8);
      local_3e8 = 0;
      _memset(auStack_430,0,0x40);
      IVar8 = (*(code *)PTR__objc_retain_00124190)(local_3d0);
      local_b00 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar8,auStack_430,auStack_138,0x10);
      if (local_b00 != 0) {
        lVar13 = *local_420;
        local_b08 = 0;
        do {
          do {
            if (*local_420 - lVar13 != 0) {
              _objc_enumerationMutation(*local_420 - lVar13,IVar8);
            }
            IVar9 = *(ID *)(local_428 + local_b08 * 8);
            local_3f0 = IVar9;
            uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
            uVar6 = _objc_opt_isKindOfClass(IVar9,uVar7);
            puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
            if ((uVar6 & 1) != 0) {
              IVar9 = objc_stub::objectForKeyedSubscript_(local_3f0,&cf_masterFarmId);
              local_438 = NSString::stringWithFormat_((ID)puVar2,&cf___);
              (*(code *)PTR__objc_release_00124188)(IVar9);
              IVar9 = objc_stub::length(local_3a8);
              if ((IVar9 == 0) ||
                 (IVar9 = objc_stub::isEqualToString_(local_438,local_3a8), (IVar9 & 1) == 0)) {
                local_254 = 0;
              }
              else {
                local_3e8 = local_3f0;
                local_254 = 5;
              }
              local_438 = 0;
              if (local_254 != 0) goto LAB_0009aa10;
            }
            local_b08 = local_b08 + 1;
          } while (local_b08 < local_b00);
          local_b00 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar8,auStack_430,auStack_138,0x10);
          local_b08 = 0;
        } while (local_b00 != 0);
      }
      local_254 = 0;
LAB_0009aa10:
      (*(code *)PTR__objc_release_00124188)(IVar8);
      local_441 = 0;
      local_b7c = 0;
      if (local_3e8 == 0) {
        IVar8 = objc_stub::count(local_3d0);
        local_b7c = 0;
        if (IVar8 == 1) {
          IVar8 = objc_stub::firstObject(local_3d0,0);
          local_441 = 1;
          local_440 = IVar8;
          uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
          local_b7c = _objc_opt_isKindOfClass(IVar8,uVar7);
        }
      }
      if ((local_441 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_440);
      }
      if ((local_b7c & 1) != 0) {
        IVar9 = objc_stub::firstObject(local_3d0);
        IVar8 = local_3e8;
        local_3e8 = IVar9;
        (*(code *)PTR__objc_release_00124188)(IVar8);
      }
      IVar8 = objc_stub::objectForKeyedSubscript_(local_3e8,&cf_animalId);
      (*(code *)PTR__objc_release_00124188)();
      puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
      if (IVar8 == 0) {
        IVar8 = objc_stub::objectForKeyedSubscript_(local_370,&cf_animalId);
        (*(code *)PTR__objc_release_00124188)();
        puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
        if (IVar8 != 0) {
          IVar8 = objc_stub::objectForKeyedSubscript_(local_370,&cf_animalId);
          IVar9 = NSString::stringWithFormat_((ID)puVar2,&cf___);
          objc_stub::setLastManorAnimalId_(local_240);
          (*(code *)PTR__objc_release_00124188)(IVar9);
          (*(code *)PTR__objc_release_00124188)(IVar8);
        }
      }
      else {
        IVar8 = objc_stub::objectForKeyedSubscript_(local_3e8,&cf_animalId);
        IVar9 = NSString::stringWithFormat_((ID)puVar2,&cf___);
        objc_stub::setLastManorAnimalId_(local_240);
        (*(code *)PTR__objc_release_00124188)(IVar9);
        (*(code *)PTR__objc_release_00124188)(IVar8);
      }
      local_450 = (*(code *)PTR__objc_retain_00124190)(&cf___);
      local_458 = 0.0;
      local_460 = 0.0;
      local_468 = 0;
      local_479 = 0;
      IVar8 = objc_stub::objectForKeyedSubscript_(local_3e8,&cf_animalStatusVO);
      uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      uVar6 = _objc_opt_isKindOfClass(IVar8,uVar7);
      if ((uVar6 & 1) == 0) {
        local_c50 = 0;
      }
      else {
        local_c50 = objc_stub::objectForKeyedSubscript_(local_3e8,&cf_animalStatusVO);
        local_479 = 1;
        local_478 = local_c50;
      }
      local_470 = (*(code *)PTR__objc_retain_00124190)(local_c50);
      if ((local_479 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_478);
      }
      (*(code *)PTR__objc_release_00124188)(IVar8);
      IVar8 = objc_stub::objectForKeyedSubscript_(local_470,&cf_animalFeedStatus);
      (*(code *)PTR__objc_release_00124188)();
      puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
      if (IVar8 == 0) {
        IVar8 = objc_stub::lastManorFeedStatus(local_240);
        IVar9 = objc_stub::length(IVar8);
        (*(code *)PTR__objc_release_00124188)(IVar8);
        if (IVar9 != 0) {
          IVar9 = objc_stub::lastManorFeedStatus(local_240);
          IVar8 = local_450;
          local_450 = IVar9;
          (*(code *)PTR__objc_release_00124188)(IVar8);
        }
      }
      else {
        IVar9 = objc_stub::objectForKeyedSubscript_(local_470,&cf_animalFeedStatus);
        IVar10 = NSString::stringWithFormat_((ID)puVar2,&cf___);
        IVar8 = local_450;
        local_450 = IVar10;
        (*(code *)PTR__objc_release_00124188)(IVar8);
        (*(code *)PTR__objc_release_00124188)(IVar9);
        objc_stub::setLastManorFeedStatus_(local_240,local_450);
      }
      IVar8 = objc_stub::objectForKeyedSubscript_(local_3e8,&cf_consumeSpeed);
      uVar6 = _objc_opt_respondsToSelector(IVar8,PTR_s_doubleValue_0013f948);
      (*(code *)PTR__objc_release_00124188)(IVar8);
      if ((uVar6 & 1) != 0) {
        IVar8 = objc_stub::objectForKeyedSubscript_(local_3e8,&cf_consumeSpeed);
        objc_stub::doubleValue(IVar8);
        local_458 = extraout_d0;
        (*(code *)PTR__objc_release_00124188)(IVar8);
      }
      IVar8 = objc_stub::objectForKeyedSubscript_(local_3e8,&cf_foodHaveEatten);
      uVar6 = _objc_opt_respondsToSelector(IVar8,PTR_s_doubleValue_0013f948);
      (*(code *)PTR__objc_release_00124188)(IVar8);
      if ((uVar6 & 1) != 0) {
        IVar8 = objc_stub::objectForKeyedSubscript_(local_3e8,&cf_foodHaveEatten);
        objc_stub::doubleValue(IVar8);
        local_460 = extraout_d0_00;
        (*(code *)PTR__objc_release_00124188)(IVar8);
      }
      IVar8 = objc_stub::objectForKeyedSubscript_(local_3e8,&cf_startEatTime);
      uVar6 = _objc_opt_respondsToSelector(IVar8,PTR_s_longLongValue_0013feb8);
      (*(code *)PTR__objc_release_00124188)(IVar8);
      if ((uVar6 & 1) != 0) {
        IVar8 = objc_stub::objectForKeyedSubscript_(local_3e8,&cf_startEatTime);
        local_468 = objc_stub::longLongValue(IVar8);
        (*(code *)PTR__objc_release_00124188)(IVar8);
      }
      if ((local_288 != 0) || (local_370 != 0)) {
        local_488 = 0;
        IVar8 = objc_stub::objectForKeyedSubscript_(local_288,&cf_foodStock);
        (*(code *)PTR__objc_release_00124188)();
        if (IVar8 == 0) {
          IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_foodStock);
          (*(code *)PTR__objc_release_00124188)();
          if (IVar8 == 0) {
            IVar8 = objc_stub::objectForKeyedSubscript_(local_250,&cf_foodStock);
            (*(code *)PTR__objc_release_00124188)();
            if (IVar8 != 0) {
              IVar8 = objc_stub::objectForKeyedSubscript_(local_250,&cf_foodStock);
              local_488 = objc_stub::integerValue(IVar8);
              (*(code *)PTR__objc_release_00124188)(IVar8);
            }
          }
          else {
            IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_foodStock);
            local_488 = objc_stub::integerValue(IVar8);
            (*(code *)PTR__objc_release_00124188)(IVar8);
          }
        }
        else {
          IVar8 = objc_stub::objectForKeyedSubscript_(local_288,&cf_foodStock);
          local_488 = objc_stub::integerValue(IVar8);
          (*(code *)PTR__objc_release_00124188)(IVar8);
        }
        local_499 = 0;
        local_4a9 = 0;
        local_4b9 = 0;
        IVar8 = objc_stub::objectForKeyedSubscript_(local_288,&cf_foodStockLimit);
        uVar6 = _objc_opt_respondsToSelector(IVar8,PTR_s_integerValue_0013fd28);
        if ((uVar6 & 1) == 0) {
          local_4a8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_foodStockLimit);
          local_4a9 = 1;
          uVar6 = _objc_opt_respondsToSelector(local_4a8,PTR_s_integerValue_0013fd28);
          if ((uVar6 & 1) == 0) {
            local_e00 = 0x708;
          }
          else {
            local_4b8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_foodStockLimit);
            local_4b9 = 1;
            local_e00 = objc_stub::integerValue(local_4b8);
          }
          local_dd8 = local_e00;
        }
        else {
          local_498 = objc_stub::objectForKeyedSubscript_(local_288,&cf_foodStockLimit);
          local_499 = 1;
          local_dd8 = objc_stub::integerValue(local_498);
        }
        if ((local_4b9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_4b8);
        }
        if ((local_4a9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_4a8);
        }
        if ((local_499 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_498);
        }
        (*(code *)PTR__objc_release_00124188)(IVar8);
        local_490 = local_dd8;
        local_4c9 = 0;
        bVar4 = true;
        uVar1 = (long)local_488 < 1;
        if ((bool)uVar1) {
          local_4c8 = objc_stub::objectForKeyedSubscript_(local_288,&cf_foodStock);
          bVar4 = local_4c8 != 0;
          local_4c9 = uVar1;
          (*(code *)PTR__objc_release_00124188)(local_4c8);
          uVar1 = local_4c9;
        }
        local_4c9 = uVar1;
        if (bVar4) {
          objc_stub::setLastManorFoodStock_(local_240,local_488);
        }
        if (0 < (long)local_490) {
          objc_stub::setLastManorFoodStockLimit_(local_240,local_490,local_490);
        }
        IVar8 = objc_stub::caseInsensitiveCompare_(local_450,&cf_EATING);
        local_4ca = IVar8 == 0;
        IVar8 = objc_stub::caseInsensitiveCompare_(local_450,&cf_HUNGRY);
        local_4cb = IVar8 == 0;
        objc_stub::setIsManorChickenEating_(local_240,(ulong)(local_4ca & 1));
        IVar8 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
        NSDate::timeIntervalSince1970(IVar8);
        (*(code *)PTR__objc_release_00124188)(IVar8);
        local_4d8 = extraout_d0_01;
        if (((long)local_468 < 1) || (local_458 <= 0.0)) {
          if ((local_4ca & 1) == 0) {
            objc_stub::setLastManorNextFeedTime_(local_240,extraout_d0_01 + 300.0);
          }
        }
        else {
          local_4e0 = 180.0 - local_460;
          if (local_4e0 < 0.0) {
            local_4e0 = 0.0;
          }
          local_4e8 = (double)(long)local_468 / 1000.0 + local_4e0 / local_458;
          if (local_4e8 <= extraout_d0_01) {
            local_e50 = extraout_d0_01;
          }
          else {
            local_e50 = local_4e8;
          }
          objc_stub::setLastManorNextFeedTime_(local_240,local_e50);
        }
        if ((long)local_488 < 1) {
          local_e58 = objc_stub::lastManorFoodStock(local_240,local_488);
        }
        else {
          local_e58 = local_488;
        }
        IVar8 = local_240;
        puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
        local_4f0 = local_e58;
        if ((local_4cb & 1) == 0) {
          if ((local_4ca & 1) == 0) {
            if (60.0 < local_4d8 - _handleManorResponse__lastIdleLogTime) {
              _handleManorResponse__lastIdleLogTime = local_4d8;
              objc_stub::length(local_450);
              IVar9 = NSString::stringWithFormat_((ID)puVar2,&cf__V__r_);
              objc_stub::recordStage_(IVar8);
              (*(code *)PTR__objc_release_00124188)(IVar9);
            }
          }
          else if (30.0 < local_4d8 - _handleManorResponse__lastEatLogTime2) {
            _handleManorResponse__lastEatLogTime2 = local_4d8;
            IVar9 = NSString::stringWithFormat_
                              ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__V__ck_WSX_);
            objc_stub::recordStage_(IVar8);
            (*(code *)PTR__objc_release_00124188)(IVar9);
          }
        }
        else if ((long)local_e58 < 0xb4) {
          if ((long)local_e58 < 1) {
            objc_stub::recordStage_(local_240,local_e58,&cfstringStruct_00130078);
          }
          else {
            IVar9 = NSString::stringWithFormat_
                              ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cfstringStruct_00130058);
            objc_stub::recordStage_(IVar8);
            (*(code *)PTR__objc_release_00124188)(IVar9);
          }
        }
        else {
          IVar9 = NSString::stringWithFormat_
                            ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cfstringStruct_00130038);
          objc_stub::recordStage_(IVar8);
          (*(code *)PTR__objc_release_00124188)(IVar9);
          objc_stub::feedManorChicken(local_240);
        }
        local_501 = 0;
        IVar8 = objc_stub::objectForKeyedSubscript_(local_288,&cf_manureVO);
        uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
        uVar6 = _objc_opt_isKindOfClass(IVar8,uVar7);
        if ((uVar6 & 1) == 0) {
          local_f08 = 0;
        }
        else {
          local_f08 = objc_stub::objectForKeyedSubscript_(local_288,&cf_manureVO);
          local_501 = 1;
          local_500 = local_f08;
        }
        local_4f8 = (*(code *)PTR__objc_retain_00124190)(local_f08);
        if ((local_501 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_500);
        }
        (*(code *)PTR__objc_release_00124188)(IVar8);
        if (local_4f8 != 0) {
          local_510 = objc_stub::objectForKeyedSubscript_(local_4f8,&cf_manurePotList);
          _memset(auStack_558,0,0x40);
          IVar8 = (*(code *)PTR__objc_retain_00124190)(local_510);
          local_f30 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar8,auStack_558,auStack_1b8,0x10);
          if (local_f30 != 0) {
            lVar13 = *local_548;
            local_f38 = 0;
            do {
              do {
                if (*local_548 - lVar13 != 0) {
                  _objc_enumerationMutation(*local_548 - lVar13,IVar8);
                }
                IVar9 = *(ID *)(local_550 + local_f38 * 8);
                local_518 = IVar9;
                uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                uVar6 = _objc_opt_isKindOfClass(IVar9,uVar7);
                if ((uVar6 & 1) != 0) {
                  local_560 = objc_stub::objectForKeyedSubscript_(local_518,&cf_manurePotNO);
                  IVar9 = objc_stub::objectForKeyedSubscript_(local_518,&cf_manurePotNum);
                  IVar10 = objc_stub::integerValue(IVar9);
                  (*(code *)PTR__objc_release_00124188)(IVar9);
                  local_568 = IVar10;
                  IVar10 = objc_stub::length(local_560);
                  IVar9 = local_240;
                  if ((IVar10 != 0) && (99 < (long)local_568)) {
                    IVar10 = NSString::stringWithFormat_
                                       ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__VSbkb_N__);
                    objc_stub::recordStage_(IVar9);
                    (*(code *)PTR__objc_release_00124188)(IVar10);
                    objc_stub::collectManorChickenManurePot_(local_240,local_560);
                  }
                  local_560 = 0;
                }
                local_f38 = local_f38 + 1;
              } while (local_f38 < local_f30);
              local_f30 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar8,auStack_558,auStack_1b8,0x10);
              local_f38 = 0;
            } while (local_f30 != 0);
          }
          (*(code *)PTR__objc_release_00124188)(IVar8);
          local_510 = 0;
        }
        local_4f8 = 0;
      }
      local_579 = 0;
      local_589 = 0;
      local_599 = 0;
      IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_signList);
      uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      uVar6 = _objc_opt_isKindOfClass(IVar8,uVar7);
      if ((uVar6 & 1) == 0) {
        IVar9 = objc_stub::objectForKeyedSubscript_(local_250,&cf_signList);
        local_589 = 1;
        local_588 = IVar9;
        uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
        uVar6 = _objc_opt_isKindOfClass(IVar9,uVar7);
        if ((uVar6 & 1) == 0) {
          local_1010 = 0;
        }
        else {
          local_1010 = objc_stub::objectForKeyedSubscript_(local_250,&cf_signList);
          local_599 = 1;
          local_598 = local_1010;
        }
        local_fe0 = local_1010;
      }
      else {
        local_fe0 = objc_stub::objectForKeyedSubscript_(local_260,&cf_signList);
        local_579 = 1;
        local_578 = local_fe0;
      }
      local_570 = (*(code *)PTR__objc_retain_00124190)(local_fe0);
      if ((local_599 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_598);
      }
      if ((local_589 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_588);
      }
      if ((local_579 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_578);
      }
      (*(code *)PTR__objc_release_00124188)(IVar8);
      if (local_570 != 0) {
        local_5b1 = 0;
        IVar8 = objc_stub::objectForKeyedSubscript_(local_570,&cf_signList);
        uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
        uVar6 = _objc_opt_isKindOfClass(IVar8,uVar7);
        if ((uVar6 & 1) == 0) {
          local_1040 = 0;
        }
        else {
          local_1040 = objc_stub::objectForKeyedSubscript_(local_570,&cf_signList);
          local_5b1 = 1;
          local_5b0 = local_1040;
        }
        local_5a8 = (*(code *)PTR__objc_retain_00124190)(local_1040);
        if ((local_5b1 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_5b0);
        }
        (*(code *)PTR__objc_release_00124188)(IVar8);
        local_5c0 = _getCurrentDateString();
        local_5c1 = 0;
        local_5d0 = 0;
        local_5d8 = 0xb4;
        _memset(auStack_620,0,0x40);
        IVar8 = (*(code *)PTR__objc_retain_00124190)(local_5a8);
        local_1068 = objc_stub::countByEnumeratingWithState_objects_count_
                               (IVar8,auStack_620,auStack_238,0x10);
        if (local_1068 != 0) {
          lVar13 = *local_610;
          local_1070 = 0;
          do {
            do {
              if (*local_610 - lVar13 != 0) {
                _objc_enumerationMutation(*local_610 - lVar13,IVar8);
              }
              IVar9 = *(ID *)(local_618 + local_1070 * 8);
              local_5e0 = IVar9;
              uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
              uVar6 = _objc_opt_isKindOfClass(IVar9,uVar7);
              if ((uVar6 & 1) != 0) {
                IVar9 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_signKey);
                IVar10 = objc_stub::isEqualToString_(IVar9,local_5c0);
                (*(code *)PTR__objc_release_00124188)(IVar9);
                if ((IVar10 & 1) != 0) {
                  IVar9 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_signed);
                  IVar10 = objc_stub::boolValue(IVar9);
                  local_5c1 = (byte)IVar10;
                  (*(code *)PTR__objc_release_00124188)(IVar9);
                  IVar9 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_awardCount);
                  local_10f0 = objc_stub::integerValue(IVar9);
                  if (local_10f0 == 0) {
                    local_10f0 = 0xb4;
                  }
                  local_5d8 = local_10f0;
                  (*(code *)PTR__objc_release_00124188)(IVar9);
                }
                IVar9 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_currentContinuousCount);
                (*(code *)PTR__objc_release_00124188)();
                if (IVar9 != 0) {
                  IVar9 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_currentContinuousCount);
                  local_5d0 = objc_stub::integerValue(IVar9);
                  (*(code *)PTR__objc_release_00124188)(IVar9);
                }
              }
              local_1070 = local_1070 + 1;
            } while (local_1070 < local_1068);
            local_1068 = objc_stub::countByEnumeratingWithState_objects_count_
                                   (IVar8,auStack_620,auStack_238,0x10);
            local_1070 = 0;
          } while (local_1068 != 0);
        }
        (*(code *)PTR__objc_release_00124188)(IVar8);
        if ((local_5c1 & 1) == 0) {
          objc_stub::signManorDaily(local_240);
        }
        else {
          IVar8 = objc_stub::isEqualToString_(_handleManorResponse__lastLoggedSignKey,local_5c0);
          if ((IVar8 & 1) == 0) {
            IVar9 = objc_stub::copy(local_5c0);
            IVar8 = _handleManorResponse__lastLoggedSignKey;
            _handleManorResponse__lastLoggedSignKey = IVar9;
            (*(code *)PTR__objc_release_00124188)(IVar8);
            IVar8 = local_240;
            IVar9 = NSString::stringWithFormat_
                              ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__VNe____0R___);
            objc_stub::recordStage_(IVar8);
            (*(code *)PTR__objc_release_00124188)(IVar9);
            IVar8 = NSUserDefaults::standardUserDefaults
                              ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
            NSUserDefaults::setObject_forKey_(IVar8,local_5c0,&cf_lastManorSignDate);
            (*(code *)PTR__objc_release_00124188)(IVar8);
          }
        }
        local_5c0 = 0;
        local_5a8 = 0;
      }
      bVar3 = false;
      bVar4 = false;
      local_651 = false;
      IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_farmTaskList);
      uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
      uVar6 = _objc_opt_isKindOfClass(IVar8,uVar7);
      if ((uVar6 & 1) == 0) {
        local_640 = objc_stub::objectForKeyedSubscript_(local_250,&cf_farmTaskList);
        bVar4 = true;
        uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
        uVar6 = _objc_opt_isKindOfClass(local_640,uVar7);
        local_651 = (uVar6 & 1) == 0;
        if (local_651) {
          local_11b8 = 0;
        }
        else {
          local_11b8 = objc_stub::objectForKeyedSubscript_(local_250,&cf_farmTaskList);
          local_650 = local_11b8;
        }
        local_651 = !local_651;
        local_1188 = local_11b8;
      }
      else {
        local_1188 = objc_stub::objectForKeyedSubscript_(local_260,&cf_farmTaskList);
        bVar3 = true;
        local_630 = local_1188;
      }
      IVar9 = (*(code *)PTR__objc_retain_00124190)(local_1188);
      if (local_651) {
        (*(code *)PTR__objc_release_00124188)(local_650);
      }
      if (bVar4) {
        (*(code *)PTR__objc_release_00124188)(local_640);
      }
      if (bVar3) {
        (*(code *)PTR__objc_release_00124188)(local_630);
      }
      (*(code *)PTR__objc_release_00124188)(IVar8);
      IVar8 = objc_stub::count(IVar9);
      if (IVar8 != 0) {
        objc_stub::handleManorTaskList_(local_240,IVar8,IVar9);
      }
      IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_bubbleConfig);
      if (IVar8 == 0) {
        local_11d8 = objc_stub::objectForKeyedSubscript_(local_250,&cf_bubbleConfig);
        local_668 = local_11d8;
      }
      else {
        local_11d8 = IVar8;
      }
      IVar9 = (*(code *)PTR__objc_retain_00124190)(local_11d8);
      if (IVar8 == 0) {
        (*(code *)PTR__objc_release_00124188)(local_668);
      }
      (*(code *)PTR__objc_release_00124188)(IVar8);
      uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      uVar6 = _objc_opt_isKindOfClass(IVar9,uVar7);
      if ((uVar6 & 1) != 0) {
        IVar8 = objc_stub::objectForKeyedSubscript_(IVar9,&cf_bubbleType);
        IVar8 = objc_stub::isEqualToString_(IVar8,&cf_NEW_DAILY_MANURE);
        if ((IVar8 & 1) != 0) {
          bVar3 = false;
          bVar4 = false;
          local_6a9 = false;
          IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_dailyManure);
          uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
          uVar6 = _objc_opt_isKindOfClass(IVar8,uVar7);
          if ((uVar6 & 1) == 0) {
            local_698 = objc_stub::objectForKeyedSubscript_(local_250,&cf_dailyManure);
            bVar4 = true;
            uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
            uVar6 = _objc_opt_isKindOfClass(local_698,uVar7);
            local_6a9 = (uVar6 & 1) == 0;
            if (local_6a9) {
              local_1268 = 0;
            }
            else {
              local_1268 = objc_stub::objectForKeyedSubscript_(local_250,&cf_dailyManure);
              local_6a8 = local_1268;
            }
            local_6a9 = !local_6a9;
            local_1238 = local_1268;
          }
          else {
            local_1238 = objc_stub::objectForKeyedSubscript_(local_260,&cf_dailyManure);
            bVar3 = true;
            local_688 = local_1238;
          }
          IVar9 = (*(code *)PTR__objc_retain_00124190)(local_1238);
          if (local_6a9) {
            (*(code *)PTR__objc_release_00124188)(local_6a8);
          }
          if (bVar4) {
            (*(code *)PTR__objc_release_00124188)(local_698);
          }
          if (bVar3) {
            (*(code *)PTR__objc_release_00124188)(local_688);
          }
          (*(code *)PTR__objc_release_00124188)(IVar8);
          if (IVar9 == 0) {
            local_1278 = 1;
          }
          else {
            local_6b8 = objc_stub::objectForKeyedSubscript_(IVar9,&cf_canCollect);
            IVar8 = objc_stub::boolValue(local_6b8);
            local_1278 = (int)IVar8;
          }
          local_6b9 = IVar9 != 0;
          if (local_6b9) {
            (*(code *)PTR__objc_release_00124188)(local_6b8);
          }
          uVar7 = _getCurrentDateString();
          if (local_1278 == 0) {
            objc_stub::setLastManorManureCollectDate_(local_240,uVar7);
          }
          else {
            IVar8 = objc_stub::lastManorManureCollectDate(local_240);
            IVar9 = objc_stub::isEqualToString_(IVar8,uVar7);
            (*(code *)PTR__objc_release_00124188)(IVar8);
            if ((IVar9 & 1) == 0) {
              objc_stub::recordStage_(local_240,&cf__VhKm0R___bQQ_Weck_WR6eS_);
              objc_stub::collectManorChickenManure(local_240);
            }
          }
        }
      }
      puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
      IVar8 = objc_stub::objectForKeyedSubscript_(local_250,&cf_operationType);
      bVar3 = false;
      bVar4 = false;
      if (IVar8 == 0) {
        local_6d8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_operationType);
        bVar3 = true;
        if (local_6d8 == 0) {
          local_6e8 = objc_stub::lastRpcOperationType(local_240);
          bVar4 = true;
        }
      }
      IVar9 = NSString::stringWithFormat_((ID)puVar2,&cf___);
      if (bVar4) {
        (*(code *)PTR__objc_release_00124188)(local_6e8);
      }
      if (bVar3) {
        (*(code *)PTR__objc_release_00124188)(local_6d8);
      }
      (*(code *)PTR__objc_release_00124188)(IVar8);
      IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_haveAddFoodStock);
      local_1304 = 1;
      if (IVar8 == 0) {
        IVar10 = NSString::containsString_(IVar9,&cf_receiveFarmTaskAward);
        local_1304 = (uint)IVar10;
      }
      (*(code *)PTR__objc_release_00124188)(IVar8);
      if ((local_1304 & 1) != 0) {
        IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_haveAddFoodStock);
        IVar10 = objc_stub::integerValue(IVar8);
        (*(code *)PTR__objc_release_00124188)(IVar8);
        IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_foodStock);
        IVar11 = objc_stub::integerValue(IVar8);
        (*(code *)PTR__objc_release_00124188)(IVar8);
        IVar8 = local_240;
        puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
        if ((long)IVar10 < 1) {
          IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_memo);
          IVar10 = objc_stub::isEqualToString_(IVar8,&cf_SUCCESS);
          local_139c = 1;
          if ((IVar10 & 1) == 0) {
            IVar10 = objc_stub::objectForKeyedSubscript_(local_250,&cf_memo);
            IVar12 = objc_stub::isEqualToString_(IVar10,&cf_SUCCESS);
            local_139c = (uint)IVar12;
            (*(code *)PTR__objc_release_00124188)(IVar10);
          }
          (*(code *)PTR__objc_release_00124188)(IVar8);
          if ((local_139c & 1) != 0) {
            if (0 < (long)IVar11) {
              objc_stub::setLastManorFoodStock_(local_240,IVar11,IVar11);
            }
            objc_stub::recordStage_(local_240,&cf__VbRSreVYR);
          }
        }
        else {
          if ((long)IVar11 < 1) {
            objc_stub::lastManorFoodStock(local_240,IVar11);
          }
          else {
            objc_stub::setLastManorFoodStock_(local_240,IVar11,IVar11);
            puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
            IVar8 = local_240;
          }
          IVar10 = NSString::stringWithFormat_((ID)puVar2,&cf__VbRSre);
          objc_stub::recordStage_(IVar8);
          (*(code *)PTR__objc_release_00124188)(IVar10);
        }
      }
      IVar8 = NSString::containsString_(IVar9,&cf_feedAnimal);
      puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
      if ((IVar8 & 1) != 0) {
        IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_memo);
        if (IVar8 == 0) {
          local_720 = objc_stub::objectForKeyedSubscript_(local_250,&cf_memo);
        }
        IVar9 = NSString::stringWithFormat_((ID)puVar2,&cf___);
        if (IVar8 == 0) {
          (*(code *)PTR__objc_release_00124188)(local_720);
        }
        (*(code *)PTR__objc_release_00124188)(IVar8);
        puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar8 = objc_stub::objectForKeyedSubscript_(local_260,&cf_resultCode);
        if (IVar8 == 0) {
          local_738 = objc_stub::objectForKeyedSubscript_(local_250,&cf_resultCode);
        }
        IVar10 = NSString::stringWithFormat_((ID)puVar2,&cf___);
        if (IVar8 == 0) {
          (*(code *)PTR__objc_release_00124188)(local_738);
        }
        (*(code *)PTR__objc_release_00124188)(IVar8);
        IVar8 = NSString::uppercaseString(IVar9);
        IVar11 = NSString::containsString_(IVar8,&cf_SUCCESS);
        (*(code *)PTR__objc_release_00124188)(IVar8);
        IVar8 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
        IVar12 = NSUserDefaults::integerForKey_(IVar8,&cf_manorFeedStockBefore);
        if ((IVar11 & 1) == 0) {
          IVar11 = NSUserDefaults::integerForKey_(IVar8,&cf_manorFeedIneffective);
          NSUserDefaults::setInteger_forKey_(IVar8,IVar11 + 1,&cf_manorFeedIneffective);
          NSUserDefaults::synchronize(IVar8);
          IVar8 = local_240;
          puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
          NSString::length(IVar9);
          NSString::length(IVar10);
          IVar9 = NSString::stringWithFormat_((ID)puVar2,&cf__VbU_ggRzcS);
          objc_stub::recordStage_(IVar8);
          (*(code *)PTR__objc_release_00124188)(IVar9);
          objc_stub::enterManorFarm(local_240);
        }
        else {
          objc_stub::setIsManorChickenEating_(local_240,1);
          local_760 = 0;
          IVar9 = objc_stub::objectForKeyedSubscript_(local_260,&cf_foodStock);
          uVar6 = _objc_opt_respondsToSelector(IVar9,PTR_s_integerValue_0013fd28);
          (*(code *)PTR__objc_release_00124188)(IVar9);
          if ((uVar6 & 1) == 0) {
            IVar9 = objc_stub::objectForKeyedSubscript_(local_250,&cf_foodStock);
            uVar6 = _objc_opt_respondsToSelector(IVar9,PTR_s_integerValue_0013fd28);
            (*(code *)PTR__objc_release_00124188)(IVar9);
            if ((uVar6 & 1) != 0) {
              IVar9 = objc_stub::objectForKeyedSubscript_(local_250,&cf_foodStock);
              local_760 = objc_stub::integerValue(IVar9);
              (*(code *)PTR__objc_release_00124188)(IVar9);
            }
          }
          else {
            IVar9 = objc_stub::objectForKeyedSubscript_(local_260,&cf_foodStock);
            local_760 = objc_stub::integerValue(IVar9);
            (*(code *)PTR__objc_release_00124188)(IVar9);
          }
          bVar4 = false;
          if ((0 < (long)IVar12) && (bVar4 = false, 0 < (long)local_760)) {
            bVar4 = (long)local_760 < (long)IVar12;
          }
          if (0 < (long)local_760) {
            objc_stub::setLastManorFoodStock_(local_240,local_760,local_760);
          }
          IVar9 = local_240;
          if (bVar4) {
            NSUserDefaults::setInteger_forKey_(IVar8,0,&cf_manorFeedIneffective);
            NSUserDefaults::synchronize(IVar8);
            IVar8 = local_240;
            IVar9 = NSString::stringWithFormat_
                              ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__V__bUbRm);
            objc_stub::recordStage_(IVar8);
            (*(code *)PTR__objc_release_00124188)(IVar9);
          }
          else if ((long)IVar12 < 1) {
            IVar8 = NSString::stringWithFormat_
                              ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__V__bUVgb);
            objc_stub::recordStage_(IVar9);
            (*(code *)PTR__objc_release_00124188)(IVar8);
          }
          else {
            IVar9 = NSUserDefaults::integerForKey_(IVar8,IVar12,&cf_manorFeedIneffective);
            NSUserDefaults::setInteger_forKey_(IVar8,IVar9 + 1,&cf_manorFeedIneffective);
            NSUserDefaults::synchronize(IVar8);
            IVar8 = local_240;
            IVar9 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__VbUVgb)
            ;
            objc_stub::recordStage_(IVar8);
            (*(code *)PTR__objc_release_00124188)(IVar9);
          }
          objc_stub::setLastManorFeedStatus_(local_240,&cf_EATING);
        }
      }
      local_570 = 0;
      local_470 = 0;
      local_450 = 0;
      local_3e8 = 0;
      local_3d0 = 0;
      local_3a8 = 0;
      local_370 = 0;
      local_288 = 0;
      local_260 = 0;
      local_254 = 0;
    }
  }
  local_250 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

