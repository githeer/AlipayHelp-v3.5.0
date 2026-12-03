// AFP33 v3.3.28-ci C-function recovery (GPLv3)
// chunk 1/8 — 220 symbols.
// Structural stubs only: verbatim Ghidra pseudocode is kept as comments.
// Unique afp33_c_<addr> names guarantee no collision with the skeleton.

// ---- 0x4dac | __copy_helper_block_e8_32s40s ----
// evidence: capture/decompiled-arm64/c-functions/00004dac_____copy_helper_block_e8_32s40s.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___copy_helper_block_e8_32s40s(long param_1,long param_2)
//
// {
//   undefined8 uVar1;
//
//   uVar1 = *(undefined8 *)(param_2 + 0x20);
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   *(undefined8 *)(param_1 + 0x20) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x28);
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x28) = uVar1;
//   return;
// }
//
void afp33_c_0x4dac(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4e04 | __destroy_helper_block_e8_32s40s ----
// evidence: capture/decompiled-arm64/c-functions/00004e04_____destroy_helper_block_e8_32s40s.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___destroy_helper_block_e8_32s40s(long param_1)
//
// {
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   return;
// }
//
void afp33_c_0x4e04(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4ec8 | __copy_helper_block_e8_32s40b ----
// evidence: capture/decompiled-arm64/c-functions/00004ec8_____copy_helper_block_e8_32s40b.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___copy_helper_block_e8_32s40b(long param_1,long param_2)
//
// {
//   undefined8 uVar1;
//
//   uVar1 = *(undefined8 *)(param_2 + 0x20);
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   *(undefined8 *)(param_1 + 0x20) = uVar1;
//   __Block_object_assign((void *)(param_1 + 0x28),*(void **)(param_2 + 0x28),7);
//   return;
// }
//
void afp33_c_0x4ec8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x6f48 | UIEdgeInsetsMake ----
// evidence: capture/decompiled-arm64/c-functions/00006f48___UIEdgeInsetsMake.c
//
// undefined1  [16] _UIEdgeInsetsMake(ulong param_1)
//
// {
//   undefined1 auVar1 [16];
//
//   auVar1._8_8_ = 0;
//   auVar1._0_8_ = param_1;
//   return auVar1;
// }
//
void afp33_c_0x6f48(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x7e04 | CGRectMake ----
// evidence: capture/decompiled-arm64/c-functions/00007e04___CGRectMake.c
//
// undefined1  [16] _CGRectMake(ulong param_1)
//
// {
//   undefined1 auVar1 [16];
//
//   auVar1._8_8_ = 0;
//   auVar1._0_8_ = param_1;
//   return auVar1;
// }
//
void afp33_c_0x7e04(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x864c | CGSizeMake ----
// evidence: capture/decompiled-arm64/c-functions/0000864c___CGSizeMake.c
//
// undefined1  [16] _CGSizeMake(ulong param_1)
//
// {
//   undefined1 auVar1 [16];
//
//   auVar1._8_8_ = 0;
//   auVar1._0_8_ = param_1;
//   return auVar1;
// }
//
void afp33_c_0x864c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x89c0 | __copy_helper_block_e8_32s40s48s56w ----
// evidence: capture/decompiled-arm64/c-functions/000089c0_____copy_helper_block_e8_32s40s48s56w.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___copy_helper_block_e8_32s40s48s56w(long param_1,long param_2)
//
// {
//   undefined8 uVar1;
//
//   uVar1 = *(undefined8 *)(param_2 + 0x20);
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   *(undefined8 *)(param_1 + 0x20) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x28);
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x28) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x30);
//   *(undefined8 *)(param_1 + 0x30) = 0;
//   *(undefined8 *)(param_1 + 0x30) = uVar1;
//   _objc_copyWeak(param_1 + 0x38,param_2 + 0x38);
//   return;
// }
//
void afp33_c_0x89c0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x8a44 | __destroy_helper_block_e8_32s40s48s56w ----
// evidence: capture/decompiled-arm64/c-functions/00008a44_____destroy_helper_block_e8_32s40s48s56w.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___destroy_helper_block_e8_32s40s48s56w(long param_1)
//
// {
//   _objc_destroyWeak(param_1 + 0x38);
//   *(undefined8 *)(param_1 + 0x30) = 0;
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   return;
// }
//
void afp33_c_0x8a44(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe998 | __copy_helper_block_e8_32s ----
// evidence: capture/decompiled-arm64/c-functions/0000e998_____copy_helper_block_e8_32s.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___copy_helper_block_e8_32s(long param_1,long param_2)
//
// {
//   undefined8 uVar1;
//
//   uVar1 = *(undefined8 *)(param_2 + 0x20);
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   *(undefined8 *)(param_1 + 0x20) = uVar1;
//   return;
// }
//
void afp33_c_0xe998(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe9d0 | __destroy_helper_block_e8_32s ----
// evidence: capture/decompiled-arm64/c-functions/0000e9d0_____destroy_helper_block_e8_32s.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___destroy_helper_block_e8_32s(long param_1)
//
// {
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   return;
// }
//
void afp33_c_0xe9d0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x1a9f4 | __copy_helper_block_e8_32s40s48w ----
// evidence: capture/decompiled-arm64/c-functions/0001a9f4_____copy_helper_block_e8_32s40s48w.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___copy_helper_block_e8_32s40s48w(long param_1,long param_2)
//
// {
//   undefined8 uVar1;
//
//   uVar1 = *(undefined8 *)(param_2 + 0x20);
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   *(undefined8 *)(param_1 + 0x20) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x28);
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x28) = uVar1;
//   _objc_copyWeak(param_1 + 0x30,param_2 + 0x30);
//   return;
// }
//
void afp33_c_0x1a9f4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x1aa60 | __destroy_helper_block_e8_32s40s48w ----
// evidence: capture/decompiled-arm64/c-functions/0001aa60_____destroy_helper_block_e8_32s40s48w.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___destroy_helper_block_e8_32s40s48w(long param_1)
//
// {
//   _objc_destroyWeak(param_1 + 0x30);
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   return;
// }
//
void afp33_c_0x1aa60(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x27390 | CGPointMake ----
// evidence: capture/decompiled-arm64/c-functions/00027390___CGPointMake.c
//
// undefined1  [16] _CGPointMake(ulong param_1)
//
// {
//   undefined1 auVar1 [16];
//
//   auVar1._8_8_ = 0;
//   auVar1._0_8_ = param_1;
//   return auVar1;
// }
//
void afp33_c_0x27390(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x2b748 | __copy_helper_block_e8_32w ----
// evidence: capture/decompiled-arm64/c-functions/0002b748_____copy_helper_block_e8_32w.c
//
// void ___copy_helper_block_e8_32w(long param_1,long param_2)
//
// {
//   _objc_copyWeak(param_1 + 0x20,param_2 + 0x20);
//   return;
// }
//
void afp33_c_0x2b748(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x2b77c | __destroy_helper_block_e8_32w ----
// evidence: capture/decompiled-arm64/c-functions/0002b77c_____destroy_helper_block_e8_32w.c
//
// void ___destroy_helper_block_e8_32w(long param_1)
//
// {
//   _objc_destroyWeak(param_1 + 0x20);
//   return;
// }
//
void afp33_c_0x2b77c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x2f7a0 | installHooks ----
// evidence: capture/decompiled-arm64/c-functions/0002f7a0___installHooks.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_unsafeClaimAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
//
// void _installHooks(void)
//
// {
//   undefined *puVar1;
//   byte bVar2;
//   int iVar3;
//   undefined8 uVar4;
//   undefined8 uVar5;
//   undefined8 uVar6;
//   undefined8 uVar7;
//   ID IVar8;
//   ID IVar9;
//   dispatch_time_t dVar10;
//   long lVar11;
//   void *pvVar12;
//   long local_140;
//   int local_84;
//
//   uVar4 = _objc_autoreleasePoolPush();
//   uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSProcessInfo_00141858);
//   _objc_sync_enter();
//   uVar6 = _objc_opt_class(PTR__OBJC_CLASS___NSProcessInfo_00141858);
//   uVar7 = _sel_registerName("antforestPortHooksInstalled");
//   bVar2 = _class_addMethod(uVar6,uVar7,_portInstallMarker,"v@:");
//   _objc_sync_exit(uVar5);
//   (*(code *)PTR__objc_release_00124188)(uVar5);
//   if ((bVar2 & 1) != 0) {
//     _initializeManager();
//     IVar8 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
//     NSDateFormatter::setDateFormat_(IVar8,&cf_MM_ddHH_mm_ss);
//     IVar9 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//     NSDateFormatter::stringFromDate_(IVar8);
//     (*(code *)PTR__objc_release_00124188)(IVar9);
//     IVar8 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//     IVar9 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__);
//     AntForestManager::recordStage_(IVar8,IVar9);
//     (*(code *)PTR__objc_release_00124188)(IVar9);
//     (*(code *)PTR__objc_release_00124188)(IVar8);
//     IVar8 = NSNotificationCenter::defaultCenter((ID)PTR__OBJC_CLASS___NSNotificationCenter_001417a8)
//     ;
//     uVar5 = *(undefined8 *)PTR__UIApplicationDidBecomeActiveNotification_00124040;
//     IVar9 = NSOperationQueue::mainQueue((ID)PTR__OBJC_CLASS___NSOperationQueue_00141860);
//     NSNotificationCenter::addObserverForName_object_queue_usingBlock_
//               (IVar8,uVar5,0,IVar9,&___block_literal_global_1743);
//     (*(code *)PTR__objc_release_00124188)(IVar9);
//     (*(code *)PTR__objc_release_00124188)(IVar8);
//     IVar8 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
//     AFStepSimulator::installAvailableHooks(IVar8);
//     (*(code *)PTR__objc_release_00124188)(IVar8);
//     dVar10 = _dispatch_time(0,3000000000);
//     puVar1 = PTR___dispatch_main_q_00124240;
//     _dispatch_after(dVar10,PTR___dispatch_main_q_00124240,&___block_literal_global_1744);
//     (*(code *)PTR__objc_release_00124188)(puVar1);
//     lVar11 = _NSClassFromString(&cf_H5WebViewController);
//     if (lVar11 != 0) {
//       _class_addMethod(lVar11,PTR_s_antforestHandlePan__00141630,_handleButtonPan,"v@:@");
//       _hookMethod(lVar11,PTR_s_viewDidLoad_001414b8,_portViewDidLoad,&_originalViewDidLoad);
//       _hookMethod(lVar11,PTR_s_viewDidAppear__00141638,_portViewDidAppear,&_originalViewDidAppear);
//     }
//     lVar11 = _NSClassFromString(&cf_DTViewController);
//     if (lVar11 != 0) {
//       _class_addMethod(lVar11,PTR_s_antforestHandlePan__00141630,_handleButtonPan,"v@:@");
//       _hookMethod(lVar11,PTR_s_viewDidAppear__00141638,_portDTViewDidAppear,
//                   &_originalDTViewDidAppear);
//     }
//     lVar11 = _NSClassFromString(&cf_PSDJsBridge);
//     local_140 = _NSClassFromString(&cf_RVKJsBridge);
//     if (lVar11 != 0) {
//       local_140 = lVar11;
//     }
//     if (local_140 != 0) {
//       _hookMethod(local_140,PTR_s_transformResponseData__00141640,_portTransformResponseData,
//                   &_originalTransformResponseData);
//       _hookMethod(local_140,PTR_s_updateBridgeReadyStatus__00141648,_portUpdateBridgeReadyStatus,
//                   &_originalUpdateBridgeReadyStatus);
//       _hookMethod(local_140,PTR_s__doFlushMessageQueue_url__0013f460,_portDoFlushMessageQueue,
//                   &_originalDoFlushMessageQueue);
//     }
//     iVar3 = _objc_getClassList(0,0);
//     if ((0 < iVar3) && (pvVar12 = _malloc((long)iVar3 * 8), pvVar12 != (void *)0x0)) {
//       iVar3 = _objc_getClassList(pvVar12,iVar3);
//       for (local_84 = 0; local_84 < iVar3; local_84 = local_84 + 1) {
//         _hookRPCProbeMethod(*(undefined8 *)((long)pvVar12 + (long)local_84 * 8));
//       }
//       _free(pvVar12);
//     }
//     _NSLog(&cf__AntForestPort_Bridgeandcontrollershookedsafely_);
//   }
//   _objc_autoreleasePoolPop(uVar4);
//   return;
// }
//
void afp33_c_0x2f7a0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x2fd3c | portInstallMarker ----
// evidence: capture/decompiled-arm64/c-functions/0002fd3c___portInstallMarker.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void _portInstallMarker(void)
//
// {
//   return;
// }
//
void afp33_c_0x2fd3c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x2fd90 | initializeManager ----
// evidence: capture/decompiled-arm64/c-functions/0002fd90___initializeManager.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void _initializeManager(void)
//
// {
//   bool bVar1;
//   ID IVar2;
//   ID IVar3;
//   ID IVar4;
//   ID IVar5;
//   ID IVar6;
//   ID IVar7;
//   undefined8 uVar8;
//   ID IVar9;
//   long_long lVar10;
//   cfstringStruct *pcVar11;
//   undefined *puVar12;
//   undefined4 in_w3;
//   double dVar13;
//   ID local_338;
//   ID local_330;
//   undefined *local_320;
//   undefined *local_310;
//   long_long local_300;
//   int local_2f4;
//   undefined *local_2e8;
//   int local_2d4;
//   int local_2c8;
//   int local_2b4;
//   int local_2a4;
//   int local_294;
//   int local_284;
//   int local_274;
//   int local_264;
//   int local_254;
//   int local_244;
//   int local_234;
//   int local_224;
//   int local_214;
//   cfstringStruct *local_208;
//   int local_1f4;
//   int local_1e4;
//   int local_1d4;
//   int local_1c4;
//   int local_1b4;
//   bool local_1a4;
//   int local_194;
//   ID local_148;
//   ID local_128;
//   ID local_108;
//   ID local_e8;
//   ID local_88;
//   ID local_78;
//   ID local_68;
//   ID local_58;
//
//   IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//   IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_friendsBubbles);
//   IVar5 = NSUserDefaults::objectForKey_(IVar3,&cf_friendsName);
//   IVar6 = NSUserDefaults::objectForKey_(IVar3,&cf_logRecord);
//   IVar7 = NSUserDefaults::objectForKey_(IVar3,&cf_cachedFriendsRank);
//   uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   IVar4 = _unarchiveDataSafe(IVar4,uVar8);
//   IVar9 = objc_stub::mutableCopy(IVar4);
//   if (IVar9 == 0) {
//     local_e8 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
//     local_58 = local_e8;
//   }
//   else {
//     local_e8 = IVar9;
//   }
//   AntForestManager::setFriendsBubbles_(IVar2,local_e8);
//   if (IVar9 == 0) {
//     (*(code *)PTR__objc_release_00124188)(local_58);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar9);
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   IVar4 = _unarchiveDataSafe(IVar5,uVar8);
//   IVar5 = objc_stub::mutableCopy(IVar4);
//   if (IVar5 == 0) {
//     local_108 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
//     local_68 = local_108;
//   }
//   else {
//     local_108 = IVar5;
//   }
//   AntForestManager::setFriendsName_(IVar2,local_108);
//   if (IVar5 == 0) {
//     (*(code *)PTR__objc_release_00124188)(local_68);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   IVar4 = _unarchiveDataSafe(IVar7,uVar8);
//   IVar5 = objc_stub::mutableCopy(IVar4);
//   if (IVar5 == 0) {
//     local_128 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
//     local_78 = local_128;
//   }
//   else {
//     local_128 = IVar5;
//   }
//   AntForestManager::setFriendsRank_(IVar2,local_128);
//   if (IVar5 == 0) {
//     (*(code *)PTR__objc_release_00124188)(local_78);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//   IVar4 = _unarchiveDataSafe(IVar6,uVar8);
//   IVar5 = objc_stub::mutableCopy(IVar4);
//   if (IVar5 == 0) {
//     local_148 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
//     local_88 = local_148;
//   }
//   else {
//     local_148 = IVar5;
//   }
//   AntForestManager::setLogRecord_(IVar2,local_148);
//   if (IVar5 == 0) {
//     (*(code *)PTR__objc_release_00124188)(local_88);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::integerForKey_(IVar3,&cf_totalCollectedEnergy);
//   AntForestManager::setTotalCollectedEnergy_(IVar2,IVar4);
//   lVar10 = AntForestManager::totalCollectedEnergy(IVar2);
//   if (1000000 < (long)lVar10) {
//     AntForestManager::setTotalCollectedEnergy_(IVar2,0);
//     in_w3 = 0x127a38;
//     NSUserDefaults::setInteger_forKey_(IVar3,0);
//   }
//   IVar4 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
//   IVar5 = NSLocale::localeWithLocaleIdentifier_
//                     ((ID)PTR__OBJC_CLASS___NSLocale_00141870,&cf_en_US_POSIX);
//   NSDateFormatter::setLocale_(IVar4);
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   NSDateFormatter::setDateFormat_(IVar4,&cf_yyyy_MM_dd);
//   IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//   IVar4 = NSDateFormatter::stringFromDate_(IVar4);
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   IVar5 = NSUserDefaults::stringForKey_(IVar3,&cf_todayCollectedEnergyDate);
//   IVar6 = NSUserDefaults::isEqualToString_(IVar5,IVar4);
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   if ((IVar6 & 1) == 0) {
//     AntForestManager::setTodayCollectedEnergy_(IVar2,0);
//     NSUserDefaults::setInteger_forKey_(IVar3,0,&cf_todayCollectedEnergy);
//     in_w3 = 0x128c98;
//     NSUserDefaults::setObject_forKey_(IVar3,IVar4);
//     NSUserDefaults::synchronize(IVar3);
//   }
//   else {
//     IVar4 = NSUserDefaults::integerForKey_(IVar3,&cf_todayCollectedEnergy);
//     AntForestManager::setTodayCollectedEnergy_(IVar2,IVar4);
//     lVar10 = AntForestManager::todayCollectedEnergy(IVar2);
//     if (50000 < (long)lVar10) {
//       AntForestManager::setTodayCollectedEnergy_(IVar2,0);
//       in_w3 = 0x127a18;
//       NSUserDefaults::setInteger_forKey_(IVar3,0);
//     }
//   }
//   IVar4 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoCollect);
//   AntForestManager::setEnableAutoCollect_(IVar2,(bool)IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableSelfCollect);
//   if (IVar4 == 0) {
//     local_194 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableSelfCollect);
//     local_194 = (int)IVar5;
//   }
//   AntForestManager::setEnableSelfCollect_(IVar2,(uint)(local_194 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoRain);
//   if (IVar4 == 0) {
//     local_1a4 = AntForestManager::enableAutoCollect(IVar2);
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoRain);
//     local_1a4 = (bool)IVar5;
//   }
//   AntForestManager::setEnableAutoRain_(IVar2,(uint)(local_1a4 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoEarn);
//   if (IVar4 == 0) {
//     local_1b4 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoEarn);
//     local_1b4 = (int)IVar5;
//   }
//   AntForestManager::setEnableAutoEarn_(IVar2,(uint)(local_1b4 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoRevive);
//   if (IVar4 == 0) {
//     local_1c4 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoRevive);
//     local_1c4 = (int)IVar5;
//   }
//   AntForestManager::setEnableAutoRevive_(IVar2,(uint)(local_1c4 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableCleanOcean);
//   if (IVar4 == 0) {
//     local_1d4 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableCleanOcean);
//     local_1d4 = (int)IVar5;
//   }
//   AntForestManager::setEnableCleanOcean_(IVar2,(uint)(local_1d4 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoOceanTasks);
//   if (IVar4 == 0) {
//     local_1e4 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoOceanTasks);
//     local_1e4 = (int)IVar5;
//   }
//   AntForestManager::setEnableAutoOceanTasks_(IVar2,(uint)(local_1e4 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoRewardTasks);
//   if (IVar4 == 0) {
//     local_1f4 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoRewardTasks);
//     local_1f4 = (int)IVar5;
//   }
//   AntForestManager::setEnableAutoRewardTasks_(IVar2,(uint)(local_1f4 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   pcVar11 = (cfstringStruct *)NSUserDefaults::stringForKey_(IVar3,&cf_rewardTaskStartTime);
//   if (pcVar11 == (cfstringStruct *)0x0) {
//     local_208 = &cf_07_00;
//   }
//   else {
//     local_208 = pcVar11;
//   }
//   AntForestManager::setRewardTaskStartTime_(IVar2,(ID)local_208);
//   (*(code *)PTR__objc_release_00124188)(pcVar11);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoAIFish);
//   if (IVar4 == 0) {
//     local_214 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoAIFish);
//     local_214 = (int)IVar5;
//   }
//   AntForestManager::setEnableAutoAIFish_(IVar2,(uint)(local_214 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoFarmTasks);
//   if (IVar4 == 0) {
//     local_224 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoFarmTasks);
//     local_224 = (int)IVar5;
//   }
//   AntForestManager::setEnableAutoFarmTasks_(IVar2,(uint)(local_224 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoManor);
//   if (IVar4 == 0) {
//     local_234 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoManor);
//     local_234 = (int)IVar5;
//   }
//   AntForestManager::setEnableAutoManor_(IVar2,(uint)(local_234 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleGoldenbean);
//   if (IVar4 == 0) {
//     local_244 = 0;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleGoldenbean);
//     local_244 = (int)IVar5;
//   }
//   AntForestManager::setEnableModuleGoldenbean_(IVar2,(uint)(local_244 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleAntstall);
//   if (IVar4 == 0) {
//     local_254 = 0;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleAntstall);
//     local_254 = (int)IVar5;
//   }
//   AntForestManager::setEnableModuleAntstall_(IVar2,(uint)(local_254 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleSports);
//   if (IVar4 == 0) {
//     local_264 = 0;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleSports);
//     local_264 = (int)IVar5;
//   }
//   AntForestManager::setEnableModuleSports_(IVar2,(uint)(local_264 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleNeverland);
//   if (IVar4 == 0) {
//     local_274 = 0;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleNeverland);
//     local_274 = (int)IVar5;
//   }
//   AntForestManager::setEnableModuleNeverland_(IVar2,(uint)(local_274 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleLoanpromo);
//   if (IVar4 == 0) {
//     local_284 = 0;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleLoanpromo);
//     local_284 = (int)IVar5;
//   }
//   AntForestManager::setEnableModuleLoanpromo_(IVar2,(uint)(local_284 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleReading);
//   if (IVar4 == 0) {
//     local_294 = 0;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleReading);
//     local_294 = (int)IVar5;
//   }
//   AntForestManager::setEnableModuleReading_(IVar2,(uint)(local_294 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleDodo);
//   if (IVar4 == 0) {
//     local_2a4 = 0;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleDodo);
//     local_2a4 = (int)IVar5;
//   }
//   AntForestManager::setEnableModuleDodo_(IVar2,(uint)(local_2a4 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableModuleSesame);
//   if (IVar4 == 0) {
//     local_2b4 = 0;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableModuleSesame);
//     local_2b4 = (int)IVar5;
//   }
//   AntForestManager::setEnableModuleSesame_(IVar2,(uint)(local_2b4 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   AntForestManager::setEnableAutoPatrol_(IVar2,0);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableAutoPatrolNew);
//   if (IVar4 == 0) {
//     local_2c8 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoPatrolNew);
//     local_2c8 = (int)IVar5;
//   }
//   AntForestManager::setEnableAutoPatrolNew_(IVar2,(uint)(local_2c8 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_enableBackgroundLoop);
//   if (IVar4 == 0) {
//     local_2d4 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_enableBackgroundLoop);
//     local_2d4 = (int)IVar5;
//   }
//   AntForestManager::setEnableBackgroundLoop_(IVar2,(uint)(local_2d4 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = NSUserDefaults::boolForKey_(IVar3,&cf_enableScheduledCollect);
//   AntForestManager::setEnableScheduledCollect_(IVar2,(bool)IVar4);
//   puVar12 = (undefined *)NSUserDefaults::arrayForKey_(IVar3,&cf_scheduledCollectTimes);
//   if (puVar12 == (undefined *)0x0) {
//     local_2e8 = PTR____NSArray0__struct_00124328;
//   }
//   else {
//     local_2e8 = puVar12;
//   }
//   AntForestManager::setScheduledTimes_(IVar2,(ID)local_2e8);
//   (*(code *)PTR__objc_release_00124188)(puVar12);
//   IVar4 = NSUserDefaults::boolForKey_(IVar3,&cf_enableAutoWater);
//   AntForestManager::setEnableAutoWater_(IVar2,(bool)IVar4);
//   IVar4 = NSUserDefaults::boolForKey_(IVar3,&cf_enableWaterOnLaunch);
//   AntForestManager::setEnableWaterOnLaunch_(IVar2,(bool)IVar4);
//   IVar4 = NSUserDefaults::objectForKey_(IVar3,&cf_waterReminderEnabled);
//   if (IVar4 == 0) {
//     local_2f4 = 1;
//   }
//   else {
//     IVar5 = NSUserDefaults::boolForKey_(IVar3,&cf_waterReminderEnabled);
//     local_2f4 = (int)IVar5;
//   }
//   AntForestManager::setWaterReminderEnabled_(IVar2,(uint)(local_2f4 != 0));
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   local_300 = NSUserDefaults::integerForKey_(IVar3,&cf_waterEnergyId);
//   if (((long)local_300 < 0x27) || (0x2a < (long)local_300)) {
//     local_300 = 0x27;
//   }
//   AntForestManager::setWaterEnergyId_(IVar2,local_300);
//   puVar12 = (undefined *)NSUserDefaults::arrayForKey_(IVar3,&cf_waterFriendIds);
//   if (puVar12 == (undefined *)0x0) {
//     local_310 = PTR____NSArray0__struct_00124328;
//   }
//   else {
//     local_310 = puVar12;
//   }
//   AntForestManager::setWaterFriendIds_(IVar2,(ID)local_310);
//   (*(code *)PTR__objc_release_00124188)(puVar12);
//   puVar12 = (undefined *)NSUserDefaults::arrayForKey_(IVar3,&cf_waterScheduledTimes);
//   if (puVar12 == (undefined *)0x0) {
//     local_320 = PTR____NSArray0__struct_00124328;
//   }
//   else {
//     local_320 = puVar12;
//   }
//   AntForestManager::setWaterScheduledTimes_(IVar2,(ID)local_320);
//   (*(code *)PTR__objc_release_00124188)(puVar12);
//   local_330 = NSUserDefaults::integerForKey_(IVar3,&cf_backgroundIntervalMinutes);
//   if (local_330 == 0) {
//     local_330 = 5;
//   }
//   if ((long)local_330 < 2) {
//     local_338 = 1;
//   }
//   else {
//     local_338 = local_330;
//   }
//   AntForestManager::setCollectInterval_(IVar2,(double)(long)(local_338 * 0x3c));
//   AntForestManager::setBridgeProbeHandler_(IVar2,0x124638,in_w3);
//   _probeAndRestoreForestBridge();
//   puVar12 = PTR__OBJC_CLASS___NSString_001416d0;
//   AntForestManager::enableAutoCollect(IVar2);
//   AntForestManager::enableBackgroundLoop(IVar2);
//   IVar3 = NSString::stringWithFormat_((ID)puVar12,&cf_e);
//   AntForestManager::recordStage_(IVar2,IVar3);
//   (*(code *)PTR__objc_release_00124188)(IVar3);
//   bVar1 = AntForestManager::enableAutoCollect(IVar2);
//   if (((bVar1 & 1) != 0) &&
//      (bVar1 = AntForestManager::enableBackgroundLoop(IVar2), (bVar1 & 1) != 0)) {
//     dVar13 = AntForestManager::collectInterval(IVar2);
//     AntForestManager::startAutoCollectTimerWithInterval_(IVar2,dVar13);
//   }
//   bVar1 = AntForestManager::enableAutoCollect(IVar2);
//   if ((bVar1 & 1) != 0) {
//     AntForestManager::startScheduledCollectTimer(IVar2);
//   }
//   bVar1 = AntForestManager::enableAutoWater(IVar2);
//   if ((bVar1 & 1) != 0) {
//     AntForestManager::startScheduledWaterTimer(IVar2);
//   }
//   return;
// }
//
void afp33_c_0x2fd90(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x313d4 | handleButtonPan ----
// evidence: capture/decompiled-arm64/c-functions/000313d4___handleButtonPan.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _handleButtonPan(undefined1 param_1 [16],double param_2,undefined1 param_3 [16],double param_4,
//                      undefined8 param_5,undefined8 param_6,ID param_7)
//
// {
//   bool bVar1;
//   ID self;
//   ID IVar2;
//   ulong uVar3;
//   ID IVar4;
//   double extraout_d0;
//   double extraout_d0_00;
//   double extraout_d0_01;
//   double dVar5;
//   double dVar6;
//   double local_1d0;
//   double local_1c8;
//   double local_1c0;
//   double local_1b8;
//
//   self = objc_stub::view(param_7);
//   IVar2 = objc_stub::superview(self);
//   if (IVar2 == 0) {
//     return;
//   }
//   objc_stub::translationInView_(param_7,IVar2);
//   uVar3 = _buttonIsCollapsed(self);
//   if ((uVar3 & 1) != 0) {
//     uVar3 = _buttonIsOnLeft(self);
//     if ((uVar3 & 1) == 0) {
//       bVar1 = extraout_d0 < -10.0;
//     }
//     else {
//       bVar1 = 10.0 < extraout_d0;
//     }
//     if (!bVar1) {
//       IVar2 = objc_stub::state(param_7);
//       if ((IVar2 - 3 == 0) || (IVar2 = objc_stub::state(param_7,IVar2 - 3), IVar2 == 4)) {
//         _scheduleButtonCollapse(0,self);
//         return;
//       }
//       return;
//     }
//     _expandButton(self);
//     objc_stub::setTranslation_inView_
//               (param_7,*(undefined8 *)PTR__CGPointZero_001240a0,
//                *(undefined8 *)(PTR__CGPointZero_001240a0 + 8),IVar2);
//     return;
//   }
//   IVar4 = objc_stub::state(param_7);
//   if (IVar4 == 1) {
//     _expandButton(0,self);
//   }
//   IVar4 = objc_stub::state(param_7);
//   if (IVar4 - 2 != 0) {
//     IVar4 = objc_stub::state(param_7,IVar4 - 2);
//     if ((IVar4 - 3 != 0) && (IVar4 = objc_stub::state(param_7,IVar4 - 3), IVar4 != 4))
//     goto LAB_00031810;
//   }
//   objc_stub::center(self,0);
//   local_1c8 = extraout_d0;
//   objc_stub::center(self);
//   local_1c8 = local_1c8 + param_2;
//   local_1b8 = (double)_CGPointMake(extraout_d0_00 + extraout_d0);
//   dVar5 = local_1c8;
//   objc_stub::safeAreaInsets(IVar2);
//   if (local_1b8 < dVar5 + 24.0) {
//     local_1b8 = dVar5 + 24.0;
//   }
//   dVar5 = param_2;
//   dVar6 = param_4;
//   objc_stub::bounds(IVar2);
//   local_1c0 = (dVar5 - param_4) - 24.0;
//   if (local_1b8 < local_1c0) {
//     local_1c0 = local_1b8;
//   }
//   if (local_1c8 < extraout_d0_01 + 24.0) {
//     local_1c8 = extraout_d0_01 + 24.0;
//   }
//   objc_stub::bounds(IVar2);
//   local_1d0 = (dVar6 - param_2) - 24.0;
//   if (local_1c8 < local_1d0) {
//     local_1d0 = local_1c8;
//   }
//   objc_stub::setCenter_(self,local_1c0,local_1d0);
//   objc_stub::setTranslation_inView_
//             (param_7,*(undefined8 *)PTR__CGPointZero_001240a0,
//              *(undefined8 *)(PTR__CGPointZero_001240a0 + 8),IVar2);
// LAB_00031810:
//   IVar2 = objc_stub::state(param_7);
//   if ((IVar2 - 3 == 0) || (IVar2 = objc_stub::state(param_7,IVar2 - 3), IVar2 == 4)) {
//     _dockButton(0,self);
//   }
//   return;
// }
//
void afp33_c_0x313d4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x31898 | hookMethod ----
// evidence: capture/decompiled-arm64/c-functions/00031898___hookMethod.c
//
// undefined1 _hookMethod(long param_1,long param_2,long param_3,long *param_4)
//
// {
//   long lVar1;
//   long lVar2;
//   undefined1 local_11;
//
//   if (((param_1 == 0) || (param_2 == 0)) || (param_3 == 0)) {
//     local_11 = 0;
//   }
//   else {
//     lVar1 = _class_getInstanceMethod(param_1,param_2);
//     if (lVar1 == 0) {
//       local_11 = 0;
//     }
//     else {
//       lVar2 = _method_getImplementation(lVar1);
//       if (lVar2 - param_3 == 0) {
//         local_11 = 0;
//       }
//       else {
//         lVar1 = _method_setImplementation(lVar2 - param_3,lVar1,param_3);
//         if ((param_4 != (long *)0x0) && (*param_4 == 0)) {
//           *param_4 = lVar1;
//         }
//         local_11 = 1;
//       }
//     }
//   }
//   return local_11;
// }
//
void afp33_c_0x31898(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x319b4 | portViewDidLoad ----
// evidence: capture/decompiled-arm64/c-functions/000319b4___portViewDidLoad.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _portViewDidLoad(ID param_1,undefined8 param_2)
//
// {
//   bool bVar1;
//   undefined8 uVar2;
//   ID IVar3;
//   ulong uVar4;
//   double dVar5;
//   double extraout_d0;
//
//   (*_originalViewDidLoad)(param_1,param_2);
//   if (_portViewDidLoad_onceToken + 1 != 0) {
//     _dispatch_once(_portViewDidLoad_onceToken + 1,&_portViewDidLoad_onceToken,
//                    &___block_literal_global_1910);
//   }
//   uVar2 = _urlFromController(param_1);
//   IVar3 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//   dVar5 = AntForestManager::lastSilentTaskTransitTimestamp(IVar3);
//   (*(code *)PTR__objc_release_00124188)(IVar3);
//   bVar1 = false;
//   if (0.0 < dVar5) {
//     IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//     NSDate::timeIntervalSince1970(IVar3);
//     bVar1 = extraout_d0 - dVar5 < 10.0;
//     (*(code *)PTR__objc_release_00124188)(IVar3);
//   }
//   if (((bVar1) && (uVar4 = _isSilentTransitTaskURL(uVar2), (uVar4 & 1) != 0)) &&
//      (uVar4 = _objc_opt_respondsToSelector(param_1,PTR_s_view_00140eb0), (uVar4 & 1) != 0)) {
//     IVar3 = objc_stub::view(param_1);
//     objc_stub::setAlpha_(IVar3,DAT_000ec3a0);
//     objc_stub::setHidden_(IVar3,1);
//   }
//   return;
// }
//
void afp33_c_0x319b4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x31c0c | portViewDidAppear ----
// evidence: capture/decompiled-arm64/c-functions/00031c0c___portViewDidAppear.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
// /* WARNING: Function: _objc_storeWeak replaced with injection: _objc_store_fixup */
//
// void _portViewDidAppear(ID param_1,undefined8 param_2,byte param_3)
//
// {
//   undefined1 uVar1;
//   byte bVar2;
//   undefined *puVar3;
//   bool bVar4;
//   bool bVar5;
//   ID IVar6;
//   ulong uVar7;
//   dispatch_time_t dVar8;
//   ID IVar9;
//   ID IVar10;
//   long lVar11;
//   double dVar12;
//   double extraout_d0;
//   long local_ac0;
//   long local_a68;
//   long local_a28;
//   long local_9e8;
//   long local_980;
//   long local_940;
//   ulong local_8d8;
//   ulong local_8d0;
//   long local_8a8;
//   ulong local_810;
//   ulong local_808;
//   long local_7b0;
//   ulong local_758;
//   ulong local_750;
//   undefined8 local_700;
//   undefined *local_630;
//   undefined4 local_628;
//   undefined4 local_624;
//   code *local_620;
//   undefined *local_618;
//   undefined8 local_610;
//   byte local_601;
//   long local_600;
//   ID local_5f8;
//   ID local_5f0;
//   undefined *local_5e8;
//   undefined4 local_5e0;
//   undefined4 local_5dc;
//   code *local_5d8;
//   undefined *local_5d0;
//   undefined8 local_5c8;
//   byte local_5b9;
//   long local_5b8;
//   long local_5b0;
//   undefined *local_5a8;
//   undefined4 local_5a0;
//   undefined4 local_59c;
//   code *local_598;
//   undefined *local_590;
//   undefined8 local_588;
//   byte local_579;
//   long local_578;
//   long local_570;
//   undefined *local_568;
//   undefined4 local_560;
//   undefined4 local_55c;
//   code *local_558;
//   undefined *local_550;
//   undefined8 local_548;
//   byte local_539;
//   long local_538;
//   long local_530;
//   undefined *local_528;
//   undefined4 local_520;
//   undefined4 local_51c;
//   code *local_518;
//   undefined *local_510;
//   undefined8 local_508;
//   undefined *local_500;
//   undefined4 local_4f8;
//   undefined4 local_4f4;
//   code *local_4f0;
//   undefined *local_4e8;
//   undefined8 local_4e0;
//   byte local_4d1;
//   long local_4d0;
//   long local_4c8;
//   undefined *local_4c0;
//   undefined4 local_4b8;
//   undefined4 local_4b4;
//   code *local_4b0;
//   undefined *local_4a8;
//   undefined8 local_4a0;
//   byte local_491;
//   long local_490;
//   long local_488;
//   undefined *local_480;
//   undefined4 local_478;
//   undefined4 local_474;
//   code *local_470;
//   undefined *local_468;
//   undefined8 local_460;
//   undefined8 local_458;
//   undefined1 auStack_450 [8];
//   long local_448;
//   long *local_440;
//   ID local_410;
//   undefined8 local_408;
//   byte local_3f9;
//   long local_3f8;
//   long local_3f0;
//   undefined *local_3e8;
//   undefined4 local_3e0;
//   undefined4 local_3dc;
//   code *local_3d8;
//   undefined *local_3d0;
//   undefined8 local_3c8;
//   undefined *local_3c0;
//   undefined4 local_3b8;
//   undefined4 local_3b4;
//   code *local_3b0;
//   undefined *local_3a8;
//   undefined8 local_3a0;
//   undefined8 local_398;
//   undefined8 local_390;
//   undefined1 auStack_388 [8];
//   long local_380;
//   long *local_378;
//   ID local_348;
//   undefined8 local_340;
//   undefined *local_338;
//   undefined4 local_330;
//   undefined4 local_32c;
//   code *local_328;
//   undefined *local_320;
//   undefined8 local_318;
//   byte local_309;
//   long local_308;
//   long local_300;
//   undefined *local_2f8;
//   undefined4 local_2f0;
//   undefined4 local_2ec;
//   code *local_2e8;
//   undefined *local_2e0;
//   undefined8 local_2d8;
//   undefined1 auStack_2d0 [8];
//   long local_2c8;
//   long *local_2c0;
//   ID local_290;
//   undefined8 local_288;
//   byte local_27a;
//   undefined1 local_279;
//   ID local_278;
//   bool local_269;
//   undefined8 local_268;
//   ID local_260;
//   byte local_253;
//   byte local_252;
//   byte local_251;
//   undefined *local_250;
//   undefined4 local_248;
//   undefined4 local_244;
//   code *local_240;
//   undefined *local_238;
//   undefined8 local_230;
//   ID local_228;
//   undefined4 local_21c;
//   undefined *local_218;
//   undefined4 local_210;
//   undefined4 local_20c;
//   code *local_208;
//   undefined *local_200;
//   undefined8 local_1f8;
//   ID local_1f0;
//   byte local_1e1;
//   ID local_1e0;
//   undefined1 local_1d1;
//   double local_1d0;
//   ID local_1c8;
//   byte local_1b9;
//   undefined8 local_1b8;
//   ID local_1b0;
//   undefined1 auStack_1a8 [128];
//   undefined1 auStack_128 [128];
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_1b9 = param_3;
//   local_1b8 = param_2;
//   local_1b0 = param_1;
//   (*_originalViewDidAppear)(param_1,param_2,param_3 & 1);
//   IVar6 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
//   AFStepSimulator::installAvailableHooks(IVar6);
//   (*(code *)PTR__objc_release_00124188)(IVar6);
//   local_1c8 = _urlFromController(local_1b0);
//   IVar6 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//   dVar12 = AntForestManager::lastSilentTaskTransitTimestamp(IVar6);
//   (*(code *)PTR__objc_release_00124188)(IVar6);
//   local_1e1 = 0;
//   bVar4 = false;
//   local_1d0 = dVar12;
//   if (0.0 < dVar12) {
//     local_1e0 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//     local_1e1 = 1;
//     NSDate::timeIntervalSince1970(local_1e0);
//     bVar4 = extraout_d0 - local_1d0 < 10.0;
//   }
//   if ((local_1e1 & 1) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_1e0);
//   }
//   local_1d1 = bVar4;
//   if ((bVar4) && (uVar7 = _isSilentTransitTaskURL(local_1c8), (uVar7 & 1) != 0)) {
//     uVar7 = _objc_opt_respondsToSelector(local_1b0,PTR_s_view_00140eb0);
//     if ((uVar7 & 1) != 0) {
//       local_1f0 = objc_stub::view(local_1b0);
//       objc_stub::setAlpha_(local_1f0,DAT_000ec3a0);
//       objc_stub::setHidden_(local_1f0,1);
//       local_1f0 = 0;
//     }
//     dVar8 = _dispatch_time(0,2500000000);
//     puVar3 = PTR___dispatch_main_q_00124240;
//     local_218 = PTR___NSConcreteStackBlock_00124210;
//     local_210 = 0xc2000000;
//     local_20c = 0;
//     local_208 = ___portViewDidAppear_block_invoke;
//     local_200 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//     local_1f8 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
//     _dispatch_after(dVar8,puVar3,&local_218);
//     (*(code *)PTR__objc_release_00124188)(puVar3);
//     local_21c = 1;
//     local_1f8 = 0;
//   }
//   else {
//     local_228 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//     uVar7 = _isEnergyRain(local_1c8,local_1b0);
//     if ((uVar7 & 1) == 0) {
//       uVar7 = _isPkOrChallengeURL(local_1c8);
//       if ((uVar7 & 1) == 0) {
//         local_251 = _isEarnEnergyURL(local_1c8);
//         uVar7 = _isForestHomeURL(local_1c8);
//         local_252 = 0;
//         if ((uVar7 & 1) != 0) {
//           local_252 = local_251 ^ 1;
//         }
//         local_252 = local_252 & 1;
//         uVar7 = _isSelfForestHomeURL(local_1c8);
//         bVar2 = 0;
//         if ((uVar7 & 1) != 0) {
//           bVar2 = local_251 ^ 1;
//         }
//         local_253 = bVar2 & 1;
//         local_269 = false;
//         bVar4 = (bVar2 & 1) == 0;
//         if (bVar4) {
//           local_700 = 0;
//         }
//         else {
//           local_700 = _forestBridgeFromController(local_1b0);
//           local_268 = local_700;
//         }
//         local_269 = !bVar4;
//         local_260 = (*(code *)PTR__objc_retain_00124190)(local_700);
//         if ((local_269 & 1U) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_268);
//         }
//         local_279 = 0;
//         bVar4 = false;
//         uVar1 = local_260 != 0;
//         if ((bool)uVar1) {
//           local_278 = objc_stub::jsBridge(local_228);
//           bVar4 = local_278 != local_260;
//           local_279 = uVar1;
//           (*(code *)PTR__objc_release_00124188)(local_278);
//           uVar1 = local_279;
//         }
//         local_279 = uVar1;
//         if (bVar4) {
//           objc_stub::setJsBridge_(local_228,local_260);
//           objc_stub::recordStage_(local_228,&cf_e);
//         }
//         IVar6 = local_228;
//         puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
//         if ((local_253 & 1) != 0) {
//           _currentForestHomeController = local_1b0;
//           IVar9 = objc_stub::jsBridge(local_228);
//           IVar10 = NSString::stringWithFormat_((ID)puVar3,&cf_e);
//           objc_stub::recordStage_(IVar6);
//           (*(code *)PTR__objc_release_00124188)(IVar10);
//           (*(code *)PTR__objc_release_00124188)(IVar9);
//         }
//         bVar2 = 0;
//         if ((local_253 & 1) != 0) {
//           bVar2 = _shouldRevealLeafOnNextForestAppearance;
//         }
//         local_27a = bVar2 & 1;
//         if ((bVar2 & 1) != 0) {
//           _shouldRevealLeafOnNextForestAppearance = 0;
//         }
//         if (((local_253 & 1) == 0) ||
//            ((IVar6 = objc_stub::enableWaterOnLaunch(local_228), (IVar6 & 1) == 0 &&
//             (IVar6 = objc_stub::enableAutoCollect(local_228), (IVar6 & 1) == 0)))) {
//           if (((local_252 & 1) != 0) && ((local_253 & 1) == 0)) {
//             local_288 = (*(code *)PTR__objc_retain_00124190)
//                                   (&PTR__OBJC_CLASS___NSConstantArray_00139220);
//             _memset(auStack_2d0,0,0x40);
//             IVar6 = (*(code *)PTR__objc_retain_00124190)(local_288);
//             local_750 = objc_stub::countByEnumeratingWithState_objects_count_
//                                   (IVar6,auStack_2d0,auStack_a8,0x10);
//             if (local_750 != 0) {
//               lVar11 = *local_2c0;
//               local_758 = 0;
//               do {
//                 do {
//                   if (*local_2c0 - lVar11 != 0) {
//                     _objc_enumerationMutation(*local_2c0 - lVar11,IVar6);
//                   }
//                   local_290 = *(ID *)(local_2c8 + local_758 * 8);
//                   IVar9 = objc_stub::integerValue(local_290);
//                   dVar8 = _dispatch_time(0,IVar9 * 1000000);
//                   puVar3 = PTR___dispatch_main_q_00124240;
//                   local_2f8 = PTR___NSConcreteStackBlock_00124210;
//                   local_2f0 = 0xc2000000;
//                   local_2ec = 0;
//                   local_2e8 = ___portViewDidAppear_block_invoke_1962;
//                   local_2e0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//                   local_2d8 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
//                   _dispatch_after(dVar8,puVar3,&local_2f8);
//                   (*(code *)PTR__objc_release_00124188)(puVar3);
//                   local_2d8 = 0;
//                   local_758 = local_758 + 1;
//                 } while (local_758 < local_750);
//                 local_750 = objc_stub::countByEnumeratingWithState_objects_count_
//                                       (IVar6,auStack_2d0,auStack_a8,0x10);
//                 local_758 = 0;
//               } while (local_750 != 0);
//             }
//             (*(code *)PTR__objc_release_00124188)(IVar6);
//             local_288 = 0;
//           }
//         }
//         else {
//           _startForestHomeWhenBridgeReady(local_1b0);
//         }
//         uVar7 = _isPatrolURL(local_1c8,local_1b0);
//         if (((uVar7 & 1) != 0) &&
//            (IVar6 = objc_stub::enableAutoPatrolNew(local_228), (IVar6 & 1) != 0)) {
//           objc_stub::setMonopolyDrawerOpened_(local_228,0);
//           lVar11 = _rewardBridgeFromController(local_1b0);
//           local_309 = 0;
//           if (lVar11 == 0) {
//             local_7b0 = _forestBridgeFromController(local_1b0);
//             local_308 = local_7b0;
//           }
//           else {
//             local_7b0 = lVar11;
//           }
//           local_309 = lVar11 == 0;
//           local_300 = (*(code *)PTR__objc_retain_00124190)(local_7b0);
//           if ((local_309 & 1) != 0) {
//             (*(code *)PTR__objc_release_00124188)(local_308);
//           }
//           (*(code *)PTR__objc_release_00124188)(lVar11);
//           if ((local_300 != 0) &&
//              (uVar7 = _objc_opt_respondsToSelector
//                                 (local_300,PTR_s__doFlushMessageQueue_url__0013f460),
//              (uVar7 & 1) != 0)) {
//             objc_stub::setMonopolyBridge_(local_228,local_300);
//             IVar6 = objc_stub::absoluteString(local_1c8);
//             objc_stub::setMonopolyH5Url_(local_228);
//             (*(code *)PTR__objc_release_00124188)(IVar6);
//             objc_stub::recordStage_(local_228,&cf_eHrOb0WeQOb0WLub___);
//           }
//           dVar8 = _dispatch_time(0,300000000);
//           puVar3 = PTR___dispatch_main_q_00124240;
//           local_338 = PTR___NSConcreteStackBlock_00124210;
//           local_330 = 0xc2000000;
//           local_32c = 0;
//           local_328 = ___portViewDidAppear_block_invoke_2_1965;
//           local_320 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//           local_318 = (*(code *)PTR__objc_retain_00124190)(local_228);
//           _dispatch_after(dVar8,puVar3,&local_338);
//           (*(code *)PTR__objc_release_00124188)(puVar3);
//           local_340 = (*(code *)PTR__objc_retain_00124190)
//                                 (&PTR__OBJC_CLASS___NSConstantArray_00139238);
//           _memset(auStack_388,0,0x40);
//           IVar6 = (*(code *)PTR__objc_retain_00124190)(local_340);
//           local_808 = objc_stub::countByEnumeratingWithState_objects_count_
//                                 (IVar6,auStack_388,auStack_128,0x10);
//           if (local_808 != 0) {
//             lVar11 = *local_378;
//             local_810 = 0;
//             do {
//               do {
//                 if (*local_378 - lVar11 != 0) {
//                   _objc_enumerationMutation(*local_378 - lVar11,IVar6);
//                 }
//                 local_348 = *(ID *)(local_380 + local_810 * 8);
//                 IVar9 = objc_stub::integerValue(local_348);
//                 dVar8 = _dispatch_time(0,IVar9 * 1000000);
//                 puVar3 = PTR___dispatch_main_q_00124240;
//                 local_3c0 = PTR___NSConcreteStackBlock_00124210;
//                 local_3b8 = 0xc2000000;
//                 local_3b4 = 0;
//                 local_3b0 = ___portViewDidAppear_block_invoke_1973;
//                 local_3a8 = &___block_descriptor_56_e8_32s40s48s_e5_v8__0l;
//                 local_3a0 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
//                 local_398 = (*(code *)PTR__objc_retain_00124190)(local_228);
//                 local_390 = (*(code *)PTR__objc_retain_00124190)(local_1c8);
//                 _dispatch_after(dVar8,puVar3,&local_3c0);
//                 (*(code *)PTR__objc_release_00124188)(puVar3);
//                 local_390 = 0;
//                 local_398 = 0;
//                 local_3a0 = 0;
//                 local_810 = local_810 + 1;
//               } while (local_810 < local_808);
//               local_808 = objc_stub::countByEnumeratingWithState_objects_count_
//                                     (IVar6,auStack_388,auStack_128,0x10);
//               local_810 = 0;
//             } while (local_808 != 0);
//           }
//           (*(code *)PTR__objc_release_00124188)(IVar6);
//           local_340 = 0;
//           local_318 = 0;
//           local_300 = 0;
//         }
//         if (((local_251 & 1) != 0) &&
//            (IVar6 = objc_stub::enableAutoEarn(local_228), (IVar6 & 1) != 0)) {
//           dVar8 = _dispatch_time(0,1000000000);
//           puVar3 = PTR___dispatch_main_q_00124240;
//           local_3e8 = PTR___NSConcreteStackBlock_00124210;
//           local_3e0 = 0xc2000000;
//           local_3dc = 0;
//           local_3d8 = ___portViewDidAppear_block_invoke_1976;
//           local_3d0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//           local_3c8 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
//           _dispatch_after(dVar8,puVar3,&local_3e8);
//           (*(code *)PTR__objc_release_00124188)(puVar3);
//           local_3c8 = 0;
//         }
//         uVar7 = _isLotteryURL(local_1c8);
//         if (((uVar7 & 1) != 0) &&
//            (IVar6 = objc_stub::enableAutoRewardTasks(local_228), (IVar6 & 1) != 0)) {
//           lVar11 = _rewardBridgeFromController(local_1b0);
//           local_3f9 = 0;
//           if (lVar11 == 0) {
//             local_8a8 = _forestBridgeFromController(local_1b0);
//             local_3f8 = local_8a8;
//           }
//           else {
//             local_8a8 = lVar11;
//           }
//           local_3f9 = lVar11 == 0;
//           local_3f0 = (*(code *)PTR__objc_retain_00124190)(local_8a8);
//           if ((local_3f9 & 1) != 0) {
//             (*(code *)PTR__objc_release_00124188)(local_3f8);
//           }
//           (*(code *)PTR__objc_release_00124188)(lVar11);
//           if ((local_3f0 != 0) &&
//              (uVar7 = _objc_opt_respondsToSelector
//                                 (local_3f0,PTR_s__doFlushMessageQueue_url__0013f460),
//              (uVar7 & 1) != 0)) {
//             objc_stub::setLotteryBridge_(local_228,local_3f0);
//             IVar6 = objc_stub::absoluteString(local_1c8);
//             objc_stub::setLotteryH5Url_(local_228);
//             (*(code *)PTR__objc_release_00124188)(IVar6);
//           }
//           _NSLog(&cf__);
//           objc_stub::recordStage_(local_228,&cf_hg__eQ__Lub_1__);
//           local_408 = (*(code *)PTR__objc_retain_00124190)
//                                 (&PTR__OBJC_CLASS___NSConstantArray_00139250);
//           _memset(auStack_450,0,0x40);
//           IVar6 = (*(code *)PTR__objc_retain_00124190)(local_408);
//           local_8d0 = objc_stub::countByEnumeratingWithState_objects_count_
//                                 (IVar6,auStack_450,auStack_1a8,0x10);
//           if (local_8d0 != 0) {
//             lVar11 = *local_440;
//             local_8d8 = 0;
//             do {
//               do {
//                 if (*local_440 - lVar11 != 0) {
//                   _objc_enumerationMutation(*local_440 - lVar11,IVar6);
//                 }
//                 local_410 = *(ID *)(local_448 + local_8d8 * 8);
//                 IVar9 = objc_stub::integerValue(local_410);
//                 dVar8 = _dispatch_time(0,IVar9 * 1000000);
//                 puVar3 = PTR___dispatch_main_q_00124240;
//                 local_480 = PTR___NSConcreteStackBlock_00124210;
//                 local_478 = 0xc2000000;
//                 local_474 = 0;
//                 local_470 = ___portViewDidAppear_block_invoke_1984;
//                 local_468 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
//                 local_460 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
//                 local_458 = (*(code *)PTR__objc_retain_00124190)(local_228);
//                 _dispatch_after(dVar8,puVar3,&local_480);
//                 (*(code *)PTR__objc_release_00124188)(puVar3);
//                 local_458 = 0;
//                 local_460 = 0;
//                 local_8d8 = local_8d8 + 1;
//               } while (local_8d8 < local_8d0);
//               local_8d0 = objc_stub::countByEnumeratingWithState_objects_count_
//                                     (IVar6,auStack_450,auStack_1a8,0x10);
//               local_8d8 = 0;
//             } while (local_8d0 != 0);
//           }
//           (*(code *)PTR__objc_release_00124188)(IVar6);
//           local_408 = 0;
//           local_3f0 = 0;
//         }
//         uVar7 = _isRewardTaskURL(local_1c8);
//         if (((uVar7 & 1) != 0) &&
//            (IVar6 = objc_stub::enableAutoRewardTasks(local_228), (IVar6 & 1) != 0)) {
//           lVar11 = _rewardBridgeFromController(local_1b0);
//           local_491 = 0;
//           if (lVar11 == 0) {
//             local_940 = _forestBridgeFromController(local_1b0);
//             local_490 = local_940;
//           }
//           else {
//             local_940 = lVar11;
//           }
//           local_491 = lVar11 == 0;
//           local_488 = (*(code *)PTR__objc_retain_00124190)(local_940);
//           if ((local_491 & 1) != 0) {
//             (*(code *)PTR__objc_release_00124188)(local_490);
//           }
//           (*(code *)PTR__objc_release_00124188)(lVar11);
//           if ((local_488 != 0) &&
//              (uVar7 = _objc_opt_respondsToSelector
//                                 (local_488,PTR_s__doFlushMessageQueue_url__0013f460),
//              (uVar7 & 1) != 0)) {
//             objc_stub::setRewardTaskBridge_(local_228,local_488);
//           }
//           dVar8 = _dispatch_time(0,400000000);
//           puVar3 = PTR___dispatch_main_q_00124240;
//           local_4c0 = PTR___NSConcreteStackBlock_00124210;
//           local_4b8 = 0xc2000000;
//           local_4b4 = 0;
//           local_4b0 = ___portViewDidAppear_block_invoke_2_1985;
//           local_4a8 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//           local_4a0 = (*(code *)PTR__objc_retain_00124190)(local_228);
//           _dispatch_after(dVar8,puVar3,&local_4c0);
//           (*(code *)PTR__objc_release_00124188)(puVar3);
//           local_4a0 = 0;
//           local_488 = 0;
//         }
//         uVar7 = _isOceanURL(local_1c8);
//         if ((uVar7 & 1) != 0) {
//           lVar11 = _rewardBridgeFromController(local_1b0);
//           local_4d1 = 0;
//           if (lVar11 == 0) {
//             local_980 = _forestBridgeFromController(local_1b0);
//             local_4d0 = local_980;
//           }
//           else {
//             local_980 = lVar11;
//           }
//           local_4d1 = lVar11 == 0;
//           local_4c8 = (*(code *)PTR__objc_retain_00124190)(local_980);
//           if ((local_4d1 & 1) != 0) {
//             (*(code *)PTR__objc_release_00124188)(local_4d0);
//           }
//           (*(code *)PTR__objc_release_00124188)(lVar11);
//           if ((local_4c8 != 0) &&
//              (uVar7 = _objc_opt_respondsToSelector
//                                 (local_4c8,PTR_s__doFlushMessageQueue_url__0013f460),
//              (uVar7 & 1) != 0)) {
//             objc_stub::setOceanBridge_(local_228,local_4c8);
//             IVar6 = objc_stub::absoluteString(local_1c8);
//             objc_stub::setOceanH5Url_(local_228);
//             (*(code *)PTR__objc_release_00124188)(IVar6);
//           }
//           IVar6 = objc_stub::enableAutoOceanTasks(local_228);
//           if ((IVar6 & 1) != 0) {
//             dVar8 = _dispatch_time(0,600000000);
//             puVar3 = PTR___dispatch_main_q_00124240;
//             local_500 = PTR___NSConcreteStackBlock_00124210;
//             local_4f8 = 0xc2000000;
//             local_4f4 = 0;
//             local_4f0 = ___portViewDidAppear_block_invoke_3;
//             local_4e8 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//             local_4e0 = (*(code *)PTR__objc_retain_00124190)(local_228);
//             _dispatch_after(dVar8,puVar3,&local_500);
//             (*(code *)PTR__objc_release_00124188)(puVar3);
//             local_4e0 = 0;
//           }
//           IVar6 = objc_stub::enableCleanOcean(local_228);
//           if ((IVar6 & 1) != 0) {
//             dVar8 = _dispatch_time(0,800000000);
//             puVar3 = PTR___dispatch_main_q_00124240;
//             local_528 = PTR___NSConcreteStackBlock_00124210;
//             local_520 = 0xc2000000;
//             local_51c = 0;
//             local_518 = ___portViewDidAppear_block_invoke_4;
//             local_510 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//             local_508 = (*(code *)PTR__objc_retain_00124190)(local_228);
//             _dispatch_after(dVar8,puVar3,&local_528);
//             (*(code *)PTR__objc_release_00124188)(puVar3);
//             local_508 = 0;
//           }
//           local_4c8 = 0;
//         }
//         uVar7 = _isAIFishURL(local_1c8);
//         if ((uVar7 & 1) != 0) {
//           lVar11 = _rewardBridgeFromController(local_1b0);
//           local_539 = 0;
//           if (lVar11 == 0) {
//             local_9e8 = _forestBridgeFromController(local_1b0);
//             local_538 = local_9e8;
//           }
//           else {
//             local_9e8 = lVar11;
//           }
//           local_539 = lVar11 == 0;
//           local_530 = (*(code *)PTR__objc_retain_00124190)(local_9e8);
//           if ((local_539 & 1) != 0) {
//             (*(code *)PTR__objc_release_00124188)(local_538);
//           }
//           (*(code *)PTR__objc_release_00124188)(lVar11);
//           if ((local_530 != 0) &&
//              (uVar7 = _objc_opt_respondsToSelector
//                                 (local_530,PTR_s__doFlushMessageQueue_url__0013f460),
//              (uVar7 & 1) != 0)) {
//             objc_stub::setAiFishBridge_(local_228,local_530);
//             IVar6 = objc_stub::absoluteString(local_1c8);
//             objc_stub::setAiFishH5Url_(local_228);
//             (*(code *)PTR__objc_release_00124188)(IVar6);
//           }
//           IVar6 = objc_stub::enableAutoAIFish(local_228);
//           if ((IVar6 & 1) != 0) {
//             dVar8 = _dispatch_time(0,600000000);
//             puVar3 = PTR___dispatch_main_q_00124240;
//             local_568 = PTR___NSConcreteStackBlock_00124210;
//             local_560 = 0xc2000000;
//             local_55c = 0;
//             local_558 = ___portViewDidAppear_block_invoke_5;
//             local_550 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//             local_548 = (*(code *)PTR__objc_retain_00124190)(local_228);
//             _dispatch_after(dVar8,puVar3,&local_568);
//             (*(code *)PTR__objc_release_00124188)(puVar3);
//             local_548 = 0;
//           }
//           local_530 = 0;
//         }
//         uVar7 = _isFarmURL(local_1c8);
//         if ((uVar7 & 1) != 0) {
//           lVar11 = _rewardBridgeFromController(local_1b0);
//           local_579 = 0;
//           if (lVar11 == 0) {
//             local_a28 = _forestBridgeFromController(local_1b0);
//             local_578 = local_a28;
//           }
//           else {
//             local_a28 = lVar11;
//           }
//           local_579 = lVar11 == 0;
//           local_570 = (*(code *)PTR__objc_retain_00124190)(local_a28);
//           if ((local_579 & 1) != 0) {
//             (*(code *)PTR__objc_release_00124188)(local_578);
//           }
//           (*(code *)PTR__objc_release_00124188)(lVar11);
//           if ((local_570 != 0) &&
//              (uVar7 = _objc_opt_respondsToSelector
//                                 (local_570,PTR_s__doFlushMessageQueue_url__0013f460),
//              (uVar7 & 1) != 0)) {
//             objc_stub::setFarmBridge_(local_228,local_570);
//             IVar6 = objc_stub::absoluteString(local_1c8);
//             objc_stub::setFarmH5Url_(local_228);
//             (*(code *)PTR__objc_release_00124188)(IVar6);
//           }
//           IVar6 = objc_stub::enableAutoFarmTasks(local_228);
//           if ((IVar6 & 1) != 0) {
//             _NSLog(&cf__);
//             objc_stub::recordStage_(local_228,&cf_Q_WeQQ_W_1__);
//             dVar8 = _dispatch_time(0,800000000);
//             puVar3 = PTR___dispatch_main_q_00124240;
//             local_5a8 = PTR___NSConcreteStackBlock_00124210;
//             local_5a0 = 0xc2000000;
//             local_59c = 0;
//             local_598 = ___portViewDidAppear_block_invoke_6;
//             local_590 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//             local_588 = (*(code *)PTR__objc_retain_00124190)(local_228);
//             _dispatch_after(dVar8,puVar3,&local_5a8);
//             (*(code *)PTR__objc_release_00124188)(puVar3);
//             local_588 = 0;
//           }
//           local_570 = 0;
//         }
//         bVar5 = AntForestManager::isManorURL_((ID)PTR_AntForestManager_001416e8,local_1c8);
//         if (((bVar5 & 1) != 0) && (IVar6 = objc_stub::enableAutoManor(local_228), (IVar6 & 1) != 0))
//         {
//           lVar11 = _rewardBridgeFromController(local_1b0);
//           local_5b9 = 0;
//           if (lVar11 == 0) {
//             local_a68 = _forestBridgeFromController(local_1b0);
//             local_5b8 = local_a68;
//           }
//           else {
//             local_a68 = lVar11;
//           }
//           local_5b9 = lVar11 == 0;
//           local_5b0 = (*(code *)PTR__objc_retain_00124190)(local_a68);
//           if ((local_5b9 & 1) != 0) {
//             (*(code *)PTR__objc_release_00124188)(local_5b8);
//           }
//           (*(code *)PTR__objc_release_00124188)(lVar11);
//           if ((local_5b0 != 0) &&
//              (uVar7 = _objc_opt_respondsToSelector
//                                 (local_5b0,PTR_s__doFlushMessageQueue_url__0013f460),
//              (uVar7 & 1) != 0)) {
//             IVar6 = objc_stub::manorBridge(local_228);
//             lVar11 = local_5b0;
//             (*(code *)PTR__objc_release_00124188)();
//             if (IVar6 - lVar11 != 0) {
//               objc_stub::setManorBridge_(local_228,IVar6 - lVar11,local_5b0);
//               IVar6 = objc_stub::absoluteString(local_1c8);
//               objc_stub::setManorH5Url_(local_228);
//               (*(code *)PTR__objc_release_00124188)(IVar6);
//               objc_stub::recordStage_(local_228,&cf__VeQ_V_1__);
//             }
//           }
//           dVar8 = _dispatch_time(0,500000000);
//           puVar3 = PTR___dispatch_main_q_00124240;
//           local_5e8 = PTR___NSConcreteStackBlock_00124210;
//           local_5e0 = 0xc2000000;
//           local_5dc = 0;
//           local_5d8 = ___portViewDidAppear_block_invoke_7;
//           local_5d0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//           local_5c8 = (*(code *)PTR__objc_retain_00124190)(local_228);
//           _dispatch_after(dVar8,puVar3,&local_5e8);
//           (*(code *)PTR__objc_release_00124188)(puVar3);
//           local_5c8 = 0;
//           local_5b0 = 0;
//         }
//         local_5f0 = AntForestExtModules::moduleIdForURL_
//                               ((ID)PTR_AntForestExtModules_001418a8,local_1c8);
//         IVar6 = objc_stub::length(local_5f0);
//         if (IVar6 != 0) {
//           lVar11 = _rewardBridgeFromController(local_1b0);
//           local_601 = 0;
//           if (lVar11 == 0) {
//             local_ac0 = _forestBridgeFromController(local_1b0);
//             local_600 = local_ac0;
//           }
//           else {
//             local_ac0 = lVar11;
//           }
//           local_601 = lVar11 == 0;
//           local_5f8 = (*(code *)PTR__objc_retain_00124190)(local_ac0);
//           if ((local_601 & 1) != 0) {
//             (*(code *)PTR__objc_release_00124188)(local_600);
//           }
//           (*(code *)PTR__objc_release_00124188)(lVar11);
//           if (local_5f8 != 0) {
//             IVar9 = AntForestExtModules::shared((ID)PTR_AntForestExtModules_001418a8);
//             IVar6 = local_5f8;
//             IVar10 = objc_stub::absoluteString(local_1c8);
//             AntForestExtModules::registerBridge_url_moduleId_(IVar9,IVar6,IVar10,local_5f0);
//             (*(code *)PTR__objc_release_00124188)(IVar10);
//             (*(code *)PTR__objc_release_00124188)(IVar9);
//             dVar8 = _dispatch_time(0,1200000000);
//             puVar3 = PTR___dispatch_main_q_00124240;
//             local_630 = PTR___NSConcreteStackBlock_00124210;
//             local_628 = 0xc2000000;
//             local_624 = 0;
//             local_620 = ___portViewDidAppear_block_invoke_8;
//             local_618 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//             local_610 = (*(code *)PTR__objc_retain_00124190)(local_5f0);
//             _dispatch_after(dVar8,puVar3,&local_630);
//             (*(code *)PTR__objc_release_00124188)(puVar3);
//             local_610 = 0;
//           }
//           local_5f8 = 0;
//         }
//         local_5f0 = 0;
//         _addLogButton(local_1b0,local_27a & 1);
//         local_260 = 0;
//         local_21c = 0;
//       }
//       else {
//         IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//         NSDate::timeIntervalSince1970(IVar6);
//         objc_stub::setLastPkInteractionTime_(local_228);
//         (*(code *)PTR__objc_release_00124188)(IVar6);
//         _addLogButton(local_1b0,0);
//         local_21c = 1;
//       }
//     }
//     else {
//       IVar6 = objc_stub::enableAutoRain(local_228);
//       if ((IVar6 & 1) != 0) {
//         dVar8 = _dispatch_time(0,1000000000);
//         puVar3 = PTR___dispatch_main_q_00124240;
//         local_250 = PTR___NSConcreteStackBlock_00124210;
//         local_248 = 0xc2000000;
//         local_244 = 0;
//         local_240 = ___portViewDidAppear_block_invoke_2;
//         local_238 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//         local_230 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
//         _dispatch_after(dVar8,puVar3,&local_250);
//         (*(code *)PTR__objc_release_00124188)(puVar3);
//         local_230 = 0;
//       }
//       _addLogButton(local_1b0,0);
//       local_21c = 1;
//     }
//     local_228 = 0;
//   }
//   local_1c8 = 0;
//   local_1b0 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return;
// }
//
void afp33_c_0x31c0c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x33d18 | portDTViewDidAppear ----
// evidence: capture/decompiled-arm64/c-functions/00033d18___portDTViewDidAppear.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _portDTViewDidAppear(undefined8 param_1,undefined8 param_2,uint param_3)
//
// {
//   ID IVar1;
//   ID IVar2;
//
//   if (_originalDTViewDidAppear != (code *)0x0) {
//     (*_originalDTViewDidAppear)(param_1,param_2,param_3 & 1);
//   }
//   _objc_opt_class(param_1);
//   IVar1 = _NSStringFromClass();
//   IVar2 = objc_stub::containsString_(IVar1,&cf_Launcher);
//   if (((IVar2 & 1) != 0) ||
//      (IVar1 = objc_stub::isEqualToString_(IVar1,&cf_DTViewController), (IVar1 & 1) != 0)) {
//     _addLogButton(param_1,0);
//   }
//   return;
// }
//
void afp33_c_0x33d18(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x33e10 | portTransformResponseData ----
// evidence: capture/decompiled-arm64/c-functions/00033e10___portTransformResponseData.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
//
// undefined8 _portTransformResponseData(ID param_1,undefined8 param_2,ID param_3)
//
// {
//   bool bVar1;
//   bool bVar2;
//   bool bVar3;
//   undefined *puVar4;
//   double dVar5;
//   bool bVar6;
//   bool bVar7;
//   undefined1 uVar8;
//   byte bVar9;
//   bool bVar10;
//   ulong uVar11;
//   undefined8 uVar12;
//   ID IVar13;
//   ID IVar14;
//   dispatch_time_t dVar15;
//   ID IVar16;
//   ID IVar17;
//   long lVar18;
//   double extraout_d0;
//   double extraout_d0_00;
//   double extraout_d0_01;
//   ID local_b10;
//   ulong local_a60;
//   ulong local_a58;
//   ID local_9f0;
//   ID local_9e0;
//   byte local_978;
//   byte local_974;
//   uint local_94c;
//   uint local_948;
//   uint local_940;
//   uint local_93c;
//   uint local_92c;
//   ID local_928;
//   ID local_8e0;
//   byte local_800;
//   byte local_7fc;
//   ID local_7d8;
//   ulong local_788;
//   ulong local_780;
//   ID local_738;
//   cfstringStruct *local_730;
//   cfstringStruct *local_720;
//   cfstringStruct *local_710;
//   cfstringStruct *local_700;
//   ID local_6f0;
//   ID local_6e0;
//   ID local_690;
//   ID local_678;
//   ID local_668;
//   ID local_658;
//   ID local_648;
//   ID local_638;
//   ID local_628;
//   undefined1 auStack_608 [8];
//   long local_600;
//   long *local_5f8;
//   ID local_5c8;
//   byte local_5bc;
//   byte local_5bb;
//   byte local_5ba;
//   undefined1 local_5b9;
//   ID local_5b8;
//   byte local_5ab;
//   byte local_5aa;
//   byte local_5a9;
//   ID local_5a8;
//   byte local_599;
//   ID local_598;
//   byte local_589;
//   ID local_588;
//   byte local_579;
//   ID local_578;
//   byte local_569;
//   ID local_568;
//   byte local_559;
//   ID local_558;
//   byte local_549;
//   ID local_548;
//   byte local_539;
//   ID local_538;
//   long local_530;
//   undefined *local_528;
//   undefined4 local_520;
//   undefined4 local_51c;
//   code *local_518;
//   undefined *local_510;
//   undefined8 local_508;
//   undefined1 local_4fa;
//   byte local_4f9;
//   ID local_4f8;
//   byte local_4e9;
//   ID local_4e8;
//   byte local_4d9;
//   ID local_4d8;
//   byte local_4c9;
//   ID local_4c8;
//   byte local_4b9;
//   ID local_4b8;
//   byte local_4a9;
//   ID local_4a8;
//   byte local_499;
//   ID local_498;
//   byte local_489;
//   ID local_488;
//   byte local_479;
//   ID local_478;
//   byte local_469;
//   ID local_468;
//   undefined1 local_45b;
//   byte local_45a;
//   byte local_459;
//   ID local_458;
//   byte local_449;
//   ID local_448;
//   byte local_439;
//   ID local_438;
//   byte local_429;
//   ID local_428;
//   byte local_419;
//   undefined *local_418;
//   undefined4 local_410;
//   undefined4 local_40c;
//   code *local_408;
//   undefined *local_400;
//   undefined8 local_3f8;
//   undefined1 local_3e9;
//   undefined *local_3e8;
//   undefined4 local_3e0;
//   undefined4 local_3dc;
//   code *local_3d8;
//   undefined *local_3d0;
//   undefined8 local_3c8;
//   undefined1 local_3ba;
//   char local_3b9;
//   ID local_3b8;
//   byte local_3a9;
//   ID local_3a8;
//   byte local_399;
//   ID local_398;
//   byte local_389;
//   ID local_388;
//   byte local_379;
//   ID local_378;
//   byte local_369;
//   ID local_368;
//   byte local_359;
//   ID local_358;
//   byte local_349;
//   ID local_348;
//   byte local_339;
//   ID local_338;
//   byte local_329;
//   ID local_328;
//   byte local_319;
//   ID local_318;
//   byte local_309;
//   ID local_308;
//   byte local_2f9;
//   ID local_2f8;
//   byte local_2e9;
//   ID local_2e8;
//   byte local_2d9;
//   ID local_2d8;
//   byte local_2c9;
//   ID local_2c8;
//   byte local_2b9;
//   ID local_2b8;
//   undefined1 local_2aa;
//   char local_2a9;
//   ID local_2a8;
//   undefined1 local_2a0;
//   byte local_29f;
//   byte local_29e;
//   byte local_29d;
//   byte local_29c;
//   byte local_29b;
//   byte local_29a;
//   byte local_299;
//   ID local_298;
//   bool local_289;
//   ID local_288;
//   ID local_280;
//   undefined1 auStack_278 [8];
//   long local_270;
//   long *local_268;
//   undefined8 local_238;
//   ID local_230;
//   double local_228;
//   ID local_220;
//   byte local_211;
//   ID local_210;
//   ID local_208;
//   byte local_1f9;
//   cfstringStruct *local_1f8;
//   byte local_1e9;
//   ID local_1e8;
//   byte local_1d9;
//   cfstringStruct *local_1d8;
//   ID local_1d0;
//   byte local_1c1;
//   cfstringStruct *local_1c0;
//   byte local_1b1;
//   ID local_1b0;
//   byte local_1a1;
//   cfstringStruct *local_1a0;
//   ID local_198;
//   byte local_18a;
//   bool local_189;
//   ID local_188;
//   ID local_180;
//   ID local_178;
//   ID local_170;
//   undefined4 local_164;
//   ID local_160;
//   ID local_158;
//   undefined8 local_150;
//   ID local_148;
//   undefined8 local_140;
//   undefined **local_138;
//   undefined8 *local_130;
//   undefined1 auStack_128 [128];
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_158 = param_3;
//   local_150 = param_2;
//   local_148 = param_1;
//   local_160 = _forestControllerForBridge(param_1);
//   uVar11 = _isEnergyRain(0,local_160);
//   if ((uVar11 & 1) != 0) {
//     if (_originalTransformResponseData == (code *)0x0) {
//       local_140 = (*(code *)PTR__objc_retain_00124190)(local_158);
//     }
//     else {
//       local_140 = (*_originalTransformResponseData)(local_148,local_150,local_158);
//     }
//     goto LAB_000377b0;
//   }
//   local_170 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//   IVar13 = local_158;
//   uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
//   if ((uVar11 & 1) == 0) {
//     local_6e0 = 0;
//   }
//   else {
//     local_6e0 = local_158;
//   }
//   local_178 = (*(code *)PTR__objc_retain_00124190)(local_6e0);
//   IVar13 = objc_stub::objectForKeyedSubscript_(local_178,&cf_resData);
//   uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
//   local_189 = false;
//   bVar6 = (uVar11 & 1) == 0;
//   if (bVar6) {
//     local_6f0 = 0;
//   }
//   else {
//     local_6f0 = objc_stub::objectForKeyedSubscript_(local_178,&cf_resData);
//     local_188 = local_6f0;
//   }
//   local_189 = !bVar6;
//   local_180 = (*(code *)PTR__objc_retain_00124190)(local_6f0);
//   if ((local_189 & 1U) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_188);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar13);
//   local_130 = &_portTransformResponseData_sRespDedupOnce;
//   local_138 = &___block_literal_global_2114;
//   if (_portTransformResponseData_sRespDedupOnce + 1 != 0) {
//     _dispatch_once(_portTransformResponseData_sRespDedupOnce + 1,
//                    &_portTransformResponseData_sRespDedupOnce,&___block_literal_global_2114);
//   }
//   local_138 = (undefined **)0x0;
//   local_18a = 0;
//   IVar13 = objc_stub::objectForKeyedSubscript_(local_178,&cf_callbackId);
//   uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//   uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
//   local_1a1 = 0;
//   local_1b1 = 0;
//   local_1c1 = 0;
//   if ((uVar11 & 1) == 0) {
//     IVar14 = objc_stub::objectForKeyedSubscript_(local_178,&cf_responseId);
//     local_1b1 = 1;
//     local_1b0 = IVar14;
//     uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     uVar11 = _objc_opt_isKindOfClass(IVar14,uVar12);
//     if ((uVar11 & 1) == 0) {
//       local_710 = &cf___;
//     }
//     else {
//       local_710 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_178,&cf_responseId);
//       local_1c1 = 1;
//       local_1c0 = local_710;
//     }
//     local_700 = local_710;
//   }
//   else {
//     local_700 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_178,&cf_callbackId);
//     local_1a1 = 1;
//     local_1a0 = local_700;
//   }
//   local_198 = (*(code *)PTR__objc_retain_00124190)(local_700);
//   if ((local_1c1 & 1) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_1c0);
//   }
//   if ((local_1b1 & 1) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_1b0);
//   }
//   if ((local_1a1 & 1) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_1a0);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar13);
//   IVar13 = objc_stub::objectForKeyedSubscript_(local_178,&cf_operationType);
//   uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//   uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
//   local_1d9 = 0;
//   local_1e9 = 0;
//   local_1f9 = 0;
//   if ((uVar11 & 1) == 0) {
//     IVar14 = objc_stub::objectForKeyedSubscript_(local_180,&cf_operationType);
//     local_1e9 = 1;
//     local_1e8 = IVar14;
//     uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     uVar11 = _objc_opt_isKindOfClass(IVar14,uVar12);
//     if ((uVar11 & 1) == 0) {
//       local_730 = &cf___;
//     }
//     else {
//       local_730 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_180,&cf_operationType)
//       ;
//       local_1f9 = 1;
//       local_1f8 = local_730;
//     }
//     local_720 = local_730;
//   }
//   else {
//     local_720 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_178,&cf_operationType);
//     local_1d9 = 1;
//     local_1d8 = local_720;
//   }
//   local_1d0 = (*(code *)PTR__objc_retain_00124190)(local_720);
//   if ((local_1f9 & 1) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_1f8);
//   }
//   if ((local_1e9 & 1) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_1e8);
//   }
//   if ((local_1d9 & 1) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_1d8);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar13);
//   IVar13 = objc_stub::length(local_198);
//   if ((IVar13 != 0) || ((IVar13 = objc_stub::length(local_1d0), IVar13 != 0 && (local_180 != 0)))) {
//     local_211 = 0;
//     if (local_180 == 0) {
//       local_738 = 0;
//     }
//     else {
//       local_210 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf___);
//       local_211 = 1;
//       local_738 = NSString::hash(local_210);
//     }
//     if ((local_211 & 1) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_210);
//     }
//     local_208 = local_738;
//     local_220 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf________lu);
//     IVar13 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//     NSDate::timeIntervalSince1970(IVar13);
//     (*(code *)PTR__objc_release_00124188)(IVar13);
//     local_228 = extraout_d0;
//     objc_stub::lock(_portTransformResponseData_sRespKeyLock);
//     local_230 = objc_stub::objectForKeyedSubscript_
//                           (_portTransformResponseData_sRespKeyTime,local_220);
//     dVar5 = local_228;
//     if ((local_230 == 0) || (objc_stub::doubleValue(local_230), 1.5 <= dVar5 - extraout_d0_00)) {
//       IVar13 = NSNumber::numberWithDouble_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,local_228);
//       objc_stub::setObject_forKeyedSubscript_
//                 (_portTransformResponseData_sRespKeyTime,IVar13,local_220);
//       (*(code *)PTR__objc_release_00124188)(IVar13);
//     }
//     else {
//       local_18a = 1;
//     }
//     IVar13 = objc_stub::count(_portTransformResponseData_sRespKeyTime);
//     if (200 < IVar13) {
//       _memset(auStack_278,0,0x40);
//       IVar13 = objc_stub::allKeys(_portTransformResponseData_sRespKeyTime);
//       local_780 = objc_stub::countByEnumeratingWithState_objects_count_
//                             (IVar13,auStack_278,auStack_a8,0x10);
//       if (local_780 != 0) {
//         lVar18 = *local_268;
//         local_788 = 0;
//         do {
//           do {
//             if (*local_268 - lVar18 != 0) {
//               _objc_enumerationMutation(*local_268 - lVar18,IVar13);
//             }
//             dVar5 = local_228;
//             local_238 = *(undefined8 *)(local_270 + local_788 * 8);
//             IVar14 = objc_stub::objectForKeyedSubscript_
//                                (_portTransformResponseData_sRespKeyTime,local_238);
//             objc_stub::doubleValue(IVar14);
//             (*(code *)PTR__objc_release_00124188)(IVar14);
//             if (30.0 < dVar5 - extraout_d0_01) {
//               objc_stub::removeObjectForKey_(_portTransformResponseData_sRespKeyTime,local_238);
//             }
//             local_788 = local_788 + 1;
//           } while (local_788 < local_780);
//           local_780 = objc_stub::countByEnumeratingWithState_objects_count_
//                                 (IVar13,auStack_278,auStack_a8,0x10);
//           local_788 = 0;
//         } while (local_780 != 0);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar13);
//     }
//     objc_stub::unlock(_portTransformResponseData_sRespKeyLock);
//     local_230 = 0;
//     local_220 = 0;
//   }
//   local_1d0 = 0;
//   local_198 = 0;
//   if ((local_18a & 1) == 0) {
//     uVar11 = _objc_opt_respondsToSelector(local_160,PTR_s_url_00140e80);
//     local_289 = false;
//     bVar6 = (uVar11 & 1) == 0;
//     if (bVar6) {
//       local_7d8 = 0;
//     }
//     else {
//       local_7d8 = objc_stub::url(local_160);
//       local_288 = local_7d8;
//     }
//     local_289 = !bVar6;
//     local_280 = (*(code *)PTR__objc_retain_00124190)(local_7d8);
//     if ((local_289 & 1U) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_288);
//     }
//     if (local_280 == 0) {
//       local_298 = objc_stub::effectiveUrlForBridge_(local_170,local_148);
//       IVar13 = objc_stub::length(local_298);
//       if (IVar13 != 0) {
//         IVar14 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,local_298);
//         IVar13 = local_280;
//         local_280 = IVar14;
//         (*(code *)PTR__objc_release_00124188)(IVar13);
//       }
//       local_298 = 0;
//     }
//     if ((local_280 == 0) || (uVar11 = _isPkOrChallengeURL(local_280), (uVar11 & 1) == 0)) {
//       local_7fc = 0;
//       if (local_280 != 0) {
//         local_7fc = _isForestHomeURL(local_280);
//       }
//       local_299 = local_7fc & 1;
//       IVar13 = objc_stub::jsBridge(local_170);
//       bVar6 = IVar13 == local_148;
//       (*(code *)PTR__objc_release_00124188)();
//       local_800 = 0;
//       local_29a = bVar6;
//       if (local_280 != 0) {
//         bVar10 = AntForestManager::isManorURL_((ID)PTR_AntForestManager_001416e8,local_280);
//         local_800 = (byte)bVar10;
//       }
//       local_29b = local_800 & 1;
//       bVar9 = 0;
//       if (local_280 != 0) {
//         bVar9 = _isFarmURL(local_280);
//       }
//       local_29c = bVar9 & 1;
//       local_29d = 0;
//       if ((((local_299 & 1) != 0) ||
//           (((((local_29a & 1) != 0 && ((local_29b & 1) == 0)) && ((bVar9 & 1) == 0)) ||
//            (uVar11 = _isForestResponse(local_158), (uVar11 & 1) != 0)))) &&
//          (((local_29b & 1) == 0 && ((local_29c & 1) == 0)))) {
//         local_29d = 1;
//       }
//       local_29e = 0;
//       local_29f = 0;
//       if ((local_29d & 1) == 0) {
//         bVar10 = AntForestManager::isManorResponse_((ID)PTR_AntForestManager_001416e8,local_158);
//         local_2a0 = (undefined1)bVar10;
//         local_2a9 = '\0';
//         bVar6 = true;
//         if (((local_29b & 1) == 0) && (bVar6 = true, (bVar10 & 1) == 0)) {
//           local_2a8 = objc_stub::manorBridge(local_170);
//           local_2a9 = '\x01';
//           bVar6 = local_2a8 == local_148;
//         }
//         local_29e = bVar6;
//         if (local_2a9 != '\0') {
//           (*(code *)PTR__objc_release_00124188)(local_2a8);
//         }
//         IVar13 = objc_stub::objectForKeyedSubscript_(local_180,&cf_manureFactory);
//         local_2b9 = 0;
//         local_2c9 = 0;
//         local_2d9 = 0;
//         local_2e9 = 0;
//         local_2f9 = 0;
//         local_309 = 0;
//         local_319 = 0;
//         local_329 = 0;
//         local_339 = 0;
//         local_349 = 0;
//         local_359 = 0;
//         local_369 = 0;
//         local_379 = 0;
//         local_389 = 0;
//         local_399 = 0;
//         local_3a9 = 0;
//         bVar6 = true;
//         if (IVar13 == 0) {
//           local_2b8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_manureFactory);
//           local_2b9 = 1;
//           bVar6 = true;
//           if (local_2b8 == 0) {
//             local_2c8 = objc_stub::objectForKeyedSubscript_(local_180,&cf_signTaskInfo);
//             local_2c9 = 1;
//             bVar6 = true;
//             if (local_2c8 == 0) {
//               local_2d8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_signTaskInfo);
//               local_2d9 = 1;
//               bVar6 = true;
//               if (local_2d8 == 0) {
//                 local_2e8 = objc_stub::objectForKeyedSubscript_(local_180,&cf_balloonCooper);
//                 local_2e9 = 1;
//                 bVar6 = true;
//                 if (local_2e8 == 0) {
//                   local_2f8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_balloonCooper);
//                   local_2f9 = 1;
//                   bVar6 = true;
//                   if (local_2f8 == 0) {
//                     local_308 = objc_stub::objectForKeyedSubscript_
//                                           (local_180,&cf_helpFarmChannelConfig);
//                     local_309 = 1;
//                     bVar6 = true;
//                     if (local_308 == 0) {
//                       local_318 = objc_stub::objectForKeyedSubscript_
//                                             (local_178,&cf_helpFarmChannelConfig);
//                       local_319 = 1;
//                       bVar6 = true;
//                       if (local_318 == 0) {
//                         local_328 = objc_stub::objectForKeyedSubscript_
//                                               (local_180,&cf_subplotsActivityList);
//                         local_329 = 1;
//                         bVar6 = true;
//                         if (local_328 == 0) {
//                           local_338 = objc_stub::objectForKeyedSubscript_
//                                                 (local_178,&cf_subplotsActivityList);
//                           local_339 = 1;
//                           bVar6 = true;
//                           if (local_338 == 0) {
//                             local_348 = objc_stub::objectForKeyedSubscript_
//                                                   (local_180,&cf_indexDeliveryList);
//                             local_349 = 1;
//                             bVar6 = true;
//                             if (local_348 == 0) {
//                               local_358 = objc_stub::objectForKeyedSubscript_
//                                                     (local_178,&cf_indexDeliveryList);
//                               local_359 = 1;
//                               bVar6 = true;
//                               if (local_358 == 0) {
//                                 if ((local_29c & 1) == 0) {
//                                   local_368 = objc_stub::farmBridge(local_170);
//                                   local_369 = 1;
//                                   bVar6 = false;
//                                   if (local_368 != local_148) goto LAB_00035388;
//                                 }
//                                 local_378 = objc_stub::objectForKeyedSubscript_
//                                                       (local_180,&cf_taskList);
//                                 local_379 = 1;
//                                 bVar6 = true;
//                                 if (local_378 == 0) {
//                                   local_388 = objc_stub::objectForKeyedSubscript_
//                                                         (local_178,&cf_taskList);
//                                   local_389 = 1;
//                                   bVar6 = true;
//                                   if (local_388 == 0) {
//                                     local_398 = objc_stub::objectForKeyedSubscript_
//                                                           (local_180,&cf_limitedTimeChallenge);
//                                     local_399 = 1;
//                                     bVar6 = true;
//                                     if (local_398 == 0) {
//                                       local_3a8 = objc_stub::objectForKeyedSubscript_
//                                                             (local_178,&cf_limitedTimeChallenge);
//                                       local_3a9 = 1;
//                                       bVar6 = local_3a8 != 0;
//                                     }
//                                   }
//                                 }
//                               }
//                             }
//                           }
//                         }
//                       }
//                     }
//                   }
//                 }
//               }
//             }
//           }
//         }
// LAB_00035388:
//         if ((local_3a9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_3a8);
//         }
//         if ((local_399 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_398);
//         }
//         if ((local_389 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_388);
//         }
//         if ((local_379 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_378);
//         }
//         if ((local_369 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_368);
//         }
//         if ((local_359 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_358);
//         }
//         if ((local_349 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_348);
//         }
//         if ((local_339 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_338);
//         }
//         if ((local_329 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_328);
//         }
//         if ((local_319 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_318);
//         }
//         if ((local_309 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_308);
//         }
//         if ((local_2f9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_2f8);
//         }
//         if ((local_2e9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_2e8);
//         }
//         if ((local_2d9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_2d8);
//         }
//         if ((local_2c9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_2c8);
//         }
//         if ((local_2b9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_2b8);
//         }
//         (*(code *)PTR__objc_release_00124188)(IVar13);
//         local_3b9 = '\0';
//         local_2aa = bVar6;
//         bVar7 = false;
//         if ((local_29e & 1) == 0) {
//           bVar7 = true;
//           if (((local_29c & 1) == 0) && (bVar7 = true, !bVar6)) {
//             local_3b8 = objc_stub::farmBridge(local_170);
//             local_3b9 = '\x01';
//             bVar7 = local_3b8 == local_148;
//           }
//         }
//         local_29f = bVar7;
//         if (local_3b9 != '\0') {
//           (*(code *)PTR__objc_release_00124188)(local_3b8);
//         }
//         if ((local_29f & 1) == 0) {
//           if ((local_29e & 1) != 0) {
//             IVar14 = objc_stub::farmBridge(local_170);
//             IVar13 = local_148;
//             (*(code *)PTR__objc_release_00124188)();
//             if (IVar14 == IVar13) {
//               objc_stub::setFarmBridge_(local_170,0,0);
//             }
//           }
//         }
//         else {
//           IVar14 = objc_stub::manorBridge(local_170);
//           IVar13 = local_148;
//           (*(code *)PTR__objc_release_00124188)();
//           if (IVar14 == IVar13) {
//             objc_stub::setManorBridge_(local_170,0,0);
//           }
//         }
//       }
//       else {
//         IVar14 = objc_stub::manorBridge(local_170);
//         IVar13 = local_148;
//         (*(code *)PTR__objc_release_00124188)();
//         if (IVar14 == IVar13) {
//           objc_stub::setManorBridge_(local_170,0,0);
//         }
//         IVar14 = objc_stub::farmBridge(local_170);
//         IVar13 = local_148;
//         (*(code *)PTR__objc_release_00124188)();
//         if (IVar14 == IVar13) {
//           objc_stub::setFarmBridge_(local_170,0,0);
//         }
//         IVar14 = objc_stub::oceanBridge(local_170);
//         IVar13 = local_148;
//         (*(code *)PTR__objc_release_00124188)();
//         if (IVar14 == IVar13) {
//           objc_stub::setOceanBridge_(local_170,0,0);
//         }
//       }
//       if ((((local_29d & 1) != 0) && (local_280 != 0)) &&
//          (uVar11 = _isSelfForestHomeURL(local_280), (uVar11 & 1) != 0)) {
//         IVar14 = objc_stub::jsBridge(local_170);
//         IVar13 = local_148;
//         (*(code *)PTR__objc_release_00124188)();
//         if (IVar14 - IVar13 != 0) {
//           objc_stub::setJsBridge_(local_170,IVar14 - IVar13,local_148);
//           objc_stub::recordStage_(local_170,&cf_e);
//         }
//       }
//       uVar11 = _objc_opt_respondsToSelector(local_148,PTR_s__doFlushMessageQueue_url__0013f460);
//       if ((uVar11 & 1) != 0) {
//         if ((local_29f & 1) != 0) {
//           IVar13 = objc_stub::farmBridge(local_170);
//           bVar6 = IVar13 != local_148;
//           (*(code *)PTR__objc_release_00124188)();
//           local_3ba = bVar6;
//           if (bVar6) {
//             objc_stub::setFarmBridge_(local_170,local_148);
//             objc_stub::recordStage_(local_170,&cf_Q_W);
//             IVar13 = objc_stub::enableAutoFarmTasks(local_170);
//             if ((IVar13 & 1) != 0) {
//               dVar15 = _dispatch_time(0,1000000000);
//               puVar4 = PTR___dispatch_main_q_00124240;
//               local_3e8 = PTR___NSConcreteStackBlock_00124210;
//               local_3e0 = 0xc2000000;
//               local_3dc = 0;
//               local_3d8 = ___portTransformResponseData_block_invoke_2;
//               local_3d0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//               local_3c8 = (*(code *)PTR__objc_retain_00124190)(local_170);
//               _dispatch_after(dVar15,puVar4,&local_3e8);
//               (*(code *)PTR__objc_release_00124188)(puVar4);
//               local_3c8 = 0;
//             }
//           }
//           if (local_178 == 0) {
//             local_8e0 = local_180;
//           }
//           else {
//             local_8e0 = local_178;
//           }
//           objc_stub::handleFarmResponse_(local_170,local_8e0);
//         }
//         if (((local_29e & 1) != 0) &&
//            (IVar13 = objc_stub::enableAutoManor(local_170), (IVar13 & 1) != 0)) {
//           IVar13 = objc_stub::manorBridge(local_170);
//           bVar6 = IVar13 != local_148;
//           (*(code *)PTR__objc_release_00124188)();
//           local_3e9 = bVar6;
//           if (bVar6) {
//             objc_stub::setManorBridge_(local_170,local_148);
//             objc_stub::recordStage_(local_170,&cf__V);
//             dVar15 = _dispatch_time(0,500000000);
//             puVar4 = PTR___dispatch_main_q_00124240;
//             local_418 = PTR___NSConcreteStackBlock_00124210;
//             local_410 = 0xc2000000;
//             local_40c = 0;
//             local_408 = ___portTransformResponseData_block_invoke_3;
//             local_400 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//             local_3f8 = (*(code *)PTR__objc_retain_00124190)(local_170);
//             _dispatch_after(dVar15,puVar4,&local_418);
//             (*(code *)PTR__objc_release_00124188)(puVar4);
//             local_3f8 = 0;
//           }
//           if (local_178 == 0) {
//             local_928 = local_180;
//           }
//           else {
//             local_928 = local_178;
//           }
//           objc_stub::handleManorResponse_(local_170,local_928);
//         }
//         IVar13 = local_148;
//         local_429 = 0;
//         local_439 = 0;
//         local_92c = 0;
//         if ((local_29d & 1) == 0) {
//           local_428 = objc_stub::jsBridge(local_170);
//           local_429 = 1;
//           local_92c = 0;
//           if (IVar13 != local_428) {
//             uVar11 = _isOceanURL(local_280);
//             local_93c = 1;
//             if ((uVar11 & 1) == 0) {
//               local_940 = 0;
//               if (local_280 != 0) {
//                 local_438 = objc_stub::absoluteString(local_280);
//                 local_439 = 1;
//                 IVar13 = objc_stub::containsString_(local_438,&cf_2021003115672468);
//                 local_940 = (uint)IVar13;
//               }
//               local_93c = local_940;
//             }
//             local_92c = local_93c;
//           }
//         }
//         if ((local_439 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_438);
//         }
//         if ((local_429 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_428);
//         }
//         local_419 = (byte)local_92c & 1;
//         local_449 = 0;
//         local_459 = 0;
//         local_948 = 0;
//         if ((local_92c & 1) != 0) {
//           local_448 = objc_stub::objectForKeyedSubscript_(local_180,&cf_antOceanTaskVOList);
//           local_449 = 1;
//           local_94c = 1;
//           if (local_448 == 0) {
//             IVar13 = objc_stub::objectForKeyedSubscript_(local_178,&cf_antOceanTaskVOList);
//             local_459 = 1;
//             local_458 = IVar13;
//             uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//             uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
//             local_94c = 1;
//             if ((uVar11 & 1) == 0) {
//               IVar13 = objc_stub::containsString_(_gLastRpcOperationType,&cf_antocean);
//               local_94c = (uint)IVar13;
//             }
//           }
//           local_948 = local_94c;
//         }
//         if ((local_459 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_458);
//         }
//         if ((local_449 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_448);
//         }
//         if ((local_948 & 1) != 0) {
//           IVar14 = objc_stub::oceanBridge(local_170);
//           IVar13 = local_148;
//           (*(code *)PTR__objc_release_00124188)();
//           if (IVar14 - IVar13 != 0) {
//             objc_stub::setOceanBridge_(local_170,IVar14 - IVar13,local_148);
//             objc_stub::recordStage_(local_170,&cf__yGYwmm);
//           }
//         }
//         IVar13 = objc_stub::length(_gLastRpcOperationType);
//         local_974 = 0;
//         if (IVar13 != 0) {
//           IVar13 = objc_stub::containsString_(_gLastRpcOperationType,&cf_monopoly);
//           local_978 = 1;
//           if ((IVar13 & 1) == 0) {
//             IVar13 = objc_stub::containsString_(_gLastRpcOperationType,&cf_antisle);
//             local_978 = 1;
//             if ((IVar13 & 1) == 0) {
//               IVar13 = objc_stub::containsString_(_gLastRpcOperationType,&cf_hsdwy);
//               local_978 = (byte)IVar13;
//             }
//           }
//           local_974 = local_978;
//         }
//         local_45a = local_974 & 1;
//         IVar13 = objc_stub::objectForKeyedSubscript_(local_180,&cf_usingCreatureInfo);
//         local_469 = 0;
//         local_479 = 0;
//         local_489 = 0;
//         local_499 = 0;
//         local_4a9 = 0;
//         local_4b9 = 0;
//         local_4c9 = 0;
//         local_4d9 = 0;
//         local_4e9 = 0;
//         bVar6 = true;
//         if (IVar13 == 0) {
//           local_468 = objc_stub::objectForKeyedSubscript_(local_178,&cf_usingCreatureInfo);
//           local_469 = 1;
//           bVar6 = true;
//           if (local_468 == 0) {
//             local_478 = objc_stub::objectForKeyedSubscript_(local_180,&cf_creatureCode);
//             local_479 = 1;
//             bVar6 = true;
//             if (local_478 == 0) {
//               local_488 = objc_stub::objectForKeyedSubscript_(local_178,&cf_creatureCode);
//               local_489 = 1;
//               bVar6 = true;
//               if (local_488 == 0) {
//                 local_498 = objc_stub::objectForKeyedSubscript_(local_180,&cf_monopoly);
//                 local_499 = 1;
//                 bVar6 = true;
//                 if (local_498 == 0) {
//                   local_4a8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_monopoly);
//                   local_4a9 = 1;
//                   bVar6 = true;
//                   if (local_4a8 == 0) {
//                     local_4b8 = objc_stub::objectForKeyedSubscript_(local_180,&cf_totalDiceCount);
//                     local_4b9 = 1;
//                     bVar6 = true;
//                     if (local_4b8 == 0) {
//                       local_4c8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_totalDiceCount);
//                       local_4c9 = 1;
//                       bVar6 = true;
//                       if (local_4c8 == 0) {
//                         local_4d8 = objc_stub::objectForKeyedSubscript_(local_180,&cf_diceCount);
//                         local_4d9 = 1;
//                         bVar6 = true;
//                         if (local_4d8 == 0) {
//                           local_4e8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_diceCount);
//                           local_4e9 = 1;
//                           bVar6 = local_4e8 != 0;
//                         }
//                       }
//                     }
//                   }
//                 }
//               }
//             }
//           }
//         }
//         if ((local_4e9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_4e8);
//         }
//         if ((local_4d9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_4d8);
//         }
//         if ((local_4c9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_4c8);
//         }
//         if ((local_4b9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_4b8);
//         }
//         if ((local_4a9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_4a8);
//         }
//         if ((local_499 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_498);
//         }
//         if ((local_489 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_488);
//         }
//         if ((local_479 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_478);
//         }
//         if ((local_469 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_468);
//         }
//         (*(code *)PTR__objc_release_00124188)(IVar13);
//         local_4f9 = 0;
//         local_45b = bVar6;
//         if (((local_45a & 1) != 0) || (bVar7 = false, bVar6)) {
//           IVar14 = objc_stub::enableAutoPatrolNew(local_170);
//           IVar13 = local_148;
//           bVar7 = false;
//           if ((IVar14 & 1) != 0) {
//             local_4f8 = objc_stub::jsBridge(local_170);
//             local_4f9 = 1;
//             bVar7 = IVar13 != local_4f8;
//           }
//         }
//         if ((local_4f9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_4f8);
//         }
//         if (bVar7) {
//           IVar13 = objc_stub::monopolyBridge(local_170);
//           bVar6 = IVar13 != local_148;
//           (*(code *)PTR__objc_release_00124188)();
//           local_4fa = bVar6;
//           if (bVar6) {
//             objc_stub::setMonopolyBridge_(local_170,local_148);
//             objc_stub::recordStage_(local_170,&cf_eHrOb0W);
//             dVar15 = _dispatch_time(0,300000000);
//             puVar4 = PTR___dispatch_main_q_00124240;
//             local_528 = PTR___NSConcreteStackBlock_00124210;
//             local_520 = 0xc2000000;
//             local_51c = 0;
//             local_518 = ___portTransformResponseData_block_invoke_4;
//             local_510 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//             local_508 = (*(code *)PTR__objc_retain_00124190)(local_170);
//             _dispatch_after(dVar15,puVar4,&local_528);
//             (*(code *)PTR__objc_release_00124188)(puVar4);
//             local_508 = 0;
//           }
//         }
//         IVar13 = objc_stub::objectForKeyedSubscript_(local_180,&cf_taskInfoList);
//         uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//         uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
//         local_539 = 0;
//         local_549 = 0;
//         local_559 = 0;
//         if ((uVar11 & 1) == 0) {
//           IVar14 = objc_stub::objectForKeyedSubscript_(local_178,&cf_taskInfoList);
//           local_549 = 1;
//           local_548 = IVar14;
//           uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//           uVar11 = _objc_opt_isKindOfClass(IVar14,uVar12);
//           if ((uVar11 & 1) == 0) {
//             local_9f0 = 0;
//           }
//           else {
//             local_9f0 = objc_stub::objectForKeyedSubscript_(local_178,&cf_taskInfoList);
//             local_559 = 1;
//             local_558 = local_9f0;
//           }
//           local_9e0 = local_9f0;
//         }
//         else {
//           local_9e0 = objc_stub::objectForKeyedSubscript_(local_180,&cf_taskInfoList);
//           local_539 = 1;
//           local_538 = local_9e0;
//         }
//         local_530 = (*(code *)PTR__objc_retain_00124190)(local_9e0);
//         if ((local_559 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_558);
//         }
//         if ((local_549 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_548);
//         }
//         if ((local_539 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_538);
//         }
//         (*(code *)PTR__objc_release_00124188)(IVar13);
//         IVar13 = objc_stub::objectForKeyedSubscript_(local_180,&cf_forestTasksNew);
//         local_569 = 0;
//         local_579 = 0;
//         local_589 = 0;
//         local_599 = 0;
//         local_5a9 = 0;
//         bVar6 = true;
//         if ((IVar13 == 0) && (bVar6 = true, local_530 == 0)) {
//           local_568 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawAsset);
//           local_569 = 1;
//           bVar6 = true;
//           if (local_568 == 0) {
//             local_578 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawEntranceVO);
//             local_579 = 1;
//             bVar6 = true;
//             if (local_578 == 0) {
//               local_588 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawActivity);
//               local_589 = 1;
//               bVar6 = true;
//               if (local_588 == 0) {
//                 local_598 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawPrize);
//                 local_599 = 1;
//                 bVar6 = true;
//                 if (local_598 == 0) {
//                   local_5a8 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawPrizes);
//                   local_5a9 = 1;
//                   bVar6 = local_5a8 != 0;
//                 }
//               }
//             }
//           }
//         }
//         if ((local_5a9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_5a8);
//         }
//         if ((local_599 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_598);
//         }
//         if ((local_589 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_588);
//         }
//         if ((local_579 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_578);
//         }
//         if ((local_569 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_568);
//         }
//         (*(code *)PTR__objc_release_00124188)(IVar13);
//         if (bVar6) {
//           IVar13 = objc_stub::monopolyBridge(local_170);
//           bVar6 = IVar13 == local_148;
//           (*(code *)PTR__objc_release_00124188)();
//           local_5aa = bVar6;
//           IVar14 = objc_stub::aiFishBridge(local_170);
//           IVar13 = local_148;
//           local_5b9 = 0;
//           uVar8 = IVar14 == local_148;
//           bVar6 = false;
//           if ((bool)uVar8) {
//             local_5b8 = objc_stub::jsBridge(local_170);
//             bVar6 = IVar13 != local_5b8;
//             local_5b9 = uVar8;
//             (*(code *)PTR__objc_release_00124188)(local_5b8);
//             uVar8 = local_5b9;
//           }
//           local_5b9 = uVar8;
//           (*(code *)PTR__objc_release_00124188)(IVar14);
//           local_5ab = bVar6;
//           IVar13 = objc_stub::oceanBridge(local_170);
//           bVar6 = IVar13 == local_148;
//           (*(code *)PTR__objc_release_00124188)();
//           local_5ba = bVar6;
//           IVar13 = objc_stub::farmBridge(local_170);
//           bVar6 = IVar13 == local_148;
//           (*(code *)PTR__objc_release_00124188)();
//           local_5bb = bVar6;
//           IVar13 = objc_stub::lotteryBridge(local_170);
//           bVar6 = IVar13 == local_148;
//           (*(code *)PTR__objc_release_00124188)();
//           local_5bc = bVar6;
//           _memset(auStack_608,0,0x40);
//           IVar13 = (*(code *)PTR__objc_retain_00124190)(local_530);
//           local_a58 = objc_stub::countByEnumeratingWithState_objects_count_
//                                 (IVar13,auStack_608,auStack_128,0x10);
//           if (local_a58 != 0) {
//             lVar18 = *local_5f8;
//             local_a60 = 0;
//             do {
//               do {
//                 if (*local_5f8 - lVar18 != 0) {
//                   _objc_enumerationMutation(*local_5f8 - lVar18,IVar13);
//                 }
//                 IVar14 = *(ID *)(local_600 + local_a60 * 8);
//                 local_5c8 = IVar14;
//                 uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//                 uVar11 = _objc_opt_isKindOfClass(IVar14,uVar12);
//                 if ((uVar11 & 1) != 0) {
//                   IVar14 = objc_stub::objectForKeyedSubscript_(local_5c8,&cf_taskBaseInfo);
//                   IVar16 = objc_stub::objectForKeyedSubscript_(IVar14,&cf_sceneCode);
//                   (*(code *)PTR__objc_release_00124188)(IVar14);
//                   IVar14 = objc_stub::containsString_(IVar16,&cf_MONOPOLY);
//                   if (((IVar14 & 1) == 0) &&
//                      (IVar14 = objc_stub::containsString_(IVar16,&cf_HSDWY), (IVar14 & 1) == 0)) {
//                     IVar17 = objc_stub::containsString_(IVar16,&cf_AIFISH);
//                     IVar14 = local_148;
//                     if ((IVar17 & 1) == 0) {
//                       IVar14 = objc_stub::containsString_(IVar16,&cf_OCEAN);
//                       if ((IVar14 & 1) == 0) {
//                         IVar14 = objc_stub::containsString_(IVar16,&cf_FARM);
//                         if (((((IVar14 & 1) == 0) &&
//                              (IVar14 = objc_stub::containsString_(IVar16,&cf_ORCHARD),
//                              (IVar14 & 1) == 0)) &&
//                             (IVar14 = objc_stub::isEqualToString_(IVar16,&cf_10021),
//                             (IVar14 & 1) == 0)) &&
//                            ((IVar14 = objc_stub::isEqualToString_(IVar16,&cf_3646),
//                             (IVar14 & 1) == 0 &&
//                             (IVar14 = objc_stub::hasPrefix_(IVar16,&cf_BABA_), (IVar14 & 1) == 0))))
//                         {
//                           IVar14 = objc_stub::containsString_(IVar16,&cf_DRAW);
//                           if (((IVar14 & 1) != 0) ||
//                              (IVar14 = objc_stub::containsString_(IVar16,&cf_LOTTERY),
//                              (IVar14 & 1) != 0)) {
//                             local_5bc = 1;
//                           }
//                         }
//                         else if ((local_29e & 1) == 0) {
//                           local_5bb = 1;
//                         }
//                       }
//                       else {
//                         local_5ba = 1;
//                       }
//                     }
//                     else {
//                       bVar6 = false;
//                       if ((local_29d & 1) == 0) {
//                         IVar16 = objc_stub::jsBridge(local_170);
//                         bVar6 = IVar14 != IVar16;
//                         (*(code *)PTR__objc_release_00124188)(IVar16);
//                       }
//                       if (bVar6) {
//                         local_5ab = 1;
//                       }
//                     }
//                   }
//                   else {
//                     local_5aa = 1;
//                   }
//                 }
//                 local_a60 = local_a60 + 1;
//               } while (local_a60 < local_a58);
//               local_a58 = objc_stub::countByEnumeratingWithState_objects_count_
//                                     (IVar13,auStack_608,auStack_128,0x10);
//               local_a60 = 0;
//             } while (local_a58 != 0);
//           }
//           (*(code *)PTR__objc_release_00124188)(IVar13);
//           IVar13 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawAsset);
//           bVar3 = false;
//           bVar2 = false;
//           bVar1 = false;
//           bVar7 = false;
//           bVar6 = true;
//           if (IVar13 == 0) {
//             local_628 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawEntranceVO);
//             bVar3 = true;
//             bVar6 = true;
//             if (local_628 == 0) {
//               local_638 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawActivity);
//               bVar2 = true;
//               bVar6 = true;
//               if (local_638 == 0) {
//                 local_648 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawPrize);
//                 bVar1 = true;
//                 bVar6 = true;
//                 if (local_648 == 0) {
//                   local_658 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawPrizes);
//                   bVar7 = true;
//                   bVar6 = local_658 != 0;
//                 }
//               }
//             }
//           }
//           if (bVar7) {
//             (*(code *)PTR__objc_release_00124188)(local_658);
//           }
//           if (bVar1) {
//             (*(code *)PTR__objc_release_00124188)(local_648);
//           }
//           if (bVar2) {
//             (*(code *)PTR__objc_release_00124188)(local_638);
//           }
//           if (bVar3) {
//             (*(code *)PTR__objc_release_00124188)(local_628);
//           }
//           (*(code *)PTR__objc_release_00124188)(IVar13);
//           if (bVar6) {
//             local_5bc = 1;
//           }
//           if ((local_5aa & 1) != 0) {
//             IVar13 = objc_stub::monopolyBridge(local_170);
//             bVar6 = IVar13 != local_148;
//             (*(code *)PTR__objc_release_00124188)();
//             objc_stub::setMonopolyBridge_(local_170,local_148);
//             if (bVar6) {
//               objc_stub::recordStage_(local_170,&cf_eHrOb0W);
//             }
//             objc_stub::setMonopolyDrawerOpened_(local_170,1);
//           }
//           IVar13 = local_148;
//           bVar6 = false;
//           bVar7 = false;
//           if (((local_5ab & 1) != 0) && (bVar7 = false, (local_29d & 1) == 0)) {
//             local_668 = objc_stub::jsBridge(local_170);
//             bVar6 = true;
//             bVar7 = IVar13 != local_668;
//           }
//           if (bVar6) {
//             (*(code *)PTR__objc_release_00124188)(local_668);
//           }
//           if (bVar7) {
//             objc_stub::setAiFishBridge_(local_170,local_148);
//           }
//           IVar13 = local_148;
//           bVar6 = false;
//           bVar7 = false;
//           if (((local_5ba & 1) != 0) && (bVar7 = false, (local_29d & 1) == 0)) {
//             local_678 = objc_stub::jsBridge(local_170);
//             bVar6 = true;
//             bVar7 = IVar13 != local_678;
//           }
//           if (bVar6) {
//             (*(code *)PTR__objc_release_00124188)(local_678);
//           }
//           if (bVar7) {
//             objc_stub::setOceanBridge_(local_170,local_148);
//           }
//           if ((((local_5bb & 1) != 0) && ((local_29e & 1) == 0)) && ((local_29d & 1) == 0)) {
//             objc_stub::setFarmBridge_(local_170,local_148);
//           }
//           if ((local_5bc & 1) != 0) {
//             objc_stub::setLotteryBridge_(local_170,local_148);
//           }
//           if (((((local_5aa & 1) == 0) && ((local_5ab & 1) == 0)) &&
//               (((local_5ba & 1) == 0 && (((local_5bb & 1) == 0 && ((local_5bc & 1) == 0)))))) &&
//              (((local_29e & 1) == 0 &&
//               (((local_280 == 0 || (uVar11 = _isSelfForestHomeURL(local_280), (uVar11 & 1) != 0)) ||
//                (uVar11 = _isRewardTaskURL(local_280), (uVar11 & 1) != 0)))))) {
//             IVar14 = objc_stub::rewardTaskBridge(local_170);
//             IVar13 = local_148;
//             (*(code *)PTR__objc_release_00124188)();
//             if (IVar14 - IVar13 != 0) {
//               objc_stub::setRewardTaskBridge_(local_170,IVar14 - IVar13,local_148);
//             }
//           }
//         }
//         local_530 = 0;
//       }
//       if ((local_29e & 1) == 0) {
//         objc_stub::matchFriendIdAndBubbles_(local_170,local_158);
//       }
//       IVar13 = objc_stub::enableAutoCollect(local_170);
//       if ((((IVar13 & 1) != 0) &&
//           (IVar13 = objc_stub::enableSelfCollect(local_170), (IVar13 & 1) != 0)) &&
//          (uVar11 = _isMyHomeResponse(local_158,local_170), (uVar11 & 1) != 0)) {
//         objc_stub::setLastPkInteractionTime_(local_170,0);
//         dVar15 = _dispatch_time(0,700000000);
//         puVar4 = PTR___dispatch_main_q_00124240;
//         _dispatch_after(dVar15,PTR___dispatch_main_q_00124240,&___block_literal_global_2200);
//         (*(code *)PTR__objc_release_00124188)(puVar4);
//       }
//       IVar13 = objc_stub::objectForKeyedSubscript_(local_178,&cf_responseId);
//       if (IVar13 == 0) {
//         local_b10 = objc_stub::objectForKeyedSubscript_(local_178,&cf_callbackId);
//         local_690 = local_b10;
//       }
//       else {
//         local_b10 = IVar13;
//       }
//       IVar14 = (*(code *)PTR__objc_retain_00124190)(local_b10);
//       if (IVar13 == 0) {
//         (*(code *)PTR__objc_release_00124188)(local_690);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar13);
//       IVar13 = objc_stub::length(IVar14);
//       if ((IVar13 == 0) ||
//          (IVar13 = objc_stub::containsString_(IVar14,&cf_af_silent_), (IVar13 & 1) == 0)) {
//         if (_originalTransformResponseData == (code *)0x0) {
//           local_140 = (*(code *)PTR__objc_retain_00124190)(local_158);
//         }
//         else {
//           local_140 = (*_originalTransformResponseData)(local_148,local_150,local_158);
//         }
//       }
//       else {
//         IVar13 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868)
//         ;
//         NSMutableDictionary::setObject_forKeyedSubscript_
//                   (IVar13,&PTR__OBJC_CLASS___NSConstantIntegerNumber_00139a18,&cf_resultStatus);
//         NSMutableDictionary::setObject_forKeyedSubscript_(IVar13,&cf_SUCCESS,&cf_resultCode);
//         NSMutableDictionary::setObject_forKeyedSubscript_
//                   (IVar13,PTR____kCFBooleanTrue_00124340,&cf_success);
//         NSMutableDictionary::setObject_forKeyedSubscript_
//                   (IVar13,&PTR__OBJC_CLASS___NSConstantDictionary_001396e0,&cf_resData);
//         NSMutableDictionary::setObject_forKeyedSubscript_(IVar13,IVar14,&cf_responseId);
//         if (_originalTransformResponseData == (code *)0x0) {
//           local_140 = (*(code *)PTR__objc_retain_00124190)(IVar13);
//         }
//         else {
//           local_140 = (*_originalTransformResponseData)(local_148,local_150,IVar13);
//         }
//       }
//     }
//     else {
//       IVar13 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//       NSDate::timeIntervalSince1970(IVar13);
//       objc_stub::setLastPkInteractionTime_(local_170);
//       (*(code *)PTR__objc_release_00124188)(IVar13);
//       IVar14 = objc_stub::rewardTaskBridge(local_170);
//       IVar13 = local_148;
//       (*(code *)PTR__objc_release_00124188)();
//       if (IVar14 == IVar13) {
//         IVar13 = objc_stub::jsBridge(local_170,0);
//         objc_stub::setRewardTaskBridge_(local_170);
//         (*(code *)PTR__objc_release_00124188)(IVar13);
//       }
//       if (_originalTransformResponseData == (code *)0x0) {
//         local_140 = (*(code *)PTR__objc_retain_00124190)(local_158);
//       }
//       else {
//         local_140 = (*_originalTransformResponseData)(local_148,local_150,local_158);
//       }
//     }
//     local_280 = 0;
//   }
//   else if (_originalTransformResponseData == (code *)0x0) {
//     local_140 = (*(code *)PTR__objc_retain_00124190)(local_158);
//   }
//   else {
//     local_140 = (*_originalTransformResponseData)(local_148,local_150,local_158);
//   }
//   local_180 = 0;
//   local_178 = 0;
//   local_170 = 0;
// LAB_000377b0:
//   local_164 = 1;
//   local_160 = 0;
//   local_158 = 0;
//   local_148 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_140;
// }
//
void afp33_c_0x33e10(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x37814 | portUpdateBridgeReadyStatus ----
// evidence: capture/decompiled-arm64/c-functions/00037814___portUpdateBridgeReadyStatus.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
//
// void _portUpdateBridgeReadyStatus(ID param_1,undefined8 param_2,undefined8 param_3)
//
// {
//   undefined *puVar1;
//   code *pcVar2;
//   uint uVar3;
//   ulong uVar4;
//   ID IVar5;
//   ID local_f8;
//   undefined *local_a8;
//   undefined4 local_a0;
//   undefined4 local_9c;
//   code *local_98;
//   undefined *local_90;
//   undefined8 local_88;
//   undefined8 local_80;
//   byte local_71;
//   ID local_70;
//   undefined8 local_68;
//   ID local_60;
//   byte local_45;
//   int local_44;
//   undefined8 local_40;
//   undefined8 local_38;
//   undefined8 local_30;
//   ID local_28;
//
//   local_38 = param_3;
//   local_30 = param_2;
//   local_28 = param_1;
//   if (_originalUpdateBridgeReadyStatus != (code *)0x0) {
//     (*_originalUpdateBridgeReadyStatus)(param_1,param_2,param_3);
//   }
//   local_40 = _forestControllerForBridge(local_28);
//   uVar4 = _isEnergyRain(0,local_40);
//   if (((uVar4 & 1) == 0) && ((_portUpdateBridgeReadyStatus_isUpdatingBridge & 1) == 0)) {
//     _portUpdateBridgeReadyStatus_isUpdatingBridge = 1;
//     local_45 = 0;
//     uVar3 = _objc_opt_respondsToSelector(local_28,PTR_s_isBridgeReady_00141658);
//     if (((uVar3 & 1) == 0) ||
//        (IVar5 = _objc_msgSend(local_28,PTR_s_isBridgeReady_00141658), (IVar5 & 1) != 0)) {
//       local_60 = _forestControllerForBridge(local_28);
//       local_71 = 0;
//       uVar3 = _objc_opt_respondsToSelector(local_60,PTR_s_url_00140e80);
//       if ((uVar3 & 1) == 0) {
//         local_f8 = 0;
//       }
//       else {
//         local_f8 = objc_stub::url(local_60);
//         local_71 = 1;
//         local_70 = local_f8;
//       }
//       local_68 = (*(code *)PTR__objc_retain_00124190)(local_f8);
//       if ((local_71 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_70);
//       }
//       uVar3 = _isForestHomeURL(local_68);
//       if (((uVar3 & 1) != 0) && (uVar3 = _isEarnEnergyURL(local_68), (uVar3 & 1) == 0)) {
//         _objc_setAssociatedObject(local_60,_ForestHomeBridgeKey,local_28,1);
//         puVar1 = PTR___dispatch_main_q_00124240;
//         local_a8 = PTR___NSConcreteStackBlock_00124210;
//         local_a0 = 0xc2000000;
//         local_9c = 0;
//         local_98 = ___portUpdateBridgeReadyStatus_block_invoke;
//         local_90 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
//         local_88 = (*(code *)PTR__objc_retain_00124190)(local_60);
//         local_80 = (*(code *)PTR__objc_retain_00124190)(local_28);
//         _dispatch_async(puVar1,&local_a8);
//         (*(code *)PTR__objc_release_00124188)(puVar1);
//         local_80 = 0;
//         local_88 = 0;
//       }
//       local_68 = 0;
//       local_60 = 0;
//       local_44 = 0;
//     }
//     else {
//       local_44 = 1;
//     }
//     _portUpdateBridgeReadyStatus_isUpdatingBridge = 0;
//     if ((local_45 & 1) != 0) {
//       _objc_exception_rethrow();
//                     /* WARNING: Does not return */
//       pcVar2 = (code *)SoftwareBreakpoint(1,0x37bb8);
//       (*pcVar2)();
//     }
//     if (((local_44 != 0) && (local_44 != 2)) && (local_44 == 3)) {
//                     /* WARNING: Does not return */
//       pcVar2 = (code *)SoftwareBreakpoint(1,0x37cc8);
//       (*pcVar2)();
//     }
//   }
//   return;
// }
//
void afp33_c_0x37814(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x37cc8 | portDoFlushMessageQueue ----
// evidence: capture/decompiled-arm64/c-functions/00037cc8___portDoFlushMessageQueue.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _portDoFlushMessageQueue
//                (undefined8 param_1,undefined8 param_2,ID param_3,cfstringStruct *param_4)
//
// {
//   bool bVar1;
//   uint uVar2;
//   undefined8 uVar3;
//   ID IVar4;
//   ID IVar5;
//   ID IVar6;
//   ID IVar7;
//   undefined8 extraout_x1;
//   undefined8 extraout_x1_00;
//   undefined8 extraout_x1_01;
//   undefined8 extraout_x1_02;
//   ulong uVar8;
//   double extraout_d0;
//   uint local_57c;
//   uint local_4c4;
//   uint local_43c;
//   ID local_430;
//   cfstringStruct *local_2d8;
//   cfstringStruct *local_2b8;
//   ID local_220;
//   ID local_1a0;
//   ID local_188;
//   ID local_130;
//   bool local_121;
//   cfstringStruct *local_120;
//
//   local_121 = false;
//   uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//   uVar2 = _objc_opt_isKindOfClass(param_4,uVar3);
//   if ((uVar2 & 1) == 0) {
//     uVar2 = _objc_opt_respondsToSelector(param_4,PTR_s_absoluteString_0013f468);
//     local_121 = (uVar2 & 1) == 0;
//     if (local_121) {
//       local_2d8 = &cf___;
//     }
//     else {
//       local_2d8 = (cfstringStruct *)objc_stub::absoluteString((ID)param_4);
//       local_120 = local_2d8;
//     }
//     local_121 = !local_121;
//     local_2b8 = local_2d8;
//   }
//   else {
//     local_2b8 = param_4;
//   }
//   IVar4 = (*(code *)PTR__objc_retain_00124190)(local_2b8);
//   if (local_121) {
//     (*(code *)PTR__objc_release_00124188)(local_120);
//   }
//   local_130 = 0;
//   uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//   uVar2 = _objc_opt_isKindOfClass(param_3,uVar3);
//   if ((uVar2 & 1) == 0) {
//     IVar5 = NSJSONSerialization::isValidJSONObject_
//                       ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,param_3);
//     if (((IVar5 & 1) != 0) &&
//        (IVar5 = NSJSONSerialization::dataWithJSONObject_options_error_
//                           ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,param_3,0,0),
//        IVar5 != 0)) {
//       IVar6 = _objc_alloc(PTR__OBJC_CLASS___NSString_001416d0);
//       local_130 = NSString::initWithData_encoding_(IVar6,IVar5,4);
//       (*(code *)PTR__objc_release_00124188)(0);
//     }
//   }
//   else {
//     local_130 = param_3;
//   }
//   if (local_130 == 0) {
//     local_130 = objc_stub::description(param_3);
//     (*(code *)PTR__objc_release_00124188)(0);
//   }
//   IVar5 = objc_stub::length(local_130);
//   if (IVar5 != 0) {
//     if (_portDoFlushMessageQueue_onceToken + 1 != 0) {
//       _dispatch_once(_portDoFlushMessageQueue_onceToken + 1,&_portDoFlushMessageQueue_onceToken,
//                      &___block_literal_global_2302);
//     }
//     IVar5 = _portDoFlushMessageQueue_opRegex;
//     IVar6 = objc_stub::length(local_130);
//     IVar5 = objc_stub::firstMatchInString_options_range_(IVar5,local_130,0,0,IVar6);
//     if ((IVar5 != 0) && (IVar6 = objc_stub::numberOfRanges(IVar5), 1 < IVar6)) {
//       IVar5 = objc_stub::rangeAtIndex_(IVar5,1);
//       IVar5 = objc_stub::substringWithRange_(local_130,IVar5,extraout_x1);
//       IVar6 = objc_stub::length(IVar5);
//       if (IVar6 != 0) {
//         IVar7 = objc_stub::copy(IVar5);
//         IVar6 = _gLastRpcOperationType;
//         _gLastRpcOperationType = IVar7;
//         (*(code *)PTR__objc_release_00124188)(IVar6);
//         IVar6 = objc_stub::copy(IVar5);
//         IVar7 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//         AntForestManager::setLastRpcOperationType_(IVar7,IVar6);
//         (*(code *)PTR__objc_release_00124188)(IVar7);
//         (*(code *)PTR__objc_release_00124188)(IVar6);
//         uVar2 = _isStrictPkOperationName(IVar5);
//         if ((uVar2 & 1) != 0) {
//           IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//           NSDate::timeIntervalSince1970(IVar5);
//           IVar6 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//           AntForestManager::setLastPkInteractionTime_(IVar6,extraout_d0);
//           (*(code *)PTR__objc_release_00124188)(IVar6);
//           (*(code *)PTR__objc_release_00124188)(IVar5);
//         }
//       }
//     }
//     IVar5 = objc_stub::containsString_(local_130,&cf_cleanFriendOcean);
//     if (((IVar5 & 1) == 0) &&
//        (IVar5 = objc_stub::containsString_(local_130,&cf_cleanedUserId), (IVar5 & 1) == 0)) {
//       IVar5 = objc_stub::containsString_(local_130,&cf_cleanOcean);
//       if ((IVar5 & 1) != 0) {
//         local_220 = 0;
//         IVar5 = objc_stub::containsString_(IVar4,&cf_userId_);
//         uVar8 = IVar5 & 0xffffffff;
//         if ((IVar5 & 1) != 0) {
//           if (_portDoFlushMessageQueue_urlUToken_2319 + 1 != 0) {
//             _dispatch_once(_portDoFlushMessageQueue_urlUToken_2319 + 1,
//                            &_portDoFlushMessageQueue_urlUToken_2319,&___block_literal_global_2320);
//           }
//           IVar5 = _portDoFlushMessageQueue_urlUserRegex_2318;
//           IVar6 = objc_stub::length(IVar4);
//           IVar5 = objc_stub::firstMatchInString_options_range_(IVar5,IVar4,0,0,IVar6);
//           uVar8 = 0;
//           if (IVar5 != 0) {
//             IVar6 = objc_stub::numberOfRanges(IVar5);
//             uVar8 = IVar6 - 1;
//             if (IVar6 != 0 && uVar8 != 0) {
//               IVar5 = objc_stub::rangeAtIndex_(IVar5,1);
//               IVar4 = objc_stub::substringWithRange_(IVar4,IVar5,extraout_x1_02);
//               IVar5 = objc_stub::length(IVar4);
//               local_57c = 0;
//               if (IVar5 != 0) {
//                 IVar5 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//                 IVar6 = AntForestManager::myUserId(IVar5);
//                 IVar7 = objc_stub::isEqualToString_(IVar4);
//                 local_57c = (uint)IVar7 ^ 1;
//                 (*(code *)PTR__objc_release_00124188)(IVar6);
//                 (*(code *)PTR__objc_release_00124188)(IVar5);
//               }
//               uVar8 = (ulong)local_57c;
//               if ((local_57c & 1) != 0) {
//                 local_220 = IVar4;
//               }
//             }
//           }
//         }
//         IVar4 = objc_stub::length(local_220,uVar8);
//         if (IVar4 == 0) {
//           IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//           IVar5 = AntForestManager::myUserId(IVar4);
//           IVar6 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//           AntForestManager::setLastCleanedOceanUserId_(IVar6,IVar5);
//           (*(code *)PTR__objc_release_00124188)(IVar6);
//           (*(code *)PTR__objc_release_00124188)(IVar5);
//           (*(code *)PTR__objc_release_00124188)(IVar4);
//         }
//         else {
//           IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//           AntForestManager::setLastCleanedOceanUserId_(IVar4,local_220);
//           (*(code *)PTR__objc_release_00124188)(IVar4);
//         }
//       }
//     }
//     else {
//       if (_portDoFlushMessageQueue_uToken + 1 != 0) {
//         _dispatch_once(_portDoFlushMessageQueue_uToken + 1,&_portDoFlushMessageQueue_uToken,
//                        &___block_literal_global_2310);
//       }
//       IVar5 = _portDoFlushMessageQueue_userRegex;
//       IVar6 = objc_stub::length(local_130);
//       IVar5 = objc_stub::firstMatchInString_options_range_(IVar5,local_130,0,0,IVar6);
//       bVar1 = false;
//       if ((IVar5 == 0) || (IVar6 = objc_stub::numberOfRanges(IVar5), IVar6 < 2)) {
//         local_430 = 0;
//       }
//       else {
//         IVar5 = objc_stub::rangeAtIndex_(IVar5,1);
//         local_430 = objc_stub::substringWithRange_(local_130,IVar5,extraout_x1_00);
//         bVar1 = true;
//         local_1a0 = local_430;
//       }
//       local_188 = (*(code *)PTR__objc_retain_00124190)(local_430);
//       if (bVar1) {
//         (*(code *)PTR__objc_release_00124188)(local_1a0);
//       }
//       IVar5 = objc_stub::length(local_188);
//       local_43c = 1;
//       if (IVar5 != 0) {
//         IVar5 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//         IVar6 = AntForestManager::myUserId(IVar5);
//         IVar7 = objc_stub::isEqualToString_(local_188);
//         local_43c = (uint)IVar7;
//         (*(code *)PTR__objc_release_00124188)(IVar6);
//         (*(code *)PTR__objc_release_00124188)(IVar5);
//       }
//       uVar8 = (ulong)local_43c;
//       if ((local_43c & 1) != 0) {
//         if (_portDoFlushMessageQueue_urlUToken + 1 != 0) {
//           _dispatch_once(_portDoFlushMessageQueue_urlUToken + 1,&_portDoFlushMessageQueue_urlUToken,
//                          &___block_literal_global_2313);
//         }
//         IVar5 = _portDoFlushMessageQueue_urlUserRegex;
//         IVar6 = objc_stub::length(IVar4);
//         IVar5 = objc_stub::firstMatchInString_options_range_(IVar5,IVar4,0,0,IVar6);
//         uVar8 = 0;
//         if (IVar5 != 0) {
//           IVar6 = objc_stub::numberOfRanges(IVar5);
//           uVar8 = IVar6 - 1;
//           if (IVar6 != 0 && uVar8 != 0) {
//             IVar5 = objc_stub::rangeAtIndex_(IVar5,1);
//             IVar4 = objc_stub::substringWithRange_(IVar4,IVar5,extraout_x1_01);
//             IVar5 = objc_stub::length(IVar4);
//             local_4c4 = 0;
//             if (IVar5 != 0) {
//               IVar5 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//               IVar6 = AntForestManager::myUserId(IVar5);
//               IVar7 = objc_stub::isEqualToString_(IVar4);
//               local_4c4 = (uint)IVar7 ^ 1;
//               (*(code *)PTR__objc_release_00124188)(IVar6);
//               (*(code *)PTR__objc_release_00124188)(IVar5);
//             }
//             uVar8 = (ulong)local_4c4;
//             if ((local_4c4 & 1) != 0) {
//               local_188 = IVar4;
//             }
//           }
//         }
//       }
//       IVar4 = objc_stub::length(local_188,uVar8);
//       if (IVar4 != 0) {
//         IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//         AntForestManager::setLastCleanedOceanUserId_(IVar4,local_188);
//         (*(code *)PTR__objc_release_00124188)(IVar4);
//       }
//     }
//   }
//   if (_originalDoFlushMessageQueue != (code *)0x0) {
//     (*_originalDoFlushMessageQueue)(param_1,param_2,param_3,param_4);
//   }
//   return;
// }
//
void afp33_c_0x37cc8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x38f10 | hookRPCProbeMethod ----
// evidence: capture/decompiled-arm64/c-functions/00038f10___hookRPCProbeMethod.c
//
// undefined8 _hookRPCProbeMethod(void)
//
// {
//   return 0;
// }
//
void afp33_c_0x38f10(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x38f28 | unarchiveDataSafe ----
// evidence: capture/decompiled-arm64/c-functions/00038f28___unarchiveDataSafe.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined8 _unarchiveDataSafe(long param_1,undefined8 param_2)
//
// {
//   undefined *self;
//   uint uVar1;
//   ID IVar2;
//   ID IVar3;
//   ID local_130;
//   undefined8 local_88;
//   ID local_80;
//   ID local_78;
//   undefined8 local_70;
//   undefined4 local_64;
//   undefined8 local_60;
//   long local_58;
//   undefined8 local_50;
//   undefined8 local_48;
//   undefined8 local_40;
//   undefined8 local_38;
//   undefined8 local_30;
//   long local_28;
//
//   self = PTR__OBJC_CLASS___NSSet_00141878;
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_60 = param_2;
//   if (param_1 == 0) {
//     local_50 = 0;
//   }
//   else {
//     local_70 = 0;
//     local_58 = param_1;
//     local_48 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//     local_40 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//     local_38 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     local_30 = _objc_opt_class(PTR__OBJC_CLASS___NSNumber_001417d0);
//     IVar2 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_48,4);
//     local_78 = NSSet::setWithArray_((ID)self);
//     (*(code *)PTR__objc_release_00124188)(IVar2);
//     local_88 = local_70;
//     local_80 = NSKeyedUnarchiver::unarchivedObjectOfClasses_fromData_error_
//                          ((ID)PTR__OBJC_CLASS___NSKeyedUnarchiver_00141880,local_78,local_58,
//                           &local_88);
//     local_70 = local_88;
//     if (local_80 == 0) {
//       IVar3 = NSKeyedUnarchiver::unarchiveObjectWithData_
//                         ((ID)PTR__OBJC_CLASS___NSKeyedUnarchiver_00141880,local_58);
//       IVar2 = local_80;
//       local_80 = IVar3;
//       (*(code *)PTR__objc_release_00124188)(IVar2);
//     }
//     uVar1 = _objc_opt_isKindOfClass(local_80,local_60);
//     if ((uVar1 & 1) == 0) {
//       local_130 = 0;
//     }
//     else {
//       local_130 = local_80;
//     }
//     local_50 = (*(code *)PTR__objc_retain_00124190)(local_130);
//     local_80 = 0;
//     local_78 = 0;
//     local_70 = 0;
//   }
//   local_64 = 1;
//   local_58 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_50;
// }
//
void afp33_c_0x38f28(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x392c8 | probeAndRestoreForestBridge ----
// evidence: capture/decompiled-arm64/c-functions/000392c8___probeAndRestoreForestBridge.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Removing unreachable block (ram,0x00039b44) */
// /* WARNING: Removing unreachable block (ram,0x00039b24) */
//
// void _probeAndRestoreForestBridge(void)
//
// {
//   bool bVar1;
//   uint uVar2;
//   ID IVar3;
//   ID IVar4;
//   ID IVar5;
//   long lVar6;
//   long lVar7;
//   ID IVar8;
//   uint local_1d8;
//   uint local_1d4;
//   ID local_1b8;
//   long local_128;
//   uint local_ec;
//   bool local_b9;
//   ID local_b8;
//   long local_68;
//
//   if ((_probeAndRestoreForestBridge_sIsProbingForestBridge & 1) == 0) {
//     _probeAndRestoreForestBridge_sIsProbingForestBridge = 1;
//     IVar3 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//     IVar4 = AntForestManager::jsBridge(IVar3);
//     local_ec = 0;
//     if (IVar4 != 0) {
//       IVar5 = AntForestManager::jsBridge(IVar3);
//       local_ec = _isForestBridgeAlive();
//       local_ec = local_ec ^ 1;
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar4);
//     if ((local_ec & 1) != 0) {
//       AntForestManager::setJsBridge_(IVar3,0);
//       AntForestManager::recordStage_(IVar3,0x128cd8);
//     }
//     lVar6 = _findAnyForestController();
//     if (lVar6 != 0) {
//       lVar7 = _forestBridgeFromController(lVar6);
//       if (lVar7 == 0) {
//         local_128 = _rewardBridgeFromController(lVar6);
//         local_68 = local_128;
//       }
//       else {
//         local_128 = lVar7;
//       }
//       IVar4 = (*(code *)PTR__objc_retain_00124190)(local_128);
//       if (lVar7 == 0) {
//         (*(code *)PTR__objc_release_00124188)(local_68);
//       }
//       (*(code *)PTR__objc_release_00124188)(lVar7);
//       bVar1 = false;
//       if (IVar4 != 0) {
//         IVar5 = AntForestManager::jsBridge(IVar3);
//         bVar1 = IVar5 == 0;
//         (*(code *)PTR__objc_release_00124188)(IVar5);
//       }
//       if (bVar1) {
//         AntForestManager::setJsBridge_(IVar3,IVar4);
//         AntForestManager::recordStage_(IVar3,0x128cf8);
//       }
//       IVar4 = AntForestManager::rewardTaskBridge(IVar3);
//       bVar1 = false;
//       if (IVar4 != 0) {
//         IVar5 = AntForestManager::rewardTaskBridge(IVar3);
//         IVar8 = AntForestManager::jsBridge(IVar3);
//         bVar1 = IVar5 != IVar8;
//         (*(code *)PTR__objc_release_00124188)(IVar8);
//         (*(code *)PTR__objc_release_00124188)(IVar5);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//       if (bVar1) {
//         IVar4 = AntForestManager::rewardTaskBridge(IVar3);
//         IVar5 = AntForestManager::effectiveUrlForBridge_(IVar3,IVar4);
//         (*(code *)PTR__objc_release_00124188)(IVar4);
//         IVar4 = objc_stub::length(IVar5);
//         if (IVar4 == 0) {
//           local_1b8 = 0;
//         }
//         else {
//           local_1b8 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,IVar5);
//           local_b8 = local_1b8;
//         }
//         local_b9 = IVar4 != 0;
//         lVar7 = (*(code *)PTR__objc_retain_00124190)(local_1b8);
//         if (local_b9) {
//           (*(code *)PTR__objc_release_00124188)(local_b8);
//         }
//         IVar4 = AntForestManager::rewardTaskBridge(IVar3);
//         uVar2 = _isForestBridgeAlive();
//         local_1d4 = 1;
//         if ((uVar2 & 1) != 0) {
//           local_1d8 = 0;
//           if (lVar7 != 0) {
//             local_1d8 = _isPkOrChallengeURL(lVar7);
//           }
//           local_1d4 = local_1d8;
//         }
//         (*(code *)PTR__objc_release_00124188)(IVar4);
//         if ((local_1d4 & 1) != 0) {
//           IVar4 = AntForestManager::jsBridge(IVar3);
//           AntForestManager::setRewardTaskBridge_(IVar3,IVar4);
//           (*(code *)PTR__objc_release_00124188)(IVar4);
//         }
//       }
//       IVar4 = AntForestManager::rewardTaskBridge(IVar3);
//       bVar1 = false;
//       if (IVar4 == 0) {
//         IVar5 = AntForestManager::jsBridge(IVar3);
//         bVar1 = IVar5 != 0;
//         (*(code *)PTR__objc_release_00124188)(IVar5);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//       if (bVar1) {
//         IVar4 = AntForestManager::jsBridge(IVar3);
//         AntForestManager::setRewardTaskBridge_(IVar3,IVar4);
//         (*(code *)PTR__objc_release_00124188)(IVar4);
//       }
//       IVar3 = AntForestManager::rewardTaskBridge(IVar3);
//       (*(code *)PTR__objc_release_00124188)();
//       if (IVar3 == 0) {
//         _startSilentRewardContext(lVar6);
//       }
//     }
//     _probeAndRestoreForestBridge_sIsProbingForestBridge = 0;
//   }
//   return;
// }
//
void afp33_c_0x392c8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x39bb8 | isForestBridgeAlive ----
// evidence: capture/decompiled-arm64/c-functions/00039bb8___isForestBridgeAlive.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isForestBridgeAlive(ID param_1)
//
// {
//   bool bVar1;
//   uint uVar2;
//   ID IVar3;
//   byte local_11;
//
//   if (param_1 == 0) {
//     local_11 = 0;
//     goto LAB_00039dac;
//   }
//   uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_contentView_0013f7e8);
//   if ((uVar2 & 1) != 0) {
//     IVar3 = _objc_msgSend(param_1,PTR_s_contentView_0013f7e8);
//     if (IVar3 == 0) {
//       local_11 = 0;
//       bVar1 = true;
//     }
//     else {
//       uVar2 = _objc_opt_respondsToSelector(IVar3,PTR_s_webView_00141650);
//       if ((uVar2 & 1) != 0) {
//         IVar3 = _objc_msgSend(IVar3,PTR_s_webView_00141650);
//         if (IVar3 == 0) {
//           local_11 = 0;
//         }
//         bVar1 = true;
//         if (IVar3 == 0) goto LAB_00039d30;
//       }
//       bVar1 = false;
//     }
// LAB_00039d30:
//     if (bVar1) goto LAB_00039dac;
//   }
//   local_11 = 1;
// LAB_00039dac:
//   return local_11 & 1;
// }
//
void afp33_c_0x39bb8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x39dd4 | findAnyForestController ----
// evidence: capture/decompiled-arm64/c-functions/00039dd4___findAnyForestController.c
//
// /* WARNING: Function: _objc_loadWeakRetained replaced with injection: _objc_load_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
// /* WARNING: Restarted to delay deadcode elimination for space: stack */
//
// ID _findAnyForestController(void)
//
// {
//   bool bVar1;
//   uint uVar2;
//   ulong uVar3;
//   ID IVar4;
//   ID IVar5;
//   ID IVar6;
//   long lVar7;
//   ID IVar8;
//   undefined8 uVar9;
//   long lVar10;
//   ID local_240;
//   ulong local_220;
//   ulong local_218;
//   ID local_1e0;
//   uint local_1b8;
//   ID local_1b0;
//   bool local_189;
//   ID local_188;
//   undefined1 auStack_160 [8];
//   long local_158;
//   long *local_150;
//   ID local_120;
//   ID local_118;
//   bool local_109;
//   ID local_108;
//   long local_100;
//   ID local_f8;
//   byte local_e9;
//   ID local_e8;
//   ID local_e0;
//   int local_d8;
//   bool local_d1;
//   ID local_d0;
//   byte local_c1;
//   ID local_c0;
//   long local_b8;
//   ID local_b0;
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   IVar4 = _currentForestHomeController;
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   (*(code *)PTR__objc_release_00124188)();
//   IVar5 = _currentForestHomeController;
//   if (IVar4 != 0) {
//     uVar3 = _objc_opt_respondsToSelector(_currentForestHomeController,PTR_s_url_00140e80);
//     local_c1 = 0;
//     local_d1 = false;
//     bVar1 = (uVar3 & 1) == 0;
//     if (bVar1) {
//       local_1b0 = 0;
//     }
//     else {
//       local_c0 = _currentForestHomeController;
//       local_c1 = 1;
//       local_1b0 = _objc_msgSend(_currentForestHomeController,PTR_s_url_00140e80);
//       local_d0 = local_1b0;
//     }
//     local_d1 = !bVar1;
//     local_b8 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
//     if ((local_d1 & 1U) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_d0);
//     }
//     if ((local_c1 & 1) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_c0);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//     if ((local_b8 == 0) || (uVar3 = _isSelfForestHomeURL(local_b8), (uVar3 & 1) != 0)) {
//       local_b0 = _currentForestHomeController;
//       local_d8 = 1;
//     }
//     else {
//       local_d8 = 0;
//     }
//     local_b8 = 0;
//     if (local_d8 != 0) goto LAB_0003a80c;
//   }
//   local_e0 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//   IVar4 = AntForestManager::jsBridge(local_e0);
//   local_e9 = 0;
//   local_1b8 = 0;
//   if (IVar4 != 0) {
//     local_e8 = objc_stub::jsBridge(local_e0);
//     local_e9 = 1;
//     local_1b8 = _isForestBridgeAlive();
//   }
//   if ((local_e9 & 1) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_e8);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   if ((local_1b8 & 1) == 0) {
// LAB_0003a248:
//     local_118 = 0;
//     IVar4 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
//     uVar2 = _objc_opt_respondsToSelector(IVar4,PTR_s_windows_00140f48);
//     (*(code *)PTR__objc_release_00124188)(IVar4);
//     if ((uVar2 & 1) != 0) {
//       IVar5 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
//       IVar6 = UIApplication::windows(IVar5);
//       IVar4 = local_118;
//       local_118 = IVar6;
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//     }
//     _memset(auStack_160,0,0x40);
//     IVar4 = (*(code *)PTR__objc_retain_00124190)(local_118);
//     local_218 = objc_stub::countByEnumeratingWithState_objects_count_
//                           (IVar4,auStack_160,auStack_a8,0x10);
//     if (local_218 != 0) {
//       lVar10 = *local_150;
//       local_220 = 0;
//       do {
//         do {
//           if (*local_150 - lVar10 != 0) {
//             _objc_enumerationMutation(*local_150 - lVar10,IVar4);
//           }
//           local_120 = *(ID *)(local_158 + local_220 * 8);
//           IVar5 = objc_stub::rootViewController(local_120);
//           if (IVar5 == 0) {
//             local_d8 = 3;
//           }
//           else {
//             IVar5 = NSMutableArray::arrayWithObject_
//                               ((ID)PTR__OBJC_CLASS___NSMutableArray_00141730,IVar5);
//             do {
//               IVar6 = NSMutableArray::count(IVar5);
//               if (IVar6 == 0) {
//                 local_d8 = 0;
//                 break;
//               }
//               IVar6 = NSMutableArray::firstObject(IVar5);
//               NSMutableArray::removeObjectAtIndex_(IVar5,0);
//               if (IVar6 == 0) {
//                 local_d8 = 4;
//               }
//               else {
//                 uVar3 = _objc_opt_respondsToSelector(IVar6,PTR_s_url_00140e80);
//                 local_189 = (uVar3 & 1) == 0;
//                 if (local_189) {
//                   local_240 = 0;
//                 }
//                 else {
//                   local_240 = NSMutableArray::url(IVar6,PTR_s_url_00140e80);
//                   local_188 = local_240;
//                 }
//                 local_189 = !local_189;
//                 lVar7 = (*(code *)PTR__objc_retain_00124190)(local_240);
//                 if (local_189) {
//                   (*(code *)PTR__objc_release_00124188)(local_188);
//                 }
//                 if ((lVar7 == 0) || (uVar3 = _isSelfForestHomeURL(lVar7), (uVar3 & 1) == 0)) {
//                   IVar8 = NSMutableArray::presentedViewController(IVar6);
//                   (*(code *)PTR__objc_release_00124188)();
//                   if (IVar8 != 0) {
//                     IVar8 = NSMutableArray::presentedViewController(IVar6);
//                     NSMutableArray::addObject_(IVar5);
//                     (*(code *)PTR__objc_release_00124188)(IVar8);
//                   }
//                   uVar9 = _objc_opt_class(PTR__OBJC_CLASS___UINavigationController_001417f8);
//                   uVar3 = _objc_opt_isKindOfClass(IVar6,uVar9);
//                   if ((uVar3 & 1) != 0) {
//                     IVar8 = NSMutableArray::viewControllers(IVar6);
//                     NSMutableArray::addObjectsFromArray_(IVar5);
//                     (*(code *)PTR__objc_release_00124188)(IVar8);
//                   }
//                   uVar9 = _objc_opt_class(PTR__OBJC_CLASS___UITabBarController_00141898);
//                   uVar3 = _objc_opt_isKindOfClass(IVar6,uVar9);
//                   if ((uVar3 & 1) != 0) {
//                     IVar8 = NSMutableArray::viewControllers(IVar6);
//                     NSMutableArray::addObjectsFromArray_(IVar5);
//                     (*(code *)PTR__objc_release_00124188)(IVar8);
//                   }
//                   IVar6 = NSMutableArray::childViewControllers(IVar6);
//                   NSMutableArray::addObjectsFromArray_(IVar5);
//                   (*(code *)PTR__objc_release_00124188)(IVar6);
//                   local_d8 = 0;
//                 }
//                 else {
//                   local_b0 = (*(code *)PTR__objc_retain_00124190)(IVar6);
//                   local_d8 = 1;
//                 }
//               }
//             } while ((local_d8 == 0) || (local_d8 == 4));
//           }
//           if ((local_d8 != 0) && (local_d8 != 3)) goto LAB_0003a7b4;
//           local_220 = local_220 + 1;
//         } while (local_220 < local_218);
//         local_218 = objc_stub::countByEnumeratingWithState_objects_count_
//                               (IVar4,auStack_160,auStack_a8,0x10);
//         local_220 = 0;
//       } while (local_218 != 0);
//     }
//     local_d8 = 0;
// LAB_0003a7b4:
//     (*(code *)PTR__objc_release_00124188)(IVar4);
//     if (local_d8 == 0) {
//       local_b0 = 0;
//       local_d8 = 1;
//     }
//     local_118 = 0;
//   }
//   else {
//     IVar4 = objc_stub::jsBridge(local_e0);
//     local_f8 = _forestControllerForBridge();
//     (*(code *)PTR__objc_release_00124188)(IVar4);
//     if (local_f8 == 0) {
// LAB_0003a21c:
//       local_d8 = 0;
//     }
//     else {
//       uVar3 = _objc_opt_respondsToSelector(local_f8,PTR_s_url_00140e80);
//       local_109 = false;
//       bVar1 = (uVar3 & 1) == 0;
//       if (bVar1) {
//         local_1e0 = 0;
//       }
//       else {
//         local_1e0 = _objc_msgSend(local_f8,PTR_s_url_00140e80);
//         local_108 = local_1e0;
//       }
//       local_109 = !bVar1;
//       local_100 = (*(code *)PTR__objc_retain_00124190)(local_1e0);
//       if ((local_109 & 1U) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_108);
//       }
//       if ((local_100 == 0) || (uVar3 = _isSelfForestHomeURL(local_100), (uVar3 & 1) != 0)) {
//         local_b0 = (*(code *)PTR__objc_retain_00124190)(local_f8);
//         local_d8 = 1;
//       }
//       else {
//         local_d8 = 0;
//       }
//       local_100 = 0;
//       if (local_d8 == 0) goto LAB_0003a21c;
//     }
//     local_f8 = 0;
//     if (local_d8 == 0) goto LAB_0003a248;
//   }
//   local_e0 = 0;
// LAB_0003a80c:
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_b0;
// }
//
void afp33_c_0x39dd4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3a84c | forestBridgeFromController ----
// evidence: capture/decompiled-arm64/c-functions/0003a84c___forestBridgeFromController.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined8 _forestBridgeFromController(ID param_1)
//
// {
//   ID IVar1;
//   ulong uVar2;
//   ID self;
//   SEL op;
//   ID IVar3;
//   undefined8 uVar4;
//   long lVar5;
//   long lVar6;
//   ulong local_370;
//   ulong local_368;
//   ulong local_330;
//   ulong local_328;
//   ulong local_2f0;
//   ulong local_2e8;
//   undefined1 auStack_2b0 [8];
//   long local_2a8;
//   long *local_2a0;
//   undefined8 local_270;
//   undefined1 auStack_268 [8];
//   long local_260;
//   long *local_258;
//   ID local_228;
//   ID local_220;
//   SEL local_218;
//   undefined1 auStack_210 [8];
//   long local_208;
//   long *local_200;
//   undefined8 local_1d0;
//   ID local_1c8;
//   int local_1bc;
//   ID local_1b8;
//   undefined8 local_1b0;
//   undefined1 auStack_1a8 [128];
//   undefined1 auStack_128 [128];
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   if (param_1 == 0) {
//     local_1b0 = 0;
//     local_1bc = 1;
//   }
//   else {
//     local_1b8 = param_1;
//     local_1c8 = NSMutableArray::arrayWithObject_
//                           ((ID)PTR__OBJC_CLASS___NSMutableArray_00141730,param_1);
//     _memset(auStack_210,0,0x40);
//     IVar1 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139190);
//     local_2e8 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                           (IVar1,auStack_210,auStack_a8,0x10);
//     if (local_2e8 != 0) {
//       lVar5 = *local_200;
//       local_2f0 = 0;
//       do {
//         do {
//           if (*local_200 - lVar5 != 0) {
//             _objc_enumerationMutation(*local_200 - lVar5,IVar1);
//           }
//           local_1d0 = *(undefined8 *)(local_208 + local_2f0 * 8);
//           local_218 = (SEL)_NSSelectorFromString(local_1d0);
//           uVar2 = _objc_opt_respondsToSelector(local_1b8,local_218);
//           if ((uVar2 & 1) != 0) {
//             local_220 = _objc_msgSend(local_1b8,local_218);
//             if (local_220 != 0) {
//               objc_stub::addObject_(local_1c8,local_220);
//             }
//             local_220 = 0;
//           }
//           local_2f0 = local_2f0 + 1;
//         } while (local_2f0 < local_2e8);
//         local_2e8 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                               (IVar1,auStack_210,auStack_a8,0x10);
//         local_2f0 = 0;
//       } while (local_2e8 != 0);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar1);
//     _memset(auStack_268,0,0x40);
//     IVar1 = (*(code *)PTR__objc_retain_00124190)(local_1c8);
//     local_328 = objc_stub::countByEnumeratingWithState_objects_count_
//                           (IVar1,auStack_268,auStack_128,0x10);
//     if (local_328 != 0) {
//       lVar5 = *local_258;
//       local_330 = 0;
//       do {
//         do {
//           if (*local_258 - lVar5 != 0) {
//             _objc_enumerationMutation(*local_258 - lVar5,IVar1);
//           }
//           local_228 = *(ID *)(local_260 + local_330 * 8);
//           _memset(auStack_2b0,0,0x40);
//           self = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001391a8);
//           local_368 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                 (self,auStack_2b0,auStack_1a8,0x10);
//           if (local_368 != 0) {
//             lVar6 = *local_2a0;
//             local_370 = 0;
//             do {
//               do {
//                 if (*local_2a0 - lVar6 != 0) {
//                   _objc_enumerationMutation(*local_2a0 - lVar6,self);
//                 }
//                 local_270 = *(undefined8 *)(local_2a8 + local_370 * 8);
//                 op = (SEL)_NSSelectorFromString(local_270);
//                 uVar2 = _objc_opt_respondsToSelector(local_228,op);
//                 if ((uVar2 & 1) != 0) {
//                   IVar3 = _objc_msgSend(local_228,op);
//                   uVar4 = _NSClassFromString(&cf_PSDJsBridge);
//                   uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
//                   if (((uVar2 & 1) == 0) || (uVar2 = _isForestBridgeAlive(IVar3), (uVar2 & 1) == 0))
//                   {
//                     local_1bc = 0;
//                   }
//                   else {
//                     local_1b0 = (*(code *)PTR__objc_retain_00124190)(IVar3);
//                     local_1bc = 1;
//                   }
//                   if (local_1bc != 0) goto LAB_0003aca8;
//                 }
//                 local_370 = local_370 + 1;
//               } while (local_370 < local_368);
//               local_368 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                     (self,auStack_2b0,auStack_1a8,0x10);
//               local_370 = 0;
//             } while (local_368 != 0);
//           }
//           local_1bc = 0;
// LAB_0003aca8:
//           (*(code *)PTR__objc_release_00124188)(self);
//           if (local_1bc != 0) goto LAB_0003ad24;
//           local_330 = local_330 + 1;
//         } while (local_330 < local_328);
//         local_328 = objc_stub::countByEnumeratingWithState_objects_count_
//                               (IVar1,auStack_268,auStack_128,0x10);
//         local_330 = 0;
//       } while (local_328 != 0);
//     }
//     local_1bc = 0;
// LAB_0003ad24:
//     (*(code *)PTR__objc_release_00124188)(IVar1);
//     if (local_1bc == 0) {
//       local_1b0 = 0;
//       local_1bc = 1;
//     }
//     local_1c8 = 0;
//   }
//   local_1b8 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_1b0;
// }
//
void afp33_c_0x3a84c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3adac | rewardBridgeFromController ----
// evidence: capture/decompiled-arm64/c-functions/0003adac___rewardBridgeFromController.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined8 _rewardBridgeFromController(ID param_1)
//
// {
//   ID IVar1;
//   ulong uVar2;
//   ID self;
//   SEL op;
//   ID IVar3;
//   long lVar4;
//   long lVar5;
//   ulong local_370;
//   ulong local_368;
//   ulong local_330;
//   ulong local_328;
//   ulong local_2f0;
//   ulong local_2e8;
//   undefined1 auStack_2b0 [8];
//   long local_2a8;
//   long *local_2a0;
//   undefined8 local_270;
//   undefined1 auStack_268 [8];
//   long local_260;
//   long *local_258;
//   ID local_228;
//   ID local_220;
//   SEL local_218;
//   undefined1 auStack_210 [8];
//   long local_208;
//   long *local_200;
//   undefined8 local_1d0;
//   ID local_1c8;
//   int local_1bc;
//   ID local_1b8;
//   undefined8 local_1b0;
//   undefined1 auStack_1a8 [128];
//   undefined1 auStack_128 [128];
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   if (param_1 == 0) {
//     local_1b0 = 0;
//     local_1bc = 1;
//   }
//   else {
//     local_1b8 = param_1;
//     local_1c8 = NSMutableArray::arrayWithObject_
//                           ((ID)PTR__OBJC_CLASS___NSMutableArray_00141730,param_1);
//     _memset(auStack_210,0,0x40);
//     IVar1 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001391c0);
//     local_2e8 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                           (IVar1,auStack_210,auStack_a8,0x10);
//     if (local_2e8 != 0) {
//       lVar4 = *local_200;
//       local_2f0 = 0;
//       do {
//         do {
//           if (*local_200 - lVar4 != 0) {
//             _objc_enumerationMutation(*local_200 - lVar4,IVar1);
//           }
//           local_1d0 = *(undefined8 *)(local_208 + local_2f0 * 8);
//           local_218 = (SEL)_NSSelectorFromString(local_1d0);
//           uVar2 = _objc_opt_respondsToSelector(local_1b8,local_218);
//           if ((uVar2 & 1) != 0) {
//             local_220 = _objc_msgSend(local_1b8,local_218);
//             if (local_220 != 0) {
//               objc_stub::addObject_(local_1c8,local_220);
//             }
//             local_220 = 0;
//           }
//           local_2f0 = local_2f0 + 1;
//         } while (local_2f0 < local_2e8);
//         local_2e8 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                               (IVar1,auStack_210,auStack_a8,0x10);
//         local_2f0 = 0;
//       } while (local_2e8 != 0);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar1);
//     _memset(auStack_268,0,0x40);
//     IVar1 = (*(code *)PTR__objc_retain_00124190)(local_1c8);
//     local_328 = objc_stub::countByEnumeratingWithState_objects_count_
//                           (IVar1,auStack_268,auStack_128,0x10);
//     if (local_328 != 0) {
//       lVar4 = *local_258;
//       local_330 = 0;
//       do {
//         do {
//           if (*local_258 - lVar4 != 0) {
//             _objc_enumerationMutation(*local_258 - lVar4,IVar1);
//           }
//           local_228 = *(ID *)(local_260 + local_330 * 8);
//           _memset(auStack_2b0,0,0x40);
//           self = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001391d8);
//           local_368 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                 (self,auStack_2b0,auStack_1a8,0x10);
//           if (local_368 != 0) {
//             lVar5 = *local_2a0;
//             local_370 = 0;
//             do {
//               do {
//                 if (*local_2a0 - lVar5 != 0) {
//                   _objc_enumerationMutation(*local_2a0 - lVar5,self);
//                 }
//                 local_270 = *(undefined8 *)(local_2a8 + local_370 * 8);
//                 op = (SEL)_NSSelectorFromString(local_270);
//                 uVar2 = _objc_opt_respondsToSelector(local_228,op);
//                 if ((uVar2 & 1) != 0) {
//                   IVar3 = _objc_msgSend(local_228,op);
//                   if ((IVar3 == 0) ||
//                      (uVar2 = _objc_opt_respondsToSelector
//                                         (IVar3,PTR_s__doFlushMessageQueue_url__0013f460),
//                      (uVar2 & 1) == 0)) {
//                     local_1bc = 0;
//                   }
//                   else {
//                     local_1b0 = (*(code *)PTR__objc_retain_00124190)(IVar3);
//                     local_1bc = 1;
//                   }
//                   if (local_1bc != 0) goto LAB_0003b1f0;
//                 }
//                 local_370 = local_370 + 1;
//               } while (local_370 < local_368);
//               local_368 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                     (self,auStack_2b0,auStack_1a8,0x10);
//               local_370 = 0;
//             } while (local_368 != 0);
//           }
//           local_1bc = 0;
// LAB_0003b1f0:
//           (*(code *)PTR__objc_release_00124188)(self);
//           if (local_1bc != 0) goto LAB_0003b26c;
//           local_330 = local_330 + 1;
//         } while (local_330 < local_328);
//         local_328 = objc_stub::countByEnumeratingWithState_objects_count_
//                               (IVar1,auStack_268,auStack_128,0x10);
//         local_330 = 0;
//       } while (local_328 != 0);
//     }
//     local_1bc = 0;
// LAB_0003b26c:
//     (*(code *)PTR__objc_release_00124188)(IVar1);
//     if (local_1bc == 0) {
//       local_1b0 = 0;
//       local_1bc = 1;
//     }
//     local_1c8 = 0;
//   }
//   local_1b8 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_1b0;
// }
//
void afp33_c_0x3adac(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3b2f4 | isPkOrChallengeURL ----
// evidence: capture/decompiled-arm64/c-functions/0003b2f4___isPkOrChallengeURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isPkOrChallengeURL(ID param_1)
//
// {
//   ID IVar1;
//   ID self;
//   byte local_34;
//   byte local_11;
//
//   if (param_1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::absoluteString(param_1);
//     self = objc_stub::lowercaseString(IVar1);
//     (*(code *)PTR__objc_release_00124188)(IVar1);
//     IVar1 = objc_stub::containsString_(self,&cf_pvphome);
//     local_34 = 1;
//     if ((IVar1 & 1) == 0) {
//       IVar1 = objc_stub::containsString_(self,&cf_pvprecord);
//       local_34 = 1;
//       if ((IVar1 & 1) == 0) {
//         IVar1 = objc_stub::containsString_(self,&cf_pkcontest);
//         local_34 = 1;
//         if ((IVar1 & 1) == 0) {
//           IVar1 = objc_stub::containsString_(self,&cf_pkfind);
//           local_34 = 1;
//           if ((IVar1 & 1) == 0) {
//             IVar1 = objc_stub::containsString_(self,&cf_pkrank);
//             local_34 = 1;
//             if ((IVar1 & 1) == 0) {
//               IVar1 = objc_stub::containsString_(self,&cf_challenge);
//               local_34 = 1;
//               if ((IVar1 & 1) == 0) {
//                 IVar1 = objc_stub::containsString_(self,&cf_arena);
//                 local_34 = (byte)IVar1;
//               }
//             }
//           }
//         }
//       }
//     }
//     local_11 = local_34 & 1;
//   }
//   return local_11;
// }
//
void afp33_c_0x3b2f4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3b4b4 | startSilentRewardContext ----
// evidence: capture/decompiled-arm64/c-functions/0003b4b4___startSilentRewardContext.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
//
// void _startSilentRewardContext(ID param_1)
//
// {
//   bool bVar1;
//   bool bVar2;
//   undefined *puVar3;
//   bool bVar4;
//   ID IVar5;
//   ulong uVar6;
//   ID IVar7;
//   ID IVar8;
//   dispatch_time_t dVar9;
//   long lVar10;
//   byte local_268;
//   byte local_264;
//   ID local_260;
//   ID local_250;
//   ID local_240;
//   ulong local_220;
//   ulong local_218;
//   undefined *local_1e8;
//   undefined4 local_1e0;
//   undefined4 local_1dc;
//   code *local_1d8;
//   undefined *local_1d0;
//   undefined8 local_1c8;
//   byte local_1b9;
//   undefined8 local_1b8;
//   byte local_1a9;
//   undefined8 local_1a8;
//   byte local_199;
//   undefined8 local_198;
//   byte local_189;
//   undefined8 local_188;
//   byte local_179;
//   undefined8 local_178;
//   byte local_169;
//   undefined8 local_168;
//   byte local_15a;
//   byte local_159;
//   ID local_158;
//   byte local_149;
//   ID local_148;
//   ID local_140;
//   bool local_131;
//   ID local_130;
//   long local_128;
//   SEL local_120;
//   SEL local_118;
//   undefined1 auStack_110 [8];
//   long local_108;
//   long *local_100;
//   undefined8 local_d0;
//   ID local_c8;
//   undefined4 local_bc;
//   ID local_b8;
//   ID local_b0;
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_b0 = param_1;
//   local_b8 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//   bVar4 = AntForestManager::enableAutoRewardTasks(local_b8);
//   if ((bVar4 & 1) == 0) {
//     local_bc = 1;
//   }
//   else {
//     IVar5 = objc_stub::rewardTaskBridge(local_b8);
//     (*(code *)PTR__objc_release_00124188)();
//     if (IVar5 == 0) {
//       local_c8 = 0;
//       _memset(auStack_110,0,0x40);
//       IVar5 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001391f0);
//       local_218 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                             (IVar5,auStack_110,auStack_a8,0x10);
//       if (local_218 != 0) {
//         lVar10 = *local_100;
//         local_220 = 0;
//         do {
//           do {
//             if (*local_100 - lVar10 != 0) {
//               _objc_enumerationMutation(*local_100 - lVar10,IVar5);
//             }
//             local_d0 = *(undefined8 *)(local_108 + local_220 * 8);
//             local_118 = (SEL)_NSSelectorFromString(local_d0);
//             uVar6 = _objc_opt_respondsToSelector(local_b0,local_118);
//             if ((uVar6 & 1) != 0) {
//               IVar7 = _objc_msgSend(local_b0,local_118);
//               IVar8 = local_c8;
//               local_c8 = IVar7;
//               (*(code *)PTR__objc_release_00124188)(IVar8);
//               if (local_c8 != 0) {
//                 local_bc = 2;
//                 goto LAB_0003b6d4;
//               }
//             }
//             local_220 = local_220 + 1;
//           } while (local_220 < local_218);
//           local_218 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                 (IVar5,auStack_110,auStack_a8,0x10);
//           local_220 = 0;
//         } while (local_218 != 0);
//       }
//       local_bc = 0;
// LAB_0003b6d4:
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//       local_120 = (SEL)_NSSelectorFromString(&cf_daemonView);
//       uVar6 = _objc_opt_respondsToSelector(local_c8,local_120);
//       local_131 = false;
//       bVar1 = (uVar6 & 1) == 0;
//       if (bVar1) {
//         local_240 = 0;
//       }
//       else {
//         local_240 = _objc_msgSend(local_c8,local_120);
//         local_130 = local_240;
//       }
//       local_131 = !bVar1;
//       local_128 = (*(code *)PTR__objc_retain_00124190)(local_240);
//       if ((local_131 & 1U) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_130);
//       }
//       IVar5 = _rewardBridgeFromController(local_128);
//       local_149 = 0;
//       local_159 = 0;
//       if (IVar5 == 0) {
//         local_260 = _forestBridgeFromController(local_b0);
//         local_149 = 1;
//         local_148 = local_260;
//         if (local_260 == 0) {
//           local_260 = objc_stub::jsBridge(local_b8);
//           local_159 = 1;
//           local_158 = local_260;
//         }
//         local_250 = local_260;
//       }
//       else {
//         local_250 = IVar5;
//       }
//       local_140 = (*(code *)PTR__objc_retain_00124190)(local_250);
//       if ((local_159 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_158);
//       }
//       if ((local_149 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_148);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//       local_264 = 0;
//       if (local_140 != 0) {
//         uVar6 = _objc_opt_respondsToSelector(local_140,PTR_s_isBridgeReady_00141658);
//         local_268 = 1;
//         if ((uVar6 & 1) != 0) {
//           IVar5 = _objc_msgSend(local_140,PTR_s_isBridgeReady_00141658);
//           local_268 = (byte)IVar5;
//         }
//         local_264 = local_268;
//       }
//       local_15a = local_264 & 1;
//       local_169 = 0;
//       bVar1 = local_b0 != 0;
//       if (bVar1) {
//         _objc_opt_class(local_b0);
//         local_168 = _NSStringFromClass();
//       }
//       local_179 = 0;
//       bVar2 = local_c8 != 0;
//       local_169 = bVar1;
//       if (bVar2) {
//         _objc_opt_class(local_c8);
//         local_178 = _NSStringFromClass();
//       }
//       local_189 = 0;
//       bVar1 = local_128 != 0;
//       local_179 = bVar2;
//       if (bVar1) {
//         _objc_opt_class(local_128);
//         local_188 = _NSStringFromClass();
//       }
//       local_199 = 0;
//       bVar2 = local_140 != 0;
//       local_189 = bVar1;
//       if (bVar2) {
//         _objc_opt_class(local_140);
//         local_198 = _NSStringFromClass();
//       }
//       local_199 = bVar2;
//       _NSLog(&
//              cf__AntForestPort__RewardSessionProbe_controller___session___daemon___bridge___ready__d
//             );
//       if ((local_199 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_198);
//       }
//       if ((local_189 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_188);
//       }
//       if ((local_179 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_178);
//       }
//       if ((local_169 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_168);
//       }
//       IVar5 = local_b8;
//       puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
//       local_1a9 = 0;
//       bVar1 = local_c8 != 0;
//       if (bVar1) {
//         _objc_opt_class(local_c8);
//         local_1a8 = _NSStringFromClass();
//       }
//       local_1b9 = 0;
//       bVar2 = local_128 != 0;
//       local_1a9 = bVar1;
//       if (bVar2) {
//         _objc_opt_class(local_128);
//         local_1b8 = _NSStringFromClass();
//       }
//       local_1b9 = bVar2;
//       IVar8 = NSString::stringWithFormat_((ID)puVar3,&cf_e);
//       objc_stub::recordStage_(IVar5);
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//       if ((local_1b9 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_1b8);
//       }
//       if ((local_1a9 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_1a8);
//       }
//       if (local_140 != 0) {
//         objc_stub::setRewardTaskBridge_(local_b8,local_140);
//         objc_stub::recordStage_(local_b8,&cf_e);
//         dVar9 = _dispatch_time(0,1000000000);
//         puVar3 = PTR___dispatch_main_q_00124240;
//         local_1e8 = PTR___NSConcreteStackBlock_00124210;
//         local_1e0 = 0xc2000000;
//         local_1dc = 0;
//         local_1d8 = ___startSilentRewardContext_block_invoke;
//         local_1d0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//         local_1c8 = (*(code *)PTR__objc_retain_00124190)(local_b8);
//         _dispatch_after(dVar9,puVar3,&local_1e8);
//         (*(code *)PTR__objc_release_00124188)(puVar3);
//         local_1c8 = 0;
//       }
//       local_140 = 0;
//       local_128 = 0;
//       local_c8 = 0;
//       local_bc = 0;
//     }
//     else {
//       local_bc = 1;
//     }
//   }
//   local_b8 = 0;
//   local_b0 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return;
// }
//
void afp33_c_0x3b4b4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3be80 | isSelfForestHomeURL ----
// evidence: capture/decompiled-arm64/c-functions/0003be80___isSelfForestHomeURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// bool _isSelfForestHomeURL(ID param_1)
//
// {
//   ulong uVar1;
//   cfstringStruct *pcVar2;
//   ID IVar3;
//   ID IVar4;
//   ID self;
//   uint local_64;
//   cfstringStruct *local_60;
//   bool local_11;
//
//   uVar1 = _isForestHomeURL(param_1);
//   if ((uVar1 & 1) == 0) {
//     local_11 = false;
//   }
//   else {
//     pcVar2 = (cfstringStruct *)objc_stub::absoluteString(param_1);
//     if (pcVar2 == (cfstringStruct *)0x0) {
//       local_60 = &cf___;
//     }
//     else {
//       local_60 = pcVar2;
//     }
//     IVar3 = (*(code *)PTR__objc_retain_00124190)(local_60);
//     (*(code *)PTR__objc_release_00124188)(pcVar2);
//     IVar4 = objc_stub::containsString_(IVar3,&cf_userId_);
//     if ((IVar4 & 1) == 0) {
//       local_11 = true;
//     }
//     else {
//       IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//       self = AntForestManager::myUserId(IVar4);
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//       IVar4 = objc_stub::length(self);
//       local_64 = 0;
//       if (IVar4 != 0) {
//         IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_userId___);
//         IVar3 = objc_stub::containsString_(IVar3);
//         local_64 = (uint)IVar3;
//         (*(code *)PTR__objc_release_00124188)(IVar4);
//       }
//       local_11 = (local_64 & 1) != 0;
//     }
//   }
//   return local_11;
// }
//
void afp33_c_0x3be80(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3c0dc | forestControllerForBridge ----
// evidence: capture/decompiled-arm64/c-functions/0003c0dc___forestControllerForBridge.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// ID _forestControllerForBridge(ID param_1)
//
// {
//   bool bVar1;
//   ulong uVar2;
//   ID self;
//   SEL op;
//   long lVar3;
//   ulong local_160;
//   ulong local_158;
//   ID local_130;
//   undefined1 auStack_118 [8];
//   long local_110;
//   long *local_108;
//   undefined8 local_d8;
//   bool local_c9;
//   ID local_c8;
//   ID local_c0;
//   ID local_b8;
//   ID local_b0;
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_b8 = param_1;
//   uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_contentView_0013f7e8);
//   local_c9 = false;
//   bVar1 = (uVar2 & 1) == 0;
//   if (bVar1) {
//     local_130 = 0;
//   }
//   else {
//     local_130 = _objc_msgSend(local_b8,PTR_s_contentView_0013f7e8);
//     local_c8 = local_130;
//   }
//   local_c9 = !bVar1;
//   local_c0 = (*(code *)PTR__objc_retain_00124190)(local_130);
//   if ((local_c9 & 1U) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_c8);
//   }
//   _memset(auStack_118,0,0x40);
//   self = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139178);
//   local_158 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                         (self,auStack_118,auStack_a8,0x10);
//   if (local_158 != 0) {
//     lVar3 = *local_108;
//     local_160 = 0;
//     do {
//       do {
//         if (*local_108 - lVar3 != 0) {
//           _objc_enumerationMutation(*local_108 - lVar3,self);
//         }
//         local_d8 = *(undefined8 *)(local_110 + local_160 * 8);
//         op = (SEL)_NSSelectorFromString(local_d8);
//         uVar2 = _objc_opt_respondsToSelector(local_c0,op);
//         if ((uVar2 & 1) != 0) {
//           local_b0 = _objc_msgSend(local_c0,op);
//           bVar1 = true;
//           goto LAB_0003c2fc;
//         }
//         local_160 = local_160 + 1;
//       } while (local_160 < local_158);
//       local_158 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                             (self,auStack_118,auStack_a8,0x10);
//       local_160 = 0;
//     } while (local_158 != 0);
//   }
//   bVar1 = false;
// LAB_0003c2fc:
//   (*(code *)PTR__objc_release_00124188)(self);
//   if (!bVar1) {
//     local_b0 = 0;
//   }
//   local_c0 = 0;
//   local_b8 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_b0;
// }
//
void afp33_c_0x3c0dc(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3c384 | isForestHomeURL ----
// evidence: capture/decompiled-arm64/c-functions/0003c384___isForestHomeURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isForestHomeURL(ID param_1)
//
// {
//   ulong uVar1;
//   ID IVar2;
//   cfstringStruct *pcVar3;
//   ID self;
//   byte local_58;
//   byte local_54;
//   cfstringStruct *local_50;
//
//   if (param_1 == 0) {
//     return 0;
//   }
//   uVar1 = _isEnergyRainURL(param_1);
//   if ((uVar1 & 1) != 0) {
//     return 0;
//   }
//   IVar2 = objc_stub::absoluteString(param_1);
//   pcVar3 = (cfstringStruct *)objc_stub::lowercaseString(IVar2);
//   if (pcVar3 == (cfstringStruct *)0x0) {
//     local_50 = &cf___;
//   }
//   else {
//     local_50 = pcVar3;
//   }
//   self = (*(code *)PTR__objc_retain_00124190)(local_50);
//   (*(code *)PTR__objc_release_00124188)(pcVar3);
//   (*(code *)PTR__objc_release_00124188)(IVar2);
//   IVar2 = objc_stub::containsString_(self,&cf_exchange_html);
//   if ((((IVar2 & 1) != 0) ||
//       (IVar2 = objc_stub::containsString_(self,&cf_listrank_html), (IVar2 & 1) != 0)) ||
//      (IVar2 = objc_stub::containsString_(self,&cf_cert_html), (IVar2 & 1) != 0)) {
//     return 0;
//   }
//   IVar2 = objc_stub::containsString_(self,&cf_pk);
//   if ((((IVar2 & 1) != 0) ||
//       (IVar2 = objc_stub::containsString_(self,&cf_challenge), (IVar2 & 1) != 0)) ||
//      ((IVar2 = objc_stub::containsString_(self,&cf_pvp), (IVar2 & 1) != 0 ||
//       ((IVar2 = objc_stub::containsString_(self,&cf_arena), (IVar2 & 1) != 0 ||
//        (IVar2 = objc_stub::containsString_(self,&cf_rank), (IVar2 & 1) != 0)))))) {
//     return 0;
//   }
//   IVar2 = objc_stub::containsString_(self,&cf_180020010001247580);
//   if ((IVar2 & 1) != 0) {
//     IVar2 = objc_stub::containsString_(self,&cf_home_html);
//     local_54 = 1;
//     if ((IVar2 & 1) != 0) goto LAB_0003c620;
//   }
//   IVar2 = objc_stub::containsString_(self,&cf_60000002);
//   local_58 = 0;
//   if ((IVar2 & 1) != 0) {
//     IVar2 = objc_stub::containsString_(self,&cf_home_html);
//     local_58 = (byte)IVar2;
//   }
//   local_54 = local_58;
// LAB_0003c620:
//   return local_54 & 1;
// }
//
void afp33_c_0x3c384(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3c66c | isEnergyRainURL ----
// evidence: capture/decompiled-arm64/c-functions/0003c66c___isEnergyRainURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// undefined4 _isEnergyRainURL(undefined8 param_1)
//
// {
//   undefined4 uVar1;
//
//   uVar1 = _isEnergyRain(param_1,0);
//   return uVar1;
// }
//
void afp33_c_0x3c66c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3c6c4 | isEnergyRain ----
// evidence: capture/decompiled-arm64/c-functions/0003c6c4___isEnergyRain.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isEnergyRain(ID param_1,ID param_2)
//
// {
//   bool bVar1;
//   bool bVar2;
//   ID IVar3;
//   SEL op;
//   ulong uVar4;
//   undefined8 uVar5;
//   ID IVar6;
//   ID IVar7;
//   long lVar8;
//   ID local_1a0;
//   ulong local_178;
//   ulong local_170;
//   ID local_128;
//   undefined1 auStack_108 [8];
//   long local_100;
//   long *local_f8;
//   undefined8 local_c8;
//   ID local_c0;
//   ID local_b8;
//   byte local_a9;
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_c0 = param_2;
//   local_b8 = param_1;
//   if (param_2 != 0) {
//     _memset(auStack_108,0,0x40);
//     IVar3 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139160);
//     local_170 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                           (IVar3,auStack_108,auStack_a8,0x10);
//     if (local_170 != 0) {
//       lVar8 = *local_f8;
//       local_178 = 0;
//       do {
//         do {
//           if (*local_f8 - lVar8 != 0) {
//             _objc_enumerationMutation(*local_f8 - lVar8,IVar3);
//           }
//           local_c8 = *(undefined8 *)(local_100 + local_178 * 8);
//           op = (SEL)_NSSelectorFromString(local_c8);
//           uVar4 = _objc_opt_respondsToSelector(local_c0,op);
//           if ((uVar4 & 1) != 0) {
//             local_1a0 = _objc_msgSend(local_c0,op);
//             uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//             uVar4 = _objc_opt_isKindOfClass(local_1a0,uVar5);
//             bVar1 = (uVar4 & 1) == 0;
//             if (bVar1) {
//               local_1a0 = objc_stub::description(local_1a0);
//               local_128 = local_1a0;
//             }
//             IVar6 = (*(code *)PTR__objc_retain_00124190)(local_1a0);
//             if (bVar1) {
//               (*(code *)PTR__objc_release_00124188)(local_128);
//             }
//             IVar7 = objc_stub::containsString_(IVar6,&cf_68687791);
//             if ((((IVar7 & 1) == 0) &&
//                 (IVar7 = objc_stub::containsString_(IVar6,&cf_68687130), (IVar7 & 1) == 0)) &&
//                (IVar6 = objc_stub::containsString_(IVar6,&cf__), (IVar6 & 1) == 0)) {
//               bVar1 = false;
//             }
//             else {
//               local_a9 = 1;
//               bVar1 = true;
//             }
//             bVar2 = true;
//             if (bVar1) goto LAB_0003c9ac;
//           }
//           local_178 = local_178 + 1;
//         } while (local_178 < local_170);
//         local_170 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                               (IVar3,auStack_108,auStack_a8,0x10);
//         local_178 = 0;
//       } while (local_170 != 0);
//     }
//     bVar2 = false;
// LAB_0003c9ac:
//     (*(code *)PTR__objc_release_00124188)(IVar3);
//     if (bVar2) goto LAB_0003cb54;
//   }
//   if (local_b8 != 0) {
//     IVar3 = objc_stub::absoluteString(local_b8);
//     IVar6 = objc_stub::lowercaseString(IVar3);
//     (*(code *)PTR__objc_release_00124188)(IVar3);
//     IVar3 = objc_stub::containsString_(IVar6,&cf_energyrain);
//     if ((((((IVar3 & 1) == 0) &&
//           (IVar3 = objc_stub::containsString_(IVar6,&cf_energy_rain), (IVar3 & 1) == 0)) &&
//          ((IVar3 = objc_stub::containsString_(IVar6,&cf_energy_rain), (IVar3 & 1) == 0 &&
//           ((IVar3 = objc_stub::containsString_(IVar6,&cf_68687791), (IVar3 & 1) == 0 &&
//            (IVar3 = objc_stub::containsString_(IVar6,&cf_68687130), (IVar3 & 1) == 0)))))) &&
//         (IVar3 = objc_stub::containsString_(IVar6,&cf__p_c_18031y38qhq8), (IVar3 & 1) == 0)) &&
//        ((IVar3 = objc_stub::containsString_(IVar6,&cf_rain_html), (IVar3 & 1) == 0 &&
//         (IVar3 = objc_stub::containsString_(IVar6,&cf_energyrainhome), (IVar3 & 1) == 0)))) {
//       bVar1 = false;
//     }
//     else {
//       local_a9 = 1;
//       bVar1 = true;
//     }
//     if (bVar1) goto LAB_0003cb54;
//   }
//   local_a9 = 0;
// LAB_0003cb54:
//   local_c0 = 0;
//   local_b8 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_a9 & 1;
// }
//
void afp33_c_0x3c6c4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3cbe0 | buttonIsCollapsed ----
// evidence: capture/decompiled-arm64/c-functions/0003cbe0___buttonIsCollapsed.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// ulong _buttonIsCollapsed(undefined8 param_1)
//
// {
//   ID self;
//   ID IVar1;
//
//   self = _objc_getAssociatedObject(param_1,_AntForestButtonCollapsedKey);
//   IVar1 = objc_stub::boolValue(self);
//   (*(code *)PTR__objc_release_00124188)(self);
//   return IVar1 & 0xffffffff;
// }
//
void afp33_c_0x3cbe0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3cc60 | buttonIsOnLeft ----
// evidence: capture/decompiled-arm64/c-functions/0003cc60___buttonIsOnLeft.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// bool _buttonIsOnLeft(undefined1 param_1 [16],undefined1 param_2 [16],double param_3,ID param_4)
//
// {
//   ID IVar1;
//   ID self;
//   double extraout_d0;
//   uint local_7c;
//   ID local_40;
//
//   IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//   self = NSUserDefaults::objectForKey_(IVar1,&cf_AntForestButtonSide);
//   (*(code *)PTR__objc_release_00124188)(IVar1);
//   if (self == 0) {
//     objc_stub::center(param_4);
//     local_40 = objc_stub::superview(param_4);
//     objc_stub::bounds(local_40);
//     local_7c = (uint)(extraout_d0 <= param_3 / 2.0);
//   }
//   else {
//     IVar1 = NSUserDefaults::boolValue(self);
//     local_7c = (uint)IVar1;
//   }
//   if (self == 0) {
//     (*(code *)PTR__objc_release_00124188)(local_40);
//   }
//   return local_7c != 0;
// }
//
void afp33_c_0x3cc60(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3cde0 | expandButton ----
// evidence: capture/decompiled-arm64/c-functions/0003cde0___expandButton.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _expandButton(undefined8 param_1)
//
// {
//   undefined *puVar1;
//   ID IVar2;
//   ID IVar3;
//   ulong uVar4;
//
//   IVar2 = _objc_getAssociatedObject(param_1,_AntForestButtonCollapseTokenKey);
//   IVar3 = objc_stub::integerValue(IVar2);
//   (*(code *)PTR__objc_release_00124188)(IVar2);
//   puVar1 = _AntForestButtonCollapseTokenKey;
//   IVar2 = NSNumber::numberWithInteger_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,IVar3 + 1);
//   _objc_setAssociatedObject(param_1,puVar1,IVar2,1);
//   (*(code *)PTR__objc_release_00124188)(IVar2);
//   uVar4 = _buttonIsCollapsed(param_1);
//   if ((uVar4 & 1) != 0) {
//     _setButtonCollapsed(param_1,0,1);
//   }
//   return;
// }
//
void afp33_c_0x3cde0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3ceec | scheduleButtonCollapse ----
// evidence: capture/decompiled-arm64/c-functions/0003ceec___scheduleButtonCollapse.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
//
// void _scheduleButtonCollapse(undefined8 param_1)
//
// {
//   undefined *puVar1;
//   ID IVar2;
//   ID IVar3;
//   dispatch_time_t dVar4;
//
//   IVar2 = _objc_getAssociatedObject(param_1,_AntForestButtonCollapseTokenKey);
//   IVar3 = objc_stub::integerValue(IVar2);
//   (*(code *)PTR__objc_release_00124188)(IVar2);
//   puVar1 = _AntForestButtonCollapseTokenKey;
//   IVar2 = NSNumber::numberWithInteger_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,IVar3 + 1);
//   _objc_setAssociatedObject(param_1,puVar1,IVar2,1);
//   (*(code *)PTR__objc_release_00124188)(IVar2);
//   dVar4 = _dispatch_time(0,2000000000);
//   puVar1 = PTR___dispatch_main_q_00124240;
//   (*(code *)PTR__objc_retain_00124190)(param_1);
//   _dispatch_after(dVar4,puVar1);
//   (*(code *)PTR__objc_release_00124188)(puVar1);
//   return;
// }
//
void afp33_c_0x3ceec(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3d098 | dockButton ----
// evidence: capture/decompiled-arm64/c-functions/0003d098___dockButton.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _dockButton(undefined1 param_1 [16],undefined1 param_2 [16],double param_3,ID param_4)
//
// {
//   bool bVar1;
//   ID IVar2;
//   double extraout_d0;
//
//   IVar2 = objc_stub::superview(param_4);
//   objc_stub::center(param_4);
//   objc_stub::bounds(IVar2);
//   bVar1 = extraout_d0 <= param_3 / 2.0;
//   IVar2 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//   NSUserDefaults::setBool_forKey_(IVar2,(ulong)bVar1,&cf_AntForestButtonSide);
//   (*(code *)PTR__objc_release_00124188)(IVar2);
//   _setButtonCollapsed(param_4,0,1);
//   _saveButtonPosition(param_4,bVar1);
//   _scheduleButtonCollapse(param_4);
//   return;
// }
//
void afp33_c_0x3d098(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3d1d8 | setButtonCollapsed ----
// evidence: capture/decompiled-arm64/c-functions/0003d1d8___setButtonCollapsed.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
// /* WARNING: Restarted to delay deadcode elimination for space: stack */
//
// void _setButtonCollapsed(undefined1 param_1 [16],double param_2,double param_3,double param_4,
//                         ID param_5,byte param_6,byte param_7)
//
// {
//   undefined *puVar1;
//   ID IVar2;
//   ID IVar3;
//   undefined8 uVar4;
//   double local_168;
//   double local_158;
//   undefined *local_138;
//   undefined4 local_130;
//   undefined4 local_12c;
//   code *local_128;
//   undefined *local_120;
//   undefined8 local_118;
//   double local_110;
//   double local_108;
//   undefined8 uStack_100;
//   byte local_f8;
//   undefined **local_f0;
//   undefined8 local_e0;
//   double local_d8;
//   double local_d0;
//   undefined8 local_c0;
//   double local_b8;
//   double local_b0;
//   double local_a8;
//   undefined8 uStack_a0;
//   double local_90;
//   double local_88;
//   double local_80;
//   double local_78;
//   double local_70;
//   double local_68;
//   double local_58;
//   double local_50;
//   double local_48;
//   byte local_3d;
//   ID local_38;
//   byte local_2a;
//   byte local_29;
//   ID local_28;
//
//   local_2a = param_7;
//   local_29 = param_6;
//   local_28 = param_5;
//   local_38 = objc_stub::superview(param_5);
//   if (local_38 != 0) {
//     local_3d = _buttonIsOnLeft(local_28);
//     objc_stub::safeAreaInsets(local_38);
//     local_68 = DAT_000ec2e0;
//     local_70 = 14.0;
//     local_58 = param_2;
//     local_50 = param_3;
//     local_48 = param_4;
//     objc_stub::bounds(local_28);
//     uVar4 = 0x4000000000000000;
//     local_78 = (param_3 * local_68) / 2.0;
//     local_90 = param_2;
//     local_88 = param_3;
//     local_80 = param_4;
//     if ((local_3d & 1) == 0) {
//       objc_stub::bounds(local_38);
//       local_158 = ((param_3 - local_48) + local_78) - local_70;
//       local_c0 = uVar4;
//       local_b8 = param_3;
//       local_b0 = param_4;
//     }
//     else {
//       local_158 = (local_58 - local_78) + local_70;
//     }
//     uVar4 = _buttonCenterY(local_28);
//     local_a8 = (double)_CGPointMake(local_158);
//     uStack_a0 = uVar4;
//     if ((local_29 & 1) == 0) {
//       if ((local_3d & 1) == 0) {
//         objc_stub::bounds(local_38);
//         local_168 = (param_3 - local_48) - 24.0;
//         local_e0 = uVar4;
//         local_d8 = param_3;
//         local_d0 = param_4;
//       }
//       else {
//         local_168 = local_58 + 24.0;
//       }
//       local_a8 = local_168;
//     }
//     local_138 = PTR___NSConcreteStackBlock_00124210;
//     local_130 = 0xc2000000;
//     local_12c = 0;
//     local_128 = ___setButtonCollapsed_block_invoke;
//     local_120 = &___block_descriptor_65_e8_32s_e5_v8__0l;
//     local_118 = (*(code *)PTR__objc_retain_00124190)(local_28);
//     local_f8 = local_29 & 1;
//     local_110 = local_68;
//     uStack_100 = uStack_a0;
//     local_108 = local_a8;
//     local_f0 = &local_138;
//     if ((local_2a & 1) == 0) {
//       (*local_128)();
//     }
//     else {
//       UIView::animateWithDuration_delay_options_animations_completion_
//                 ((ID)PTR__OBJC_CLASS___UIView_00141700,DAT_000ec350,0,0x20004,&local_138,0);
//     }
//     IVar2 = local_28;
//     puVar1 = _AntForestButtonCollapsedKey;
//     IVar3 = NSNumber::numberWithBool_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,(ulong)(local_29 & 1))
//     ;
//     _objc_setAssociatedObject(IVar2,puVar1,IVar3,1);
//     (*(code *)PTR__objc_release_00124188)(IVar3);
//   }
//   return;
// }
//
void afp33_c_0x3d1d8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3d530 | buttonCenterY ----
// evidence: capture/decompiled-arm64/c-functions/0003d530___buttonCenterY.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined1  [16]
// _buttonCenterY(undefined1 param_1 [16],double param_2,double param_3,double param_4,ID param_5)
//
// {
//   ID self;
//   double extraout_d0;
//   undefined1 auVar1 [16];
//   double local_b8;
//   double local_b0;
//
//   self = objc_stub::superview(param_5);
//   objc_stub::safeAreaInsets(self);
//   objc_stub::center(param_5);
//   local_b0 = extraout_d0 + 24.0;
//   if (local_b0 <= param_2) {
//     local_b0 = param_2;
//   }
//   objc_stub::bounds(self);
//   local_b8 = (param_4 - param_3) - 24.0;
//   if (local_b0 < local_b8) {
//     local_b8 = local_b0;
//   }
//   auVar1._8_8_ = 0;
//   auVar1._0_8_ = local_b8;
//   return auVar1;
// }
//
void afp33_c_0x3d530(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3d884 | saveButtonPosition ----
// evidence: capture/decompiled-arm64/c-functions/0003d884___saveButtonPosition.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _saveButtonPosition(undefined1 param_1 [16],undefined1 param_2 [16],double param_3,
//                         double param_4,ID param_5,byte param_6)
//
// {
//   ID self;
//   ID self_00;
//   double extraout_d0;
//
//   self = objc_stub::superview(param_5);
//   objc_stub::bounds(self);
//   if ((param_3 != 0.0) && (objc_stub::bounds(self), param_4 != 0.0)) {
//     self_00 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//     objc_stub::center(param_5);
//     objc_stub::bounds(self);
//     NSUserDefaults::setFloat_forKey_
//               (self_00,(ulong)(uint)(float)(extraout_d0 / param_3),&cf_AntForestButtonX);
//     objc_stub::center(param_5);
//     objc_stub::bounds(self);
//     NSUserDefaults::setFloat_forKey_
//               (self_00,(ulong)(uint)(float)(param_3 / param_4),&cf_AntForestButtonY);
//     NSUserDefaults::setBool_forKey_(self_00,(ulong)(param_6 & 1),&cf_AntForestButtonSide);
//   }
//   return;
// }
//
void afp33_c_0x3d884(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3daac | urlFromController ----
// evidence: capture/decompiled-arm64/c-functions/0003daac___urlFromController.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// ID _urlFromController(ID param_1)
//
// {
//   bool bVar1;
//   ulong uVar2;
//   ID IVar3;
//   undefined8 uVar4;
//   ID local_18;
//
//   if (param_1 != 0) {
//     uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_curUrl_00141660);
//     if ((uVar2 & 1) != 0) {
//       IVar3 = _objc_msgSend(param_1,PTR_s_curUrl_00141660);
//       uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
//       uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
//       if ((uVar2 & 1) == 0) {
//         uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//         uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
//         if ((uVar2 & 1) == 0) {
//           bVar1 = false;
//         }
//         else {
//           local_18 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,IVar3);
//           bVar1 = true;
//         }
//       }
//       else {
//         local_18 = (*(code *)PTR__objc_retain_00124190)(IVar3);
//         bVar1 = true;
//       }
//       if (bVar1) {
//         return local_18;
//       }
//     }
//     uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_url_00140e80);
//     if ((uVar2 & 1) != 0) {
//       IVar3 = _objc_msgSend(param_1,PTR_s_url_00140e80);
//       uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
//       uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
//       if ((uVar2 & 1) == 0) {
//         uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//         uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
//         if ((uVar2 & 1) == 0) {
//           bVar1 = false;
//         }
//         else {
//           local_18 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,IVar3);
//           bVar1 = true;
//         }
//       }
//       else {
//         local_18 = (*(code *)PTR__objc_retain_00124190)(IVar3);
//         bVar1 = true;
//       }
//       if (bVar1) {
//         return local_18;
//       }
//     }
//     uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_currentUrl_00141668);
//     if ((uVar2 & 1) != 0) {
//       IVar3 = _objc_msgSend(param_1,PTR_s_currentUrl_00141668);
//       uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
//       uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
//       if ((uVar2 & 1) == 0) {
//         uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//         uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
//         if ((uVar2 & 1) == 0) {
//           bVar1 = false;
//         }
//         else {
//           local_18 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,IVar3);
//           bVar1 = true;
//         }
//       }
//       else {
//         local_18 = (*(code *)PTR__objc_retain_00124190)(IVar3);
//         bVar1 = true;
//       }
//       if (bVar1) {
//         return local_18;
//       }
//     }
//     IVar3 = _findWebViewInController(param_1);
//     if ((IVar3 != 0) &&
//        (uVar2 = _objc_opt_respondsToSelector(IVar3,PTR_s_URL_0013f438), (uVar2 & 1) != 0)) {
//       IVar3 = _objc_msgSend(IVar3,PTR_s_URL_0013f438);
//       uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
//       uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
//       if ((uVar2 & 1) != 0) {
//         IVar3 = (*(code *)PTR__objc_retain_00124190)(IVar3);
//         return IVar3;
//       }
//     }
//   }
//   return 0;
// }
//
void afp33_c_0x3daac(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3debc | isSilentTransitTaskURL ----
// evidence: capture/decompiled-arm64/c-functions/0003debc___isSilentTransitTaskURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isSilentTransitTaskURL(ID param_1)
//
// {
//   ID IVar1;
//   ID self;
//   byte local_34;
//   byte local_11;
//
//   if (param_1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::absoluteString(param_1);
//     self = objc_stub::lowercaseString(IVar1);
//     (*(code *)PTR__objc_release_00124188)(IVar1);
//     IVar1 = objc_stub::containsString_(self,&cf_starlink);
//     local_34 = 1;
//     if ((IVar1 & 1) == 0) {
//       IVar1 = objc_stub::containsString_(self,&cf_market_m_taobao_com);
//       local_34 = 1;
//       if ((IVar1 & 1) == 0) {
//         IVar1 = objc_stub::containsString_(self,&cf_taobao_com);
//         local_34 = 1;
//         if ((IVar1 & 1) == 0) {
//           IVar1 = objc_stub::containsString_(self,&cf_tmall_com);
//           local_34 = 1;
//           if ((IVar1 & 1) == 0) {
//             IVar1 = objc_stub::containsString_(self,&cf_tb_cn);
//             local_34 = 1;
//             if ((IVar1 & 1) == 0) {
//               IVar1 = objc_stub::containsString_(self,&cf_wakeup_transit);
//               local_34 = 1;
//               if ((IVar1 & 1) == 0) {
//                 IVar1 = objc_stub::containsString_(self,&cf_taobaoqiandao);
//                 local_34 = 1;
//                 if ((IVar1 & 1) == 0) {
//                   IVar1 = objc_stub::containsString_(self,&cf_qiandao);
//                   local_34 = 1;
//                   if ((IVar1 & 1) == 0) {
//                     IVar1 = objc_stub::containsString_(self,&cf_daoliu);
//                     local_34 = (byte)IVar1;
//                   }
//                 }
//               }
//             }
//           }
//         }
//       }
//     }
//     local_11 = local_34 & 1;
//   }
//   return local_11;
// }
//
void afp33_c_0x3debc(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3e0c4 | findWebViewInController ----
// evidence: capture/decompiled-arm64/c-functions/0003e0c4___findWebViewInController.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined8 _findWebViewInController(ID param_1)
//
// {
//   ID IVar1;
//   SEL op;
//   ulong uVar2;
//   ID IVar3;
//   long lVar4;
//   undefined8 uVar5;
//   long lVar6;
//   ulong local_168;
//   ulong local_160;
//   undefined1 auStack_110 [8];
//   long local_108;
//   long *local_100;
//   undefined8 local_d0;
//   undefined *local_c8;
//   uint local_bc;
//   ID local_b8;
//   undefined8 local_b0;
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   if (param_1 == 0) {
//     local_b0 = 0;
//     local_bc = 1;
//     goto LAB_0003e46c;
//   }
//   local_c8 = PTR_s_evaluateJavaScript_completionHan_00141670;
//   local_b8 = param_1;
//   _memset(auStack_110,0,0x40);
//   IVar1 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139208);
//   local_160 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                         (IVar1,auStack_110,auStack_a8,0x10);
//   if (local_160 != 0) {
//     lVar6 = *local_100;
//     local_168 = 0;
//     do {
//       do {
//         if (*local_100 - lVar6 != 0) {
//           _objc_enumerationMutation(*local_100 - lVar6,IVar1);
//         }
//         local_d0 = *(undefined8 *)(local_108 + local_168 * 8);
//         op = (SEL)_NSSelectorFromString(local_d0);
//         uVar2 = _objc_opt_respondsToSelector(local_b8,op);
//         if ((uVar2 & 1) != 0) {
//           IVar3 = _objc_msgSend(local_b8,op);
//           if ((IVar3 == 0) ||
//              (uVar2 = _objc_opt_respondsToSelector(IVar3,local_c8), (uVar2 & 1) == 0)) {
//             uVar5 = _objc_opt_class(PTR__OBJC_CLASS___UIView_00141700);
//             uVar2 = _objc_opt_isKindOfClass(IVar3,uVar5);
//             if ((uVar2 & 1) != 0) {
//               lVar4 = _findWebViewRecursively(IVar3,local_c8);
//               if (lVar4 != 0) {
//                 local_b0 = (*(code *)PTR__objc_retain_00124190)(lVar4);
//               }
//               local_bc = (uint)(lVar4 != 0);
//               if (local_bc != 0) goto LAB_0003e2dc;
//             }
//             local_bc = 0;
//           }
//           else {
//             local_b0 = (*(code *)PTR__objc_retain_00124190)(IVar3);
//             local_bc = 1;
//           }
// LAB_0003e2dc:
//           if (local_bc != 0) goto LAB_0003e354;
//         }
//         local_168 = local_168 + 1;
//       } while (local_168 < local_160);
//       local_160 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                             (IVar1,auStack_110,auStack_a8,0x10);
//       local_168 = 0;
//     } while (local_160 != 0);
//   }
//   local_bc = 0;
// LAB_0003e354:
//   (*(code *)PTR__objc_release_00124188)(IVar1);
//   if (local_bc != 0) goto LAB_0003e46c;
//   uVar2 = _objc_opt_respondsToSelector(local_b8,PTR_s_view_00140eb0);
//   if ((uVar2 & 1) != 0) {
//     IVar1 = _objc_msgSend(local_b8,PTR_s_view_00140eb0);
//     uVar5 = _objc_opt_class(PTR__OBJC_CLASS___UIView_00141700);
//     uVar2 = _objc_opt_isKindOfClass(IVar1,uVar5);
//     if ((uVar2 & 1) == 0) {
// LAB_0003e438:
//       local_bc = 0;
//     }
//     else {
//       lVar6 = _findWebViewRecursively(IVar1,local_c8);
//       if (lVar6 != 0) {
//         local_b0 = (*(code *)PTR__objc_retain_00124190)(lVar6);
//       }
//       local_bc = (uint)(lVar6 != 0);
//       if (local_bc == 0) goto LAB_0003e438;
//     }
//     if (local_bc != 0) goto LAB_0003e46c;
//   }
//   local_b0 = 0;
//   local_bc = 1;
// LAB_0003e46c:
//   local_b8 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_b0;
// }
//
void afp33_c_0x3e0c4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3e4b4 | findWebViewRecursively ----
// evidence: capture/decompiled-arm64/c-functions/0003e4b4___findWebViewRecursively.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined8 _findWebViewRecursively(ID param_1,undefined8 param_2)
//
// {
//   ulong uVar1;
//   ID self;
//   long lVar2;
//   long lVar3;
//   ulong local_158;
//   ulong local_150;
//   undefined1 auStack_110 [8];
//   long local_108;
//   long *local_100;
//   undefined8 local_d0;
//   uint local_c4;
//   undefined8 local_c0;
//   ID local_b8;
//   undefined8 local_b0;
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_c0 = param_2;
//   if (param_1 == 0) {
//     local_b0 = 0;
//     local_c4 = 1;
//   }
//   else {
//     local_b8 = param_1;
//     uVar1 = _objc_opt_respondsToSelector(param_1,param_2);
//     if ((uVar1 & 1) == 0) {
//       _memset(auStack_110,0,0x40);
//       self = objc_stub::subviews(local_b8);
//       local_150 = objc_stub::countByEnumeratingWithState_objects_count_
//                             (self,auStack_110,auStack_a8,0x10);
//       if (local_150 != 0) {
//         lVar3 = *local_100;
//         local_158 = 0;
//         do {
//           do {
//             if (*local_100 - lVar3 != 0) {
//               _objc_enumerationMutation(*local_100 - lVar3,self);
//             }
//             local_d0 = *(undefined8 *)(local_108 + local_158 * 8);
//             lVar2 = _findWebViewRecursively(local_d0,local_c0);
//             if (lVar2 != 0) {
//               local_b0 = (*(code *)PTR__objc_retain_00124190)(lVar2);
//             }
//             local_c4 = (uint)(lVar2 != 0);
//             if (local_c4 != 0) goto LAB_0003e6b8;
//             local_158 = local_158 + 1;
//           } while (local_158 < local_150);
//           local_150 = objc_stub::countByEnumeratingWithState_objects_count_
//                                 (self,auStack_110,auStack_a8,0x10);
//           local_158 = 0;
//         } while (local_150 != 0);
//       }
//       local_c4 = 0;
// LAB_0003e6b8:
//       (*(code *)PTR__objc_release_00124188)(self);
//       if (local_c4 == 0) {
//         local_b0 = 0;
//         local_c4 = 1;
//       }
//     }
//     else {
//       local_b0 = (*(code *)PTR__objc_retain_00124190)(local_b8);
//       local_c4 = 1;
//     }
//   }
//   local_b8 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_b0;
// }
//
void afp33_c_0x3e4b4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3e8b8 | installEnergyRainCollector ----
// evidence: capture/decompiled-arm64/c-functions/0003e8b8___installEnergyRainCollector.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _installEnergyRainCollector(ID param_1)
//
// {
//   bool bVar1;
//   undefined *puVar2;
//   undefined *puVar3;
//   long lVar4;
//   ulong uVar5;
//   long lVar6;
//   undefined8 uVar7;
//   ID local_88;
//   undefined *local_78;
//   undefined4 local_70;
//   undefined4 local_6c;
//   code *local_68;
//   undefined *local_60;
//   undefined8 local_58;
//   undefined *local_50;
//   undefined8 local_48;
//   undefined *local_40;
//   bool local_31;
//   ID local_30;
//   long local_28;
//   ID local_18;
//
//   local_18 = param_1;
//   lVar4 = _objc_getAssociatedObject(param_1,_installEnergyRainCollector_collectorKey);
//   (*(code *)PTR__objc_release_00124188)();
//   if (lVar4 == 0) {
//     uVar5 = _objc_opt_respondsToSelector(local_18,PTR_s_webView_00141650);
//     local_31 = false;
//     bVar1 = (uVar5 & 1) == 0;
//     if (bVar1) {
//       local_88 = 0;
//     }
//     else {
//       local_88 = _objc_msgSend(local_18,PTR_s_webView_00141650);
//       local_30 = local_88;
//     }
//     local_31 = !bVar1;
//     local_28 = (*(code *)PTR__objc_retain_00124190)(local_88);
//     if ((local_31 & 1U) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_30);
//     }
//     if (local_28 == 0) {
//       lVar6 = _findWebViewInController(local_18);
//       lVar4 = local_28;
//       local_28 = lVar6;
//       (*(code *)PTR__objc_release_00124188)(lVar4);
//     }
//     local_40 = PTR_s_evaluateJavaScript_completionHan_00141670;
//     uVar5 = _objc_opt_respondsToSelector(local_28,PTR_s_evaluateJavaScript_completionHan_00141670);
//     if ((uVar5 & 1) == 0) {
//       _NSLog(&cf__AntForestRain_collectorunavailable);
//     }
//     else {
//       _objc_setAssociatedObject
//                 (local_18,_installEnergyRainCollector_collectorKey,PTR____kCFBooleanTrue_00124340,1)
//       ;
//       uVar7 = (*(code *)PTR__objc_retain_00124190)(&cfstringStruct_001295b8);
//       lVar4 = local_28;
//       puVar3 = local_40;
//       puVar2 = PTR__objc_msgSend_00124158;
//       local_50 = PTR__objc_msgSend_00124158;
//       local_78 = PTR___NSConcreteStackBlock_00124210;
//       local_70 = 0xc2000000;
//       local_6c = 0;
//       local_68 = ___installEnergyRainCollector_block_invoke;
//       local_60 = &___block_descriptor_40_e8_32s_e20_v24__0_8__NSError_16l;
//       local_48 = uVar7;
//       local_58 = (*(code *)PTR__objc_retain_00124190)(local_18);
//       (*(code *)puVar2)(lVar4,puVar3,uVar7,&local_78);
//     }
//   }
//   return;
// }
//
void afp33_c_0x3e8b8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3eb48 | addLogButton ----
// evidence: capture/decompiled-arm64/c-functions/0003eb48___addLogButton.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Restarted to delay deadcode elimination for space: stack */
//
// void _addLogButton(ID param_1,byte param_2)
//
// {
//   undefined1 uVar1;
//   undefined *self;
//   bool bVar2;
//   ID IVar3;
//   ID IVar4;
//   ID IVar5;
//   ID IVar6;
//   undefined8 uVar7;
//   ulong uVar8;
//   long lVar9;
//   float extraout_s0;
//   float extraout_s0_00;
//   double dVar10;
//   double extraout_d0;
//   undefined8 uVar11;
//   double dVar12;
//   double dVar13;
//   double dVar14;
//   undefined8 uVar15;
//   double dVar16;
//   ID local_250;
//   undefined *local_150;
//   undefined4 local_148;
//   undefined4 local_144;
//   code *local_140;
//   undefined *local_138;
//   undefined8 local_130;
//   ID local_128;
//   undefined8 local_120;
//   double dStack_118;
//   double local_110;
//   double dStack_108;
//   undefined8 local_f0;
//   double local_e8;
//   undefined8 local_e0;
//   undefined8 local_d0;
//   double local_c8;
//   undefined8 local_c0;
//   undefined8 local_b8;
//   double dStack_b0;
//   double local_a8;
//   double dStack_a0;
//   ID local_98;
//   byte local_89;
//   ID local_88;
//   ID local_80;
//   ID local_78;
//   undefined1 local_69;
//   ID local_68;
//   ID local_60;
//   byte local_51;
//   ID local_50;
//   byte local_41;
//   ID local_40;
//   ID local_38;
//   byte local_29;
//   ID local_28;
//
//   local_29 = param_2;
//   local_28 = param_1;
//   IVar3 = objc_stub::view(param_1);
//   (*(code *)PTR__objc_release_00124188)();
//   if (IVar3 != 0) {
//     IVar3 = objc_stub::view(local_28);
//     local_38 = objc_stub::window(IVar3);
//     (*(code *)PTR__objc_release_00124188)(IVar3);
//     if (local_38 == 0) {
//       IVar4 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
//       IVar5 = UIApplication::keyWindow(IVar4);
//       IVar3 = local_38;
//       local_38 = IVar5;
//       (*(code *)PTR__objc_release_00124188)(IVar3);
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//     }
//     local_41 = 0;
//     local_51 = 0;
//     bVar2 = false;
//     if (local_38 == 0) {
//       local_40 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
//       local_41 = 1;
//       local_50 = UIApplication::windows(local_40);
//       local_51 = 1;
//       IVar3 = UIApplication::count(local_50);
//       bVar2 = IVar3 != 0;
//     }
//     if ((local_51 & 1) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_50);
//     }
//     if ((local_41 & 1) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_40);
//     }
//     if (bVar2) {
//       IVar4 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
//       IVar5 = UIApplication::windows(IVar4);
//       IVar6 = UIApplication::firstObject(IVar5);
//       IVar3 = local_38;
//       local_38 = IVar6;
//       (*(code *)PTR__objc_release_00124188)(IVar3);
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//     }
//     local_60 = 0;
//     if (local_38 != 0) {
//       IVar4 = objc_stub::viewWithTag_(local_38,&DAT_000e5c94);
//       IVar3 = local_60;
//       local_60 = IVar4;
//       (*(code *)PTR__objc_release_00124188)(IVar3);
//     }
//     local_69 = 0;
//     bVar2 = false;
//     uVar1 = local_60 == 0;
//     if ((bool)uVar1) {
//       local_68 = objc_stub::view(local_28);
//       bVar2 = local_68 != 0;
//       local_69 = uVar1;
//       (*(code *)PTR__objc_release_00124188)(local_68);
//       uVar1 = local_69;
//     }
//     local_69 = uVar1;
//     if (bVar2) {
//       IVar4 = objc_stub::view(local_28);
//       IVar5 = objc_stub::viewWithTag_(IVar4,&DAT_000e5c94);
//       IVar3 = local_60;
//       local_60 = IVar5;
//       (*(code *)PTR__objc_release_00124188)(IVar3);
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//     }
//     if (local_60 == 0) {
//       _objc_opt_class(local_28);
//       local_78 = _NSStringFromClass();
//       IVar3 = local_28;
//       uVar7 = _NSClassFromString(&cf_H5WebViewController);
//       uVar8 = _objc_opt_isKindOfClass(IVar3,uVar7);
//       if ((((uVar8 & 1) != 0) ||
//           (IVar3 = objc_stub::containsString_(local_78,&cf_Launcher), (IVar3 & 1) != 0)) ||
//          (IVar3 = objc_stub::isEqualToString_(local_78,&cf_DTViewController), (IVar3 & 1) != 0)) {
//         local_89 = 0;
//         bVar2 = local_38 == 0;
//         if (bVar2) {
//           local_250 = objc_stub::view(local_28);
//           local_88 = local_250;
//         }
//         else {
//           local_250 = local_38;
//         }
//         local_89 = bVar2;
//         local_80 = (*(code *)PTR__objc_retain_00124190)(local_250);
//         if ((local_89 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_88);
//         }
//         local_98 = UIButton::buttonWithType_((ID)PTR__OBJC_CLASS___UIButton_001416e0,1);
//         UIButton::setTag_(local_98,_AntForestButtonTag);
//         IVar3 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
//         objc_stub::setTintColor_(local_98);
//         (*(code *)PTR__objc_release_00124188)(IVar3);
//         uVar7 = DAT_000ec398;
//         dVar13 = DAT_000ec3b8;
//         uVar15 = DAT_000ec3b0;
//         IVar3 = UIColor::colorWithRed_green_blue_alpha_
//                           ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec300);
//         objc_stub::setBackgroundColor_(local_98);
//         (*(code *)PTR__objc_release_00124188)(IVar3);
//         IVar3 = objc_stub::layer(local_98);
//         objc_stub::setCornerRadius_(IVar3,0x4038000000000000);
//         (*(code *)PTR__objc_release_00124188)(IVar3);
//         IVar3 = UIColor::blackColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
//         _objc_retainAutorelease();
//         IVar4 = UIColor::CGColor(IVar3);
//         IVar5 = objc_stub::layer(local_98);
//         objc_stub::setShadowColor_(IVar5,IVar4);
//         (*(code *)PTR__objc_release_00124188)(IVar5);
//         (*(code *)PTR__objc_release_00124188)(IVar3);
//         IVar3 = objc_stub::layer(local_98);
//         objc_stub::setShadowOpacity_(IVar3,0x3e4ccccd);
//         (*(code *)PTR__objc_release_00124188)(IVar3);
//         IVar3 = objc_stub::layer(local_98);
//         objc_stub::setShadowRadius_(IVar3,0x4020000000000000);
//         (*(code *)PTR__objc_release_00124188)(IVar3);
//         objc_stub::bounds(local_80);
//         uVar11 = 0x4050000000000000;
//         dVar10 = dVar13 - 64.0;
//         local_d0 = uVar7;
//         local_c8 = dVar13;
//         local_c0 = uVar15;
//         objc_stub::safeAreaInsets(local_80);
//         dVar12 = extraout_d0 + 160.0;
//         dVar16 = 48.0;
//         dVar14 = 48.0;
//         local_f0 = uVar11;
//         local_e8 = dVar13;
//         local_e0 = uVar15;
//         local_120 = _CGRectMake(dVar10);
//         dStack_118 = dVar12;
//         local_110 = dVar14;
//         dStack_108 = dVar16;
//         local_b8 = local_120;
//         dStack_b0 = dVar12;
//         local_a8 = dVar14;
//         dStack_a0 = dVar16;
//         objc_stub::setFrame_(local_98,local_120);
//         objc_stub::setAutoresizingMask_(local_98,0x21);
//         local_128 = UIImage::systemImageNamed_((ID)PTR__OBJC_CLASS___UIImage_00141758,&cf_leaf_fill)
//         ;
//         objc_stub::setImage_forState_(local_98,local_128,0);
//         objc_stub::addSubview_(local_80,local_98);
//         IVar3 = local_98;
//         self = PTR__OBJC_CLASS___UIAction_001416d8;
//         local_150 = PTR___NSConcreteStackBlock_00124210;
//         local_148 = 0xc2000000;
//         local_144 = 0;
//         local_140 = ___addLogButton_block_invoke;
//         local_138 = &___block_descriptor_40_e8_32s_e18_v16__0__UIAction_8l;
//         local_130 = (*(code *)PTR__objc_retain_00124190)(local_98);
//         IVar4 = UIAction::actionWithHandler_((ID)self,&local_150);
//         objc_stub::addAction_forControlEvents_(IVar3,IVar4,0x40);
//         (*(code *)PTR__objc_release_00124188)(IVar4);
//         IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//         NSUserDefaults::floatForKey_(IVar3,&cf_AntForestButtonX);
//         (*(code *)PTR__objc_release_00124188)(IVar3);
//         IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//         NSUserDefaults::floatForKey_(IVar3,&cf_AntForestButtonY);
//         (*(code *)PTR__objc_release_00124188)(IVar3);
//         if ((0.0 < (double)extraout_s0) && (0.0 < (double)extraout_s0_00)) {
//           objc_stub::bounds(local_80);
//           objc_stub::bounds(local_80);
//           dVar16 = (double)extraout_s0_00 * dVar16;
//           uVar7 = _CGPointMake((double)extraout_s0 * dVar14);
//           objc_stub::setCenter_(local_98,uVar7,dVar16);
//         }
//         uVar7 = _objc_opt_class(local_80);
//         lVar9 = _class_getInstanceMethod(uVar7,PTR_s_antforestHandlePan__00141630);
//         if (lVar9 == 0) {
//           _class_addMethod(uVar7,PTR_s_antforestHandlePan__00141630,_handleButtonPan,"v@:@");
//         }
//         IVar3 = _objc_alloc(PTR__OBJC_CLASS___UIPanGestureRecognizer_001418b0);
//         IVar3 = UIPanGestureRecognizer::initWithTarget_action_
//                           (IVar3,local_80,PTR_s_antforestHandlePan__00141630);
//         objc_stub::addGestureRecognizer_(local_98,IVar3);
//         _NSLog(&cf__);
//         if ((local_29 & 1) == 0) {
//           _setButtonCollapsed(local_98,0,0);
//         }
//         else {
//           _scheduleButtonCollapse(local_98);
//         }
//       }
//     }
//     else if ((local_29 & 1) != 0) {
//       _expandButton(local_60);
//       _scheduleButtonCollapse(local_60);
//     }
//   }
//   return;
// }
//
void afp33_c_0x3eb48(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3f6e0 | isEarnEnergyURL ----
// evidence: capture/decompiled-arm64/c-functions/0003f6e0___isEarnEnergyURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// uint _isEarnEnergyURL(ID param_1)
//
// {
//   ID IVar1;
//   ID self;
//   uint local_24;
//
//   IVar1 = objc_stub::absoluteString(param_1);
//   self = objc_stub::lowercaseString(IVar1);
//   (*(code *)PTR__objc_release_00124188)(IVar1);
//   IVar1 = objc_stub::containsString_(self,&cf_forcewhackmole_y);
//   local_24 = 1;
//   if ((IVar1 & 1) == 0) {
//     IVar1 = objc_stub::containsString_(self,&cf_whackmole);
//     local_24 = 1;
//     if ((IVar1 & 1) == 0) {
//       IVar1 = objc_stub::containsString_(self,&cf_earnenergy);
//       local_24 = 1;
//       if ((IVar1 & 1) == 0) {
//         IVar1 = objc_stub::containsString_(self,&cf_earn_energy);
//         local_24 = 1;
//         if ((IVar1 & 1) == 0) {
//           IVar1 = objc_stub::containsString_(self,&cf_earn_html);
//           local_24 = (uint)IVar1;
//         }
//       }
//     }
//   }
//   return local_24 & 1;
// }
//
void afp33_c_0x3f6e0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3f820 | startForestHomeWhenBridgeReady ----
// evidence: capture/decompiled-arm64/c-functions/0003f820___startForestHomeWhenBridgeReady.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
// /* WARNING: Restarted to delay deadcode elimination for space: stack */
//
// void _startForestHomeWhenBridgeReady(undefined8 param_1)
//
// {
//   long lVar1;
//   undefined *local_b0;
//   undefined4 local_a8;
//   undefined4 local_a4;
//   code *local_a0;
//   undefined *local_98;
//   undefined8 *local_90;
//   undefined8 *local_88;
//   undefined8 local_80;
//   undefined8 local_78;
//   undefined8 *local_70;
//   undefined4 local_68;
//   undefined4 local_64;
//   code *local_60;
//   code *local_58;
//   undefined **local_50;
//   undefined8 local_48;
//   undefined8 *local_40;
//   undefined4 local_38;
//   undefined4 local_34;
//   undefined8 local_30;
//   undefined8 local_28;
//   undefined8 local_18;
//
//   local_18 = param_1;
//   lVar1 = _objc_getAssociatedObject(param_1,_ForestHomeStartKey);
//   (*(code *)PTR__objc_release_00124188)();
//   if (lVar1 == 0) {
//     _objc_setAssociatedObject(local_18,_ForestHomeStartKey,PTR____kCFBooleanTrue_00124340,1);
//     local_28 = local_18;
//     local_88 = &local_48;
//     local_48 = 0;
//     local_38 = 0x20000000;
//     local_34 = 0x20;
//     local_30 = 0;
//     local_90 = &local_78;
//     local_78 = 0;
//     local_68 = 0x32000000;
//     local_64 = 0x30;
//     local_60 = ___Block_byref_object_copy_;
//     local_58 = ___Block_byref_object_dispose_;
//     local_50 = &local_b0;
//     local_b0 = PTR___NSConcreteStackBlock_00124210;
//     local_a8 = 0xc2000000;
//     local_a4 = 0;
//     local_a0 = ___startForestHomeWhenBridgeReady_block_invoke;
//     local_98 = &___block_descriptor_56_e8_32r40r_e5_v8__0lu48l8;
//     local_80 = local_18;
//     local_70 = local_90;
//     local_40 = local_88;
//     (*(code *)PTR__objc_release_00124188)(0);
//     (**(code **)(local_70[5] + 0x10))();
//     __Block_object_dispose(&local_78,8);
//     local_50 = (undefined **)0x0;
//     __Block_object_dispose(&local_48,8);
//   }
//   return;
// }
//
void afp33_c_0x3f820(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3fa40 | dismissFriendAnimalPopup ----
// evidence: capture/decompiled-arm64/c-functions/0003fa40___dismissFriendAnimalPopup.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _dismissFriendAnimalPopup(long param_1)
//
// {
//   undefined *puVar1;
//   long lVar2;
//   ulong uVar3;
//   undefined8 uVar4;
//
//   if (((param_1 != 0) &&
//       (lVar2 = _findWebViewInController(param_1),
//       puVar1 = PTR_s_evaluateJavaScript_completionHan_00141670, lVar2 != 0)) &&
//      (uVar3 = _objc_opt_respondsToSelector(lVar2,PTR_s_evaluateJavaScript_completionHan_00141670),
//      (uVar3 & 1) != 0)) {
//     uVar4 = (*(code *)PTR__objc_retain_00124190)(&cf__);
//     (*(code *)PTR__objc_msgSend_00124158)(lVar2,puVar1,uVar4,&___block_literal_global_2036);
//   }
//   return;
// }
//
void afp33_c_0x3fa40(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3fb48 | isPatrolURL ----
// evidence: capture/decompiled-arm64/c-functions/0003fb48___isPatrolURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// undefined4 _isPatrolURL(undefined8 param_1,undefined8 param_2)
//
// {
//   undefined4 uVar1;
//
//   uVar1 = _isNewPatrolURL(param_1,param_2);
//   return uVar1;
// }
//
void afp33_c_0x3fb48(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3ff00 | installPatrolAutoPilot ----
// evidence: capture/decompiled-arm64/c-functions/0003ff00___installPatrolAutoPilot.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _installPatrolAutoPilot(undefined8 param_1)
//
// {
//   bool bVar1;
//   undefined8 uVar2;
//   ulong uVar3;
//   ID IVar4;
//
//   uVar2 = _urlFromController(param_1);
//   uVar3 = _isNewPatrolURL(uVar2,param_1);
//   if ((uVar3 & 1) != 0) {
//     IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//     bVar1 = AntForestManager::enableAutoPatrolNew(IVar4);
//     (*(code *)PTR__objc_release_00124188)(IVar4);
//     if ((bVar1 & 1) != 0) {
//       _installMonopolyAutoPilot(param_1);
//     }
//   }
//   return;
// }
//
void afp33_c_0x3ff00(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x3ffc4 | __copy_helper_block_e8_32s40s48s ----
// evidence: capture/decompiled-arm64/c-functions/0003ffc4_____copy_helper_block_e8_32s40s48s.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___copy_helper_block_e8_32s40s48s(long param_1,long param_2)
//
// {
//   undefined8 uVar1;
//
//   uVar1 = *(undefined8 *)(param_2 + 0x20);
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   *(undefined8 *)(param_1 + 0x20) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x28);
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x28) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x30);
//   *(undefined8 *)(param_1 + 0x30) = 0;
//   *(undefined8 *)(param_1 + 0x30) = uVar1;
//   return;
// }
//
void afp33_c_0x3ffc4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x40034 | __destroy_helper_block_e8_32s40s48s ----
// evidence: capture/decompiled-arm64/c-functions/00040034_____destroy_helper_block_e8_32s40s48s.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___destroy_helper_block_e8_32s40s48s(long param_1)
//
// {
//   *(undefined8 *)(param_1 + 0x30) = 0;
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   return;
// }
//
void afp33_c_0x40034(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x400b8 | installEarnEnergyCollector ----
// evidence: capture/decompiled-arm64/c-functions/000400b8___installEarnEnergyCollector.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _installEarnEnergyCollector(ID param_1)
//
// {
//   undefined *puVar1;
//   undefined *puVar2;
//   undefined8 uVar3;
//   long lVar4;
//   ulong uVar5;
//   undefined8 uVar6;
//   ID local_98;
//   undefined *local_88;
//   undefined4 local_80;
//   undefined4 local_7c;
//   code *local_78;
//   undefined *local_70;
//   undefined8 local_68;
//   undefined *local_60;
//   undefined8 local_58;
//   undefined *local_50;
//   byte local_41;
//   ID local_40;
//   byte local_31;
//   ID local_30;
//   undefined8 local_28;
//   ID local_18;
//
//   local_18 = param_1;
//   lVar4 = _objc_getAssociatedObject(param_1,_installEarnEnergyCollector_collectorKey);
//   (*(code *)PTR__objc_release_00124188)();
//   if (lVar4 == 0) {
//     _objc_setAssociatedObject
//               (local_18,_installEarnEnergyCollector_collectorKey,PTR____kCFBooleanTrue_00124340,1);
//     uVar5 = _objc_opt_respondsToSelector(local_18,PTR_s_webView_00141650);
//     local_31 = 0;
//     local_41 = 0;
//     if ((uVar5 & 1) == 0) {
//       local_98 = _findWebViewInController(local_18);
//       local_41 = 1;
//       local_40 = local_98;
//     }
//     else {
//       local_98 = _objc_msgSend(local_18,PTR_s_webView_00141650);
//       local_31 = 1;
//       local_30 = local_98;
//     }
//     local_28 = (*(code *)PTR__objc_retain_00124190)(local_98);
//     if ((local_41 & 1) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_40);
//     }
//     if ((local_31 & 1) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_30);
//     }
//     local_50 = PTR_s_evaluateJavaScript_completionHan_00141670;
//     uVar5 = _objc_opt_respondsToSelector(local_28,PTR_s_evaluateJavaScript_completionHan_00141670);
//     if ((uVar5 & 1) != 0) {
//       uVar6 = (*(code *)PTR__objc_retain_00124190)(&cfstringStruct_00129978);
//       uVar3 = local_28;
//       puVar2 = local_50;
//       puVar1 = PTR__objc_msgSend_00124158;
//       local_60 = PTR__objc_msgSend_00124158;
//       local_88 = PTR___NSConcreteStackBlock_00124210;
//       local_80 = 0xc2000000;
//       local_7c = 0;
//       local_78 = ___installEarnEnergyCollector_block_invoke;
//       local_70 = &___block_descriptor_40_e8_32s_e20_v24__0_8__NSError_16l;
//       local_58 = uVar6;
//       local_68 = (*(code *)PTR__objc_retain_00124190)(local_18);
//       (*(code *)puVar1)(uVar3,puVar2,uVar6,&local_88);
//     }
//   }
//   return;
// }
//
void afp33_c_0x400b8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x40358 | isLotteryURL ----
// evidence: capture/decompiled-arm64/c-functions/00040358___isLotteryURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isLotteryURL(ID param_1)
//
// {
//   ID IVar1;
//   ID self;
//   byte local_34;
//   byte local_11;
//
//   if (param_1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::absoluteString(param_1);
//     self = objc_stub::lowercaseString(IVar1);
//     (*(code *)PTR__objc_release_00124188)(IVar1);
//     IVar1 = objc_stub::containsString_(self,&cf_180020010001279274);
//     local_34 = 1;
//     if ((IVar1 & 1) == 0) {
//       IVar1 = objc_stub::containsString_(self,&cf_lotterymachine);
//       local_34 = 1;
//       if ((IVar1 & 1) == 0) {
//         IVar1 = objc_stub::containsString_(self,&cf_antforestdraw);
//         local_34 = (byte)IVar1;
//       }
//     }
//     local_11 = local_34 & 1;
//   }
//   return local_11;
// }
//
void afp33_c_0x40358(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x40638 | isRewardTaskURL ----
// evidence: capture/decompiled-arm64/c-functions/00040638___isRewardTaskURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isRewardTaskURL(ID param_1)
//
// {
//   ulong uVar1;
//   ID IVar2;
//   ID self;
//   byte local_34;
//   byte local_11;
//
//   if (param_1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     uVar1 = _isEnergyRainURL(param_1);
//     if ((uVar1 & 1) == 0) {
//       uVar1 = _isForestHomeURL(param_1);
//       if ((uVar1 & 1) == 0) {
//         uVar1 = _isLotteryURL(param_1);
//         if ((uVar1 & 1) == 0) {
//           IVar2 = objc_stub::absoluteString(param_1);
//           self = objc_stub::lowercaseString(IVar2);
//           (*(code *)PTR__objc_release_00124188)(IVar2);
//           IVar2 = objc_stub::containsString_(self,&cf_lottery);
//           local_34 = 1;
//           if ((IVar2 & 1) == 0) {
//             IVar2 = objc_stub::containsString_(self,&cf_draw);
//             local_34 = 1;
//             if ((IVar2 & 1) == 0) {
//               IVar2 = objc_stub::containsString_(self,&cf_vitality);
//               local_34 = 1;
//               if ((IVar2 & 1) == 0) {
//                 IVar2 = objc_stub::containsString_(self,&cf_exchange_html);
//                 local_34 = (byte)IVar2;
//               }
//             }
//           }
//           local_11 = local_34 & 1;
//         }
//         else {
//           local_11 = 0;
//         }
//       }
//       else {
//         local_11 = 0;
//       }
//     }
//     else {
//       local_11 = 0;
//     }
//   }
//   return local_11;
// }
//
void afp33_c_0x40638(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x40840 | isOceanURL ----
// evidence: capture/decompiled-arm64/c-functions/00040840___isOceanURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isOceanURL(ID param_1)
//
// {
//   ID IVar1;
//   ID self;
//   byte local_34;
//   byte local_11;
//
//   if (param_1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::absoluteString(param_1);
//     self = objc_stub::lowercaseString(IVar1);
//     (*(code *)PTR__objc_release_00124188)(IVar1);
//     IVar1 = objc_stub::containsString_(self,&cf_2021003115672468);
//     local_34 = 1;
//     if ((IVar1 & 1) == 0) {
//       IVar1 = objc_stub::containsString_(self,&cf_antocean);
//       local_34 = (byte)IVar1;
//     }
//     local_11 = local_34 & 1;
//   }
//   return local_11;
// }
//
void afp33_c_0x40840(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x40c00 | isAIFishURL ----
// evidence: capture/decompiled-arm64/c-functions/00040c00___isAIFishURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isAIFishURL(ID param_1)
//
// {
//   ID IVar1;
//   ID self;
//   byte local_34;
//   byte local_11;
//
//   if (param_1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::absoluteString(param_1);
//     self = objc_stub::lowercaseString(IVar1);
//     (*(code *)PTR__objc_release_00124188)(IVar1);
//     IVar1 = objc_stub::containsString_(self,&cf_180020010001290531);
//     local_34 = 1;
//     if ((IVar1 & 1) == 0) {
//       IVar1 = objc_stub::containsString_(self,&cf_aifish);
//       local_34 = 1;
//       if ((IVar1 & 1) == 0) {
//         IVar1 = objc_stub::containsString_(self,&cf_antaifish);
//         local_34 = (byte)IVar1;
//       }
//     }
//     local_11 = local_34 & 1;
//   }
//   return local_11;
// }
//
void afp33_c_0x40c00(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x40d68 | isFarmURL ----
// evidence: capture/decompiled-arm64/c-functions/00040d68___isFarmURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isFarmURL(ID param_1)
//
// {
//   bool bVar1;
//   ID IVar2;
//   ID self;
//   byte local_44;
//   byte local_11;
//
//   if (param_1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     bVar1 = AntForestManager::isManorURL_((ID)PTR_AntForestManager_001416e8,param_1);
//     if ((bVar1 & 1) == 0) {
//       IVar2 = objc_stub::absoluteString(param_1);
//       self = objc_stub::lowercaseString(IVar2);
//       (*(code *)PTR__objc_release_00124188)(IVar2);
//       IVar2 = objc_stub::containsString_(self,&cf_66666674);
//       if (((((IVar2 & 1) == 0) &&
//            (IVar2 = objc_stub::containsString_(self,&cf_2017090512380701), (IVar2 & 1) == 0)) &&
//           (IVar2 = objc_stub::containsString_(self,&cf_antfarm), (IVar2 & 1) == 0)) &&
//          (IVar2 = objc_stub::containsString_(self,&cf_ant_farm), (IVar2 & 1) == 0)) {
//         IVar2 = objc_stub::containsString_(self,&cf_alipayfarm);
//         local_44 = 1;
//         if ((IVar2 & 1) == 0) {
//           IVar2 = objc_stub::containsString_(self,&cf_tmfarm);
//           local_44 = 1;
//           if ((IVar2 & 1) == 0) {
//             IVar2 = objc_stub::containsString_(self,&cf_babafarm);
//             local_44 = 1;
//             if ((IVar2 & 1) == 0) {
//               IVar2 = objc_stub::containsString_(self,&cf_orchard);
//               local_44 = 1;
//               if ((IVar2 & 1) == 0) {
//                 IVar2 = objc_stub::containsString_(self,&cf_180020010001263018);
//                 local_44 = 1;
//                 if ((IVar2 & 1) == 0) {
//                   IVar2 = objc_stub::containsString_(self,&cf_68687599);
//                   local_44 = (byte)IVar2;
//                 }
//               }
//             }
//           }
//         }
//         local_11 = local_44 & 1;
//       }
//       else {
//         local_11 = 0;
//       }
//     }
//     else {
//       local_11 = 0;
//     }
//   }
//   return local_11;
// }
//
void afp33_c_0x40d68(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x413b4 | showLogPanel ----
// evidence: capture/decompiled-arm64/c-functions/000413b4___showLogPanel.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _showLogPanel(undefined8 param_1)
//
// {
//   int iVar1;
//   undefined8 uVar2;
//   ID IVar3;
//   ID IVar4;
//   ID IVar5;
//   ID IVar6;
//   ID self;
//   double in_d3;
//   uint local_8c;
//   ID local_58;
//   ID local_50;
//   ID local_40;
//   ID local_38;
//   ID local_30;
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_50 = (*(code *)PTR__objc_retain_00124190)(param_1);
//   while( true ) {
//     local_8c = 0;
//     if (local_50 != 0) {
//       uVar2 = _objc_opt_class(PTR__OBJC_CLASS___UIViewController_00141778);
//       local_8c = _objc_opt_isKindOfClass(local_50,uVar2);
//       local_8c = local_8c ^ 1;
//     }
//     if ((local_8c & 1) == 0) break;
//     IVar3 = objc_stub::nextResponder(local_50);
//     (*(code *)PTR__objc_release_00124188)(local_50);
//     local_50 = IVar3;
//   }
//   local_58 = (*(code *)PTR__objc_retain_00124190)(local_50);
//   if (local_58 == 0) {
//     IVar3 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
//     IVar4 = UIApplication::keyWindow(IVar3);
//     local_58 = UIApplication::rootViewController(IVar4);
//     (*(code *)PTR__objc_release_00124188)(0);
//     (*(code *)PTR__objc_release_00124188)(IVar4);
//     (*(code *)PTR__objc_release_00124188)(IVar3);
//   }
//   while( true ) {
//     IVar3 = objc_stub::presentedViewController(local_58);
//     (*(code *)PTR__objc_release_00124188)();
//     if (IVar3 == 0) break;
//     IVar3 = objc_stub::presentedViewController(local_58);
//     (*(code *)PTR__objc_release_00124188)(local_58);
//     local_58 = IVar3;
//   }
//   if (local_58 != 0) {
//     IVar3 = _objc_alloc_init(PTR_AntForestGoddessPanel_001418b8);
//     objc_stub::setModalPresentationStyle_(IVar3,1);
//     iVar1 = ___isPlatformVersionAtLeast(2,0x10,0);
//     if (iVar1 == 0) {
//       IVar4 = UISheetPresentationControllerDetent::mediumDetent
//                         ((ID)PTR__OBJC_CLASS___UISheetPresentationControllerDetent_00141828);
//       local_40 = IVar4;
//       IVar5 = UISheetPresentationControllerDetent::largeDetent
//                         ((ID)PTR__OBJC_CLASS___UISheetPresentationControllerDetent_00141828);
//       local_38 = IVar5;
//       IVar6 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_40,2);
//       self = objc_stub::sheetPresentationController(IVar3);
//       objc_stub::setDetents_(self,IVar6);
//       (*(code *)PTR__objc_release_00124188)(self);
//       (*(code *)PTR__objc_release_00124188)(IVar6);
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//       IVar4 = UIScreen::mainScreen((ID)PTR__OBJC_CLASS___UIScreen_00141840);
//       UIScreen::bounds(IVar4);
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//       if (in_d3 <= 736.0) {
//         uVar2 = *(undefined8 *)PTR__UISheetPresentationControllerDetentIdentifierLarge_00124080;
//         IVar4 = objc_stub::sheetPresentationController(IVar3);
//         objc_stub::setSelectedDetentIdentifier_(IVar4,uVar2);
//         (*(code *)PTR__objc_release_00124188)(IVar4);
//       }
//     }
//     else {
//       IVar4 = UISheetPresentationControllerDetent::customDetentWithIdentifier_resolver_
//                         ((ID)PTR__OBJC_CLASS___UISheetPresentationControllerDetent_00141828,&cf_log,
//                          &___block_literal_global_2014);
//       local_30 = IVar4;
//       IVar5 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_30,1);
//       IVar6 = objc_stub::sheetPresentationController(IVar3);
//       objc_stub::setDetents_(IVar6,IVar5);
//       (*(code *)PTR__objc_release_00124188)(IVar6);
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//     }
//     objc_stub::presentViewController_animated_completion_(local_58,IVar3,1);
//   }
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return;
// }
//
void afp33_c_0x413b4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x41900 | __Block_byref_object_copy_ ----
// evidence: capture/decompiled-arm64/c-functions/00041900_____Block_byref_object_copy_.c
//
// /* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
//
// void ___Block_byref_object_copy_(long param_1,long param_2)
//
// {
//   *(undefined8 *)(param_1 + 0x28) = *(undefined8 *)(param_2 + 0x28);
//   return;
// }
//
void afp33_c_0x41900(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4193c | __Block_byref_object_dispose_ ----
// evidence: capture/decompiled-arm64/c-functions/0004193c_____Block_byref_object_dispose_.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___Block_byref_object_dispose_(long param_1)
//
// {
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   return;
// }
//
void afp33_c_0x4193c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x41ccc | finishForestHomeStart ----
// evidence: capture/decompiled-arm64/c-functions/00041ccc___finishForestHomeStart.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
//
// void _finishForestHomeStart(long param_1,ID param_2)
//
// {
//   undefined *puVar1;
//   bool bVar2;
//   ID IVar3;
//   dispatch_time_t dVar4;
//   double extraout_d0;
//   undefined *local_68;
//   undefined4 local_60;
//   undefined4 local_5c;
//   code *local_58;
//   undefined *local_50;
//   undefined8 local_48;
//   ID local_38;
//   char local_29;
//   long local_28;
//   ID local_20;
//   long local_18;
//
//   local_29 = '\0';
//   bVar2 = true;
//   local_20 = param_2;
//   local_18 = param_1;
//   if ((param_1 != 0) && (bVar2 = true, param_2 != 0)) {
//     local_28 = _objc_getAssociatedObject(param_1,_ForestHomeStartKey);
//     local_29 = '\x01';
//     bVar2 = local_28 == 0;
//   }
//   if (local_29 != '\0') {
//     (*(code *)PTR__objc_release_00124188)(local_28);
//   }
//   if (!bVar2) {
//     local_38 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//     AntForestManager::setJsBridge_(local_38,local_20);
//     _objc_setAssociatedObject(local_18,_ForestHomeStartKey,0,1);
//     IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//     NSDate::timeIntervalSince1970(IVar3);
//     (*(code *)PTR__objc_release_00124188)(IVar3);
//     if (30.0 < extraout_d0 - _finishForestHomeStart_sLastHomeBridgeLogTime) {
//       _finishForestHomeStart_sLastHomeBridgeLogTime = extraout_d0;
//       objc_stub::recordStage_(local_38,&cf_6eS);
//     }
//     _startSilentRewardContext(local_18);
//     IVar3 = objc_stub::enableWaterOnLaunch(local_38);
//     if ((IVar3 & 1) == 0) {
//       IVar3 = objc_stub::enableAutoCollect(local_38);
//       if ((IVar3 & 1) != 0) {
//         IVar3 = objc_stub::isScanRunning(local_38);
//         if ((IVar3 & 1) == 0) {
//           objc_stub::recordStage_(local_38,&cf_e);
//           dVar4 = _dispatch_time(0,3500000000);
//           puVar1 = PTR___dispatch_main_q_00124240;
//           local_68 = PTR___NSConcreteStackBlock_00124210;
//           local_60 = 0xc2000000;
//           local_5c = 0;
//           local_58 = ___finishForestHomeStart_block_invoke;
//           local_50 = &___block_descriptor_40_e8_32s_e5_v8__0l;
//           local_48 = (*(code *)PTR__objc_retain_00124190)(local_38);
//           _dispatch_after(dVar4,puVar1,&local_68);
//           (*(code *)PTR__objc_release_00124188)(puVar1);
//         }
//         else {
//           objc_stub::recordStage_(local_38,&cf_e);
//         }
//       }
//     }
//     else {
//       objc_stub::startLaunchWateringThenCollect(local_38);
//     }
//   }
//   return;
// }
//
void afp33_c_0x41ccc(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4200c | __copy_helper_block_e8_32r40r ----
// evidence: capture/decompiled-arm64/c-functions/0004200c_____copy_helper_block_e8_32r40r.c
//
// void ___copy_helper_block_e8_32r40r(long param_1,long param_2)
//
// {
//   __Block_object_assign((void *)(param_1 + 0x20),*(void **)(param_2 + 0x20),8);
//   __Block_object_assign((void *)(param_1 + 0x28),*(void **)(param_2 + 0x28),8);
//   return;
// }
//
void afp33_c_0x4200c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x42068 | __destroy_helper_block_e8_32r40r ----
// evidence: capture/decompiled-arm64/c-functions/00042068_____destroy_helper_block_e8_32r40r.c
//
// void ___destroy_helper_block_e8_32r40r(long param_1)
//
// {
//   __Block_object_dispose(*(void **)(param_1 + 0x28),8);
//   __Block_object_dispose(*(void **)(param_1 + 0x20),8);
//   return;
// }
//
void afp33_c_0x42068(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x42218 | isNewPatrolURL ----
// evidence: capture/decompiled-arm64/c-functions/00042218___isNewPatrolURL.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isNewPatrolURL(ID param_1,ID param_2)
//
// {
//   bool bVar1;
//   ID IVar2;
//   SEL op;
//   ulong uVar3;
//   undefined8 uVar4;
//   ID IVar5;
//   ID IVar6;
//   ID IVar7;
//   long lVar8;
//   ID local_1d8;
//   ulong local_1b0;
//   ulong local_1a8;
//   cfstringStruct *local_188;
//   ID local_150;
//   undefined1 auStack_130 [8];
//   long local_128;
//   long *local_120;
//   undefined8 local_f0;
//   int local_e4;
//   ID local_e0;
//   bool local_d1;
//   cfstringStruct *local_d0;
//   ID local_c8;
//   ID local_c0;
//   ID local_b8;
//   byte local_a9;
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_c0 = param_2;
//   local_b8 = param_1;
//   IVar2 = objc_stub::absoluteString(param_1);
//   local_d1 = false;
//   if (IVar2 == 0) {
//     local_188 = &cf___;
//   }
//   else {
//     local_188 = (cfstringStruct *)objc_stub::absoluteString(local_b8);
//     local_d0 = local_188;
//   }
//   local_d1 = IVar2 != 0;
//   local_c8 = (*(code *)PTR__objc_retain_00124190)(local_188);
//   if ((local_d1 & 1U) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_d0);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar2);
//   local_e0 = objc_stub::lowercaseString(local_c8);
//   IVar2 = objc_stub::containsString_(local_c8,&cf_180020010001293606);
//   if ((((((IVar2 & 1) == 0) &&
//         (IVar2 = objc_stub::containsString_(local_c8,&cf_2060090000398301), (IVar2 & 1) == 0)) &&
//        (IVar2 = objc_stub::containsString_(local_e0,&cf_forest_guardian), (IVar2 & 1) == 0)) &&
//       ((IVar2 = objc_stub::containsString_(local_e0,&cf_guardian), (IVar2 & 1) == 0 &&
//        (IVar2 = objc_stub::containsString_(local_e0,&cf_monopoly), (IVar2 & 1) == 0)))) &&
//      ((IVar2 = objc_stub::containsString_(local_e0,&cf_patrol), (IVar2 & 1) == 0 &&
//       ((IVar2 = objc_stub::containsString_(local_e0,&cf_antisle), (IVar2 & 1) == 0 &&
//        (IVar2 = objc_stub::containsString_(local_e0,&cf_hsdwy), (IVar2 & 1) == 0)))))) {
//     _memset(auStack_130,0,0x40);
//     IVar2 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139268);
//     local_1a8 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                           (IVar2,auStack_130,auStack_a8,0x10);
//     if (local_1a8 != 0) {
//       lVar8 = *local_120;
//       local_1b0 = 0;
//       do {
//         do {
//           if (*local_120 - lVar8 != 0) {
//             _objc_enumerationMutation(*local_120 - lVar8,IVar2);
//           }
//           local_f0 = *(undefined8 *)(local_128 + local_1b0 * 8);
//           op = (SEL)_NSSelectorFromString(local_f0);
//           uVar3 = _objc_opt_respondsToSelector(local_c0,op);
//           if ((uVar3 & 1) != 0) {
//             local_1d8 = _objc_msgSend(local_c0,op);
//             uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//             uVar3 = _objc_opt_isKindOfClass(local_1d8,uVar4);
//             bVar1 = (uVar3 & 1) == 0;
//             if (bVar1) {
//               local_1d8 = objc_stub::description(local_1d8);
//               local_150 = local_1d8;
//             }
//             IVar5 = (*(code *)PTR__objc_retain_00124190)(local_1d8);
//             if (bVar1) {
//               (*(code *)PTR__objc_release_00124188)(local_150);
//             }
//             IVar6 = objc_stub::lowercaseString(IVar5);
//             IVar7 = objc_stub::containsString_(IVar5,&cf_180020010001293606);
//             if (((((((IVar7 & 1) == 0) &&
//                    (IVar7 = objc_stub::containsString_(IVar5,&cf_2060090000398301), (IVar7 & 1) == 0
//                    )) && (IVar7 = objc_stub::containsString_(IVar6,&cf_monopoly), (IVar7 & 1) == 0))
//                  && (((IVar7 = objc_stub::containsString_(IVar6,&cf_patrol), (IVar7 & 1) == 0 &&
//                       (IVar7 = objc_stub::containsString_(IVar6,&cf_antisle), (IVar7 & 1) == 0)) &&
//                      ((IVar6 = objc_stub::containsString_(IVar6,&cf_hsdwy), (IVar6 & 1) == 0 &&
//                       ((IVar6 = objc_stub::containsString_(IVar5,&cf_Ob0W), (IVar6 & 1) == 0 &&
//                        (IVar6 = objc_stub::containsString_(IVar5,&cf__b), (IVar6 & 1) == 0))))))))
//                 && (IVar6 = objc_stub::containsString_(IVar5,&cfstringStruct_001298d8),
//                    (IVar6 & 1) == 0)) &&
//                ((IVar6 = objc_stub::containsString_(IVar5,&cf_WSN_q_), (IVar6 & 1) == 0 &&
//                 (IVar5 = objc_stub::containsString_(IVar5,&cf__q_RirV), (IVar5 & 1) == 0)))) {
//               local_e4 = 0;
//             }
//             else {
//               local_a9 = 1;
//               local_e4 = 1;
//             }
//             if (local_e4 != 0) goto LAB_000427c0;
//           }
//           local_1b0 = local_1b0 + 1;
//         } while (local_1b0 < local_1a8);
//         local_1a8 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                               (IVar2,auStack_130,auStack_a8,0x10);
//         local_1b0 = 0;
//       } while (local_1a8 != 0);
//     }
//     local_e4 = 0;
// LAB_000427c0:
//     (*(code *)PTR__objc_release_00124188)(IVar2);
//     if (local_e4 == 0) {
//       local_a9 = 0;
//       local_e4 = 1;
//     }
//   }
//   else {
//     local_a9 = 1;
//     local_e4 = 1;
//   }
//   local_e0 = 0;
//   local_c8 = 0;
//   local_c0 = 0;
//   local_b8 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_a9 & 1;
// }
//
void afp33_c_0x42218(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x42870 | installMonopolyAutoPilot ----
// evidence: capture/decompiled-arm64/c-functions/00042870___installMonopolyAutoPilot.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _installMonopolyAutoPilot(undefined8 param_1)
//
// {
//   undefined *puVar1;
//   undefined8 uVar2;
//   ulong uVar3;
//   undefined8 uVar4;
//
//   uVar2 = _findWebViewInController(param_1);
//   puVar1 = PTR_s_evaluateJavaScript_completionHan_00141670;
//   uVar3 = _objc_opt_respondsToSelector(uVar2,PTR_s_evaluateJavaScript_completionHan_00141670);
//   if ((uVar3 & 1) != 0) {
//     uVar4 = (*(code *)PTR__objc_retain_00124190)(&cf__);
//     (*(code *)PTR__objc_msgSend_00124158)(uVar2,puVar1,uVar4,&___block_literal_global_2063);
//   }
//   return;
// }
//
void afp33_c_0x42870(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x42bf8 | isForestResponse ----
// evidence: capture/decompiled-arm64/c-functions/00042bf8___isForestResponse.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Restarted to delay deadcode elimination for space: stack */
//
// byte _isForestResponse(undefined8 param_1)
//
// {
//   bool bVar1;
//   bool bVar2;
//   bool bVar3;
//   bool bVar4;
//   bool bVar5;
//   bool bVar6;
//   bool bVar7;
//   bool bVar8;
//   byte bVar9;
//   undefined8 uVar10;
//   ulong uVar11;
//   ID self;
//   ID IVar12;
//   ID self_00;
//   ID local_160;
//   ID local_130;
//   ID local_120;
//   ID local_110;
//   ID local_100;
//   ID local_f0;
//   ID local_e0;
//   ID local_d0;
//   ID local_c0;
//   ID local_b0;
//   ID local_a0;
//   ID local_90;
//   ID local_80;
//   ID local_70;
//   ID local_60;
//   bool local_51;
//   ID local_50;
//   byte local_21;
//
//   uVar10 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar11 = _objc_opt_isKindOfClass(param_1,uVar10);
//   if ((uVar11 & 1) == 0) {
//     local_21 = 0;
//   }
//   else {
//     self = (*(code *)PTR__objc_retain_00124190)(param_1);
//     IVar12 = objc_stub::objectForKeyedSubscript_(self,&cf_resData);
//     uVar10 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//     uVar11 = _objc_opt_isKindOfClass(IVar12,uVar10);
//     local_51 = (uVar11 & 1) == 0;
//     if (local_51) {
//       local_160 = 0;
//     }
//     else {
//       local_160 = objc_stub::objectForKeyedSubscript_(self,&cf_resData);
//       local_50 = local_160;
//     }
//     local_51 = !local_51;
//     self_00 = (*(code *)PTR__objc_retain_00124190)(local_160);
//     if (local_51) {
//       (*(code *)PTR__objc_release_00124188)(local_50);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar12);
//     IVar12 = objc_stub::objectForKeyedSubscript_(self,&cf_bubbles);
//     bVar3 = false;
//     bVar2 = false;
//     bVar1 = false;
//     bVar7 = true;
//     if (IVar12 == 0) {
//       local_60 = objc_stub::objectForKeyedSubscript_(self,&cf_wateringBubbles);
//       bVar3 = true;
//       bVar7 = true;
//       if (local_60 == 0) {
//         local_70 = objc_stub::objectForKeyedSubscript_(self_00,&cf_bubbles);
//         bVar2 = true;
//         bVar7 = true;
//         if (local_70 == 0) {
//           local_80 = objc_stub::objectForKeyedSubscript_(self_00,&cf_wateringBubbles);
//           bVar1 = true;
//           bVar7 = local_80 != 0;
//         }
//       }
//     }
//     if (bVar1) {
//       (*(code *)PTR__objc_release_00124188)(local_80);
//     }
//     if (bVar2) {
//       (*(code *)PTR__objc_release_00124188)(local_70);
//     }
//     if (bVar3) {
//       (*(code *)PTR__objc_release_00124188)(local_60);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar12);
//     IVar12 = objc_stub::objectForKeyedSubscript_(self,&cf_userBaseInfo);
//     bVar6 = false;
//     bVar5 = false;
//     bVar4 = false;
//     bVar3 = false;
//     bVar2 = false;
//     bVar1 = false;
//     bVar8 = true;
//     if (IVar12 == 0) {
//       local_90 = objc_stub::objectForKeyedSubscript_(self,&cf_loginUserBaseInfo);
//       bVar6 = true;
//       bVar8 = true;
//       if (local_90 == 0) {
//         local_a0 = objc_stub::objectForKeyedSubscript_(self,&cf_userEnergy);
//         bVar5 = true;
//         bVar8 = true;
//         if (local_a0 == 0) {
//           local_b0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_userBaseInfo);
//           bVar4 = true;
//           bVar8 = true;
//           if (local_b0 == 0) {
//             local_c0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_loginUserBaseInfo);
//             bVar3 = true;
//             bVar8 = true;
//             if (local_c0 == 0) {
//               local_d0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_userEnergy);
//               bVar2 = true;
//               bVar8 = true;
//               if (local_d0 == 0) {
//                 local_e0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_combineHandlerVOMap);
//                 bVar1 = true;
//                 bVar8 = local_e0 != 0;
//               }
//             }
//           }
//         }
//       }
//     }
//     if (bVar1) {
//       (*(code *)PTR__objc_release_00124188)(local_e0);
//     }
//     if (bVar2) {
//       (*(code *)PTR__objc_release_00124188)(local_d0);
//     }
//     if (bVar3) {
//       (*(code *)PTR__objc_release_00124188)(local_c0);
//     }
//     if (bVar4) {
//       (*(code *)PTR__objc_release_00124188)(local_b0);
//     }
//     if (bVar5) {
//       (*(code *)PTR__objc_release_00124188)(local_a0);
//     }
//     if (bVar6) {
//       (*(code *)PTR__objc_release_00124188)(local_90);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar12);
//     bVar9 = _isPkOrPvpOrLeaderboardResponse(param_1);
//     bVar5 = false;
//     bVar4 = false;
//     bVar3 = false;
//     bVar2 = false;
//     bVar1 = false;
//     if ((!bVar7) || (local_21 = 1, !bVar8)) {
//       local_f0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_totalDatas);
//       bVar5 = true;
//       local_21 = 1;
//       if (local_f0 == 0) {
//         local_100 = objc_stub::objectForKeyedSubscript_(self_00,&cf_friendRanking);
//         bVar4 = true;
//         local_21 = 1;
//         if (local_100 == 0) {
//           local_110 = objc_stub::objectForKeyedSubscript_(self_00,&cf_myself);
//           bVar3 = true;
//           local_21 = 1;
//           if (local_110 == 0) {
//             local_120 = objc_stub::objectForKeyedSubscript_(self_00,&cf_friendId);
//             bVar2 = true;
//             local_21 = 1;
//             if (local_120 == 0) {
//               local_130 = objc_stub::objectForKeyedSubscript_(self_00,&cf_combineHandlerVOMap);
//               bVar1 = true;
//               local_21 = 1;
//               if (local_130 == 0) {
//                 local_21 = bVar9;
//               }
//             }
//           }
//         }
//       }
//     }
//     local_21 = local_21 & 1;
//     if (bVar1) {
//       (*(code *)PTR__objc_release_00124188)(local_130);
//     }
//     if (bVar2) {
//       (*(code *)PTR__objc_release_00124188)(local_120);
//     }
//     if (bVar3) {
//       (*(code *)PTR__objc_release_00124188)(local_110);
//     }
//     if (bVar4) {
//       (*(code *)PTR__objc_release_00124188)(local_100);
//     }
//     if (bVar5) {
//       (*(code *)PTR__objc_release_00124188)(local_f0);
//     }
//   }
//   return local_21;
// }
//
void afp33_c_0x42bf8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4362c | isMyHomeResponse ----
// evidence: capture/decompiled-arm64/c-functions/0004362c___isMyHomeResponse.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Restarted to delay deadcode elimination for space: stack */
//
// byte _isMyHomeResponse(undefined8 param_1,ID param_2)
//
// {
//   bool bVar1;
//   bool bVar2;
//   bool bVar3;
//   bool bVar4;
//   bool bVar5;
//   bool bVar6;
//   bool bVar7;
//   bool bVar8;
//   undefined8 uVar9;
//   ulong uVar10;
//   ID IVar11;
//   ID IVar12;
//   ID IVar13;
//   ID IVar14;
//   ID IVar15;
//   byte local_258;
//   ID local_250;
//   ID local_238;
//   ID local_228;
//   ID local_218;
//   uint local_1dc;
//   ID local_1d8;
//   undefined8 local_1c0;
//   ID local_190;
//   ID local_180;
//   bool local_171;
//   ID local_170;
//   bool local_161;
//   ID local_160;
//   bool local_151;
//   ID local_150;
//   ID local_140;
//   ID local_130;
//   ID local_120;
//   ID local_110;
//   ID local_100;
//   ID local_f0;
//   ID local_e0;
//   ID local_d0;
//   ID local_b8;
//   ID local_a8;
//   ID local_98;
//   ID local_88;
//   ID local_78;
//   bool local_59;
//   ID local_58;
//   byte local_21;
//
//   uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar10 = _objc_opt_isKindOfClass(param_1,uVar9);
//   if ((uVar10 & 1) == 0) {
//     local_1c0 = 0;
//   }
//   else {
//     local_1c0 = param_1;
//   }
//   IVar11 = (*(code *)PTR__objc_retain_00124190)(local_1c0);
//   if (IVar11 == 0) {
//     local_21 = 0;
//   }
//   else {
//     IVar12 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_resData);
//     uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//     uVar10 = _objc_opt_isKindOfClass(IVar12,uVar9);
//     local_59 = (uVar10 & 1) == 0;
//     if (local_59) {
//       local_1d8 = IVar11;
//     }
//     else {
//       local_58 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_resData);
//       local_1d8 = local_58;
//     }
//     local_59 = !local_59;
//     IVar13 = (*(code *)PTR__objc_retain_00124190)(local_1d8);
//     if (local_59) {
//       (*(code *)PTR__objc_release_00124188)(local_58);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar12);
//     uVar10 = _isPkOrPvpOrLeaderboardResponse(param_1);
//     if ((uVar10 & 1) == 0) {
//       IVar12 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_nextAction);
//       IVar14 = objc_stub::isEqualToString_(IVar12,&cf_Friend);
//       local_1dc = 1;
//       if ((IVar14 & 1) == 0) {
//         IVar14 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_nextAction);
//         IVar15 = objc_stub::isEqualToString_(IVar14,&cf_Friend);
//         local_1dc = (uint)IVar15;
//         (*(code *)PTR__objc_release_00124188)(IVar14);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar12);
//       if ((local_1dc & 1) == 0) {
//         IVar12 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_userEnergy);
//         bVar5 = false;
//         bVar4 = false;
//         bVar3 = false;
//         bVar1 = false;
//         bVar2 = false;
//         bVar8 = true;
//         if (IVar12 == 0) {
//           local_78 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_userEnergy);
//           bVar5 = true;
//           bVar8 = true;
//           if (local_78 == 0) {
//             local_88 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_bubbles);
//             bVar4 = true;
//             bVar8 = true;
//             if (local_88 == 0) {
//               local_98 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_bubbles);
//               bVar3 = true;
//               bVar8 = true;
//               if (local_98 == 0) {
//                 local_a8 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_wateringBubbles);
//                 bVar1 = true;
//                 bVar8 = true;
//                 if (local_a8 == 0) {
//                   local_b8 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_wateringBubbles);
//                   bVar2 = true;
//                   bVar8 = local_b8 != 0;
//                 }
//               }
//             }
//           }
//         }
//         if (bVar2) {
//           (*(code *)PTR__objc_release_00124188)(local_b8);
//         }
//         if (bVar1) {
//           (*(code *)PTR__objc_release_00124188)(local_a8);
//         }
//         if (bVar3) {
//           (*(code *)PTR__objc_release_00124188)(local_98);
//         }
//         if (bVar4) {
//           (*(code *)PTR__objc_release_00124188)(local_88);
//         }
//         if (bVar5) {
//           (*(code *)PTR__objc_release_00124188)(local_78);
//         }
//         (*(code *)PTR__objc_release_00124188)(IVar12);
//         if (bVar8) {
//           IVar12 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_userBaseInfo);
//           uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//           uVar10 = _objc_opt_isKindOfClass(IVar12,uVar9);
//           bVar7 = false;
//           bVar6 = false;
//           bVar8 = false;
//           bVar5 = false;
//           bVar4 = false;
//           bVar3 = false;
//           bVar2 = false;
//           bVar1 = false;
//           local_151 = false;
//           local_161 = false;
//           local_171 = false;
//           if ((uVar10 & 1) == 0) {
//             local_e0 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_userBaseInfo);
//             bVar6 = true;
//             uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//             uVar10 = _objc_opt_isKindOfClass(local_e0,uVar9);
//             if ((uVar10 & 1) == 0) {
//               local_100 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_loginUserBaseInfo);
//               bVar5 = true;
//               uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//               uVar10 = _objc_opt_isKindOfClass(local_100,uVar9);
//               if ((uVar10 & 1) == 0) {
//                 local_120 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_combineHandlerVOMap);
//                 bVar3 = true;
//                 local_130 = objc_stub::objectForKeyedSubscript_(local_120,&cf_userInfo);
//                 bVar2 = true;
//                 local_140 = objc_stub::objectForKeyedSubscript_(local_130,&cf_userBaseInfo);
//                 bVar1 = true;
//                 uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//                 uVar10 = _objc_opt_isKindOfClass(local_140,uVar9);
//                 local_151 = (uVar10 & 1) == 0;
//                 if (local_151) {
//                   local_250 = 0;
//                 }
//                 else {
//                   local_150 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_combineHandlerVOMap);
//                   local_160 = objc_stub::objectForKeyedSubscript_(local_150,&cf_userInfo);
//                   local_250 = objc_stub::objectForKeyedSubscript_(local_160,&cf_userBaseInfo);
//                   local_170 = local_250;
//                 }
//                 local_161 = !local_151;
//                 local_171 = !local_151;
//                 local_151 = !local_151;
//                 local_238 = local_250;
//               }
//               else {
//                 local_238 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_loginUserBaseInfo);
//                 bVar4 = true;
//                 local_110 = local_238;
//               }
//               local_228 = local_238;
//             }
//             else {
//               local_228 = objc_stub::objectForKeyedSubscript_(IVar13,&cf_userBaseInfo);
//               bVar8 = true;
//               local_f0 = local_228;
//             }
//             local_218 = local_228;
//           }
//           else {
//             local_218 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_userBaseInfo);
//             bVar7 = true;
//             local_d0 = local_218;
//           }
//           IVar11 = (*(code *)PTR__objc_retain_00124190)(local_218);
//           if (local_171) {
//             (*(code *)PTR__objc_release_00124188)(local_170);
//           }
//           if (local_161) {
//             (*(code *)PTR__objc_release_00124188)(local_160);
//           }
//           if (local_151) {
//             (*(code *)PTR__objc_release_00124188)(local_150);
//           }
//           if (bVar1) {
//             (*(code *)PTR__objc_release_00124188)(local_140);
//           }
//           if (bVar2) {
//             (*(code *)PTR__objc_release_00124188)(local_130);
//           }
//           if (bVar3) {
//             (*(code *)PTR__objc_release_00124188)(local_120);
//           }
//           if (bVar4) {
//             (*(code *)PTR__objc_release_00124188)(local_110);
//           }
//           if (bVar5) {
//             (*(code *)PTR__objc_release_00124188)(local_100);
//           }
//           if (bVar8) {
//             (*(code *)PTR__objc_release_00124188)(local_f0);
//           }
//           if (bVar6) {
//             (*(code *)PTR__objc_release_00124188)(local_e0);
//           }
//           if (bVar7) {
//             (*(code *)PTR__objc_release_00124188)(local_d0);
//           }
//           (*(code *)PTR__objc_release_00124188)(IVar12);
//           IVar12 = objc_stub::myUserId(param_2);
//           IVar13 = objc_stub::length(IVar12);
//           local_258 = 0;
//           if (IVar13 != 0) {
//             local_180 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_userId);
//             local_190 = objc_stub::myUserId(param_2);
//             IVar11 = objc_stub::isEqualToString_(local_180);
//             local_258 = (byte)IVar11;
//           }
//           local_21 = local_258 & 1;
//           if (IVar13 != 0) {
//             (*(code *)PTR__objc_release_00124188)(local_190);
//             (*(code *)PTR__objc_release_00124188)(local_180);
//           }
//           (*(code *)PTR__objc_release_00124188)(IVar12);
//         }
//         else {
//           local_21 = 0;
//         }
//       }
//       else {
//         local_21 = 0;
//       }
//     }
//     else {
//       local_21 = 0;
//     }
//   }
//   return local_21;
// }
//
void afp33_c_0x4362c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x44378 | tryAutoCollectWaterGift ----
// evidence: capture/decompiled-arm64/c-functions/00044378___tryAutoCollectWaterGift.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _tryAutoCollectWaterGift(void)
//
// {
//   ID IVar1;
//
//   IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//   AntForestManager::receiveAnimalPartnerEnergy(IVar1);
//   (*(code *)PTR__objc_release_00124188)(IVar1);
//   return;
// }
//
void afp33_c_0x44378(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x443c0 | isPkOrPvpOrLeaderboardResponse ----
// evidence: capture/decompiled-arm64/c-functions/000443c0___isPkOrPvpOrLeaderboardResponse.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Restarted to delay deadcode elimination for space: stack */
//
// undefined1 _isPkOrPvpOrLeaderboardResponse(undefined8 param_1)
//
// {
//   bool bVar1;
//   bool bVar2;
//   bool bVar3;
//   bool bVar4;
//   bool bVar5;
//   undefined *self;
//   bool bVar6;
//   bool bVar7;
//   bool bVar8;
//   undefined8 uVar9;
//   ulong uVar10;
//   ID IVar11;
//   ID IVar12;
//   ID self_00;
//   ID IVar13;
//   ID IVar14;
//   ID IVar15;
//   ID local_2f8;
//   ID local_2c8;
//   ID local_2b8;
//   ID local_2a8;
//   ID local_298;
//   ID local_288;
//   ID local_d8;
//   ID local_c0;
//   ID local_b0;
//   ID local_a0;
//   ID local_90;
//   ID local_80;
//   ID local_70;
//   ID local_60;
//   bool local_51;
//   ID local_50;
//   undefined1 local_21;
//
//   uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar10 = _objc_opt_isKindOfClass(param_1,uVar9);
//   if ((uVar10 & 1) == 0) {
//     local_21 = 0;
//   }
//   else {
//     IVar11 = (*(code *)PTR__objc_retain_00124190)(param_1);
//     IVar12 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_resData);
//     uVar9 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//     uVar10 = _objc_opt_isKindOfClass(IVar12,uVar9);
//     local_51 = (uVar10 & 1) == 0;
//     if (local_51) {
//       local_2f8 = IVar11;
//     }
//     else {
//       local_50 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_resData);
//       local_2f8 = local_50;
//     }
//     local_51 = !local_51;
//     self_00 = (*(code *)PTR__objc_retain_00124190)(local_2f8);
//     if (local_51) {
//       (*(code *)PTR__objc_release_00124188)(local_50);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar12);
//     IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_taskInfoList);
//     bVar5 = false;
//     bVar8 = false;
//     bVar4 = false;
//     bVar3 = false;
//     bVar2 = false;
//     bVar1 = false;
//     bVar7 = false;
//     bVar6 = true;
//     if (IVar12 == 0) {
//       local_60 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_taskInfoList);
//       bVar5 = true;
//       bVar6 = true;
//       if (local_60 == 0) {
//         local_70 = objc_stub::objectForKeyedSubscript_(self_00,&cf_taskList);
//         bVar8 = true;
//         bVar6 = true;
//         if (local_70 == 0) {
//           local_80 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_taskList);
//           bVar4 = true;
//           bVar6 = true;
//           if (local_80 == 0) {
//             local_90 = objc_stub::objectForKeyedSubscript_(self_00,&cf_antOceanTaskVOList);
//             bVar3 = true;
//             bVar6 = true;
//             if (local_90 == 0) {
//               local_a0 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_antOceanTaskVOList);
//               bVar2 = true;
//               bVar6 = true;
//               if (local_a0 == 0) {
//                 local_b0 = objc_stub::objectForKeyedSubscript_(self_00,&cf_signModel);
//                 bVar1 = true;
//                 bVar6 = true;
//                 if (local_b0 == 0) {
//                   local_c0 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_signModel);
//                   bVar7 = true;
//                   bVar6 = local_c0 != 0;
//                 }
//               }
//             }
//           }
//         }
//       }
//     }
//     if (bVar7) {
//       (*(code *)PTR__objc_release_00124188)(local_c0);
//     }
//     if (bVar1) {
//       (*(code *)PTR__objc_release_00124188)(local_b0);
//     }
//     if (bVar2) {
//       (*(code *)PTR__objc_release_00124188)(local_a0);
//     }
//     if (bVar3) {
//       (*(code *)PTR__objc_release_00124188)(local_90);
//     }
//     if (bVar4) {
//       (*(code *)PTR__objc_release_00124188)(local_80);
//     }
//     if (bVar8) {
//       (*(code *)PTR__objc_release_00124188)(local_70);
//     }
//     if (bVar5) {
//       (*(code *)PTR__objc_release_00124188)(local_60);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar12);
//     self = PTR__OBJC_CLASS___NSString_001416d0;
//     if (bVar6) {
//       local_21 = 0;
//     }
//     else {
//       IVar12 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_operationType);
//       if (IVar12 == 0) {
//         local_d8 = objc_stub::objectForKeyedSubscript_(self_00,&cf_operationType);
//       }
//       IVar13 = NSString::stringWithFormat_((ID)self,&cf___);
//       if (IVar12 == 0) {
//         (*(code *)PTR__objc_release_00124188)(local_d8);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar12);
//       uVar10 = _isStrictPkOperationName(IVar13);
//       if ((uVar10 & 1) == 0) {
//         IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_combineHandlerVOMap);
//         IVar13 = objc_stub::objectForKeyedSubscript_(IVar12,&cf_energyPvpInfo);
//         bVar7 = true;
//         if (IVar13 == 0) {
//           IVar14 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_combineHandlerVOMap);
//           IVar15 = objc_stub::objectForKeyedSubscript_(IVar14,&cf_energyPvpInfo);
//           bVar7 = IVar15 != 0;
//           (*(code *)PTR__objc_release_00124188)(IVar15);
//           (*(code *)PTR__objc_release_00124188)(IVar14);
//         }
//         (*(code *)PTR__objc_release_00124188)(IVar13);
//         (*(code *)PTR__objc_release_00124188)(IVar12);
//         if (bVar7) {
//           local_21 = 1;
//         }
//         else {
//           IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_combineHandlerVOMap);
//           IVar13 = objc_stub::objectForKeyedSubscript_(IVar12,&cf_energyChallengeRank);
//           bVar7 = true;
//           if (IVar13 == 0) {
//             IVar14 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_combineHandlerVOMap);
//             IVar15 = objc_stub::objectForKeyedSubscript_(IVar14,&cf_energyChallengeRank);
//             bVar7 = IVar15 != 0;
//             (*(code *)PTR__objc_release_00124188)(IVar15);
//             (*(code *)PTR__objc_release_00124188)(IVar14);
//           }
//           (*(code *)PTR__objc_release_00124188)(IVar13);
//           (*(code *)PTR__objc_release_00124188)(IVar12);
//           if (bVar7) {
//             local_21 = 1;
//           }
//           else {
//             IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_energyPvpInfo);
//             bVar7 = true;
//             if (IVar12 == 0) {
//               IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_energyPvpInfo);
//               bVar7 = IVar13 != 0;
//               (*(code *)PTR__objc_release_00124188)(IVar13);
//             }
//             (*(code *)PTR__objc_release_00124188)(IVar12);
//             if (bVar7) {
//               local_21 = 1;
//             }
//             else {
//               IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_energyChallengeRank);
//               bVar7 = true;
//               if (IVar12 == 0) {
//                 IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_energyChallengeRank);
//                 bVar7 = IVar13 != 0;
//                 (*(code *)PTR__objc_release_00124188)(IVar13);
//               }
//               (*(code *)PTR__objc_release_00124188)(IVar12);
//               if (bVar7) {
//                 local_21 = 1;
//               }
//               else {
//                 IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_rankDisplayParamsVO);
//                 bVar7 = true;
//                 if (IVar12 == 0) {
//                   IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_rankDisplayParamsVO);
//                   bVar7 = IVar13 != 0;
//                   (*(code *)PTR__objc_release_00124188)(IVar13);
//                 }
//                 (*(code *)PTR__objc_release_00124188)(IVar12);
//                 if (bVar7) {
//                   local_21 = 1;
//                 }
//                 else {
//                   IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_dynamicPromoteVO);
//                   bVar7 = true;
//                   if (IVar12 == 0) {
//                     IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_dynamicPromoteVO);
//                     bVar7 = IVar13 != 0;
//                     (*(code *)PTR__objc_release_00124188)(IVar13);
//                   }
//                   (*(code *)PTR__objc_release_00124188)(IVar12);
//                   if (bVar7) {
//                     local_21 = 1;
//                   }
//                   else {
//                     IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_promoteLineEnergy);
//                     bVar7 = true;
//                     if (IVar12 == 0) {
//                       IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_promoteLineEnergy);
//                       bVar7 = IVar13 != 0;
//                       (*(code *)PTR__objc_release_00124188)(IVar13);
//                     }
//                     (*(code *)PTR__objc_release_00124188)(IVar12);
//                     if (bVar7) {
//                       local_21 = 1;
//                     }
//                     else {
//                       IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_nextRankLevelName);
//                       bVar7 = true;
//                       if (IVar12 == 0) {
//                         IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_nextRankLevelName);
//                         bVar7 = IVar13 != 0;
//                         (*(code *)PTR__objc_release_00124188)(IVar13);
//                       }
//                       (*(code *)PTR__objc_release_00124188)(IVar12);
//                       if (bVar7) {
//                         local_21 = 1;
//                       }
//                       else {
//                         IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_promoteCount);
//                         bVar7 = true;
//                         if (IVar12 == 0) {
//                           IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_promoteCount);
//                           bVar7 = IVar13 != 0;
//                           (*(code *)PTR__objc_release_00124188)(IVar13);
//                         }
//                         (*(code *)PTR__objc_release_00124188)(IVar12);
//                         if (bVar7) {
//                           local_21 = 1;
//                         }
//                         else {
//                           IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_extendInfo);
//                           IVar13 = objc_stub::objectForKeyedSubscript_
//                                              (IVar12,&cf_rankHeadPortraitVOS);
//                           bVar7 = true;
//                           if (IVar13 == 0) {
//                             IVar14 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_extendInfo);
//                             IVar15 = objc_stub::objectForKeyedSubscript_
//                                                (IVar14,&cf_rankHeadPortraitVOS);
//                             bVar7 = IVar15 != 0;
//                             (*(code *)PTR__objc_release_00124188)(IVar15);
//                             (*(code *)PTR__objc_release_00124188)(IVar14);
//                           }
//                           (*(code *)PTR__objc_release_00124188)(IVar13);
//                           (*(code *)PTR__objc_release_00124188)(IVar12);
//                           if (bVar7) {
//                             local_21 = 1;
//                           }
//                           else {
//                             IVar12 = objc_stub::objectForKeyedSubscript_
//                                                (self_00,&cf_rankHeadPortraitVOS);
//                             bVar7 = true;
//                             if (IVar12 == 0) {
//                               IVar13 = objc_stub::objectForKeyedSubscript_
//                                                  (IVar11,&cf_rankHeadPortraitVOS);
//                               bVar7 = IVar13 != 0;
//                               (*(code *)PTR__objc_release_00124188)(IVar13);
//                             }
//                             (*(code *)PTR__objc_release_00124188)(IVar12);
//                             if (bVar7) {
//                               local_21 = 1;
//                             }
//                             else {
//                               IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_userPkInfo);
//                               bVar7 = true;
//                               if (IVar12 == 0) {
//                                 IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_userPkInfo);
//                                 bVar7 = IVar13 != 0;
//                                 (*(code *)PTR__objc_release_00124188)(IVar13);
//                               }
//                               (*(code *)PTR__objc_release_00124188)(IVar12);
//                               if (bVar7) {
//                                 local_21 = 1;
//                               }
//                               else {
//                                 IVar12 = objc_stub::objectForKeyedSubscript_(self_00,&cf_pkRanking);
//                                 bVar7 = true;
//                                 if (IVar12 == 0) {
//                                   IVar13 = objc_stub::objectForKeyedSubscript_(IVar11,&cf_pkRanking)
//                                   ;
//                                   bVar7 = IVar13 != 0;
//                                   (*(code *)PTR__objc_release_00124188)(IVar13);
//                                 }
//                                 (*(code *)PTR__objc_release_00124188)(IVar12);
//                                 if (bVar7) {
//                                   local_21 = 1;
//                                 }
//                                 else {
//                                   IVar12 = objc_stub::objectForKeyedSubscript_
//                                                      (self_00,&cf_pkRankList);
//                                   bVar7 = true;
//                                   if (IVar12 == 0) {
//                                     IVar13 = objc_stub::objectForKeyedSubscript_
//                                                        (IVar11,&cf_pkRankList);
//                                     bVar7 = IVar13 != 0;
//                                     (*(code *)PTR__objc_release_00124188)(IVar13);
//                                   }
//                                   (*(code *)PTR__objc_release_00124188)(IVar12);
//                                   if (bVar7) {
//                                     local_21 = 1;
//                                   }
//                                   else {
//                                     IVar12 = objc_stub::objectForKeyedSubscript_
//                                                        (self_00,&cf_pkDatas);
//                                     bVar7 = true;
//                                     if (IVar12 == 0) {
//                                       IVar13 = objc_stub::objectForKeyedSubscript_
//                                                          (IVar11,&cf_pkDatas);
//                                       bVar7 = IVar13 != 0;
//                                       (*(code *)PTR__objc_release_00124188)(IVar13);
//                                     }
//                                     (*(code *)PTR__objc_release_00124188)(IVar12);
//                                     if (bVar7) {
//                                       local_21 = 1;
//                                     }
//                                     else {
//                                       IVar12 = objc_stub::objectForKeyedSubscript_
//                                                          (self_00,&cf_currentSeasonInfo);
//                                       bVar7 = true;
//                                       if (IVar12 == 0) {
//                                         IVar13 = objc_stub::objectForKeyedSubscript_
//                                                            (IVar11,&cf_currentSeasonInfo);
//                                         bVar7 = IVar13 != 0;
//                                         (*(code *)PTR__objc_release_00124188)(IVar13);
//                                       }
//                                       (*(code *)PTR__objc_release_00124188)(IVar12);
//                                       if (bVar7) {
//                                         local_21 = 1;
//                                       }
//                                       else {
//                                         IVar12 = objc_stub::objectForKeyedSubscript_
//                                                            (self_00,&cf_seasonInfo);
//                                         bVar7 = true;
//                                         if (IVar12 == 0) {
//                                           IVar13 = objc_stub::objectForKeyedSubscript_
//                                                              (IVar11,&cf_seasonInfo);
//                                           bVar7 = IVar13 != 0;
//                                           (*(code *)PTR__objc_release_00124188)(IVar13);
//                                         }
//                                         (*(code *)PTR__objc_release_00124188)(IVar12);
//                                         if (bVar7) {
//                                           local_21 = 1;
//                                         }
//                                         else {
//                                           IVar12 = objc_stub::objectForKeyedSubscript_
//                                                              (self_00,&cf_challengeRank);
//                                           bVar7 = true;
//                                           if (IVar12 == 0) {
//                                             IVar13 = objc_stub::objectForKeyedSubscript_
//                                                                (IVar11,&cf_challengeRank);
//                                             bVar7 = IVar13 != 0;
//                                             (*(code *)PTR__objc_release_00124188)(IVar13);
//                                           }
//                                           (*(code *)PTR__objc_release_00124188)(IVar12);
//                                           if (bVar7) {
//                                             local_21 = 1;
//                                           }
//                                           else {
//                                             IVar12 = objc_stub::objectForKeyedSubscript_
//                                                                (self_00,&cf_pkTaskList);
//                                             bVar7 = true;
//                                             if (IVar12 == 0) {
//                                               IVar13 = objc_stub::objectForKeyedSubscript_
//                                                                  (IVar11,&cf_pkTaskList);
//                                               bVar7 = IVar13 != 0;
//                                               (*(code *)PTR__objc_release_00124188)(IVar13);
//                                             }
//                                             (*(code *)PTR__objc_release_00124188)(IVar12);
//                                             if (bVar7) {
//                                               local_21 = 1;
//                                             }
//                                             else {
//                                               IVar12 = objc_stub::objectForKeyedSubscript_
//                                                                  (self_00,&cf_pkTasks);
//                                               bVar7 = true;
//                                               if (IVar12 == 0) {
//                                                 IVar13 = objc_stub::objectForKeyedSubscript_
//                                                                    (IVar11,&cf_pkTasks);
//                                                 bVar7 = IVar13 != 0;
//                                                 (*(code *)PTR__objc_release_00124188)(IVar13);
//                                               }
//                                               (*(code *)PTR__objc_release_00124188)(IVar12);
//                                               if (bVar7) {
//                                                 local_21 = 1;
//                                               }
//                                               else {
//                                                 IVar12 = objc_stub::objectForKeyedSubscript_
//                                                                    (self_00,&cf_friendRanking);
//                                                 bVar7 = true;
//                                                 if (IVar12 == 0) {
//                                                   IVar13 = objc_stub::objectForKeyedSubscript_
//                                                                      (IVar11,&cf_friendRanking);
//                                                   bVar7 = IVar13 != 0;
//                                                   (*(code *)PTR__objc_release_00124188)(IVar13);
//                                                 }
//                                                 (*(code *)PTR__objc_release_00124188)(IVar12);
//                                                 if (bVar7) {
//                                                   local_21 = 1;
//                                                 }
//                                                 else {
//                                                   IVar12 = objc_stub::objectForKeyedSubscript_
//                                                                      (self_00,&cf_totalDatas);
//                                                   bVar7 = true;
//                                                   if (IVar12 == 0) {
//                                                     IVar13 = objc_stub::objectForKeyedSubscript_
//                                                                        (IVar11,&cf_totalDatas);
//                                                     bVar7 = IVar13 != 0;
//                                                     (*(code *)PTR__objc_release_00124188)(IVar13);
//                                                   }
//                                                   (*(code *)PTR__objc_release_00124188)(IVar12);
//                                                   if (bVar7) {
//                                                     local_21 = 1;
//                                                   }
//                                                   else {
//                                                     IVar12 = objc_stub::objectForKeyedSubscript_
//                                                                        (self_00,&cf_totalData);
//                                                     bVar7 = true;
//                                                     if (IVar12 == 0) {
//                                                       IVar11 = objc_stub::objectForKeyedSubscript_
//                                                                          (IVar11,&cf_totalData);
//                                                       bVar7 = IVar11 != 0;
//                                                       (*(code *)PTR__objc_release_00124188)(IVar11);
//                                                     }
//                                                     (*(code *)PTR__objc_release_00124188)(IVar12);
//                                                     if (bVar7) {
//                                                       local_21 = 1;
//                                                     }
//                                                     else {
//                                                       IVar11 = objc_stub::objectForKeyedSubscript_
//                                                                          (self_00,&cf_myself);
//                                                       bVar4 = false;
//                                                       bVar7 = false;
//                                                       bVar3 = false;
//                                                       bVar2 = false;
//                                                       bVar1 = false;
//                                                       bVar8 = false;
//                                                       if (IVar11 != 0) {
//                                                         local_288 = objc_stub::
//                                                                     objectForKeyedSubscript_
//                                                                               (self_00,&cf_myself);
//                                                         bVar4 = true;
//                                                         local_298 = objc_stub::
//                                                                     objectForKeyedSubscript_
//                                                                               (local_288,&cf_rank);
//                                                         bVar7 = true;
//                                                         IVar12 = objc_stub::integerValue(local_298);
//                                                         bVar8 = false;
//                                                         if (0 < (long)IVar12) {
//                                                           local_2a8 = objc_stub::
//                                                                       objectForKeyedSubscript_
//                                                                                 (self_00,&cf_bubbles
//                                                                                 );
//                                                           bVar3 = true;
//                                                           bVar8 = false;
//                                                           if (local_2a8 == 0) {
//                                                             local_2b8 = objc_stub::
//                                                                         objectForKeyedSubscript_
//                                                                                   (self_00,&
//                                                   cf_wateringBubbles);
//                                                   bVar2 = true;
//                                                   bVar8 = false;
//                                                   if (local_2b8 == 0) {
//                                                     local_2c8 = objc_stub::objectForKeyedSubscript_
//                                                                           (self_00,&cf_userBaseInfo)
//                                                     ;
//                                                     bVar1 = true;
//                                                     bVar8 = local_2c8 == 0;
//                                                   }
//                                                   }
//                                                   }
//                                                   }
//                                                   if (bVar1) {
//                                                     (*(code *)PTR__objc_release_00124188)(local_2c8)
//                                                     ;
//                                                   }
//                                                   if (bVar2) {
//                                                     (*(code *)PTR__objc_release_00124188)(local_2b8)
//                                                     ;
//                                                   }
//                                                   if (bVar3) {
//                                                     (*(code *)PTR__objc_release_00124188)(local_2a8)
//                                                     ;
//                                                   }
//                                                   if (bVar7) {
//                                                     (*(code *)PTR__objc_release_00124188)(local_298)
//                                                     ;
//                                                   }
//                                                   if (bVar4) {
//                                                     (*(code *)PTR__objc_release_00124188)(local_288)
//                                                     ;
//                                                   }
//                                                   (*(code *)PTR__objc_release_00124188)(IVar11);
//                                                   if (bVar8) {
//                                                     local_21 = 1;
//                                                   }
//                                                   else {
//                                                     local_21 = 0;
//                                                   }
//                                                   }
//                                                   }
//                                                 }
//                                               }
//                                             }
//                                           }
//                                         }
//                                       }
//                                     }
//                                   }
//                                 }
//                               }
//                             }
//                           }
//                         }
//                       }
//                     }
//                   }
//                 }
//               }
//             }
//           }
//         }
//       }
//       else {
//         local_21 = 1;
//       }
//     }
//   }
//   return local_21;
// }
//
void afp33_c_0x443c0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x46520 | isStrictPkOperationName ----
// evidence: capture/decompiled-arm64/c-functions/00046520___isStrictPkOperationName.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined1 _isStrictPkOperationName(ID param_1)
//
// {
//   ID IVar1;
//   ID IVar2;
//   undefined1 local_11;
//
//   IVar1 = objc_stub::length(param_1);
//   if (IVar1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::lowercaseString(param_1);
//     IVar2 = objc_stub::containsString_(IVar1,&cf_energychallenge);
//     if ((((((IVar2 & 1) == 0) &&
//           (IVar2 = objc_stub::containsString_(IVar1,&cf_challengerank), (IVar2 & 1) == 0)) &&
//          (IVar2 = objc_stub::containsString_(IVar1,&cf_pvphome), (IVar2 & 1) == 0)) &&
//         ((IVar2 = objc_stub::containsString_(IVar1,&cf_energypvp), (IVar2 & 1) == 0 &&
//          (IVar2 = objc_stub::containsString_(IVar1,&cf_matchpvp), (IVar2 & 1) == 0)))) &&
//        (IVar2 = objc_stub::containsString_(IVar1,&cf_filluserrobflag), (IVar2 & 1) == 0)) {
//       IVar2 = objc_stub::hasSuffix_(IVar1,&cf__pk);
//       if ((((IVar2 & 1) == 0) &&
//           (IVar2 = objc_stub::containsString_(IVar1,&cf__pk_), (IVar2 & 1) == 0)) &&
//          (IVar1 = objc_stub::containsString_(IVar1,&cf_pkhome), (IVar1 & 1) == 0)) {
//         local_11 = 0;
//       }
//       else {
//         local_11 = 1;
//       }
//     }
//     else {
//       local_11 = 1;
//     }
//   }
//   return local_11;
// }
//
void afp33_c_0x46520(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4905c | isWithinReviveHours ----
// evidence: capture/decompiled-arm64/c-functions/0004905c___isWithinReviveHours.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// bool _isWithinReviveHours(void)
//
// {
//   bool bVar1;
//   ID IVar2;
//   ID IVar3;
//
//   IVar2 = NSCalendar::currentCalendar((ID)PTR__OBJC_CLASS___NSCalendar_00141930);
//   IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//   IVar2 = NSCalendar::components_fromDate_(IVar2,0x20);
//   (*(code *)PTR__objc_release_00124188)(IVar3);
//   IVar3 = NSCalendar::hour(IVar2);
//   bVar1 = false;
//   if (5 < (long)IVar3) {
//     IVar2 = NSCalendar::hour(IVar2);
//     bVar1 = (long)IVar2 < 0x18;
//   }
//   return bVar1;
// }
//
void afp33_c_0x4905c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4914c | reviveDailyCount ----
// evidence: capture/decompiled-arm64/c-functions/0004914c___reviveDailyCount.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// ID _reviveDailyCount(void)
//
// {
//   ID self;
//   undefined8 uVar1;
//   ID IVar2;
//   ID IVar3;
//   ulong uVar4;
//   ID local_18;
//
//   self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//   uVar1 = _getCurrentDateString();
//   IVar2 = NSUserDefaults::stringForKey_(self,&cf_autoReviveDate);
//   IVar3 = NSUserDefaults::isEqualToString_(IVar2,uVar1);
//   (*(code *)PTR__objc_release_00124188)(IVar2);
//   if ((IVar3 & 1) == 0) {
//     NSUserDefaults::setObject_forKey_(self,uVar1,&cf_autoReviveDate);
//     NSUserDefaults::setObject_forKey_
//               (self,PTR____NSArray0__struct_00124328,&cf_autoReviveSuccessFriendsToday);
//     NSUserDefaults::setBool_forKey_(self,0,&cf_autoReviveLimitReachedToday);
//     NSUserDefaults::setInteger_forKey_(self,0,&cf_autoReviveCount);
//     NSUserDefaults::synchronize(self);
//     objc_stub::removeAllObjects(_reviveQueue);
//     objc_stub::removeAllObjects(_reviveQueuedIds);
//   }
//   IVar2 = NSUserDefaults::boolForKey_(self,&cf_autoReviveLimitReachedToday);
//   if ((IVar2 & 1) == 0) {
//     IVar2 = NSUserDefaults::arrayForKey_(self,&cf_autoReviveSuccessFriendsToday);
//     uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//     uVar4 = _objc_opt_isKindOfClass(IVar2,uVar1);
//     if ((uVar4 & 1) == 0) {
//       NSUserDefaults::setObject_forKey_
//                 (self,PTR____NSArray0__struct_00124328,&cf_autoReviveSuccessFriendsToday);
//       NSUserDefaults::setBool_forKey_(self,0,&cf_autoReviveLimitReachedToday);
//       NSUserDefaults::setInteger_forKey_(self,0,&cf_autoReviveCount);
//       NSUserDefaults::synchronize(self);
//       local_18 = 0;
//     }
//     else {
//       local_18 = NSUserDefaults::count(IVar2);
//     }
//   }
//   else {
//     local_18 = 6;
//   }
//   return local_18;
// }
//
void afp33_c_0x4914c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x493ac | waterJSONString ----
// evidence: capture/decompiled-arm64/c-functions/000493ac___waterJSONString.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _waterJSONString(undefined8 param_1)
//
// {
//   ID IVar1;
//   ID self;
//   undefined8 uVar2;
//   ID local_50;
//   ID local_30;
//
//   IVar1 = NSJSONSerialization::dataWithJSONObject_options_error_
//                     ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,param_1,0,0);
//   if (IVar1 == 0) {
//     local_50 = 0;
//   }
//   else {
//     self = _objc_alloc(PTR__OBJC_CLASS___NSString_001416d0);
//     local_50 = NSString::initWithData_encoding_(self,IVar1,4);
//     local_30 = local_50;
//   }
//   uVar2 = (*(code *)PTR__objc_retain_00124190)(local_50);
//   if (IVar1 != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_30);
//   }
//   return uVar2;
// }
//
void afp33_c_0x493ac(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4abb4 | waterResponseSucceeded ----
// evidence: capture/decompiled-arm64/c-functions/0004abb4___waterResponseSucceeded.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// bool _waterResponseSucceeded(undefined8 param_1)
//
// {
//   ID IVar1;
//   ulong uVar2;
//   undefined8 uVar3;
//   ID IVar4;
//   bool local_11;
//
//   IVar1 = _waterFindValue(param_1,&cf_success,0);
//   uVar2 = _objc_opt_respondsToSelector(IVar1,PTR_s_boolValue_0013f638);
//   if (((uVar2 & 1) == 0) || (IVar1 = objc_stub::boolValue(IVar1), (IVar1 & 1) == 0)) {
//     IVar1 = _waterFindValue(param_1,&cf_resultCode,0);
//     uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     uVar2 = _objc_opt_isKindOfClass(IVar1,uVar3);
//     if (((uVar2 & 1) == 0) ||
//        (IVar4 = objc_stub::caseInsensitiveCompare_(IVar1,&cf_SUCCESS), IVar4 != 0)) {
//       IVar4 = _waterFindValue(param_1,&cf_result,0);
//       (*(code *)PTR__objc_release_00124188)(IVar1);
//       uVar2 = _objc_opt_respondsToSelector(IVar4,PTR_s_integerValue_0013fd28);
//       local_11 = false;
//       if ((uVar2 & 1) != 0) {
//         IVar1 = objc_stub::integerValue(IVar4);
//         local_11 = IVar1 == 1;
//       }
//     }
//     else {
//       local_11 = true;
//     }
//   }
//   else {
//     local_11 = true;
//   }
//   return local_11;
// }
//
void afp33_c_0x4abb4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4adcc | waterResponseCode ----
// evidence: capture/decompiled-arm64/c-functions/0004adcc___waterResponseCode.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _waterResponseCode(undefined8 param_1)
//
// {
//   bool bVar1;
//   ID self;
//   undefined8 uVar2;
//   ulong uVar3;
//   cfstringStruct *local_48;
//   cfstringStruct *local_30;
//
//   self = _waterFindValue(param_1,&cf_resultCode,0);
//   uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//   uVar3 = _objc_opt_isKindOfClass(self,uVar2);
//   bVar1 = (uVar3 & 1) == 0;
//   if (bVar1) {
//     local_48 = &cf___;
//   }
//   else {
//     local_48 = (cfstringStruct *)objc_stub::uppercaseString(self);
//     local_30 = local_48;
//   }
//   uVar2 = (*(code *)PTR__objc_retain_00124190)(local_48);
//   if (!bVar1) {
//     (*(code *)PTR__objc_release_00124188)(local_30);
//   }
//   return uVar2;
// }
//
void afp33_c_0x4adcc(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4af34 | waterResponseSummary ----
// evidence: capture/decompiled-arm64/c-functions/0004af34___waterResponseSummary.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
// /* WARNING: Restarted to delay deadcode elimination for space: stack */
//
// undefined8 _waterResponseSummary(undefined8 param_1)
//
// {
//   bool bVar1;
//   ID IVar2;
//   ID IVar3;
//   undefined8 uVar4;
//   ulong uVar5;
//   ID IVar6;
//   long lVar7;
//   cfstringStruct *local_1e8;
//   ID local_1c0;
//   ulong local_180;
//   ulong local_178;
//   cfstringStruct *local_140;
//   ID local_130;
//   undefined1 auStack_108 [8];
//   long local_100;
//   long *local_f8;
//   undefined8 local_c8;
//   ID local_c0;
//   undefined8 local_b8;
//   undefined8 local_b0;
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_b8 = param_1;
//   local_c0 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
//   _memset(auStack_108,0,0x40);
//   IVar2 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001394a8);
//   local_178 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                         (IVar2,auStack_108,auStack_a8,0x10);
//   if (local_178 != 0) {
//     lVar7 = *local_f8;
//     local_180 = 0;
//     do {
//       do {
//         if (*local_f8 - lVar7 != 0) {
//           _objc_enumerationMutation(*local_f8 - lVar7,IVar2);
//         }
//         local_c8 = *(undefined8 *)(local_100 + local_180 * 8);
//         local_1c0 = _waterFindValue(local_b8,local_c8,0);
//         bVar1 = true;
//         if (local_1c0 != 0) {
//           IVar3 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
//           bVar1 = local_1c0 == IVar3;
//           (*(code *)PTR__objc_release_00124188)(IVar3);
//         }
//         if (!bVar1) {
//           uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//           uVar5 = _objc_opt_isKindOfClass(local_1c0,uVar4);
//           bVar1 = (uVar5 & 1) == 0;
//           if (bVar1) {
//             local_1c0 = objc_stub::description(local_1c0);
//             local_130 = local_1c0;
//           }
//           IVar3 = (*(code *)PTR__objc_retain_00124190)(local_1c0);
//           if (bVar1) {
//             (*(code *)PTR__objc_release_00124188)(local_130);
//           }
//           IVar6 = objc_stub::length(IVar3);
//           if (0x4f < IVar6 && IVar6 - 0x50 != 0) {
//             IVar6 = objc_stub::substringToIndex_(IVar3,IVar6 - 0x50,0x50);
//             objc_stub::stringByAppendingString_(IVar6,&cf__);
//             (*(code *)PTR__objc_release_00124188)(IVar3);
//             (*(code *)PTR__objc_release_00124188)(IVar6);
//           }
//           IVar3 = local_c0;
//           IVar6 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf______);
//           objc_stub::addObject_(IVar3);
//           (*(code *)PTR__objc_release_00124188)(IVar6);
//         }
//         local_180 = local_180 + 1;
//       } while (local_180 < local_178);
//       local_178 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                             (IVar2,auStack_108,auStack_a8,0x10);
//       local_180 = 0;
//     } while (local_178 != 0);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar2);
//   IVar2 = objc_stub::count(local_c0);
//   if (IVar2 == 0) {
//     local_1e8 = &cf__gSsr_W_k;
//   }
//   else {
//     local_1e8 = (cfstringStruct *)objc_stub::componentsJoinedByString_(local_c0,&cf_format_s_);
//     local_140 = local_1e8;
//   }
//   local_b0 = (*(code *)PTR__objc_retain_00124190)(local_1e8);
//   if (IVar2 != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_140);
//   }
//   local_c0 = 0;
//   local_b8 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_b0;
// }
//
void afp33_c_0x4af34(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4cb94 | waterDailyCounts ----
// evidence: capture/decompiled-arm64/c-functions/0004cb94___waterDailyCounts.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// ID _waterDailyCounts(void)
//
// {
//   ID IVar1;
//   undefined8 uVar2;
//   ID self;
//   ID IVar3;
//   undefined *puVar4;
//   undefined *local_50;
//
//   IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//   uVar2 = _waterTodayKey();
//   self = NSUserDefaults::stringForKey_(IVar1,&cf_waterDailyDate);
//   IVar3 = NSUserDefaults::isEqualToString_(self,uVar2);
//   (*(code *)PTR__objc_release_00124188)(self);
//   if ((IVar3 & 1) == 0) {
//     NSUserDefaults::setObject_forKey_(IVar1,uVar2,&cf_waterDailyDate);
//     NSUserDefaults::setObject_forKey_
//               (IVar1,PTR____NSDictionary0__struct_00124330,&cf_waterDailyCounts);
//   }
//   puVar4 = (undefined *)NSUserDefaults::dictionaryForKey_(IVar1,&cf_waterDailyCounts);
//   if (puVar4 == (undefined *)0x0) {
//     local_50 = PTR____NSDictionary0__struct_00124330;
//   }
//   else {
//     local_50 = puVar4;
//   }
//   IVar1 = (*(code *)PTR__objc_retain_00124190)(local_50);
//   (*(code *)PTR__objc_release_00124188)(puVar4);
//   IVar1 = objc_stub::mutableCopy(IVar1);
//   return IVar1;
// }
//
void afp33_c_0x4cb94(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4dc18 | waterFindValue ----
// evidence: capture/decompiled-arm64/c-functions/0004dc18___waterFindValue.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined8 _waterFindValue(ID param_1,undefined8 param_2,ulong param_3)
//
// {
//   bool bVar1;
//   undefined8 uVar2;
//   ulong uVar3;
//   ID IVar4;
//   long lVar5;
//   long lVar6;
//   ulong local_290;
//   ulong local_288;
//   ulong local_248;
//   ulong local_240;
//   undefined1 auStack_1f0 [8];
//   long local_1e8;
//   long *local_1e0;
//   undefined8 local_1b0;
//   long local_1a8;
//   undefined1 auStack_1a0 [8];
//   long local_198;
//   long *local_190;
//   undefined8 local_160;
//   ID local_158;
//   uint local_14c;
//   ulong local_148;
//   undefined8 local_140;
//   ID local_138;
//   undefined8 local_130;
//   undefined1 auStack_128 [128];
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_148 = param_3;
//   if (8 < param_3) {
//     local_130 = 0;
//     local_14c = 1;
//     goto LAB_0004e090;
//   }
//   local_140 = param_2;
//   local_138 = param_1;
//   uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar3 = _objc_opt_isKindOfClass(param_1,uVar2);
//   IVar4 = local_138;
//   if ((uVar3 & 1) == 0) {
//     uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//     uVar3 = _objc_opt_isKindOfClass(IVar4,uVar2);
//     if ((uVar3 & 1) != 0) {
//       _memset(auStack_1f0,0,0x40);
//       IVar4 = (*(code *)PTR__objc_retain_00124190)(local_138);
//       local_288 = objc_stub::countByEnumeratingWithState_objects_count_
//                             (IVar4,auStack_1f0,auStack_128,0x10);
//       if (local_288 != 0) {
//         lVar6 = *local_1e0;
//         local_290 = 0;
//         do {
//           do {
//             if (*local_1e0 - lVar6 != 0) {
//               _objc_enumerationMutation(*local_1e0 - lVar6,IVar4);
//             }
//             local_1b0 = *(undefined8 *)(local_1e8 + local_290 * 8);
//             lVar5 = _waterFindValue(local_1b0,local_140,local_148 + 1);
//             if (lVar5 != 0) {
//               local_130 = (*(code *)PTR__objc_retain_00124190)(lVar5);
//             }
//             local_14c = (uint)(lVar5 != 0);
//             if (local_14c != 0) goto LAB_0004e058;
//             local_290 = local_290 + 1;
//           } while (local_290 < local_288);
//           local_288 = objc_stub::countByEnumeratingWithState_objects_count_
//                                 (IVar4,auStack_1f0,auStack_128,0x10);
//           local_290 = 0;
//         } while (local_288 != 0);
//       }
//       local_14c = 0;
// LAB_0004e058:
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//       goto joined_r0x0004e06c;
//     }
//   }
//   else {
//     local_158 = objc_stub::objectForKeyedSubscript_(local_138,local_140);
//     if (local_158 == 0) {
//       _memset(auStack_1a0,0,0x40);
//       IVar4 = objc_stub::allValues(local_138);
//       local_240 = objc_stub::countByEnumeratingWithState_objects_count_
//                             (IVar4,auStack_1a0,auStack_a8,0x10);
//       if (local_240 != 0) {
//         lVar6 = *local_190;
//         local_248 = 0;
//         do {
//           do {
//             if (*local_190 - lVar6 != 0) {
//               _objc_enumerationMutation(*local_190 - lVar6,IVar4);
//             }
//             local_160 = *(undefined8 *)(local_198 + local_248 * 8);
//             local_1a8 = _waterFindValue(local_160,local_140,local_148 + 1);
//             bVar1 = local_1a8 != 0;
//             if (bVar1) {
//               local_130 = (*(code *)PTR__objc_retain_00124190)(local_1a8);
//             }
//             local_14c = (uint)bVar1;
//             local_1a8 = 0;
//             if (local_14c != 0) goto LAB_0004de78;
//             local_248 = local_248 + 1;
//           } while (local_248 < local_240);
//           local_240 = objc_stub::countByEnumeratingWithState_objects_count_
//                                 (IVar4,auStack_1a0,auStack_a8,0x10);
//           local_248 = 0;
//         } while (local_240 != 0);
//       }
//       local_14c = 0;
// LAB_0004de78:
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//       if (local_14c == 0) {
//         local_14c = 0;
//       }
//     }
//     else {
//       local_130 = (*(code *)PTR__objc_retain_00124190)(local_158);
//       local_14c = 1;
//     }
//     local_158 = 0;
// joined_r0x0004e06c:
//     if (local_14c != 0) goto LAB_0004e090;
//   }
//   local_130 = 0;
//   local_14c = 1;
// LAB_0004e090:
//   local_140 = 0;
//   local_138 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_130;
// }
//
void afp33_c_0x4dc18(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4e0e8 | saveWaterDailyCounts ----
// evidence: capture/decompiled-arm64/c-functions/0004e0e8___saveWaterDailyCounts.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _saveWaterDailyCounts(undefined8 param_1)
//
// {
//   ID self;
//
//   self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//   NSUserDefaults::setObject_forKey_(self,param_1,&cf_waterDailyCounts);
//   (*(code *)PTR__objc_release_00124188)(self);
//   return;
// }
//
void afp33_c_0x4e0e8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x4e1e4 | waterResponseInsufficient ----
// evidence: capture/decompiled-arm64/c-functions/0004e1e4___waterResponseInsufficient.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _waterResponseInsufficient(undefined8 param_1)
//
// {
//   ID self;
//   ID IVar1;
//   undefined8 uVar2;
//   ulong uVar3;
//   ID IVar4;
//   long lVar5;
//   ulong local_148;
//   ulong local_140;
//   int local_10c;
//   undefined1 auStack_100 [8];
//   long local_f8;
//   long *local_f0;
//   undefined8 local_c0;
//   undefined8 local_b8;
//   byte local_a9;
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_b8 = param_1;
//   _memset(auStack_100,0,0x40);
//   self = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001394c0);
//   local_140 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                         (self,auStack_100,auStack_a8,0x10);
//   if (local_140 != 0) {
//     lVar5 = *local_f0;
//     local_148 = 0;
//     do {
//       do {
//         if (*local_f0 - lVar5 != 0) {
//           _objc_enumerationMutation(*local_f0 - lVar5,self);
//         }
//         local_c0 = *(undefined8 *)(local_f8 + local_148 * 8);
//         IVar1 = _waterFindValue(local_b8,local_c0,0);
//         uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//         uVar3 = _objc_opt_isKindOfClass(IVar1,uVar2);
//         if ((uVar3 & 1) == 0) {
//           local_10c = 3;
//         }
//         else {
//           IVar1 = objc_stub::lowercaseString(IVar1);
//           IVar4 = objc_stub::containsString_(IVar1,&cf_insufficient);
//           if (((((IVar4 & 1) == 0) &&
//                (IVar4 = objc_stub::containsString_(IVar1,&cf_notenough), (IVar4 & 1) == 0)) &&
//               (IVar4 = objc_stub::containsString_(IVar1,&cf_N), (IVar4 & 1) == 0)) &&
//              (IVar1 = objc_stub::containsString_(IVar1,&cf_NY), (IVar1 & 1) == 0)) {
//             local_10c = 0;
//           }
//           else {
//             local_a9 = 1;
//             local_10c = 1;
//           }
//         }
//         if ((local_10c != 0) && (local_10c != 3)) goto LAB_0004e454;
//         local_148 = local_148 + 1;
//       } while (local_148 < local_140);
//       local_140 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                             (self,auStack_100,auStack_a8,0x10);
//       local_148 = 0;
//     } while (local_140 != 0);
//   }
//   local_10c = 0;
// LAB_0004e454:
//   (*(code *)PTR__objc_release_00124188)(self);
//   if (local_10c == 0) {
//     local_a9 = 0;
//   }
//   local_b8 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_a9 & 1;
// }
//
void afp33_c_0x4e1e4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x55640 | __copy_helper_block_e8_32s40r ----
// evidence: capture/decompiled-arm64/c-functions/00055640_____copy_helper_block_e8_32s40r.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___copy_helper_block_e8_32s40r(long param_1,long param_2)
//
// {
//   undefined8 uVar1;
//
//   uVar1 = *(undefined8 *)(param_2 + 0x20);
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   *(undefined8 *)(param_1 + 0x20) = uVar1;
//   __Block_object_assign((void *)(param_1 + 0x28),*(void **)(param_2 + 0x28),8);
//   return;
// }
//
void afp33_c_0x55640(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x55698 | __destroy_helper_block_e8_32s40r ----
// evidence: capture/decompiled-arm64/c-functions/00055698_____destroy_helper_block_e8_32s40r.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___destroy_helper_block_e8_32s40r(long param_1)
//
// {
//   __Block_object_dispose(*(void **)(param_1 + 0x28),8);
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   return;
// }
//
void afp33_c_0x55698(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x59664 | isWithinTaskActiveHours ----
// evidence: capture/decompiled-arm64/c-functions/00059664___isWithinTaskActiveHours.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// bool _isWithinTaskActiveHours(void)
//
// {
//   ID IVar1;
//   ID IVar2;
//   ID local_30;
//   ID local_28;
//
//   IVar1 = _getTaskActiveStartTimeString();
//   IVar1 = objc_stub::componentsSeparatedByString_(IVar1,&cf__);
//   local_28 = 7;
//   local_30 = 0;
//   IVar2 = objc_stub::count(IVar1);
//   if (IVar2 < 2) {
//     IVar2 = objc_stub::count(IVar1,IVar2 - 2);
//     if (IVar2 == 1) {
//       IVar1 = objc_stub::objectAtIndexedSubscript_(IVar1,0,0);
//       local_28 = objc_stub::integerValue(IVar1);
//       (*(code *)PTR__objc_release_00124188)(IVar1);
//     }
//   }
//   else {
//     IVar2 = objc_stub::objectAtIndexedSubscript_(IVar1,0);
//     local_28 = objc_stub::integerValue(IVar2);
//     (*(code *)PTR__objc_release_00124188)(IVar2);
//     IVar1 = objc_stub::objectAtIndexedSubscript_(IVar1,1);
//     local_30 = objc_stub::integerValue(IVar1);
//     (*(code *)PTR__objc_release_00124188)(IVar1);
//   }
//   IVar1 = NSCalendar::currentCalendar((ID)PTR__OBJC_CLASS___NSCalendar_00141930);
//   IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//   IVar1 = NSCalendar::components_fromDate_(IVar1,0x60);
//   (*(code *)PTR__objc_release_00124188)(IVar2);
//   IVar2 = NSCalendar::hour(IVar1);
//   IVar1 = NSCalendar::minute(IVar1);
//   return (long)(local_28 * 0x3c + local_30) <= (long)(IVar2 * 0x3c + IVar1);
// }
//
void afp33_c_0x59664(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x5acf8 | getTaskActiveStartTimeString ----
// evidence: capture/decompiled-arm64/c-functions/0005acf8___getTaskActiveStartTimeString.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _getTaskActiveStartTimeString(void)
//
// {
//   ID IVar1;
//   cfstringStruct *self;
//   undefined8 uVar2;
//   cfstringStruct *local_38;
//   cfstringStruct *local_18;
//
//   IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//   self = (cfstringStruct *)AntForestManager::rewardTaskStartTime(IVar1);
//   (*(code *)PTR__objc_release_00124188)(IVar1);
//   IVar1 = objc_stub::length((ID)self);
//   local_18 = self;
//   if (IVar1 == 0) {
//     IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//     local_18 = (cfstringStruct *)NSUserDefaults::stringForKey_(IVar1,&cf_rewardTaskStartTime);
//     (*(code *)PTR__objc_release_00124188)(self);
//     (*(code *)PTR__objc_release_00124188)(IVar1);
//   }
//   IVar1 = NSUserDefaults::length((ID)local_18);
//   if (IVar1 == 0) {
//     local_38 = &cf_07_00;
//   }
//   else {
//     local_38 = local_18;
//   }
//   uVar2 = (*(code *)PTR__objc_retain_00124190)(local_38);
//   return uVar2;
// }
//
void afp33_c_0x5acf8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x5f180 | initDailyTaskCache ----
// evidence: capture/decompiled-arm64/c-functions/0005f180___initDailyTaskCache.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Restarted to delay deadcode elimination for space: ram */
//
// void _initDailyTaskCache(void)
//
// {
//   undefined *puVar1;
//   ID IVar2;
//   ID IVar3;
//   ID IVar4;
//   ID IVar5;
//   undefined *local_68;
//   byte local_4c;
//
//   IVar2 = _getCurrentDateString();
//   if (_gDailyLoggedClaimKeys == 0) {
//     IVar3 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
//     IVar4 = _gDailyLoggedClaimKeys;
//     _gDailyLoggedClaimKeys = IVar3;
//     (*(code *)PTR__objc_release_00124188)(IVar4);
//   }
//   IVar4 = objc_stub::isEqualToString_(_gDailyTaskDate,IVar2);
//   if ((((IVar4 & 1) == 0) || (_gDailyCompletedTasks == 0)) || (_gDailyFailedTasks == 0)) {
//     IVar4 = objc_stub::length(_gDailyTaskDate);
//     local_4c = 0;
//     if (IVar4 != 0) {
//       IVar4 = objc_stub::isEqualToString_(_gDailyTaskDate,IVar2);
//       local_4c = (byte)IVar4 ^ 1;
//     }
//     _gDailyTaskDate = IVar2;
//     objc_stub::removeAllObjects(_gDailyLoggedClaimKeys);
//     if (_gFarmTaskRetryCounts == 0) {
//       IVar3 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
//       IVar4 = _gFarmTaskRetryCounts;
//       _gFarmTaskRetryCounts = IVar3;
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//     }
//     else {
//       objc_stub::removeAllObjects(_gFarmTaskRetryCounts);
//     }
//     if (_gVitalityTaskRetryCounts == 0) {
//       IVar3 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
//       IVar4 = _gVitalityTaskRetryCounts;
//       _gVitalityTaskRetryCounts = IVar3;
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//     }
//     else {
//       objc_stub::removeAllObjects(_gVitalityTaskRetryCounts);
//     }
//     IVar4 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//     IVar3 = NSUserDefaults::stringForKey_(IVar4,&cf_vitality_task_cache_date);
//     IVar3 = NSUserDefaults::isEqualToString_(IVar3,IVar2);
//     if (((IVar3 & 1) == 0) || ((local_4c & 1) != 0)) {
//       IVar5 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
//       IVar3 = _gDailyCompletedTasks;
//       _gDailyCompletedTasks = IVar5;
//       (*(code *)PTR__objc_release_00124188)(IVar3);
//       IVar5 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
//       IVar3 = _gDailyFailedTasks;
//       _gDailyFailedTasks = IVar5;
//       (*(code *)PTR__objc_release_00124188)(IVar3);
//       if (_vitalityTaskQueue != 0) {
//         objc_stub::removeAllObjects(_vitalityTaskQueue);
//       }
//       _vitalityTaskRunning = 0;
//       _gCurrentExecutingTaskKey = 0;
//       _gCurrentExecutingTaskTitle = 0;
//       _gCurrentExecutingTaskAwardName = 0;
//       _gCurrentExecutingTaskIsMultiStage = 0;
//       NSUserDefaults::setObject_forKey_(IVar4,IVar2,&cf_vitality_task_cache_date);
//       puVar1 = PTR____NSArray0__struct_00124328;
//       NSUserDefaults::setObject_forKey_
//                 (IVar4,PTR____NSArray0__struct_00124328,&cf_vitality_daily_completed);
//       NSUserDefaults::setObject_forKey_(IVar4,puVar1,&cf_vitality_daily_failed);
//       NSUserDefaults::synchronize(IVar4);
//     }
//     else {
//       local_68 = (undefined *)NSUserDefaults::objectForKey_(IVar4,&cf_vitality_daily_completed);
//       if (local_68 == (undefined *)0x0) {
//         local_68 = PTR____NSArray0__struct_00124328;
//       }
//       IVar3 = NSMutableSet::setWithArray_((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8,local_68);
//       IVar2 = _gDailyCompletedTasks;
//       _gDailyCompletedTasks = IVar3;
//       (*(code *)PTR__objc_release_00124188)(IVar2);
//       IVar3 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
//       IVar2 = _gDailyFailedTasks;
//       _gDailyFailedTasks = IVar3;
//       (*(code *)PTR__objc_release_00124188)(IVar2);
//       NSUserDefaults::setObject_forKey_
//                 (IVar4,PTR____NSArray0__struct_00124328,&cf_vitality_daily_failed);
//       NSUserDefaults::synchronize(IVar4);
//     }
//     if ((local_4c & 1) != 0) {
//       IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
//       AntForestManager::setRewardTaskBridge_(IVar2,0);
//     }
//   }
//   return;
// }
//
void afp33_c_0x5f180(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x7277c | isMultiStageIncompleteTask ----
// evidence: capture/decompiled-arm64/c-functions/0007277c___isMultiStageIncompleteTask.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined1 _isMultiStageIncompleteTask(ID param_1,long param_2,long param_3)
//
// {
//   ID IVar1;
//   ID IVar2;
//   ID IVar3;
//   undefined8 extraout_x1;
//   undefined8 extraout_x1_00;
//   long lVar4;
//   undefined1 local_51;
//
//   lVar4 = param_3 + -1;
//   if ((lVar4 == 0 || param_3 < 1) || (lVar4 = param_2 - param_3, param_3 <= param_2)) {
//     IVar1 = objc_stub::length(param_1,lVar4);
//     if (IVar1 == 0) {
//       local_51 = 0;
//     }
//     else {
//       if (_isMultiStageIncompleteTask_onceToken + 1 != 0) {
//         _dispatch_once(_isMultiStageIncompleteTask_onceToken + 1,
//                        &_isMultiStageIncompleteTask_onceToken,&___block_literal_global_3291);
//       }
//       IVar1 = _isMultiStageIncompleteTask_stageRegex;
//       IVar2 = objc_stub::length(param_1);
//       IVar1 = objc_stub::firstMatchInString_options_range_(IVar1,param_1,0,0,IVar2);
//       if ((IVar1 != 0) && (IVar2 = objc_stub::numberOfRanges(IVar1), 2 < IVar2)) {
//         IVar2 = objc_stub::rangeAtIndex_(IVar1,1);
//         IVar2 = objc_stub::substringWithRange_(param_1,IVar2,extraout_x1);
//         IVar3 = objc_stub::integerValue(IVar2);
//         (*(code *)PTR__objc_release_00124188)(IVar2);
//         IVar1 = objc_stub::rangeAtIndex_(IVar1,2);
//         IVar1 = objc_stub::substringWithRange_(param_1,IVar1,extraout_x1_00);
//         IVar2 = objc_stub::integerValue(IVar1);
//         (*(code *)PTR__objc_release_00124188)(IVar1);
//         if ((1 < (long)IVar2) && ((long)IVar3 < (long)IVar2)) {
//           return 1;
//         }
//       }
//       local_51 = 0;
//     }
//   }
//   else {
//     local_51 = 1;
//   }
//   return local_51;
// }
//
void afp33_c_0x7277c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x72c40 | silentlyPrefetchTaskUrl ----
// evidence: capture/decompiled-arm64/c-functions/00072c40___silentlyPrefetchTaskUrl.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
//
// void _silentlyPrefetchTaskUrl(ID param_1)
//
// {
//   undefined *puVar1;
//   ID IVar2;
//   ID self;
//   uint local_104;
//   ID local_100;
//   ID local_e8;
//   ID local_d8;
//   undefined *local_c0;
//   undefined4 local_b8;
//   undefined4 local_b4;
//   code *local_b0;
//   undefined *local_a8;
//   undefined8 local_a0;
//   undefined8 local_98;
//   byte local_89;
//   undefined8 local_88;
//   ID local_80;
//   ID local_78;
//   ID local_70;
//   ID local_68;
//   ID local_60;
//   ID local_50;
//   ID local_48;
//   ID local_38;
//   ID local_28;
//
//   local_28 = param_1;
//   IVar2 = objc_stub::length(param_1);
//   if (IVar2 != 0) {
//     local_38 = (*(code *)PTR__objc_retain_00124190)(local_28);
//     IVar2 = objc_stub::containsString_(local_28,&cf_url_);
//     if ((IVar2 & 1) != 0) {
//       local_48 = objc_stub::rangeOfString_(local_28,&cf_url_);
//       local_50 = objc_stub::substringFromIndex_(local_28,local_48 + 4);
//       local_60 = objc_stub::rangeOfString_(local_50,&cf__);
//       if (local_60 == 0x7fffffffffffffff) {
//         IVar2 = objc_stub::stringByRemovingPercentEncoding(local_50,0);
//         if (IVar2 == 0) {
//           local_100 = local_50;
//         }
//         else {
//           local_100 = IVar2;
//         }
//         local_38 = local_100;
//         (*(code *)PTR__objc_release_00124188)(IVar2);
//       }
//       else {
//         local_68 = objc_stub::substringToIndex_(local_50,local_60);
//         IVar2 = objc_stub::stringByRemovingPercentEncoding(local_68);
//         if (IVar2 == 0) {
//           local_d8 = local_68;
//         }
//         else {
//           local_d8 = IVar2;
//         }
//         local_70 = (*(code *)PTR__objc_retain_00124190)(local_d8);
//         (*(code *)PTR__objc_release_00124188)(IVar2);
//         IVar2 = objc_stub::hasPrefix_(local_70,&cf_http___);
//         if (((IVar2 & 1) == 0) &&
//            (IVar2 = objc_stub::hasPrefix_(local_70,&cf_https___), (IVar2 & 1) == 0)) {
//           IVar2 = objc_stub::stringByRemovingPercentEncoding(local_50);
//           if (IVar2 == 0) {
//             local_e8 = local_50;
//           }
//           else {
//             local_e8 = IVar2;
//           }
//           local_38 = local_e8;
//           (*(code *)PTR__objc_release_00124188)(IVar2);
//         }
//         else {
//           local_38 = local_70;
//         }
//         local_70 = 0;
//         local_68 = 0;
//       }
//       local_50 = 0;
//     }
//     IVar2 = objc_stub::hasPrefix_(local_38,&cf_http___);
//     if ((((IVar2 & 1) != 0) ||
//         (IVar2 = objc_stub::hasPrefix_(local_38,&cf_https___), (IVar2 & 1) != 0)) &&
//        (local_78 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,local_38),
//        local_78 != 0)) {
//       local_80 = NSMutableURLRequest::requestWithURL_cachePolicy_timeoutInterval_
//                            ((ID)PTR__OBJC_CLASS___NSMutableURLRequest_00141938,0x4020000000000000,
//                             local_78,1);
//       local_88 = (*(code *)PTR__objc_retain_00124190)
//                            (&
//                             cf_Mozilla_5_0_iPhone_CPUiPhoneOS16_2likeMacOSX_AppleWebKit_605_1_15_KHTML_likeGecko_Mobile_15E148NebulaAlipayDefined_nt_WIFI_ws_393_759_fx_393_852_AliApp_AP_12_12_16_6000_AlipayClient_12_12_16_6000Language_zh_Hans
//                            );
//       objc_stub::setValue_forHTTPHeaderField_(local_80,local_88,&cf_User_Agent);
//       IVar2 = NSURLSession::sharedSession((ID)PTR__OBJC_CLASS___NSURLSession_00141940);
//       self = NSURLSession::dataTaskWithRequest_completionHandler_
//                        (IVar2,local_80,&___block_literal_global_3276);
//       NSURLSession::resume(self);
//       (*(code *)PTR__objc_release_00124188)(self);
//       (*(code *)PTR__objc_release_00124188)(IVar2);
//       IVar2 = objc_stub::containsString_(local_38,&cf_taobao_com);
//       local_104 = 1;
//       if ((IVar2 & 1) == 0) {
//         IVar2 = objc_stub::containsString_(local_38,&cf_starlink);
//         local_104 = 1;
//         if ((IVar2 & 1) == 0) {
//           IVar2 = objc_stub::containsString_(local_38,&cf_tmall_com);
//           local_104 = 1;
//           if ((IVar2 & 1) == 0) {
//             IVar2 = objc_stub::containsString_(local_38,&cf_goofish_com);
//             local_104 = 1;
//             if ((IVar2 & 1) == 0) {
//               IVar2 = objc_stub::containsString_(local_38,&cf_qiandao);
//               local_104 = 1;
//               if ((IVar2 & 1) == 0) {
//                 IVar2 = objc_stub::containsString_(local_28,&cf_taobao);
//                 local_104 = 1;
//                 if ((IVar2 & 1) == 0) {
//                   IVar2 = objc_stub::containsString_(local_28,&cf_starlink);
//                   local_104 = (uint)IVar2;
//                 }
//               }
//             }
//           }
//         }
//       }
//       puVar1 = PTR___dispatch_main_q_00124240;
//       local_89 = (byte)local_104 & 1;
//       if ((local_104 & 1) != 0) {
//         local_c0 = PTR___NSConcreteStackBlock_00124210;
//         local_b8 = 0xc2000000;
//         local_b4 = 0;
//         local_b0 = ___silentlyPrefetchTaskUrl_block_invoke_2;
//         local_a8 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
//         local_a0 = (*(code *)PTR__objc_retain_00124190)(local_88);
//         local_98 = (*(code *)PTR__objc_retain_00124190)(local_80);
//         _dispatch_async(puVar1,&local_c0);
//         (*(code *)PTR__objc_release_00124188)(puVar1);
//       }
//     }
//   }
//   return;
// }
//
void afp33_c_0x72c40(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x73814 | saveDailyTaskCache ----
// evidence: capture/decompiled-arm64/c-functions/00073814___saveDailyTaskCache.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void _saveDailyTaskCache(void)
//
// {
//   ID IVar1;
//   ID IVar2;
//
//   IVar1 = objc_stub::length(_gDailyTaskDate);
//   if (IVar1 != 0) {
//     IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
//     NSUserDefaults::setObject_forKey_(IVar1,_gDailyTaskDate,&cf_vitality_task_cache_date);
//     IVar2 = objc_stub::allObjects(_gDailyCompletedTasks);
//     NSUserDefaults::setObject_forKey_(IVar1,IVar2,&cf_vitality_daily_completed);
//     (*(code *)PTR__objc_release_00124188)(IVar2);
//     IVar2 = objc_stub::allObjects(_gDailyFailedTasks);
//     NSUserDefaults::setObject_forKey_(IVar1,IVar2,&cf_vitality_daily_failed);
//     (*(code *)PTR__objc_release_00124188)(IVar2);
//     NSUserDefaults::synchronize(IVar1);
//   }
//   return;
// }
//
void afp33_c_0x73814(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x73938 | __copy_helper_block_e8_32s40s48s56s64s72s80s ----
// evidence: capture/decompiled-arm64/c-functions/00073938_____copy_helper_block_e8_32s40s48s56s64s72s80s.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___copy_helper_block_e8_32s40s48s56s64s72s80s(long param_1,long param_2)
//
// {
//   undefined8 uVar1;
//
//   uVar1 = *(undefined8 *)(param_2 + 0x20);
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   *(undefined8 *)(param_1 + 0x20) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x28);
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x28) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x30);
//   *(undefined8 *)(param_1 + 0x30) = 0;
//   *(undefined8 *)(param_1 + 0x30) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x38);
//   *(undefined8 *)(param_1 + 0x38) = 0;
//   *(undefined8 *)(param_1 + 0x38) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x40);
//   *(undefined8 *)(param_1 + 0x40) = 0;
//   *(undefined8 *)(param_1 + 0x40) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x48);
//   *(undefined8 *)(param_1 + 0x48) = 0;
//   *(undefined8 *)(param_1 + 0x48) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x50);
//   *(undefined8 *)(param_1 + 0x50) = 0;
//   *(undefined8 *)(param_1 + 0x50) = uVar1;
//   return;
// }
//
void afp33_c_0x73938(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x73a08 | __destroy_helper_block_e8_32s40s48s56s64s72s80s ----
// evidence: capture/decompiled-arm64/c-functions/00073a08_____destroy_helper_block_e8_32s40s48s56s64s72s80s.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___destroy_helper_block_e8_32s40s48s56s64s72s80s(long param_1)
//
// {
//   *(undefined8 *)(param_1 + 0x50) = 0;
//   *(undefined8 *)(param_1 + 0x48) = 0;
//   *(undefined8 *)(param_1 + 0x40) = 0;
//   *(undefined8 *)(param_1 + 0x38) = 0;
//   *(undefined8 *)(param_1 + 0x30) = 0;
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   return;
// }
//
void afp33_c_0x73a08(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x73adc | __copy_helper_block_e8_32s40s48s56s ----
// evidence: capture/decompiled-arm64/c-functions/00073adc_____copy_helper_block_e8_32s40s48s56s.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___copy_helper_block_e8_32s40s48s56s(long param_1,long param_2)
//
// {
//   undefined8 uVar1;
//
//   uVar1 = *(undefined8 *)(param_2 + 0x20);
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   *(undefined8 *)(param_1 + 0x20) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x28);
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x28) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x30);
//   *(undefined8 *)(param_1 + 0x30) = 0;
//   *(undefined8 *)(param_1 + 0x30) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x38);
//   *(undefined8 *)(param_1 + 0x38) = 0;
//   *(undefined8 *)(param_1 + 0x38) = uVar1;
//   return;
// }
//
void afp33_c_0x73adc(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x73b64 | __destroy_helper_block_e8_32s40s48s56s ----
// evidence: capture/decompiled-arm64/c-functions/00073b64_____destroy_helper_block_e8_32s40s48s56s.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___destroy_helper_block_e8_32s40s48s56s(long param_1)
//
// {
//   *(undefined8 *)(param_1 + 0x38) = 0;
//   *(undefined8 *)(param_1 + 0x30) = 0;
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   return;
// }
//
void afp33_c_0x73b64(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x85ba4 | isMultiStageTaskFromDict ----
// evidence: capture/decompiled-arm64/c-functions/00085ba4___isMultiStageTaskFromDict.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Restarted to delay deadcode elimination for space: stack */
//
// undefined1 _isMultiStageTaskFromDict(ID param_1,ID param_2,undefined8 param_3)
//
// {
//   bool bVar1;
//   undefined *self;
//   bool bVar2;
//   undefined8 uVar3;
//   ulong uVar4;
//   ID IVar5;
//   ID IVar6;
//   ID IVar7;
//   ID IVar8;
//   undefined8 extraout_x1;
//   undefined8 extraout_x1_00;
//   ID local_4a0;
//   ID local_498;
//   cfstringStruct *local_488;
//   cfstringStruct *local_478;
//   ID local_468;
//   cfstringStruct *local_3d0;
//   undefined8 local_370;
//   ID local_360;
//   ID local_318;
//   ID local_2a8;
//   ID local_298;
//   bool local_249;
//   ID local_248;
//   ID local_230;
//   bool local_219;
//   cfstringStruct *local_218;
//   bool local_201;
//   cfstringStruct *local_200;
//   bool local_1e9;
//   ID local_1e8;
//   ID local_1c8;
//   ID local_138;
//   ID local_128;
//   ID local_118;
//   ID local_108;
//   ID local_f8;
//   ID local_f0;
//   ID local_e8;
//   bool local_d9;
//   ID local_d8;
//   ID local_c8;
//   ID local_b8;
//   undefined1 local_81;
//
//   uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar4 = _objc_opt_isKindOfClass(param_1,uVar3);
//   if ((uVar4 & 1) == 0) {
//     uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//     uVar4 = _objc_opt_isKindOfClass(param_2,uVar3);
//     if ((uVar4 & 1) == 0) {
//       return 0;
//     }
//   }
//   IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskRights);
//   uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar4 = _objc_opt_isKindOfClass(IVar5,uVar3);
//   bVar1 = false;
//   bVar2 = false;
//   local_d9 = false;
//   if ((uVar4 & 1) == 0) {
//     local_c8 = objc_stub::objectForKeyedSubscript_(param_2,&cf_taskRights);
//     bVar2 = true;
//     uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//     uVar4 = _objc_opt_isKindOfClass(local_c8,uVar3);
//     local_d9 = (uVar4 & 1) == 0;
//     if (local_d9) {
//       local_2a8 = 0;
//     }
//     else {
//       local_2a8 = objc_stub::objectForKeyedSubscript_(param_2,&cf_taskRights);
//       local_d8 = local_2a8;
//     }
//     local_d9 = !local_d9;
//     local_298 = local_2a8;
//   }
//   else {
//     local_298 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskRights);
//     bVar1 = true;
//     local_b8 = local_298;
//   }
//   IVar6 = (*(code *)PTR__objc_retain_00124190)(local_298);
//   if (local_d9) {
//     (*(code *)PTR__objc_release_00124188)(local_d8);
//   }
//   if (bVar2) {
//     (*(code *)PTR__objc_release_00124188)(local_c8);
//   }
//   if (bVar1) {
//     (*(code *)PTR__objc_release_00124188)(local_b8);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_rightsTimesLimit);
//   local_e8 = objc_stub::integerValue(IVar5);
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_alreadyReceiveAwardCount);
//   local_f0 = objc_stub::integerValue(IVar5);
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_rightsTimes);
//   local_f8 = objc_stub::integerValue(IVar5);
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   if ((long)local_e8 < 1) {
//     IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_rightsTimesLimit);
//     local_e8 = objc_stub::integerValue(IVar5);
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//   }
//   if ((long)local_e8 < 1) {
//     IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_rightsTimesLimit);
//     local_e8 = objc_stub::integerValue(IVar5);
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//   }
//   if ((long)local_f0 < 1) {
//     IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_alreadyReceiveAwardCount);
//     local_f0 = objc_stub::integerValue(IVar5);
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//   }
//   if ((long)local_f0 < 1) {
//     IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_alreadyReceiveAwardCount);
//     local_f0 = objc_stub::integerValue(IVar5);
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//   }
//   if ((long)local_f8 < 1) {
//     IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_rightsTimes);
//     local_f8 = objc_stub::integerValue(IVar5);
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//   }
//   if ((long)local_f8 < 1) {
//     IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_rightsTimes);
//     local_f8 = objc_stub::integerValue(IVar5);
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//   }
//   if ((long)local_f0 < 1) {
//     IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_extend);
//     if (IVar5 == 0) {
//       local_318 = objc_stub::objectForKeyedSubscript_(param_2,&cf_extend);
//       local_108 = local_318;
//     }
//     else {
//       local_318 = IVar5;
//     }
//     IVar7 = (*(code *)PTR__objc_retain_00124190)(local_318);
//     if (IVar5 == 0) {
//       (*(code *)PTR__objc_release_00124188)(local_108);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//     local_118 = 0;
//     uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//     uVar4 = _objc_opt_isKindOfClass(IVar7,uVar3);
//     if ((uVar4 & 1) == 0) {
//       uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//       uVar4 = _objc_opt_isKindOfClass(IVar7,uVar3);
//       self = PTR__OBJC_CLASS___NSJSONSerialization_001418c8;
//       if ((uVar4 & 1) != 0) {
//         IVar5 = objc_stub::dataUsingEncoding_(IVar7,4);
//         local_118 = NSJSONSerialization::JSONObjectWithData_options_error_((ID)self,IVar5,0,0);
//         (*(code *)PTR__objc_release_00124188)(0);
//         (*(code *)PTR__objc_release_00124188)(IVar5);
//       }
//     }
//     else {
//       local_118 = IVar7;
//     }
//     IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_118,&cf_alreadyReceiveAwardCount);
//     (*(code *)PTR__objc_release_00124188)();
//     if (IVar5 != 0) {
//       IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_118,&cf_alreadyReceiveAwardCount);
//       NSJSONSerialization::integerValue(IVar5);
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//     }
//   }
//   IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_bizInfo);
//   if (IVar5 == 0) {
//     local_360 = objc_stub::objectForKeyedSubscript_(param_2,&cf_bizInfo);
//     local_128 = local_360;
//   }
//   else {
//     local_360 = IVar5;
//   }
//   local_3d0 = (cfstringStruct *)(*(code *)PTR__objc_retain_00124190)(local_360);
//   if (IVar5 == 0) {
//     (*(code *)PTR__objc_release_00124188)(local_128);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar4 = _objc_opt_isKindOfClass(param_3,uVar3);
//   if ((uVar4 & 1) == 0) {
//     local_370 = 0;
//   }
//   else {
//     local_370 = param_3;
//   }
//   local_138 = (*(code *)PTR__objc_retain_00124190)(local_370);
//   if (local_138 == 0) {
//     uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     uVar4 = _objc_opt_isKindOfClass(local_3d0,uVar3);
//     if (((uVar4 & 1) != 0) && (IVar5 = objc_stub::dataUsingEncoding_((ID)local_3d0,4), IVar5 != 0))
//     {
//       local_138 = NSJSONSerialization::JSONObjectWithData_options_error_
//                             ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,IVar5,0,0);
//       (*(code *)PTR__objc_release_00124188)(0);
//     }
//   }
//   uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar4 = _objc_opt_isKindOfClass(local_138,uVar3);
//   if ((uVar4 & 1) != 0) {
//     bVar2 = false;
//     if ((long)local_e8 < 1) {
//       IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_canDoTaskTimesLimit);
//       bVar2 = IVar5 != 0;
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//     }
//     if (bVar2) {
//       IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_canDoTaskTimesLimit);
//       local_e8 = NSJSONSerialization::integerValue(IVar5);
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//     }
//     IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_doneTimes);
//     (*(code *)PTR__objc_release_00124188)();
//     if (IVar5 != 0) {
//       IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_doneTimes);
//       IVar7 = NSJSONSerialization::integerValue(IVar5);
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//       if ((long)local_f8 < (long)IVar7) {
//         local_f8 = IVar7;
//       }
//     }
//     IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_taskDoneTimes);
//     (*(code *)PTR__objc_release_00124188)();
//     if (IVar5 != 0) {
//       IVar5 = NSJSONSerialization::objectForKeyedSubscript_(local_138,&cf_taskDoneTimes);
//       IVar7 = NSJSONSerialization::integerValue(IVar5);
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//       if ((long)local_f8 < (long)IVar7) {
//         local_f8 = IVar7;
//       }
//     }
//   }
//   uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//   uVar4 = _objc_opt_isKindOfClass(local_3d0,uVar3);
//   if ((uVar4 & 1) == 0) {
//     local_3d0 = &cf___;
//   }
//   IVar5 = (*(code *)PTR__objc_retain_00124190)(local_3d0);
//   IVar7 = objc_stub::length(IVar5);
//   if (IVar7 != 0) {
//     if (((long)local_e8 < 1) &&
//        (IVar7 = objc_stub::containsString_(IVar5,&cf_canDoTaskTimesLimit_), (IVar7 & 1) != 0)) {
//       if (_isMultiStageTaskFromDict_onceLimit != -1) {
//         _dispatch_once(&_isMultiStageTaskFromDict_onceLimit,&___block_literal_global_3297);
//       }
//       IVar7 = _isMultiStageTaskFromDict_limitRegex;
//       IVar8 = objc_stub::length(IVar5);
//       IVar7 = objc_stub::firstMatchInString_options_range_(IVar7,IVar5,0,0,IVar8);
//       if ((IVar7 != 0) && (IVar8 = objc_stub::numberOfRanges(IVar7), 1 < IVar8)) {
//         IVar7 = objc_stub::rangeAtIndex_(IVar7,1);
//         IVar7 = objc_stub::substringWithRange_(IVar5,IVar7,extraout_x1);
//         local_e8 = objc_stub::integerValue(IVar7);
//         (*(code *)PTR__objc_release_00124188)(IVar7);
//       }
//     }
//     IVar7 = objc_stub::containsString_(IVar5,&cf_doneTimes_);
//     if ((IVar7 & 1) == 0) {
//       IVar7 = objc_stub::containsString_(IVar5,&cf_taskDoneTimes_);
//       if ((IVar7 & 1) == 0) goto LAB_00086cf0;
//     }
//     if (_isMultiStageTaskFromDict_onceDone != -1) {
//       _dispatch_once(&_isMultiStageTaskFromDict_onceDone,&___block_literal_global_3304);
//     }
//     IVar7 = _isMultiStageTaskFromDict_doneRegex;
//     IVar8 = objc_stub::length(IVar5);
//     IVar7 = objc_stub::firstMatchInString_options_range_(IVar7,IVar5,0,0,IVar8);
//     if (IVar7 != 0) {
//       IVar8 = objc_stub::numberOfRanges(IVar7);
//       if (1 < IVar8) {
//         IVar7 = objc_stub::rangeAtIndex_(IVar7,1);
//         IVar5 = objc_stub::substringWithRange_(IVar5,IVar7,extraout_x1_00);
//         IVar7 = objc_stub::integerValue(IVar5);
//         (*(code *)PTR__objc_release_00124188)(IVar5);
//         if ((long)local_f8 < (long)IVar7) {
//           local_f8 = IVar7;
//         }
//       }
//     }
//   }
// LAB_00086cf0:
//   IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_awardCount);
//   local_1c8 = objc_stub::integerValue(IVar5);
//   (*(code *)PTR__objc_release_00124188)(IVar5);
//   if ((long)local_1c8 < 1) {
//     IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_awardCount);
//     local_1c8 = objc_stub::integerValue(IVar5);
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//   }
//   if ((long)local_1c8 < 1) {
//     IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_awardCount);
//     objc_stub::integerValue(IVar5);
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//   }
//   if (((long)local_e8 < 2) || ((long)local_e8 <= (long)local_f8)) {
//     IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_taskRequire);
//     IVar6 = objc_stub::integerValue(IVar5);
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//     IVar5 = objc_stub::objectForKeyedSubscript_(param_2,&cf_taskProgress);
//     IVar7 = objc_stub::integerValue(IVar5);
//     (*(code *)PTR__objc_release_00124188)(IVar5);
//     if (((long)IVar6 < 2) || ((long)IVar6 <= (long)IVar7)) {
//       IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskDisplayConfig);
//       uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//       uVar4 = _objc_opt_isKindOfClass(IVar5,uVar3);
//       local_1e9 = (uVar4 & 1) == 0;
//       if (local_1e9) {
//         local_468 = 0;
//       }
//       else {
//         local_468 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskDisplayConfig);
//         local_1e8 = local_468;
//       }
//       local_1e9 = !local_1e9;
//       IVar6 = (*(code *)PTR__objc_retain_00124190)(local_468);
//       if (local_1e9) {
//         (*(code *)PTR__objc_release_00124188)(local_1e8);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//       IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_title);
//       uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//       uVar4 = _objc_opt_isKindOfClass(IVar5,uVar3);
//       local_201 = (uVar4 & 1) == 0;
//       if (local_201) {
//         local_478 = &cf___;
//       }
//       else {
//         local_478 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar6,&cf_title);
//         local_200 = local_478;
//       }
//       local_201 = !local_201;
//       IVar7 = (*(code *)PTR__objc_retain_00124190)(local_478);
//       if (local_201) {
//         (*(code *)PTR__objc_release_00124188)(local_200);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//       IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_subTitle);
//       uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//       uVar4 = _objc_opt_isKindOfClass(IVar5,uVar3);
//       local_219 = (uVar4 & 1) == 0;
//       if (local_219) {
//         local_488 = &cf___;
//       }
//       else {
//         local_488 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar6,&cf_subTitle);
//         local_218 = local_488;
//       }
//       local_219 = !local_219;
//       IVar6 = (*(code *)PTR__objc_retain_00124190)(local_488);
//       if (local_219) {
//         (*(code *)PTR__objc_release_00124188)(local_218);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//       IVar5 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskId);
//       if (IVar5 == 0) {
//         local_498 = objc_stub::objectForKeyedSubscript_(param_1,&cf_taskType);
//         local_230 = local_498;
//       }
//       else {
//         local_498 = IVar5;
//       }
//       local_4a0 = (*(code *)PTR__objc_retain_00124190)(local_498);
//       if (IVar5 == 0) {
//         (*(code *)PTR__objc_release_00124188)(local_230);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar5);
//       uVar4 = _objc_opt_respondsToSelector(local_4a0,PTR_s_stringValue_00140c98);
//       local_249 = (uVar4 & 1) == 0;
//       if (!local_249) {
//         local_4a0 = objc_stub::stringValue(local_4a0);
//         local_248 = local_4a0;
//       }
//       local_249 = !local_249;
//       IVar5 = (*(code *)PTR__objc_retain_00124190)(local_4a0);
//       if (local_249) {
//         (*(code *)PTR__objc_release_00124188)(local_248);
//       }
//       IVar5 = objc_stub::isEqualToString_(IVar5,&cf_70000);
//       if ((((IVar5 & 1) == 0) &&
//           (IVar5 = objc_stub::containsString_(IVar7,&cf__Yir), (IVar5 & 1) == 0)) &&
//          (IVar5 = objc_stub::containsString_(IVar6,&cf_Y_k), (IVar5 & 1) == 0)) {
//         local_81 = 0;
//       }
//       else {
//         local_81 = 1;
//       }
//     }
//     else {
//       local_81 = 1;
//     }
//   }
//   else {
//     local_81 = 1;
//   }
//   return local_81;
// }
//
void afp33_c_0x85ba4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x87474 | isSafeFarmTask ----
// evidence: capture/decompiled-arm64/c-functions/00087474___isSafeFarmTask.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined1 _isSafeFarmTask(ID param_1,ID param_2)
//
// {
//   ID IVar1;
//   ID self;
//   ID IVar2;
//   cfstringStruct *local_70;
//   cfstringStruct *local_48;
//   undefined1 local_11;
//
//   IVar1 = objc_stub::length(param_1);
//   if (IVar1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::lowercaseString(param_1);
//     if (param_2 == 0) {
//       local_70 = &cf___;
//     }
//     else {
//       local_70 = (cfstringStruct *)objc_stub::lowercaseString(param_2);
//       local_48 = local_70;
//     }
//     self = (*(code *)PTR__objc_retain_00124190)(local_70);
//     if (param_2 != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_48);
//     }
//     IVar2 = objc_stub::containsString_(IVar1,&cf_collect_manure);
//     if ((((IVar2 & 1) == 0) &&
//         (IVar2 = objc_stub::containsString_(IVar1,&cf_spread_manure), (IVar2 & 1) == 0)) &&
//        (IVar2 = objc_stub::isEqualToString_(IVar1,&cf_antfarm_collect_manure), (IVar2 & 1) == 0)) {
//       IVar2 = objc_stub::containsString_(IVar1,&cf_pop);
//       if ((((IVar2 & 1) == 0) &&
//           (IVar2 = objc_stub::containsString_(IVar1,&cf_migrate), (IVar2 & 1) == 0)) &&
//          ((IVar2 = objc_stub::containsString_(IVar1,&cf_dialog), (IVar2 & 1) == 0 &&
//           ((IVar2 = objc_stub::containsString_(self,&cf__), (IVar2 & 1) == 0 &&
//            (IVar2 = objc_stub::containsString_(self,&cf_y), (IVar2 & 1) == 0)))))) {
//         IVar2 = objc_stub::containsString_(IVar1,&cf_zhifu);
//         if ((((((((((IVar2 & 1) == 0) &&
//                   (IVar2 = objc_stub::containsString_(IVar1,&cf_pay), (IVar2 & 1) == 0)) &&
//                  (IVar2 = objc_stub::containsString_(self,&cf__eN), (IVar2 & 1) == 0)) &&
//                 ((IVar2 = objc_stub::containsString_(self,&cf_N>k), (IVar2 & 1) == 0 &&
//                  (IVar2 = objc_stub::containsString_(IVar1,&cf_insure), (IVar2 & 1) == 0)))) &&
//                (((((IVar2 = objc_stub::containsString_(IVar1,&cf_baoxian), (IVar2 & 1) == 0 &&
//                    ((IVar2 = objc_stub::containsString_(self,&cf_Oi), (IVar2 & 1) == 0 &&
//                     (IVar2 = objc_stub::containsString_(IVar1,&cf_loan), (IVar2 & 1) == 0)))) &&
//                   ((IVar2 = objc_stub::containsString_(self,&cf_PWT), (IVar2 & 1) == 0 &&
//                    ((((((IVar2 = objc_stub::containsString_(self,&cf_WT), (IVar2 & 1) == 0 &&
//                         (IVar2 = objc_stub::containsString_(IVar1,&cf_order), (IVar2 & 1) == 0)) &&
//                        (IVar2 = objc_stub::containsString_(IVar1,&cf_xiadan), (IVar2 & 1) == 0)) &&
//                       ((IVar2 = objc_stub::containsString_(self,&cf_NUS), (IVar2 & 1) == 0 &&
//                        (IVar2 = objc_stub::containsString_(self,&cf__pN), (IVar2 & 1) == 0)))) &&
//                      (((IVar2 = objc_stub::containsString_(self,&cf_US), (IVar2 & 1) == 0 &&
//                        ((IVar2 = objc_stub::containsString_(IVar1,&cf_zadan), (IVar2 & 1) == 0 &&
//                         (IVar2 = objc_stub::containsString_(self,&cf_8x), (IVar2 & 1) == 0)))) &&
//                       (IVar2 = objc_stub::containsString_(IVar1,&cf_mhxcz), (IVar2 & 1) == 0)))) &&
//                     (((IVar2 = objc_stub::containsString_(IVar1,&cf_wzzt), (IVar2 & 1) == 0 &&
//                       (IVar2 = objc_stub::containsString_(self,&cf_s_), (IVar2 & 1) == 0)) &&
//                      (IVar2 = objc_stub::containsString_(self,&cf_ZP3), (IVar2 & 1) == 0)))))))) &&
//                  ((((IVar2 = objc_stub::containsString_(self,&cf_ZPNR), (IVar2 & 1) == 0 &&
//                     (IVar2 = objc_stub::containsString_(IVar1,&cf_gaode), (IVar2 & 1) == 0)) &&
//                    ((IVar2 = objc_stub::containsString_(self,&cf__), (IVar2 & 1) == 0 &&
//                     ((IVar2 = objc_stub::containsString_(self,&cf_N), (IVar2 & 1) == 0 &&
//                      (IVar2 = objc_stub::containsString_(self,&cf_RN), (IVar2 & 1) == 0)))))) &&
//                   (IVar2 = objc_stub::containsString_(IVar1,&cf_sharer), (IVar2 & 1) == 0)))) &&
//                 (((((IVar2 = objc_stub::containsString_(IVar1,&cf_p2p), (IVar2 & 1) == 0 &&
//                     (IVar2 = objc_stub::containsString_(self,&cf__), (IVar2 & 1) == 0)) &&
//                    (IVar2 = objc_stub::containsString_(self,&cf_Ty), (IVar2 & 1) == 0)) &&
//                   ((IVar2 = objc_stub::containsString_(self,&cf_____y), (IVar2 & 1) == 0 &&
//                    (IVar2 = objc_stub::containsString_(IVar1,&cf_team), (IVar2 & 1) == 0)))) &&
//                  ((IVar2 = objc_stub::containsString_(self,&cf_N_), (IVar2 & 1) == 0 &&
//                   ((IVar2 = objc_stub::containsString_(IVar1,&cf_caifu), (IVar2 & 1) == 0 &&
//                    (IVar2 = objc_stub::containsString_(IVar1,&cf_download), (IVar2 & 1) == 0))))))))
//                )) && (((IVar2 = objc_stub::containsString_(self,&cf_xh), (IVar2 & 1) == 0 &&
//                        (((IVar2 = objc_stub::containsString_(self,&cf_sQaS), (IVar2 & 1) == 0 &&
//                          (IVar2 = objc_stub::containsString_(self,&cf_sQ), (IVar2 & 1) == 0)) &&
//                         (IVar2 = objc_stub::containsString_(self,&cf_5), (IVar2 & 1) == 0)))) &&
//                       (((IVar2 = objc_stub::containsString_(self,&cf_format_s_), (IVar2 & 1) == 0 &&
//                         (IVar2 = objc_stub::containsString_(IVar1,&cf_zh_nlgj), (IVar2 & 1) == 0))
//                        && ((IVar2 = objc_stub::containsString_(IVar1,&cf_fkssj), (IVar2 & 1) == 0 &&
//                            ((IVar2 = objc_stub::containsString_(self,&cf_P4l), (IVar2 & 1) == 0 &&
//                             (IVar2 = objc_stub::containsString_(self,&cf_Q_g), (IVar2 & 1) == 0)))))
//                        ))))) &&
//              ((IVar2 = objc_stub::containsString_(IVar1,&cf_floatball_app), (IVar2 & 1) == 0 &&
//               ((((IVar2 = objc_stub::containsString_(IVar1,&cf_kuaishou), (IVar2 & 1) == 0 &&
//                  (IVar2 = objc_stub::containsString_(self,&cf__Kb), (IVar2 & 1) == 0)) &&
//                 (IVar2 = objc_stub::containsString_(IVar1,&cf_meituan), (IVar2 & 1) == 0)) &&
//                (((IVar2 = objc_stub::containsString_(self,&cfstringStruct_001334f8),
//                  (IVar2 & 1) == 0 &&
//                  (IVar2 = objc_stub::containsString_(IVar1,&cf_taobaochengjiu), (IVar2 & 1) == 0))
//                 && ((IVar2 = objc_stub::containsString_(self,&cf_m_b1_), (IVar2 & 1) == 0 &&
//                     ((IVar2 = objc_stub::containsString_(self,&cf_hT), (IVar2 & 1) == 0 &&
//                      (IVar2 = objc_stub::containsString_(IVar1,&cf_jindouduobao), (IVar2 & 1) == 0))
//                     )))))))))) &&
//             ((IVar2 = objc_stub::containsString_(self,&cf__Y_), (IVar2 & 1) == 0 &&
//              ((IVar2 = objc_stub::containsString_(self,&cf_eKb__), (IVar2 & 1) == 0 &&
//               (IVar2 = objc_stub::containsString_(IVar1,&cf_group_1_step), (IVar2 & 1) == 0)))))) ||
//            ((IVar2 = objc_stub::containsString_(self,&cfstringStruct_001335f8), (IVar2 & 1) != 0 ||
//             ((IVar2 = objc_stub::containsString_(IVar1,&cf_wangshang), (IVar2 & 1) != 0 ||
//              (IVar2 = objc_stub::containsString_(IVar1,&cf_wsyh), (IVar2 & 1) != 0)))))) {
//           IVar2 = objc_stub::isEqualToString_(IVar1,&cf_70000);
//           if (((IVar2 & 1) == 0) &&
//              (IVar2 = objc_stub::isEqualToString_(IVar1,&cf_104322), (IVar2 & 1) == 0)) {
//             IVar2 = objc_stub::containsString_(IVar1,&cf_floatball);
//             if ((((((IVar2 & 1) == 0) ||
//                   (IVar2 = objc_stub::containsString_(IVar1,&cf_floatball_app), (IVar2 & 1) != 0))
//                  && ((((((IVar2 = objc_stub::containsString_(IVar1,&cf_ncly), (IVar2 & 1) == 0 &&
//                          (IVar2 = objc_stub::containsString_(IVar1,&cf_star30s), (IVar2 & 1) == 0))
//                         && (IVar2 = objc_stub::containsString_(IVar1,&cf_denghuo), (IVar2 & 1) == 0)
//                         ) && ((IVar2 = objc_stub::containsString_(IVar1,&cf_chouchoule),
//                               (IVar2 & 1) == 0 &&
//                               (IVar2 = objc_stub::containsString_(IVar1,&cf_jdly), (IVar2 & 1) == 0)
//                               ))) &&
//                       (IVar2 = objc_stub::containsString_(IVar1,&cf_qutoutiao), (IVar2 & 1) == 0))
//                      && (((IVar2 = objc_stub::isEqualToString_(IVar1,&cf_58298), (IVar2 & 1) == 0 &&
//                           (IVar2 = objc_stub::containsString_(IVar1,&cf_defoliation),
//                           (IVar2 & 1) == 0)) &&
//                          (IVar2 = objc_stub::containsString_(IVar1,&cf_huiyuan), (IVar2 & 1) == 0)))
//                      ))) &&
//                 ((((IVar2 = objc_stub::containsString_(IVar1,&cf_wsyh), (IVar2 & 1) == 0 &&
//                    (IVar2 = objc_stub::containsString_(IVar1,&cf_wangshang), (IVar2 & 1) == 0)) &&
//                   (IVar2 = objc_stub::containsString_(self,&cfstringStruct_001335f8),
//                   (IVar2 & 1) == 0)) &&
//                  (((IVar2 = objc_stub::containsString_(self,&cf_OXT), (IVar2 & 1) == 0 &&
//                    (IVar2 = objc_stub::containsString_(self,&cf_FPNV), (IVar2 & 1) == 0)) &&
//                   ((IVar2 = objc_stub::containsString_(self,&cf_bbPN), (IVar2 & 1) == 0 &&
//                    ((IVar2 = objc_stub::containsString_(self,&cf__FUT), (IVar2 & 1) == 0 &&
//                     (IVar2 = objc_stub::containsString_(self,&cf_s), (IVar2 & 1) == 0)))))))))) &&
//                (((IVar2 = objc_stub::containsString_(self,&cf__8nb), (IVar2 & 1) == 0 &&
//                  (((((IVar2 = objc_stub::containsString_(self,&cf__S_YCS), (IVar2 & 1) == 0 &&
//                      (IVar2 = objc_stub::containsString_(self,&cf_OkSTeu), (IVar2 & 1) == 0)) &&
//                     (IVar2 = objc_stub::containsString_(self,&cf_p0q), (IVar2 & 1) == 0)) &&
//                    ((IVar2 = objc_stub::containsString_(self,&cf_jm_oS), (IVar2 & 1) == 0 &&
//                     (IVar1 = objc_stub::containsString_(IVar1,&cf_lmct), (IVar1 & 1) == 0)))) &&
//                   (((IVar1 = objc_stub::containsString_(self,&cf_N), (IVar1 & 1) == 0 &&
//                     ((IVar1 = objc_stub::containsString_(self,&cf_VNLu), (IVar1 & 1) == 0 &&
//                      (IVar1 = objc_stub::containsString_(self,&cf_mmm), (IVar1 & 1) == 0)))) &&
//                    (IVar1 = objc_stub::containsString_(self,&cf_RQ), (IVar1 & 1) == 0)))))) &&
//                 ((((IVar1 = objc_stub::containsString_(self,&cf__Y_), (IVar1 & 1) == 0 &&
//                    (IVar1 = objc_stub::containsString_(self,&cf__Yir), (IVar1 & 1) == 0)) &&
//                   (IVar1 = objc_stub::containsString_(self,&cf_8nb), (IVar1 & 1) == 0)) &&
//                  (IVar1 = objc_stub::containsString_(self,&cf_PNV), (IVar1 & 1) == 0)))))) {
//               IVar1 = objc_stub::containsString_(self,&cf_w_);
//               if ((((IVar1 & 1) == 0) &&
//                   (IVar1 = objc_stub::containsString_(self,&cf_Om), (IVar1 & 1) == 0)) &&
//                  ((IVar1 = objc_stub::containsString_(self,&cf_format_s_), (IVar1 & 1) == 0 &&
//                   (IVar1 = objc_stub::containsString_(self,&cf_w), (IVar1 & 1) == 0)))) {
//                 local_11 = 0;
//               }
//               else {
//                 local_11 = 1;
//               }
//             }
//             else {
//               local_11 = 1;
//             }
//           }
//           else {
//             local_11 = 0;
//           }
//         }
//         else {
//           local_11 = 0;
//         }
//       }
//       else {
//         local_11 = 0;
//       }
//     }
//     else {
//       local_11 = 0;
//     }
//   }
//   return local_11;
// }
//
void afp33_c_0x87474(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x88230 | isSafeOceanTask ----
// evidence: capture/decompiled-arm64/c-functions/00088230___isSafeOceanTask.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isSafeOceanTask(ID param_1,ID param_2)
//
// {
//   ID IVar1;
//   ID IVar2;
//   ID IVar3;
//   cfstringStruct *local_70;
//   cfstringStruct *local_48;
//   byte local_11;
//
//   IVar1 = objc_stub::length(param_1);
//   if (IVar1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::lowercaseString(param_1);
//     if (param_2 == 0) {
//       local_70 = &cf___;
//     }
//     else {
//       local_70 = (cfstringStruct *)objc_stub::lowercaseString(param_2);
//       local_48 = local_70;
//     }
//     IVar2 = (*(code *)PTR__objc_retain_00124190)(local_70);
//     if (param_2 != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_48);
//     }
//     IVar3 = objc_stub::containsString_(IVar2,&cf__U_);
//     if (((IVar3 & 1) == 0) &&
//        (IVar3 = objc_stub::containsString_(IVar1,&cf_jingxi), (IVar3 & 1) == 0)) {
//       IVar3 = objc_stub::containsString_(IVar2,&cf_eQeHrOb0W);
//       if ((IVar3 & 1) == 0) {
//         IVar3 = objc_stub::containsString_(IVar1,&cf_dati);
//         if (((IVar3 & 1) == 0) &&
//            (IVar3 = objc_stub::containsString_(IVar2,&cf_T_), (IVar3 & 1) == 0)) {
//           IVar3 = objc_stub::containsString_(IVar1,&cf_rubbish);
//           if (((IVar3 & 1) == 0) &&
//              (IVar3 = objc_stub::containsString_(IVar2,&cf_W>W), (IVar3 & 1) == 0)) {
//             IVar3 = objc_stub::containsString_(IVar1,&cf_visisit);
//             if (((((IVar3 & 1) == 0) &&
//                  (IVar3 = objc_stub::containsString_(IVar1,&cf_consecutive), (IVar3 & 1) == 0)) &&
//                 (IVar3 = objc_stub::containsString_(IVar2,&cf__), (IVar3 & 1) == 0)) &&
//                (IVar3 = objc_stub::containsString_(IVar2,&cf_3), (IVar3 & 1) == 0)) {
//               IVar3 = objc_stub::containsString_(IVar1,&cf_yxzy);
//               if (((IVar3 & 1) == 0) &&
//                  (IVar3 = objc_stub::containsString_(IVar2,&cf_nfbW), (IVar3 & 1) == 0)) {
//                 IVar3 = objc_stub::containsString_(IVar1,&cf_hydrw);
//                 if (((IVar3 & 1) == 0) &&
//                    ((IVar3 = objc_stub::containsString_(IVar2,&cf_s), (IVar3 & 1) == 0 &&
//                     (IVar2 = objc_stub::containsString_(IVar2,&cf_N_S8nb), (IVar2 & 1) == 0)))) {
//                   IVar2 = objc_stub::hasPrefix_(IVar1,&cf_daoliu_);
//                   if (((IVar2 & 1) == 0) &&
//                      (IVar2 = objc_stub::containsString_(IVar1,&cf_daoliu), (IVar2 & 1) == 0)) {
//                     IVar2 = objc_stub::containsString_(IVar1,&cf_game);
//                     if (((IVar2 & 1) == 0) ||
//                        (IVar1 = objc_stub::containsString_(IVar1,&cf_daoliu), (IVar1 & 1) != 0)) {
//                       local_11 = _isSafeRewardTask(param_1,param_2);
//                       local_11 = local_11 & 1;
//                     }
//                     else {
//                       local_11 = 0;
//                     }
//                   }
//                   else {
//                     local_11 = 1;
//                   }
//                 }
//                 else {
//                   local_11 = 0;
//                 }
//               }
//               else {
//                 local_11 = 0;
//               }
//             }
//             else {
//               local_11 = 0;
//             }
//           }
//           else {
//             local_11 = 0;
//           }
//         }
//         else {
//           local_11 = 0;
//         }
//       }
//       else {
//         local_11 = 0;
//       }
//     }
//     else {
//       local_11 = 0;
//     }
//   }
//   return local_11;
// }
//
void afp33_c_0x88230(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x886dc | isSafeAIFishTask ----
// evidence: capture/decompiled-arm64/c-functions/000886dc___isSafeAIFishTask.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isSafeAIFishTask(ID param_1,ID param_2)
//
// {
//   ID IVar1;
//   ID self;
//   ID IVar2;
//   cfstringStruct *local_70;
//   cfstringStruct *local_48;
//   byte local_11;
//
//   IVar1 = objc_stub::length(param_1);
//   if (IVar1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::lowercaseString(param_1);
//     if (param_2 == 0) {
//       local_70 = &cf___;
//     }
//     else {
//       local_70 = (cfstringStruct *)objc_stub::lowercaseString(param_2);
//       local_48 = local_70;
//     }
//     self = (*(code *)PTR__objc_retain_00124190)(local_70);
//     if (param_2 != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_48);
//     }
//     IVar2 = objc_stub::containsString_(IVar1,&cf_kuaishou);
//     if (((((((IVar2 & 1) == 0) &&
//            (IVar2 = objc_stub::containsString_(self,&cf__Kb), (IVar2 & 1) == 0)) &&
//           (IVar2 = objc_stub::containsString_(IVar1,&cf_xianyu), (IVar2 & 1) == 0)) &&
//          (((IVar2 = objc_stub::containsString_(self,&cf__), (IVar2 & 1) == 0 &&
//            (IVar2 = objc_stub::containsString_(self,&cfstringStruct_00133bf8), (IVar2 & 1) == 0)) &&
//           ((IVar2 = objc_stub::containsString_(IVar1,&cf_zhuanhua), (IVar2 & 1) == 0 &&
//            ((IVar2 = objc_stub::containsString_(IVar1,&cf_cnxdy), (IVar2 & 1) == 0 &&
//             (IVar2 = objc_stub::containsString_(self,&cf_Q_), (IVar2 & 1) == 0)))))))) &&
//         (IVar2 = objc_stub::containsString_(self,&cf_Sb__), (IVar2 & 1) == 0)) &&
//        (((IVar2 = objc_stub::containsString_(self,&cf_s), (IVar2 & 1) == 0 &&
//          (IVar2 = objc_stub::containsString_(self,&cf__), (IVar2 & 1) == 0)) &&
//         (IVar2 = objc_stub::containsString_(self,&cf_N_), (IVar2 & 1) == 0)))) {
//       IVar2 = objc_stub::containsString_(IVar1,&cf_aifish);
//       if ((((IVar2 & 1) == 0) &&
//           (IVar1 = objc_stub::containsString_(IVar1,&cf_touch_fish), (IVar1 & 1) == 0)) &&
//          (IVar1 = objc_stub::containsString_(self,&cf_xd_), (IVar1 & 1) == 0)) {
//         local_11 = _isSafeRewardTask(param_1,param_2);
//         local_11 = local_11 & 1;
//       }
//       else {
//         local_11 = 1;
//       }
//     }
//     else {
//       local_11 = 0;
//     }
//   }
//   return local_11;
// }
//
void afp33_c_0x886dc(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x88a38 | isSafeMonopolyTask ----
// evidence: capture/decompiled-arm64/c-functions/00088a38___isSafeMonopolyTask.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _isSafeMonopolyTask(ID param_1,ID param_2)
//
// {
//   ID IVar1;
//   ID IVar2;
//   ID IVar3;
//   cfstringStruct *local_70;
//   cfstringStruct *local_48;
//   byte local_11;
//
//   IVar1 = objc_stub::length(param_1);
//   if (IVar1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::lowercaseString(param_1);
//     if (param_2 == 0) {
//       local_70 = &cf___;
//     }
//     else {
//       local_70 = (cfstringStruct *)objc_stub::lowercaseString(param_2);
//       local_48 = local_70;
//     }
//     IVar2 = (*(code *)PTR__objc_retain_00124190)(local_70);
//     if (param_2 != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_48);
//     }
//     IVar3 = objc_stub::containsString_(IVar1,&cf_xianyu);
//     if ((((((IVar3 & 1) == 0) && (IVar3 = objc_stub::containsString_(IVar2,&cf__), (IVar3 & 1) == 0)
//           ) && (IVar3 = objc_stub::containsString_(IVar2,&cfstringStruct_00133bf8), (IVar3 & 1) == 0
//                )) &&
//         ((IVar3 = objc_stub::containsString_(IVar1,&cf_kuaishou), (IVar3 & 1) == 0 &&
//          (IVar3 = objc_stub::containsString_(IVar2,&cf__Kb), (IVar3 & 1) == 0)))) &&
//        ((IVar3 = objc_stub::containsString_(IVar2,&cf__), (IVar3 & 1) == 0 &&
//         (IVar2 = objc_stub::containsString_(IVar2,&cf_N_), (IVar2 & 1) == 0)))) {
//       IVar2 = objc_stub::hasPrefix_(IVar1,&cf_daoliu_);
//       if (((IVar2 & 1) == 0) &&
//          (IVar1 = objc_stub::containsString_(IVar1,&cf_daoliu), (IVar1 & 1) == 0)) {
//         local_11 = _isSafeRewardTask(param_1,param_2);
//         local_11 = local_11 & 1;
//       }
//       else {
//         local_11 = 1;
//       }
//     }
//     else {
//       local_11 = 0;
//     }
//   }
//   return local_11;
// }
//
void afp33_c_0x88a38(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x88cec | isSafeRewardTask ----
// evidence: capture/decompiled-arm64/c-functions/00088cec___isSafeRewardTask.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined1 _isSafeRewardTask(ID param_1,ID param_2)
//
// {
//   ID IVar1;
//   ID IVar2;
//   ID IVar3;
//   ID IVar4;
//   uint local_8c;
//   uint local_88;
//   uint local_84;
//   cfstringStruct *local_80;
//   cfstringStruct *local_48;
//   undefined1 local_11;
//
//   IVar1 = objc_stub::length(param_1);
//   if (IVar1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::isEqualToString_(param_1,&cf_ZHRW_haoyibaomzx_202601);
//     if ((((((IVar1 & 1) == 0) &&
//           (IVar1 = objc_stub::isEqualToString_(param_1,&cf_ZHRW_haoyibaoseyl_202512),
//           (IVar1 & 1) == 0)) &&
//          (IVar1 = objc_stub::isEqualToString_(param_1,&cf_FOREST_CONTINUOUS_COLLECT_ENERGY_7),
//          (IVar1 & 1) == 0)) &&
//         ((IVar1 = objc_stub::isEqualToString_(param_1,&cf_ENERGYRAIN), (IVar1 & 1) == 0 &&
//          (IVar1 = objc_stub::isEqualToString_(param_1,&cf_ENERGY_XUANJIAO), (IVar1 & 1) == 0)))) &&
//        ((((IVar1 = objc_stub::isEqualToString_(param_1,&cf_TEST_LEAF_TASK), (IVar1 & 1) == 0 &&
//           ((IVar1 = objc_stub::isEqualToString_(param_1,&cf_TEST_LEAF_CONVERT_TASK),
//            (IVar1 & 1) == 0 &&
//            (IVar1 = objc_stub::isEqualToString_(param_1,&cf_widget_0511), (IVar1 & 1) == 0)))) &&
//          (IVar1 = objc_stub::isEqualToString_(param_1,&cf_ONE_CLICK_WATERING_V1), (IVar1 & 1) == 0))
//         && ((IVar1 = objc_stub::containsString_(param_1,&cf_10THjiaoshui), (IVar1 & 1) == 0 &&
//             (IVar1 = objc_stub::containsString_(param_1,&cf_10ZN_JS), (IVar1 & 1) == 0)))))) {
//       IVar1 = objc_stub::lowercaseString(param_1);
//       if (param_2 == 0) {
//         local_80 = &cf___;
//       }
//       else {
//         local_80 = (cfstringStruct *)objc_stub::lowercaseString(param_2);
//         local_48 = local_80;
//       }
//       IVar2 = (*(code *)PTR__objc_retain_00124190)(local_80);
//       if (param_2 != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_48);
//       }
//       IVar3 = objc_stub::containsString_(IVar2,&cf_eHrOb0W);
//       if (((IVar3 & 1) == 0) &&
//          (IVar3 = objc_stub::containsString_(IVar2,&cf_eQeHrOb0W), (IVar3 & 1) == 0)) {
//         IVar3 = objc_stub::hasPrefix_(IVar1,&cf_acc_);
//         if (((((IVar3 & 1) == 0) &&
//              (IVar3 = objc_stub::containsString_(IVar1,&cf__acc_), (IVar3 & 1) == 0)) &&
//             (IVar3 = objc_stub::containsString_(IVar1,&cf_acc_), (IVar3 & 1) == 0)) &&
//            ((IVar3 = objc_stub::containsString_(IVar1,&cf_stage_), (IVar3 & 1) == 0 &&
//             (IVar3 = objc_stub::containsString_(IVar1,&cf_ladder), (IVar3 & 1) == 0)))) {
//           IVar3 = objc_stub::containsString_(IVar1,&cf_aifish);
//           if ((((IVar3 & 1) == 0) &&
//               (IVar3 = objc_stub::containsString_(IVar1,&cf_touch_fish), (IVar3 & 1) == 0)) &&
//              (IVar3 = objc_stub::containsString_(IVar2,&cf_xd_), (IVar3 & 1) == 0)) {
//             IVar3 = objc_stub::containsString_(IVar1,&cf_zhongshugongyilin);
//             if (((IVar3 & 1) == 0) &&
//                (IVar3 = objc_stub::containsString_(IVar2,&cf_lQvg), (IVar3 & 1) == 0)) {
//               IVar3 = objc_stub::containsString_(IVar1,&cf_huiyuan);
//               if (((IVar3 & 1) == 0) &&
//                  (IVar3 = objc_stub::containsString_(IVar2,&cf_OXT_N_), (IVar3 & 1) == 0)) {
//                 IVar3 = objc_stub::containsString_(IVar2,&cf__S);
//                 if (((IVar3 & 1) == 0) &&
//                    (IVar3 = objc_stub::containsString_(IVar1,&cf_leaf), (IVar3 & 1) == 0)) {
//                   IVar3 = objc_stub::stringByReplacingOccurrencesOfString_withString_
//                                     (IVar2,&cf__eN_,&cf___);
//                   IVar4 = objc_stub::containsString_(IVar3,&cf__eN);
//                   local_84 = 1;
//                   if ((IVar4 & 1) == 0) {
//                     IVar4 = objc_stub::containsString_(IVar3,&cf_N>k);
//                     local_84 = 1;
//                     if ((IVar4 & 1) == 0) {
//                       IVar4 = objc_stub::containsString_(IVar3,&cf__pN);
//                       local_84 = 1;
//                       if ((IVar4 & 1) == 0) {
//                         IVar4 = objc_stub::containsString_(IVar3,&cf_NUS);
//                         local_84 = 1;
//                         if ((IVar4 & 1) == 0) {
//                           IVar4 = objc_stub::containsString_(IVar3,&cf___);
//                           local_84 = 1;
//                           if ((IVar4 & 1) == 0) {
//                             IVar4 = objc_stub::containsString_(IVar3,&cf_RaS);
//                             local_84 = 1;
//                             if ((IVar4 & 1) == 0) {
//                               IVar4 = objc_stub::containsString_(IVar3,&cf_PWT);
//                               local_84 = 1;
//                               if ((IVar4 & 1) == 0) {
//                                 IVar4 = objc_stub::containsString_(IVar3,&cf_WT);
//                                 local_84 = 1;
//                                 if ((IVar4 & 1) == 0) {
//                                   IVar4 = objc_stub::containsString_(IVar3,&cf_O_uaS);
//                                   local_84 = 1;
//                                   if ((IVar4 & 1) == 0) {
//                                     IVar4 = objc_stub::containsString_(IVar3,&cf_t_);
//                                     local_84 = 1;
//                                     if ((IVar4 & 1) == 0) {
//                                       IVar4 = objc_stub::containsString_(IVar3,&cf_W);
//                                       local_84 = 1;
//                                       if ((IVar4 & 1) == 0) {
//                                         IVar4 = objc_stub::containsString_(IVar3,&cf_EQ<P);
//                                         local_84 = 1;
//                                         if ((IVar4 & 1) == 0) {
//                                           IVar4 = objc_stub::containsString_
//                                                             (IVar3,&cfstringStruct_00133fb8);
//                                           local_84 = 1;
//                                           if ((IVar4 & 1) == 0) {
//                                             IVar4 = objc_stub::containsString_(IVar3,&cf_QL);
//                                             local_84 = 1;
//                                             if ((IVar4 & 1) == 0) {
//                                               IVar4 = objc_stub::containsString_(IVar3,&cf_Sbf);
//                                               local_84 = 1;
//                                               if ((IVar4 & 1) == 0) {
//                                                 IVar4 = objc_stub::containsString_(IVar3,&cf_YVS);
//                                                 local_84 = 1;
//                                                 if ((IVar4 & 1) == 0) {
//                                                   IVar4 = objc_stub::containsString_(IVar3,&cf___og)
//                                                   ;
//                                                   local_84 = 1;
//                                                   if ((IVar4 & 1) == 0) {
//                                                     IVar4 = objc_stub::containsString_
//                                                                       (IVar3,&cf_Gm4l);
//                                                     local_84 = 1;
//                                                     if ((IVar4 & 1) == 0) {
//                                                       IVar4 = objc_stub::containsString_
//                                                                         (IVar3,&cf___);
//                                                       local_84 = 1;
//                                                       if ((IVar4 & 1) == 0) {
//                                                         IVar4 = objc_stub::containsString_
//                                                                           (IVar3,&cf_mR_N);
//                                                         local_84 = 1;
//                                                         if ((IVar4 & 1) == 0) {
//                                                           IVar4 = objc_stub::containsString_
//                                                                             (IVar3,&cf___g_YS);
//                                                           local_84 = (uint)IVar4;
//                                                         }
//                                                       }
//                                                     }
//                                                   }
//                                                 }
//                                               }
//                                             }
//                                           }
//                                         }
//                                       }
//                                     }
//                                   }
//                                 }
//                               }
//                             }
//                           }
//                         }
//                       }
//                     }
//                   }
//                   IVar4 = objc_stub::containsString_(IVar2,&cf_d);
//                   local_88 = 1;
//                   if ((IVar4 & 1) == 0) {
//                     IVar4 = objc_stub::containsString_(IVar2,&cf_Sww);
//                     local_88 = 1;
//                     if ((IVar4 & 1) == 0) {
//                       IVar4 = objc_stub::containsString_(IVar2,&cf_b1);
//                       local_88 = 1;
//                       if ((IVar4 & 1) == 0) {
//                         IVar4 = objc_stub::containsString_(IVar2,&cf_format_s_);
//                         local_88 = 1;
//                         if ((IVar4 & 1) == 0) {
//                           IVar2 = objc_stub::containsString_(IVar2,&cf_m_);
//                           local_88 = 1;
//                           if ((IVar2 & 1) == 0) {
//                             IVar2 = objc_stub::containsString_(IVar1,&cf_search);
//                             local_88 = 1;
//                             if ((IVar2 & 1) == 0) {
//                               IVar2 = objc_stub::containsString_(IVar1,&cf_taobao);
//                               local_88 = 1;
//                               if ((IVar2 & 1) == 0) {
//                                 IVar2 = objc_stub::hasPrefix_(IVar1,&cf_daoliu_);
//                                 local_88 = 1;
//                                 if ((IVar2 & 1) == 0) {
//                                   IVar2 = objc_stub::containsString_(IVar1,&cf_daoliu);
//                                   local_88 = (uint)IVar2;
//                                 }
//                               }
//                             }
//                           }
//                         }
//                       }
//                     }
//                   }
//                   if (((local_88 & 1) == 0) || ((local_84 & 1) != 0)) {
//                     IVar2 = objc_stub::containsString_(IVar1,&cf_haoyibao);
//                     if ((((((IVar2 & 1) == 0) &&
//                           ((((IVar2 = objc_stub::containsString_(IVar1,&cf_insure), (IVar2 & 1) == 0
//                              && (IVar2 = objc_stub::containsString_(IVar1,&cf_baoxian),
//                                 (IVar2 & 1) == 0)) &&
//                             (IVar2 = objc_stub::containsString_(IVar1,&cf_jiebei), (IVar2 & 1) == 0)
//                             ) && ((IVar2 = objc_stub::containsString_(IVar1,&cf_huabei),
//                                   (IVar2 & 1) == 0 &&
//                                   (IVar2 = objc_stub::containsString_(IVar1,&cf_hebao),
//                                   (IVar2 & 1) == 0)))))) &&
//                          ((IVar2 = objc_stub::containsString_(IVar1,&cf_xiaohebao), (IVar2 & 1) == 0
//                           && ((((IVar2 = objc_stub::containsString_(IVar1,&cf_jiaofei),
//                                 (IVar2 & 1) == 0 &&
//                                 (IVar2 = objc_stub::containsString_(IVar1,&cf_chuxing),
//                                 (IVar2 & 1) == 0)) &&
//                                ((IVar2 = objc_stub::containsString_(IVar1,&cf_jiaoshui),
//                                 (IVar2 & 1) == 0 &&
//                                 (((IVar2 = objc_stub::containsString_(IVar1,&cf_continuous_collect),
//                                   (IVar2 & 1) == 0 &&
//                                   (IVar2 = objc_stub::containsString_(IVar1,&cf_energy_xuanjiao),
//                                   (IVar2 & 1) == 0)) &&
//                                  (IVar2 = objc_stub::containsString_(IVar1,&cf_widget_),
//                                  (IVar2 & 1) == 0)))))) &&
//                               ((IVar2 = objc_stub::containsString_(IVar1,&cf_mhjlr),
//                                (IVar2 & 1) == 0 &&
//                                (IVar2 = objc_stub::containsString_(IVar1,&cf_zhxf), (IVar2 & 1) == 0
//                                )))))))) &&
//                         (IVar2 = objc_stub::containsString_(IVar1,&cf_yxzy), (IVar2 & 1) == 0)) &&
//                        (IVar2 = objc_stub::containsString_(IVar1,&cf__zhwufu), (IVar2 & 1) == 0)) {
//                       IVar2 = objc_stub::containsString_(IVar3,&cf_O);
//                       if ((((IVar2 & 1) == 0) &&
//                           (IVar2 = objc_stub::containsString_(IVar3,&cf_Oi), (IVar2 & 1) == 0)) &&
//                          ((IVar2 = objc_stub::containsString_(IVar3,&cf__Y_SO), (IVar2 & 1) == 0 &&
//                           (((IVar2 = objc_stub::containsString_(IVar3,&cf_wS), (IVar2 & 1) == 0 &&
//                             (IVar2 = objc_stub::containsString_(IVar3,&cf_YNwS), (IVar2 & 1) == 0))
//                            && ((local_84 & 1) == 0)))))) {
//                         IVar2 = objc_stub::containsString_(IVar3,&cf_Om);
//                         local_8c = 1;
//                         if ((IVar2 & 1) == 0) {
//                           IVar2 = objc_stub::containsString_(IVar3,&cf_30s);
//                           local_8c = 1;
//                           if ((IVar2 & 1) == 0) {
//                             IVar2 = objc_stub::containsString_(IVar3,&cf_15s);
//                             local_8c = 1;
//                             if ((IVar2 & 1) == 0) {
//                               IVar2 = objc_stub::containsString_(IVar3,&cf_y);
//                               local_8c = 1;
//                               if ((IVar2 & 1) == 0) {
//                                 IVar2 = objc_stub::containsString_(IVar3,&cf_format_s_);
//                                 local_8c = 1;
//                                 if ((IVar2 & 1) == 0) {
//                                   IVar2 = objc_stub::containsString_(IVar3,&cf_ww);
//                                   local_8c = 1;
//                                   if ((IVar2 & 1) == 0) {
//                                     IVar2 = objc_stub::containsString_(IVar3,&cf_m_);
//                                     local_8c = 1;
//                                     if ((IVar2 & 1) == 0) {
//                                       IVar2 = objc_stub::containsString_(IVar3,&cf__XX);
//                                       local_8c = 1;
//                                       if ((IVar2 & 1) == 0) {
//                                         IVar2 = objc_stub::containsString_(IVar3,&cf_TP8_);
//                                         local_8c = 1;
//                                         if ((IVar2 & 1) == 0) {
//                                           IVar2 = objc_stub::containsString_(IVar3,&cf_VNLu);
//                                           local_8c = 1;
//                                           if ((IVar2 & 1) == 0) {
//                                             IVar2 = objc_stub::containsString_(IVar3,&cf__);
//                                             local_8c = (uint)IVar2;
//                                           }
//                                         }
//                                       }
//                                     }
//                                   }
//                                 }
//                               }
//                             }
//                           }
//                         }
//                         if ((local_8c & 1) == 0) {
//                           IVar2 = objc_stub::containsString_(IVar3,&cf_s8nb_);
//                           if ((((((IVar2 & 1) == 0) ||
//                                 (IVar2 = objc_stub::containsString_(IVar3,&cf__gO), (IVar2 & 1) != 0
//                                 )) || ((IVar2 = objc_stub::containsString_(IVar1,&cf_daoliu),
//                                        (IVar2 & 1) != 0 ||
//                                        (IVar1 = objc_stub::containsString_(IVar1,&cf_draw),
//                                        (IVar1 & 1) != 0)))) &&
//                               ((((IVar1 = objc_stub::containsString_(IVar3,&cf_E_lUS),
//                                  (IVar1 & 1) == 0 &&
//                                  (IVar1 = objc_stub::containsString_(IVar3,&cf_GS__Q_),
//                                  (IVar1 & 1) == 0)) &&
//                                 (IVar1 = objc_stub::containsString_(IVar3,&cf_sQ), (IVar1 & 1) == 0)
//                                 ) && (((((IVar1 = objc_stub::containsString_(IVar3,&cf_1),
//                                          (IVar1 & 1) == 0 &&
//                                          (IVar1 = objc_stub::containsString_(IVar3,&cf_h___tN),
//                                          (IVar1 & 1) == 0)) &&
//                                         (IVar1 = objc_stub::containsString_(IVar3,&cf_SN_),
//                                         (IVar1 & 1) == 0)) &&
//                                        ((IVar1 = objc_stub::containsString_(IVar3,&cf_nfbW),
//                                         (IVar1 & 1) == 0 &&
//                                         (IVar1 = objc_stub::containsString_(IVar3,&cf_V_G),
//                                         (IVar1 & 1) == 0)))) &&
//                                       (IVar1 = objc_stub::containsString_(IVar3,&cf_eQeHrOb0W),
//                                       (IVar1 & 1) == 0)))))) &&
//                              (((IVar1 = objc_stub::containsString_(IVar3,&cf__), (IVar1 & 1) == 0 &&
//                                (IVar1 = objc_stub::containsString_(IVar3,&cf_W>W), (IVar1 & 1) == 0)
//                                ) && (IVar1 = objc_stub::containsString_(IVar3,&cf____YSnt),
//                                     (IVar1 & 1) == 0)))) {
//                             local_11 = 1;
//                           }
//                           else {
//                             local_11 = 0;
//                           }
//                         }
//                         else {
//                           local_11 = 1;
//                         }
//                       }
//                       else {
//                         local_11 = 0;
//                       }
//                     }
//                     else {
//                       local_11 = 0;
//                     }
//                   }
//                   else {
//                     local_11 = 1;
//                   }
//                 }
//                 else {
//                   local_11 = 0;
//                 }
//               }
//               else {
//                 local_11 = 1;
//               }
//             }
//             else {
//               local_11 = 1;
//             }
//           }
//           else {
//             IVar3 = objc_stub::containsString_(IVar1,&cf_kuaishou);
//             if ((((((IVar3 & 1) == 0) &&
//                   (IVar3 = objc_stub::containsString_(IVar2,&cf__Kb), (IVar3 & 1) == 0)) &&
//                  (IVar3 = objc_stub::containsString_(IVar1,&cf_zhuanhua), (IVar3 & 1) == 0)) &&
//                 ((IVar1 = objc_stub::containsString_(IVar1,&cf_cnxdy), (IVar1 & 1) == 0 &&
//                  (IVar1 = objc_stub::containsString_(IVar2,&cf_Q_), (IVar1 & 1) == 0)))) &&
//                ((IVar1 = objc_stub::containsString_(IVar2,&cf_Sb__), (IVar1 & 1) == 0 &&
//                 (IVar1 = objc_stub::containsString_(IVar2,&cf_s), (IVar1 & 1) == 0)))) {
//               local_11 = 1;
//             }
//             else {
//               local_11 = 0;
//             }
//           }
//         }
//         else {
//           local_11 = 1;
//         }
//       }
//       else {
//         local_11 = 0;
//       }
//     }
//     else {
//       local_11 = 0;
//     }
//   }
//   return local_11;
// }
//
void afp33_c_0x88cec(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0x89ddc | extractTaskBrowseSeconds ----
// evidence: capture/decompiled-arm64/c-functions/00089ddc___extractTaskBrowseSeconds.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// ID _extractTaskBrowseSeconds(ID param_1,ID param_2,cfstringStruct *param_3)
//
// {
//   bool bVar1;
//   undefined *self;
//   bool bVar2;
//   uint uVar3;
//   undefined8 uVar4;
//   ulong uVar5;
//   cfstringStruct *pcVar6;
//   ID IVar7;
//   ID IVar8;
//   ID IVar9;
//   ID IVar10;
//   undefined8 extraout_x1;
//   long lVar11;
//   long lVar12;
//   uint local_71c;
//   ID local_718;
//   ID local_6f8;
//   ID local_6e8;
//   ID local_650;
//   ulong local_540;
//   ulong local_538;
//   uint local_4c4;
//   cfstringStruct *local_418;
//   cfstringStruct *local_400;
//   uint local_3d4;
//   cfstringStruct *local_3d0;
//   cfstringStruct *local_3b8;
//   uint local_38c;
//   cfstringStruct *local_388;
//   cfstringStruct *local_378;
//   cfstringStruct *local_358;
//   ID local_320;
//   ID local_2f8;
//   ulong local_2c8;
//   ID local_2a8;
//   ID local_2a0;
//   ID local_290;
//   undefined1 auStack_1e0 [8];
//   long local_1d8;
//   long *local_1d0;
//   ID local_1a0;
//   ID local_198;
//   byte local_189;
//   ID local_188;
//   ID local_180;
//   char local_171;
//   cfstringStruct *local_170;
//   byte local_161;
//   ID local_160;
//   byte local_151;
//   ID local_150;
//   char local_141;
//   cfstringStruct *local_140;
//   byte local_131;
//   ID local_130;
//   byte local_121;
//   ID local_120;
//   char local_111;
//   cfstringStruct *local_110;
//   cfstringStruct *local_108;
//   ID local_100;
//   cfstringStruct *local_f8;
//   ID local_f0;
//   ID local_e8;
//   ID local_e0;
//   undefined **local_d8;
//   undefined8 *local_d0;
//   ID local_c8;
//   undefined8 local_c0;
//   undefined8 local_b8;
//   ID local_b0;
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   if (param_3 == (cfstringStruct *)0x0) {
//     local_358 = &cf___;
//   }
//   else {
//     local_358 = param_3;
//   }
//   local_f8 = param_3;
//   local_f0 = param_2;
//   local_e8 = param_1;
//   local_100 = (*(code *)PTR__objc_retain_00124190)(local_358);
//   local_108 = (cfstringStruct *)(*(code *)PTR__objc_retain_00124190)(&cf___);
//   IVar7 = local_e8;
//   uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
//   if ((uVar5 & 1) != 0) {
//     pcVar6 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskType);
//     local_111 = '\0';
//     if (pcVar6 == (cfstringStruct *)0x0) {
//       local_110 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskId);
//       local_111 = '\x01';
//       if (local_110 == (cfstringStruct *)0x0) {
//         local_388 = &cf___;
//       }
//       else {
//         local_388 = local_110;
//       }
//       local_378 = local_388;
//     }
//     else {
//       local_378 = pcVar6;
//     }
//     local_108 = local_378;
//     if (local_111 != '\0') {
//       (*(code *)PTR__objc_release_00124188)(local_110);
//     }
//     (*(code *)PTR__objc_release_00124188)(pcVar6);
//     IVar7 = objc_stub::length((ID)local_108);
//     local_121 = 0;
//     local_38c = 0;
//     if (IVar7 == 0) {
//       IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskBaseInfo);
//       local_121 = 1;
//       local_120 = IVar7;
//       uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//       local_38c = _objc_opt_isKindOfClass(IVar7,uVar4);
//     }
//     if ((local_121 & 1) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_120);
//     }
//     if ((local_38c & 1) != 0) {
//       IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskBaseInfo);
//       pcVar6 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar7,&cf_taskType);
//       local_131 = 0;
//       local_141 = '\0';
//       if (pcVar6 == (cfstringStruct *)0x0) {
//         local_130 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskBaseInfo);
//         local_131 = 1;
//         local_140 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_130,&cf_taskId);
//         local_141 = '\x01';
//         if (local_140 == (cfstringStruct *)0x0) {
//           local_3d0 = &cf___;
//         }
//         else {
//           local_3d0 = local_140;
//         }
//         local_3b8 = local_3d0;
//       }
//       else {
//         local_3b8 = pcVar6;
//       }
//       local_108 = local_3b8;
//       if (local_141 != '\0') {
//         (*(code *)PTR__objc_release_00124188)(local_140);
//       }
//       if ((local_131 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_130);
//       }
//       (*(code *)PTR__objc_release_00124188)(pcVar6);
//       (*(code *)PTR__objc_release_00124188)(IVar7);
//     }
//     IVar7 = objc_stub::length((ID)local_108);
//     local_151 = 0;
//     local_3d4 = 0;
//     if (IVar7 == 0) {
//       IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taobaoTaskParams);
//       local_151 = 1;
//       local_150 = IVar7;
//       uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//       local_3d4 = _objc_opt_isKindOfClass(IVar7,uVar4);
//     }
//     if ((local_151 & 1) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_150);
//     }
//     if ((local_3d4 & 1) != 0) {
//       IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taobaoTaskParams);
//       pcVar6 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar7,&cf_deliveryId);
//       local_161 = 0;
//       local_171 = '\0';
//       if (pcVar6 == (cfstringStruct *)0x0) {
//         local_160 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taobaoTaskParams);
//         local_161 = 1;
//         local_170 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_160,&cf_implId);
//         local_171 = '\x01';
//         if (local_170 == (cfstringStruct *)0x0) {
//           local_418 = &cf___;
//         }
//         else {
//           local_418 = local_170;
//         }
//         local_400 = local_418;
//       }
//       else {
//         local_400 = pcVar6;
//       }
//       local_108 = local_400;
//       if (local_171 != '\0') {
//         (*(code *)PTR__objc_release_00124188)(local_170);
//       }
//       if ((local_161 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_160);
//       }
//       (*(code *)PTR__objc_release_00124188)(pcVar6);
//       (*(code *)PTR__objc_release_00124188)(IVar7);
//     }
//   }
//   local_180 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
//   IVar7 = objc_stub::length((ID)local_f8);
//   if (IVar7 != 0) {
//     objc_stub::addObject_(local_180,local_f8);
//   }
//   IVar7 = local_f0;
//   uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
//   if ((uVar5 & 1) != 0) {
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskContent);
//     uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     IVar7 = local_180;
//     if ((uVar3 & 1) != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskContent);
//       objc_stub::addObject_(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskDesc);
//     uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     IVar7 = local_180;
//     if ((uVar3 & 1) != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskDesc);
//       objc_stub::addObject_(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_subTitle);
//     uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     IVar7 = local_180;
//     if ((uVar3 & 1) != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_subTitle);
//       objc_stub::addObject_(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_desc);
//     uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     IVar7 = local_180;
//     if ((uVar3 & 1) != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_desc);
//       objc_stub::addObject_(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_awardTitle);
//     uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     IVar7 = local_180;
//     if ((uVar3 & 1) != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_awardTitle);
//       objc_stub::addObject_(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//   }
//   IVar7 = local_e8;
//   uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
//   local_189 = 0;
//   local_4c4 = 0;
//   if ((uVar5 & 1) != 0) {
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskDisplayConfig);
//     local_189 = 1;
//     local_188 = IVar7;
//     uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//     local_4c4 = _objc_opt_isKindOfClass(IVar7,uVar4);
//   }
//   if ((local_189 & 1) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_188);
//   }
//   if ((local_4c4 & 1) != 0) {
//     local_198 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskDisplayConfig);
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_198,&cf_desc);
//     uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     IVar7 = local_180;
//     if ((uVar3 & 1) != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_198,&cf_desc);
//       objc_stub::addObject_(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_198,&cf_title);
//     uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//     uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     IVar7 = local_180;
//     if ((uVar3 & 1) != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_198,&cf_title);
//       objc_stub::addObject_(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     local_198 = 0;
//   }
//   local_d0 = &_extractTaskBrowseSeconds_onceToken;
//   local_d8 = &___block_literal_global_3689;
//   if (_extractTaskBrowseSeconds_onceToken + 1 != 0) {
//     _dispatch_once(_extractTaskBrowseSeconds_onceToken + 1,&_extractTaskBrowseSeconds_onceToken,
//                    &___block_literal_global_3689);
//   }
//   local_d8 = (undefined **)0x0;
//   _memset(auStack_1e0,0,0x40);
//   IVar7 = (*(code *)PTR__objc_retain_00124190)(local_180);
//   local_538 = objc_stub::countByEnumeratingWithState_objects_count_
//                         (IVar7,auStack_1e0,auStack_a8,0x10);
//   if (local_538 != 0) {
//     lVar11 = *local_1d0;
//     local_540 = 0;
//     do {
//       do {
//         if (*local_1d0 - lVar11 != 0) {
//           _objc_enumerationMutation(*local_1d0 - lVar11,IVar7);
//         }
//         local_1a0 = *(ID *)(local_1d8 + local_540 * 8);
//         IVar9 = objc_stub::length(local_1a0);
//         IVar10 = local_1a0;
//         IVar8 = _extractTaskBrowseSeconds_timeRegex;
//         if (IVar9 != 0) {
//           local_c8 = objc_stub::length(local_1a0);
//           local_c0 = 0;
//           local_b8 = 0;
//           local_b0 = local_c8;
//           IVar8 = objc_stub::firstMatchInString_options_range_(IVar8,IVar10,0,0,local_c8);
//           lVar12 = 0;
//           if (IVar8 == 0) {
// LAB_0008ac5c:
//             IVar8 = objc_stub::containsString_(local_1a0,lVar12,&cf_1);
//             if (((IVar8 & 1) == 0) &&
//                (IVar8 = objc_stub::containsString_(local_1a0,&cf___), (IVar8 & 1) == 0)) {
//               bVar2 = false;
//             }
//             else {
//               local_e0 = 0x3c;
//               bVar2 = true;
//             }
//           }
//           else {
//             IVar9 = objc_stub::numberOfRanges(IVar8);
//             IVar10 = local_1a0;
//             lVar12 = IVar9 - 1;
//             if (IVar9 == 0 || lVar12 == 0) goto LAB_0008ac5c;
//             IVar8 = objc_stub::rangeAtIndex_(IVar8,1);
//             IVar8 = objc_stub::substringWithRange_(IVar10,IVar8,extraout_x1);
//             IVar8 = objc_stub::integerValue(IVar8);
//             if (((long)IVar8 < 1) || (0x78 < (long)IVar8)) {
//               bVar2 = false;
//             }
//             else {
//               bVar2 = true;
//               local_e0 = IVar8;
//             }
//             if (!bVar2) {
//               lVar12 = 0;
//               goto LAB_0008ac5c;
//             }
//           }
//           bVar1 = true;
//           if (bVar2) goto LAB_0008ad24;
//         }
//         local_540 = local_540 + 1;
//       } while (local_540 < local_538);
//       local_538 = objc_stub::countByEnumeratingWithState_objects_count_
//                             (IVar7,auStack_1e0,auStack_a8,0x10);
//       local_540 = 0;
//     } while (local_538 != 0);
//   }
//   bVar1 = false;
// LAB_0008ad24:
//   (*(code *)PTR__objc_release_00124188)(IVar7);
//   IVar7 = local_f0;
//   if (bVar1) goto LAB_0008c194;
//   uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
//   if ((uVar5 & 1) != 0) {
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseSeconds);
//     bVar2 = false;
//     if (IVar7 != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseSeconds);
//       IVar10 = objc_stub::integerValue(IVar8);
//       bVar2 = 0 < (long)IVar10;
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     if (bVar2) {
//       IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseSeconds);
//       local_e0 = objc_stub::integerValue(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar7);
//       goto LAB_0008c194;
//     }
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseTime);
//     bVar2 = false;
//     if (IVar7 != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseTime);
//       IVar10 = objc_stub::integerValue(IVar8);
//       bVar2 = 0 < (long)IVar10;
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     if (bVar2) {
//       IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_browseTime);
//       local_e0 = objc_stub::integerValue(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar7);
//       goto LAB_0008c194;
//     }
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_staySeconds);
//     bVar2 = false;
//     if (IVar7 != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_staySeconds);
//       IVar10 = objc_stub::integerValue(IVar8);
//       bVar2 = 0 < (long)IVar10;
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     if (bVar2) {
//       IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_staySeconds);
//       local_e0 = objc_stub::integerValue(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar7);
//       goto LAB_0008c194;
//     }
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_stayTime);
//     bVar2 = false;
//     if (IVar7 != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_stayTime);
//       IVar10 = objc_stub::integerValue(IVar8);
//       bVar2 = 0 < (long)IVar10;
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     if (bVar2) {
//       IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_stayTime);
//       local_e0 = objc_stub::integerValue(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar7);
//       goto LAB_0008c194;
//     }
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_duration);
//     bVar2 = false;
//     if (IVar7 != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_duration);
//       IVar10 = objc_stub::integerValue(IVar8);
//       bVar2 = 0 < (long)IVar10;
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     if (bVar2) {
//       IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_duration);
//       local_e0 = objc_stub::integerValue(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar7);
//       goto LAB_0008c194;
//     }
//   }
//   IVar7 = local_e8;
//   uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
//   if ((uVar5 & 1) != 0) {
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_browseSeconds);
//     bVar2 = false;
//     if (IVar7 != 0) {
//       IVar8 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_browseSeconds);
//       IVar10 = objc_stub::integerValue(IVar8);
//       bVar2 = 0 < (long)IVar10;
//       (*(code *)PTR__objc_release_00124188)(IVar8);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     if (bVar2) {
//       IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_browseSeconds);
//       local_e0 = objc_stub::integerValue(IVar7);
//       (*(code *)PTR__objc_release_00124188)(IVar7);
//       goto LAB_0008c194;
//     }
//   }
//   IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_prodPlayParam);
//   if (IVar7 == 0) {
//     local_650 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_prodPlayParam);
//     local_290 = local_650;
//   }
//   else {
//     local_650 = IVar7;
//   }
//   IVar8 = (*(code *)PTR__objc_retain_00124190)(local_650);
//   if (IVar7 == 0) {
//     (*(code *)PTR__objc_release_00124188)(local_290);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar7);
//   local_2a0 = 0;
//   uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//   uVar5 = _objc_opt_isKindOfClass(IVar8,uVar4);
//   self = PTR__OBJC_CLASS___NSJSONSerialization_001418c8;
//   if ((uVar5 & 1) == 0) {
//     uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//     uVar5 = _objc_opt_isKindOfClass(IVar8,uVar4);
//     if ((uVar5 & 1) != 0) {
//       local_2a0 = IVar8;
//     }
//   }
//   else {
//     IVar7 = objc_stub::dataUsingEncoding_(IVar8,4);
//     local_2a0 = NSJSONSerialization::JSONObjectWithData_options_error_((ID)self,IVar7,0,0);
//     (*(code *)PTR__objc_release_00124188)(0);
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//   }
//   local_2a8 = 0;
//   IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskRights);
//   uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar3 = _objc_opt_isKindOfClass(IVar7,uVar4);
//   (*(code *)PTR__objc_release_00124188)(IVar7);
//   if ((uVar3 & 1) != 0) {
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_taskRights);
//     IVar8 = objc_stub::objectForKeyedSubscript_(IVar7,&cf_rightsTimes);
//     local_2a8 = objc_stub::integerValue(IVar8);
//     (*(code *)PTR__objc_release_00124188)(IVar8);
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//   }
//   bVar2 = false;
//   if ((long)local_2a8 < 1) {
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_rightsTimes);
//     bVar2 = IVar7 != 0;
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//   }
//   if (bVar2) {
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_rightsTimes);
//     local_2a8 = objc_stub::integerValue(IVar7);
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//   }
//   uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar5 = _objc_opt_isKindOfClass(local_2a0,uVar4);
//   if ((uVar5 & 1) != 0) {
//     IVar7 = objc_stub::objectForKeyedSubscript_(local_2a0,&cf_miniGameMultiVisitFloatBallConfigList)
//     ;
//     uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//     uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
//     if (((uVar5 & 1) == 0) || (IVar8 = objc_stub::count(IVar7), IVar8 == 0)) {
// LAB_0008ba08:
//       bVar2 = false;
//     }
//     else {
//       local_2c8 = local_2a8;
//       if ((long)local_2a8 < 0) {
//         local_2c8 = 0;
//       }
//       IVar8 = objc_stub::count(IVar7);
//       if (IVar8 <= local_2c8) {
//         IVar8 = objc_stub::count(IVar7,local_2c8 - IVar8);
//         local_2c8 = IVar8 - 1;
//       }
//       IVar7 = objc_stub::objectAtIndexedSubscript_(IVar7,local_2c8);
//       uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//       uVar5 = _objc_opt_isKindOfClass(IVar7,uVar4);
//       bVar2 = false;
//       if ((uVar5 & 1) != 0) {
//         IVar8 = objc_stub::objectForKeyedSubscript_(IVar7,&cf_timeCount);
//         bVar2 = IVar8 != 0;
//         (*(code *)PTR__objc_release_00124188)(IVar8);
//       }
//       if (bVar2) {
//         IVar7 = objc_stub::objectForKeyedSubscript_(IVar7,&cf_timeCount);
//         local_6e8 = objc_stub::integerValue(IVar7);
//         (*(code *)PTR__objc_release_00124188)(IVar7);
//         if ((long)local_6e8 < 1) goto LAB_0008b9e4;
//         if (0x41 < (long)local_6e8) {
//           local_6e8 = 0x41;
//         }
//         local_e0 = local_6e8;
//         bVar2 = true;
//       }
//       else {
// LAB_0008b9e4:
//         bVar2 = false;
//       }
//       if (!bVar2) goto LAB_0008ba08;
//     }
//     if (bVar2) goto LAB_0008c194;
//   }
//   IVar7 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_floatBallConfig);
//   if (IVar7 == 0) {
//     local_6f8 = objc_stub::objectForKeyedSubscript_(local_e8,&cf_floatBallConfig);
//     local_2f8 = local_6f8;
//   }
//   else {
//     local_6f8 = IVar7;
//   }
//   IVar8 = (*(code *)PTR__objc_retain_00124190)(local_6f8);
//   if (IVar7 == 0) {
//     (*(code *)PTR__objc_release_00124188)(local_2f8);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar7);
//   uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar5 = _objc_opt_isKindOfClass(IVar8,uVar4);
//   if ((uVar5 & 1) != 0) {
//     IVar7 = objc_stub::objectForKeyedSubscript_(IVar8,&cf_floatBallDuration);
//     local_718 = objc_stub::integerValue(IVar7);
//     (*(code *)PTR__objc_release_00124188)(IVar7);
//     if (0 < (long)local_718) {
//       if (0x41 < (long)local_718) {
//         local_718 = 0x41;
//       }
//       local_e0 = local_718;
//       goto LAB_0008c194;
//     }
//   }
//   IVar7 = objc_stub::uppercaseString((ID)local_108);
//   IVar8 = objc_stub::containsString_(IVar7,&cf_FLOATBALL);
//   bVar2 = false;
//   local_71c = 1;
//   if ((IVar8 & 1) == 0) {
//     IVar8 = objc_stub::containsString_(IVar7,&cf_NCLY);
//     local_71c = 1;
//     if ((IVar8 & 1) == 0) {
//       local_320 = objc_stub::objectForKey_(local_e8,&cf_actionType);
//       bVar2 = true;
//       IVar8 = objc_stub::isEqualToString_(local_320,&cf_MULTI_STAGE);
//       local_71c = (uint)IVar8;
//     }
//   }
//   if (bVar2) {
//     (*(code *)PTR__objc_release_00124188)(local_320);
//   }
//   if ((local_71c & 1) == 0) {
//     IVar8 = objc_stub::containsString_(local_100,&cf_VNLu);
//     if (((IVar8 & 1) == 0) &&
//        (IVar8 = objc_stub::containsString_(local_100,&cf_bvVNLu), (IVar8 & 1) == 0)) {
//       IVar8 = objc_stub::containsString_(local_100,&cf_s8nb);
//       if (((IVar8 & 1) == 0) &&
//          ((IVar8 = objc_stub::containsString_(local_100,&cf__8nb), (IVar8 & 1) == 0 &&
//           (IVar8 = objc_stub::containsString_((ID)local_108,&cf_GAME), (IVar8 & 1) == 0)))) {
//         IVar8 = objc_stub::containsString_(local_100,&cf_TP8_);
//         if (((IVar8 & 1) == 0) &&
//            (IVar8 = objc_stub::containsString_((ID)local_108,&cf_JSKP), (IVar8 & 1) == 0)) {
//           IVar8 = objc_stub::uppercaseString(local_100);
//           IVar10 = objc_stub::containsString_(IVar7,&cf_TAOBAO);
//           if (((((IVar10 & 1) == 0) &&
//                (IVar10 = objc_stub::containsString_(IVar7,&cf_TB_), (IVar10 & 1) == 0)) &&
//               (IVar10 = objc_stub::containsString_(IVar7,&cf_TB), (IVar10 & 1) == 0)) &&
//              (((IVar10 = objc_stub::containsString_(IVar8,&cf_m_), (IVar10 & 1) == 0 &&
//                (IVar10 = objc_stub::containsString_(IVar8,&cf_Sm_), (IVar10 & 1) == 0)) &&
//               ((IVar10 = objc_stub::containsString_(IVar7,&cf_QIANDAO), (IVar10 & 1) == 0 &&
//                (IVar10 = objc_stub::containsString_(IVar8,&cf___0R_S), (IVar10 & 1) == 0)))))) {
//             IVar10 = objc_stub::containsString_(IVar7,&cf_XIANYU);
//             if (((((IVar10 & 1) == 0) &&
//                  (IVar10 = objc_stub::containsString_(IVar7,&cf_BBNC), (IVar10 & 1) == 0)) &&
//                 (IVar10 = objc_stub::containsString_(IVar7,&cf_SHENQIYUTANG), (IVar10 & 1) == 0)) &&
//                ((((((((IVar10 = objc_stub::containsString_(IVar7,&cf_SQYT), (IVar10 & 1) == 0 &&
//                       (IVar7 = objc_stub::containsString_(IVar7,&cf_XLIGHT), (IVar7 & 1) == 0)) &&
//                      (IVar7 = objc_stub::containsString_(IVar8,&cf_UC), (IVar7 & 1) == 0)) &&
//                     ((IVar7 = objc_stub::containsString_(IVar8,&cf_Q_W), (IVar7 & 1) == 0 &&
//                      (IVar7 = objc_stub::containsString_(IVar8,&cf_e), (IVar7 & 1) == 0)))) &&
//                    ((IVar7 = objc_stub::containsString_(IVar8,&cfstringStruct_001348f8),
//                     (IVar7 & 1) == 0 &&
//                     ((IVar7 = objc_stub::containsString_(IVar8,&cf__), (IVar7 & 1) == 0 &&
//                      (IVar7 = objc_stub::containsString_(IVar8,&cf__s), (IVar7 & 1) == 0)))))) &&
//                   (IVar7 = objc_stub::containsString_(IVar8,&cf__), (IVar7 & 1) == 0)) &&
//                  (((IVar7 = objc_stub::containsString_(IVar8,&cf__), (IVar7 & 1) == 0 &&
//                    (IVar7 = objc_stub::containsString_(IVar8,&cf__XX), (IVar7 & 1) == 0)) &&
//                   (IVar7 = objc_stub::containsString_(IVar8,&cf_format_s_), (IVar7 & 1) == 0)))) &&
//                 (IVar7 = objc_stub::containsString_(IVar8,&cf_Sww), (IVar7 & 1) == 0)))) {
//               local_e0 = 0;
//             }
//             else {
//               local_e0 = 2;
//             }
//           }
//           else {
//             local_e0 = 6;
//           }
//         }
//         else {
//           local_e0 = 0xf;
//         }
//       }
//       else {
//         local_e0 = 0x1e;
//       }
//     }
//     else {
//       local_e0 = 0x1e;
//     }
//   }
//   else if ((long)local_2a8 < 3) {
//     local_e0 = 0xf;
//   }
//   else if (local_2a8 == 3) {
//     local_e0 = 0x1e;
//   }
//   else if (((long)local_2a8 < 4) || (6 < (long)local_2a8)) {
//     if ((long)local_2a8 < 7) {
//       local_e0 = 0xf;
//     }
//     else {
//       local_e0 = 0x41;
//     }
//   }
//   else {
//     local_e0 = 0x3c;
//   }
// LAB_0008c194:
//   local_180 = 0;
//   local_108 = (cfstringStruct *)0x0;
//   local_100 = 0;
//   local_f8 = (cfstringStruct *)0x0;
//   local_f0 = 0;
//   local_e8 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_e0;
// }
//
void afp33_c_0x89ddc(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xa9200 | extractFarmTasksRecursive ----
// evidence: capture/decompiled-arm64/c-functions/000a9200___extractFarmTasksRecursive.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _extractFarmTasksRecursive(long param_1,int param_2,ID param_3)
//
// {
//   bool bVar1;
//   ID IVar2;
//   undefined8 uVar3;
//   ulong uVar4;
//   ID IVar5;
//   ID IVar6;
//   long lVar7;
//   undefined8 uVar8;
//   uint local_2dc;
//   uint local_28c;
//   uint local_274;
//   ulong local_250;
//   ulong local_248;
//   undefined *local_200;
//   undefined4 local_1f8;
//   undefined4 local_1f4;
//   code *local_1f0;
//   undefined *local_1e8;
//   undefined8 local_1e0;
//   int local_1d8;
//   byte local_1d1;
//   ID local_1d0;
//   ID local_1c8;
//   byte local_1b9;
//   ID local_1b8;
//   byte local_1a9;
//   ID local_1a8;
//   byte local_199;
//   ID local_198;
//   byte local_189;
//   ID local_188;
//   byte local_179;
//   ID local_178;
//   byte local_169;
//   ID local_168;
//   byte local_159;
//   ID local_158;
//   byte local_149;
//   ID local_148;
//   byte local_139;
//   ID local_138;
//   byte local_129;
//   ID local_128;
//   ID local_120;
//   undefined1 auStack_118 [8];
//   long local_110;
//   long *local_108;
//   undefined8 local_d8;
//   undefined8 local_d0;
//   uint local_c4;
//   ID local_c0;
//   int local_b4;
//   long local_b0;
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_b4 = param_2;
//   if ((param_2 < 7) && (param_1 != 0)) {
//     local_c0 = param_3;
//     local_b0 = param_1;
//     IVar2 = objc_stub::count(param_3);
//     lVar7 = local_b0;
//     if (IVar2 < 0x96) {
//       uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//       uVar4 = _objc_opt_isKindOfClass(lVar7,uVar3);
//       lVar7 = local_b0;
//       if ((uVar4 & 1) == 0) {
//         uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//         uVar4 = _objc_opt_isKindOfClass(lVar7,uVar3);
//         if ((uVar4 & 1) != 0) {
//           local_1c8 = (*(code *)PTR__objc_retain_00124190)(local_b0);
//           IVar2 = objc_stub::objectForKeyedSubscript_(local_1c8,&cf_ongoing);
//           local_1d1 = 0;
//           local_2dc = 0;
//           if (IVar2 != 0) {
//             local_1d0 = objc_stub::objectForKeyedSubscript_(local_1c8,&cf_ongoing);
//             local_1d1 = 1;
//             IVar5 = objc_stub::boolValue(local_1d0);
//             local_2dc = (uint)IVar5 ^ 1;
//           }
//           if ((local_1d1 & 1) != 0) {
//             (*(code *)PTR__objc_release_00124188)(local_1d0);
//           }
//           (*(code *)PTR__objc_release_00124188)(IVar2);
//           IVar2 = local_1c8;
//           bVar1 = (local_2dc & 1) == 0;
//           if (bVar1) {
//             local_200 = PTR___NSConcreteStackBlock_00124210;
//             local_1f8 = 0xc2000000;
//             local_1f4 = 0;
//             local_1f0 = ___extractFarmTasksRecursive_block_invoke;
//             local_1e8 = &___block_descriptor_44_e8_32s_e15_v32__0_8_16_B24l;
//             local_1d8 = local_b4;
//             local_1e0 = (*(code *)PTR__objc_retain_00124190)(local_c0);
//             objc_stub::enumerateKeysAndObjectsUsingBlock_(IVar2,&local_200);
//             local_1e0 = 0;
//           }
//           local_c4 = (uint)!bVar1;
//           local_1c8 = 0;
//           if (local_c4 != 0) goto LAB_000a9c7c;
//         }
//       }
//       else {
//         local_d0 = (*(code *)PTR__objc_retain_00124190)(local_b0);
//         _memset(auStack_118,0,0x40);
//         IVar2 = (*(code *)PTR__objc_retain_00124190)(local_d0);
//         local_248 = objc_stub::countByEnumeratingWithState_objects_count_
//                               (IVar2,auStack_118,auStack_a8,0x10);
//         if (local_248 != 0) {
//           lVar7 = *local_108;
//           local_250 = 0;
//           do {
//             do {
//               if (*local_108 - lVar7 != 0) {
//                 _objc_enumerationMutation(*local_108 - lVar7,IVar2);
//               }
//               uVar8 = *(undefined8 *)(local_110 + local_250 * 8);
//               local_d8 = uVar8;
//               uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//               uVar4 = _objc_opt_isKindOfClass(uVar8,uVar3);
//               uVar3 = local_d8;
//               if ((uVar4 & 1) == 0) {
//                 uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//                 uVar4 = _objc_opt_isKindOfClass(uVar3,uVar8);
//                 if ((uVar4 & 1) != 0) {
//                   _extractFarmTasksRecursive(local_d8,local_b4 + 1,local_c0);
//                 }
//               }
//               else {
//                 local_120 = (*(code *)PTR__objc_retain_00124190)(local_d8);
//                 IVar5 = objc_stub::objectForKeyedSubscript_(local_120,&cf_ongoing);
//                 local_129 = 0;
//                 local_274 = 0;
//                 if (IVar5 != 0) {
//                   local_128 = objc_stub::objectForKeyedSubscript_(local_120,&cf_ongoing);
//                   local_129 = 1;
//                   IVar6 = objc_stub::boolValue(local_128);
//                   local_274 = (uint)IVar6 ^ 1;
//                 }
//                 if ((local_129 & 1) != 0) {
//                   (*(code *)PTR__objc_release_00124188)(local_128);
//                 }
//                 (*(code *)PTR__objc_release_00124188)(IVar5);
//                 if ((local_274 & 1) == 0) {
//                   IVar5 = objc_stub::objectForKeyedSubscript_(local_120,&cf_taskBaseInfo);
//                   local_139 = 0;
//                   local_28c = 0;
//                   if (IVar5 != 0) {
//                     IVar6 = objc_stub::objectForKeyedSubscript_(local_120,&cf_taskBaseInfo);
//                     local_139 = 1;
//                     local_138 = IVar6;
//                     uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//                     local_28c = _objc_opt_isKindOfClass(IVar6,uVar3);
//                   }
//                   if ((local_139 & 1) != 0) {
//                     (*(code *)PTR__objc_release_00124188)(local_138);
//                   }
//                   (*(code *)PTR__objc_release_00124188)(IVar5);
//                   if ((local_28c & 1) == 0) {
//                     IVar5 = objc_stub::objectForKeyedSubscript_(local_120,&cf_taskType);
//                     local_149 = 0;
//                     local_159 = 0;
//                     local_169 = 0;
//                     local_179 = 0;
//                     local_189 = 0;
//                     local_199 = 0;
//                     local_1a9 = 0;
//                     local_1b9 = 0;
//                     bVar1 = true;
//                     if (IVar5 == 0) {
//                       local_148 = objc_stub::objectForKeyedSubscript_(local_120,&cf_taskId);
//                       local_149 = 1;
//                       bVar1 = true;
//                       if (local_148 == 0) {
//                         local_158 = objc_stub::objectForKeyedSubscript_(local_120,&cf_iepTaskId);
//                         local_159 = 1;
//                         bVar1 = true;
//                         if (local_158 == 0) {
//                           local_168 = objc_stub::objectForKeyedSubscript_(local_120,&cf_deliveryId);
//                           local_169 = 1;
//                           bVar1 = true;
//                           if (local_168 == 0) {
//                             local_178 = objc_stub::objectForKeyedSubscript_
//                                                   (local_120,&cf_actionType);
//                             local_179 = 1;
//                             bVar1 = false;
//                             if (local_178 != 0) {
//                               local_188 = objc_stub::objectForKeyedSubscript_
//                                                     (local_120,&cf_awardCount);
//                               local_189 = 1;
//                               bVar1 = true;
//                               if (local_188 == 0) {
//                                 local_198 = objc_stub::objectForKeyedSubscript_
//                                                       (local_120,&cf_bizInfo);
//                                 local_199 = 1;
//                                 bVar1 = true;
//                                 if (local_198 == 0) {
//                                   local_1a8 = objc_stub::objectForKeyedSubscript_
//                                                         (local_120,&cf_awardNum);
//                                   local_1a9 = 1;
//                                   bVar1 = true;
//                                   if (local_1a8 == 0) {
//                                     local_1b8 = objc_stub::objectForKeyedSubscript_
//                                                           (local_120,&cf_taskDisplayConfig);
//                                     local_1b9 = 1;
//                                     bVar1 = local_1b8 != 0;
//                                   }
//                                 }
//                               }
//                             }
//                           }
//                         }
//                       }
//                     }
//                     if ((local_1b9 & 1) != 0) {
//                       (*(code *)PTR__objc_release_00124188)(local_1b8);
//                     }
//                     if ((local_1a9 & 1) != 0) {
//                       (*(code *)PTR__objc_release_00124188)(local_1a8);
//                     }
//                     if ((local_199 & 1) != 0) {
//                       (*(code *)PTR__objc_release_00124188)(local_198);
//                     }
//                     if ((local_189 & 1) != 0) {
//                       (*(code *)PTR__objc_release_00124188)(local_188);
//                     }
//                     if ((local_179 & 1) != 0) {
//                       (*(code *)PTR__objc_release_00124188)(local_178);
//                     }
//                     if ((local_169 & 1) != 0) {
//                       (*(code *)PTR__objc_release_00124188)(local_168);
//                     }
//                     if ((local_159 & 1) != 0) {
//                       (*(code *)PTR__objc_release_00124188)(local_158);
//                     }
//                     if ((local_149 & 1) != 0) {
//                       (*(code *)PTR__objc_release_00124188)(local_148);
//                     }
//                     (*(code *)PTR__objc_release_00124188)(IVar5);
//                     if ((bVar1) &&
//                        (IVar5 = objc_stub::containsObject_(local_c0,local_120), (IVar5 & 1) == 0)) {
//                       objc_stub::addObject_(local_c0,local_120);
//                     }
//                   }
//                   else {
//                     IVar5 = objc_stub::containsObject_(local_c0,local_120);
//                     if ((IVar5 & 1) == 0) {
//                       objc_stub::addObject_(local_c0,local_120);
//                     }
//                   }
//                   _extractFarmTasksRecursive(local_120,local_b4 + 1,local_c0);
//                   local_c4 = 0;
//                 }
//                 else {
//                   local_c4 = 3;
//                 }
//                 local_120 = 0;
//               }
//               local_250 = local_250 + 1;
//             } while (local_250 < local_248);
//             local_248 = objc_stub::countByEnumeratingWithState_objects_count_
//                                   (IVar2,auStack_118,auStack_a8,0x10);
//             local_250 = 0;
//           } while (local_248 != 0);
//         }
//         (*(code *)PTR__objc_release_00124188)(IVar2);
//         local_d0 = 0;
//       }
//       local_c4 = 0;
//       goto LAB_000a9c7c;
//     }
//   }
//   local_c4 = 1;
// LAB_000a9c7c:
//   local_c0 = 0;
//   local_b0 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return;
// }
//
void afp33_c_0xa9200(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xae220 | __copy_helper_block_e8_32b ----
// evidence: capture/decompiled-arm64/c-functions/000ae220_____copy_helper_block_e8_32b.c
//
// void ___copy_helper_block_e8_32b(long param_1,long param_2)
//
// {
//   __Block_object_assign((void *)(param_1 + 0x20),*(void **)(param_2 + 0x20),7);
//   return;
// }
//
void afp33_c_0xae220(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xaeca8 | FileLog ----
// evidence: capture/decompiled-arm64/c-functions/000aeca8___FileLog.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// void _FileLog(undefined8 param_1)
//
// {
//   ID IVar1;
//   ID IVar2;
//   ID IVar3;
//   undefined1 uStack0000000000000000;
//   ID local_58;
//
//   IVar1 = _NSTemporaryDirectory();
//   IVar1 = objc_stub::stringByAppendingPathComponent_(IVar1,&cf_alipay_log_txt);
//   IVar2 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
//   NSDateFormatter::setDateFormat_(IVar2,&cf_yyyy_MM_ddHH_mm_ss);
//   IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
//   NSDateFormatter::stringFromDate_(IVar2);
//   (*(code *)PTR__objc_release_00124188)(IVar3);
//   IVar2 = _objc_alloc(PTR__OBJC_CLASS___NSString_001416d0);
//   NSString::initWithFormat_arguments_(IVar2,param_1,&uStack0000000000000000);
//   IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_______);
//   local_58 = NSFileHandle::fileHandleForWritingAtPath_
//                        ((ID)PTR__OBJC_CLASS___NSFileHandle_00141958,IVar1);
//   if (local_58 == 0) {
//     IVar3 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_001418f8);
//     NSFileManager::createFileAtPath_contents_attributes_(IVar3,IVar1,0);
//     (*(code *)PTR__objc_release_00124188)(IVar3);
//     local_58 = NSFileHandle::fileHandleForWritingAtPath_
//                          ((ID)PTR__OBJC_CLASS___NSFileHandle_00141958,IVar1);
//     (*(code *)PTR__objc_release_00124188)(0);
//   }
//   NSFileHandle::seekToEndOfFile(local_58);
//   IVar1 = NSString::dataUsingEncoding_(IVar2,4);
//   NSFileHandle::writeData_(local_58);
//   (*(code *)PTR__objc_release_00124188)(IVar1);
//   NSFileHandle::closeFile(local_58);
//   return;
// }
//
void afp33_c_0xaeca8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xd1780 | isStrictPkOperationName ----
// evidence: capture/decompiled-arm64/c-functions/000d1780___isStrictPkOperationName.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// undefined1 _isStrictPkOperationName(ID param_1)
//
// {
//   ID IVar1;
//   ID IVar2;
//   undefined1 local_11;
//
//   IVar1 = objc_stub::length(param_1);
//   if (IVar1 == 0) {
//     local_11 = 0;
//   }
//   else {
//     IVar1 = objc_stub::lowercaseString(param_1);
//     IVar2 = objc_stub::containsString_(IVar1,&cf_energychallenge);
//     if ((((((IVar2 & 1) == 0) &&
//           (IVar2 = objc_stub::containsString_(IVar1,&cf_challengerank), (IVar2 & 1) == 0)) &&
//          (IVar2 = objc_stub::containsString_(IVar1,&cf_pvphome), (IVar2 & 1) == 0)) &&
//         ((IVar2 = objc_stub::containsString_(IVar1,&cf_energypvp), (IVar2 & 1) == 0 &&
//          (IVar2 = objc_stub::containsString_(IVar1,&cf_matchpvp), (IVar2 & 1) == 0)))) &&
//        (IVar2 = objc_stub::containsString_(IVar1,&cf_filluserrobflag), (IVar2 & 1) == 0)) {
//       IVar2 = objc_stub::hasSuffix_(IVar1,&cf__pk);
//       if ((((IVar2 & 1) == 0) &&
//           (IVar2 = objc_stub::containsString_(IVar1,&cf__pk_), (IVar2 & 1) == 0)) &&
//          (IVar1 = objc_stub::containsString_(IVar1,&cf_pkhome), (IVar1 & 1) == 0)) {
//         local_11 = 0;
//       }
//       else {
//         local_11 = 1;
//       }
//     }
//     else {
//       local_11 = 1;
//     }
//   }
//   return local_11;
// }
//
void afp33_c_0xd1780(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xd19bc | canReviveFriendBubble ----
// evidence: capture/decompiled-arm64/c-functions/000d19bc___canReviveFriendBubble.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// byte _canReviveFriendBubble(void)
//
// {
//   undefined1 uVar1;
//   undefined *puVar2;
//   bool bVar3;
//   ID IVar4;
//   undefined8 uVar5;
//   ulong uVar6;
//   undefined8 uVar7;
//   ID IVar8;
//   ID IVar9;
//   long lVar10;
//   ID IVar11;
//   long lVar12;
//   ulong local_1008;
//   ulong local_1000;
//   ulong local_fc8;
//   ulong local_fc0;
//   ID local_f98;
//   ID local_f90;
//   ulong local_f68;
//   ulong local_f60;
//   ulong local_f20;
//   ulong local_f18;
//   ID local_ed0;
//   ID local_ec8;
//   ulong local_ea0;
//   ulong local_e98;
//   ID local_e58;
//   ID local_e50;
//   ulong local_e28;
//   ulong local_e20;
//   ID local_de0;
//   ID local_dd8;
//   ulong local_db0;
//   ulong local_da8;
//   ID local_d68;
//   ID local_d60;
//   ulong local_d38;
//   ulong local_d30;
//   uint local_cfc;
//   ID local_cf8;
//   ID local_ce8;
//   uint local_cb4;
//   ID local_c78;
//   ulong local_c48;
//   ulong local_c40;
//   ID local_c18;
//   uint local_be4;
//   uint local_b9c;
//   ID local_b90;
//   ulong local_b60;
//   ulong local_b58;
//   ID local_b30;
//   ID local_b20;
//   undefined1 auStack_ae0 [8];
//   long local_ad8;
//   long *local_ad0;
//   ID local_aa0;
//   ID local_a98;
//   undefined1 auStack_a90 [8];
//   long local_a88;
//   long *local_a80;
//   undefined8 local_a50;
//   bool local_a41;
//   ID local_a40;
//   undefined8 local_a38;
//   undefined1 auStack_a30 [8];
//   long local_a28;
//   long *local_a20;
//   undefined8 local_9f0;
//   ID local_9e8;
//   undefined1 auStack_9e0 [8];
//   long local_9d8;
//   long *local_9d0;
//   undefined8 local_9a0;
//   ID local_998;
//   ID local_990;
//   undefined1 local_981;
//   ID local_980;
//   bool local_971;
//   ID local_970;
//   ID local_968;
//   undefined1 auStack_960 [8];
//   long local_958;
//   long *local_950;
//   undefined8 local_920;
//   ID local_918;
//   undefined1 local_909;
//   ID local_908;
//   bool local_8f9;
//   ID local_8f8;
//   ID local_8f0;
//   undefined1 auStack_8e8 [8];
//   long local_8e0;
//   long *local_8d8;
//   undefined8 local_8a8;
//   ID local_8a0;
//   undefined1 local_891;
//   ID local_890;
//   bool local_881;
//   ID local_880;
//   ID local_878;
//   undefined1 auStack_870 [8];
//   long local_868;
//   long *local_860;
//   undefined8 local_830;
//   ID local_828;
//   undefined1 local_819;
//   ID local_818;
//   bool local_809;
//   ID local_808;
//   ID local_800;
//   undefined1 auStack_7f8 [8];
//   long local_7f0;
//   long *local_7e8;
//   undefined8 local_7b8;
//   byte local_7a9;
//   ID local_7a8;
//   byte local_799;
//   ID local_798;
//   byte local_789;
//   ID local_788;
//   byte local_779;
//   ID local_778;
//   byte local_769;
//   ID local_768;
//   byte local_759;
//   ID local_758;
//   byte local_749;
//   ID local_748;
//   byte local_739;
//   ID local_738;
//   ID local_730;
//   byte local_721;
//   ID local_720;
//   byte local_711;
//   ID local_710;
//   ID local_708;
//   ID local_700;
//   undefined1 local_6f1;
//   ID local_6f0;
//   bool local_6e1;
//   ID local_6e0;
//   ID local_6d8;
//   undefined1 auStack_6d0 [8];
//   long local_6c8;
//   long *local_6c0;
//   ID local_690;
//   byte local_681;
//   ID local_680;
//   undefined8 local_678;
//   byte local_669;
//   ID local_668;
//   byte local_659;
//   ID local_658;
//   byte local_649;
//   ID local_648;
//   byte local_639;
//   ID local_638;
//   byte local_629;
//   ID local_628;
//   ID local_620;
//   ID local_618;
//   byte local_609;
//   ID local_608;
//   undefined1 local_5f9;
//   ID local_5f8;
//   bool local_5e9;
//   ID local_5e8;
//   ID local_5e0;
//   undefined1 auStack_5d8 [8];
//   long local_5d0;
//   long *local_5c8;
//   ID local_598;
//   byte local_589;
//   ID local_588;
//   undefined8 local_580;
//   bool local_571;
//   ID local_570;
//   ID local_568;
//   uint local_55c;
//   ID local_558;
//   byte local_549;
//   undefined **local_548;
//   undefined8 *local_540;
//   undefined **local_538;
//   undefined8 *local_530;
//   undefined1 auStack_528 [128];
//   undefined1 auStack_4a8 [128];
//   undefined1 auStack_428 [128];
//   undefined1 auStack_3a8 [128];
//   undefined1 auStack_328 [128];
//   undefined1 auStack_2a8 [128];
//   undefined1 auStack_228 [128];
//   undefined1 auStack_1a8 [128];
//   undefined1 auStack_128 [128];
//   undefined1 auStack_a8 [128];
//   long local_28;
//
//   IVar4 = (*(code *)PTR____chkstk_darwin_00124220)();
//   local_28 = *(long *)PTR____stack_chk_guard_00124230;
//   local_558 = IVar4;
//   uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar6 = _objc_opt_isKindOfClass(IVar4,uVar5);
//   if ((uVar6 & 1) == 0) {
//     local_549 = 0;
//     local_55c = 1;
//     goto LAB_000d4d24;
//   }
//   IVar4 = objc_stub::objectForKeyedSubscript_(local_558,&cf_resData);
//   uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//   uVar6 = _objc_opt_isKindOfClass(IVar4,uVar5);
//   local_571 = false;
//   bVar3 = (uVar6 & 1) == 0;
//   if (bVar3) {
//     local_b20 = 0;
//   }
//   else {
//     local_b20 = objc_stub::objectForKeyedSubscript_(local_558,&cf_resData);
//     local_570 = local_b20;
//   }
//   local_571 = !bVar3;
//   local_568 = (*(code *)PTR__objc_retain_00124190)(local_b20);
//   if ((local_571 & 1U) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_570);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   IVar4 = objc_stub::objectForKeyedSubscript_(local_558,&cf_wateringBubbles);
//   local_589 = 0;
//   if (IVar4 == 0) {
//     local_b30 = objc_stub::objectForKeyedSubscript_(local_568,&cf_wateringBubbles);
//     local_588 = local_b30;
//   }
//   else {
//     local_b30 = IVar4;
//   }
//   local_589 = IVar4 == 0;
//   local_580 = (*(code *)PTR__objc_retain_00124190)(local_b30);
//   if ((local_589 & 1) != 0) {
//     (*(code *)PTR__objc_release_00124188)(local_588);
//   }
//   (*(code *)PTR__objc_release_00124188)(IVar4);
//   uVar5 = local_580;
//   uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//   uVar6 = _objc_opt_isKindOfClass(uVar5,uVar7);
//   if ((uVar6 & 1) == 0) {
// LAB_000d24e0:
//     IVar4 = objc_stub::objectForKeyedSubscript_(local_558,&cf_bubbles);
//     local_681 = 0;
//     if (IVar4 == 0) {
//       local_c18 = objc_stub::objectForKeyedSubscript_(local_568,&cf_bubbles);
//       local_680 = local_c18;
//     }
//     else {
//       local_c18 = IVar4;
//     }
//     local_681 = IVar4 == 0;
//     local_678 = (*(code *)PTR__objc_retain_00124190)(local_c18);
//     if ((local_681 & 1) != 0) {
//       (*(code *)PTR__objc_release_00124188)(local_680);
//     }
//     (*(code *)PTR__objc_release_00124188)(IVar4);
//     uVar5 = local_678;
//     uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//     uVar6 = _objc_opt_isKindOfClass(uVar5,uVar7);
//     if ((uVar6 & 1) == 0) {
// LAB_000d2c58:
//       IVar4 = objc_stub::objectForKeyedSubscript_(local_558,&cf_userEnergy);
//       uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//       uVar6 = _objc_opt_isKindOfClass(IVar4,uVar5);
//       local_739 = 0;
//       local_749 = 0;
//       if ((uVar6 & 1) == 0) {
//         local_748 = objc_stub::objectForKeyedSubscript_(local_568,&cf_userEnergy);
//         local_749 = 1;
//         if (local_748 == 0) {
//           local_cf8 = 0;
//         }
//         else {
//           local_cf8 = local_748;
//         }
//         local_ce8 = local_cf8;
//       }
//       else {
//         local_ce8 = objc_stub::objectForKeyedSubscript_(local_558,&cf_userEnergy);
//         local_739 = 1;
//         local_738 = local_ce8;
//       }
//       local_730 = (*(code *)PTR__objc_retain_00124190)(local_ce8);
//       if ((local_749 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_748);
//       }
//       if ((local_739 & 1) != 0) {
//         (*(code *)PTR__objc_release_00124188)(local_738);
//       }
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//       if (local_730 == 0) {
// LAB_000d310c:
//         local_530 = &_canReviveFriendBubble_onceToken;
//         local_538 = &___block_literal_global_3806;
//         if (_canReviveFriendBubble_onceToken + 1 != 0) {
//           _dispatch_once(_canReviveFriendBubble_onceToken + 1,&_canReviveFriendBubble_onceToken,
//                          &___block_literal_global_3806);
//         }
//         local_538 = (undefined **)0x0;
//         _memset(auStack_7f8,0,0x40);
//         IVar4 = (*(code *)PTR__objc_retain_00124190)(_canReviveFriendBubble_reviveKeys);
//         local_d30 = objc_stub::countByEnumeratingWithState_objects_count_
//                               (IVar4,auStack_7f8,auStack_1a8,0x10);
//         if (local_d30 != 0) {
//           lVar10 = *local_7e8;
//           local_d38 = 0;
//           do {
//             do {
//               if (*local_7e8 - lVar10 != 0) {
//                 _objc_enumerationMutation(*local_7e8 - lVar10,IVar4);
//               }
//               local_7b8 = *(undefined8 *)(local_7f0 + local_d38 * 8);
//               IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_7b8);
//               local_809 = false;
//               if (IVar11 == 0) {
//                 bVar3 = local_568 == 0;
//                 if (bVar3) {
//                   local_d68 = 0;
//                 }
//                 else {
//                   local_d68 = objc_stub::objectForKeyedSubscript_(local_568,local_7b8);
//                   local_808 = local_d68;
//                 }
//                 local_809 = !bVar3;
//                 local_d60 = local_d68;
//               }
//               else {
//                 local_d60 = IVar11;
//               }
//               local_800 = (*(code *)PTR__objc_retain_00124190)(local_d60);
//               if ((local_809 & 1U) != 0) {
//                 (*(code *)PTR__objc_release_00124188)(local_808);
//               }
//               (*(code *)PTR__objc_release_00124188)(IVar11);
//               IVar11 = local_800;
//               local_819 = 0;
//               bVar3 = false;
//               uVar1 = local_800 != 0;
//               if ((bool)uVar1) {
//                 local_818 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
//                 bVar3 = IVar11 != local_818;
//                 local_819 = uVar1;
//                 (*(code *)PTR__objc_release_00124188)(local_818);
//                 uVar1 = local_819;
//               }
//               local_819 = uVar1;
//               if (bVar3) {
//                 uVar6 = _objc_opt_respondsToSelector(local_800,PTR_s_boolValue_0013f638);
//                 if (((uVar6 & 1) == 0) ||
//                    (IVar11 = objc_stub::boolValue(local_800), (IVar11 & 1) == 0)) {
//                   IVar11 = local_800;
//                   uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//                   uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
//                   if ((uVar6 & 1) != 0) {
//                     local_828 = (*(code *)PTR__objc_retain_00124190)(local_800);
//                     IVar11 = objc_stub::isEqualToString_(local_828,&cf_Y);
//                     if ((((IVar11 & 1) == 0) &&
//                         (IVar11 = objc_stub::isEqualToString_(local_828,&cf_1), (IVar11 & 1) == 0))
//                        && (IVar11 = objc_stub::caseInsensitiveCompare_(local_828,&cf_true),
//                           IVar11 != 0)) {
//                       local_55c = 0;
//                     }
//                     else {
//                       local_549 = 1;
//                       local_55c = 1;
//                     }
//                     local_828 = 0;
//                     if (local_55c != 0) goto LAB_000d34ac;
//                   }
//                   goto LAB_000d34a4;
//                 }
//                 local_549 = 1;
//                 local_55c = 1;
//               }
//               else {
// LAB_000d34a4:
//                 local_55c = 0;
//               }
// LAB_000d34ac:
//               local_800 = 0;
//               if (local_55c != 0) goto LAB_000d3520;
//               local_d38 = local_d38 + 1;
//             } while (local_d38 < local_d30);
//             local_d30 = objc_stub::countByEnumeratingWithState_objects_count_
//                                   (IVar4,auStack_7f8,auStack_1a8,0x10);
//             local_d38 = 0;
//           } while (local_d30 != 0);
//         }
//         local_55c = 0;
// LAB_000d3520:
//         (*(code *)PTR__objc_release_00124188)(IVar4);
//         if (local_55c == 0) {
//           _memset(auStack_870,0,0x40);
//           IVar4 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001394f0);
//           local_da8 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                 (IVar4,auStack_870,auStack_228,0x10);
//           if (local_da8 != 0) {
//             lVar10 = *local_860;
//             local_db0 = 0;
//             do {
//               do {
//                 if (*local_860 - lVar10 != 0) {
//                   _objc_enumerationMutation(*local_860 - lVar10,IVar4);
//                 }
//                 local_830 = *(undefined8 *)(local_868 + local_db0 * 8);
//                 IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_830);
//                 local_881 = false;
//                 if (IVar11 == 0) {
//                   bVar3 = local_568 == 0;
//                   if (bVar3) {
//                     local_de0 = 0;
//                   }
//                   else {
//                     local_de0 = objc_stub::objectForKeyedSubscript_(local_568,local_830);
//                     local_880 = local_de0;
//                   }
//                   local_881 = !bVar3;
//                   local_dd8 = local_de0;
//                 }
//                 else {
//                   local_dd8 = IVar11;
//                 }
//                 local_878 = (*(code *)PTR__objc_retain_00124190)(local_dd8);
//                 if ((local_881 & 1U) != 0) {
//                   (*(code *)PTR__objc_release_00124188)(local_880);
//                 }
//                 (*(code *)PTR__objc_release_00124188)(IVar11);
//                 IVar11 = local_878;
//                 local_891 = 0;
//                 bVar3 = false;
//                 uVar1 = local_878 != 0;
//                 if ((bool)uVar1) {
//                   local_890 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
//                   bVar3 = IVar11 != local_890;
//                   local_891 = uVar1;
//                   (*(code *)PTR__objc_release_00124188)(local_890);
//                   uVar1 = local_891;
//                 }
//                 local_891 = uVar1;
//                 if (bVar3) {
//                   uVar6 = _objc_opt_respondsToSelector(local_878,PTR_s_integerValue_0013fd28);
//                   if (((uVar6 & 1) == 0) ||
//                      (IVar11 = objc_stub::integerValue(local_878), IVar11 != 1)) {
//                     IVar11 = local_878;
//                     uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//                     uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
//                     if ((uVar6 & 1) != 0) {
//                       local_8a0 = (*(code *)PTR__objc_retain_00124190)(local_878);
//                       IVar11 = objc_stub::containsString_(local_8a0,&cf_PROTECT);
//                       if ((((IVar11 & 1) == 0) &&
//                           (IVar11 = objc_stub::containsString_(local_8a0,&cf_REVIVE),
//                           (IVar11 & 1) == 0)) &&
//                          ((IVar11 = objc_stub::containsString_(local_8a0,&cf_REBORN),
//                           (IVar11 & 1) == 0 &&
//                           (IVar11 = objc_stub::containsString_(local_8a0,&cf_CAN), (IVar11 & 1) == 0
//                           )))) {
//                         local_55c = 0;
//                       }
//                       else {
//                         local_549 = 1;
//                         local_55c = 1;
//                       }
//                       local_8a0 = 0;
//                       if (local_55c != 0) goto LAB_000d38ac;
//                     }
//                     goto LAB_000d38a4;
//                   }
//                   local_549 = 1;
//                   local_55c = 1;
//                 }
//                 else {
// LAB_000d38a4:
//                   local_55c = 0;
//                 }
// LAB_000d38ac:
//                 local_878 = 0;
//                 if (local_55c != 0) goto LAB_000d3920;
//                 local_db0 = local_db0 + 1;
//               } while (local_db0 < local_da8);
//               local_da8 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                     (IVar4,auStack_870,auStack_228,0x10);
//               local_db0 = 0;
//             } while (local_da8 != 0);
//           }
//           local_55c = 0;
// LAB_000d3920:
//           (*(code *)PTR__objc_release_00124188)(IVar4);
//           if (local_55c == 0) {
//             _memset(auStack_8e8,0,0x40);
//             IVar4 = (*(code *)PTR__objc_retain_00124190)
//                               (&PTR__OBJC_CLASS___NSConstantArray_00139508);
//             local_e20 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                   (IVar4,auStack_8e8,auStack_2a8,0x10);
//             if (local_e20 != 0) {
//               lVar10 = *local_8d8;
//               local_e28 = 0;
//               do {
//                 do {
//                   if (*local_8d8 - lVar10 != 0) {
//                     _objc_enumerationMutation(*local_8d8 - lVar10,IVar4);
//                   }
//                   local_8a8 = *(undefined8 *)(local_8e0 + local_e28 * 8);
//                   IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_8a8);
//                   local_8f9 = false;
//                   if (IVar11 == 0) {
//                     bVar3 = local_568 == 0;
//                     if (bVar3) {
//                       local_e58 = 0;
//                     }
//                     else {
//                       local_e58 = objc_stub::objectForKeyedSubscript_(local_568,local_8a8);
//                       local_8f8 = local_e58;
//                     }
//                     local_8f9 = !bVar3;
//                     local_e50 = local_e58;
//                   }
//                   else {
//                     local_e50 = IVar11;
//                   }
//                   local_8f0 = (*(code *)PTR__objc_retain_00124190)(local_e50);
//                   if ((local_8f9 & 1U) != 0) {
//                     (*(code *)PTR__objc_release_00124188)(local_8f8);
//                   }
//                   (*(code *)PTR__objc_release_00124188)(IVar11);
//                   IVar11 = local_8f0;
//                   local_909 = 0;
//                   bVar3 = false;
//                   uVar1 = local_8f0 != 0;
//                   if ((bool)uVar1) {
//                     local_908 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
//                     bVar3 = IVar11 != local_908;
//                     local_909 = uVar1;
//                     (*(code *)PTR__objc_release_00124188)(local_908);
//                     uVar1 = local_909;
//                   }
//                   local_909 = uVar1;
//                   if (bVar3) {
//                     uVar6 = _objc_opt_respondsToSelector(local_8f0,PTR_s_integerValue_0013fd28);
//                     if (((uVar6 & 1) == 0) ||
//                        (IVar11 = objc_stub::integerValue(local_8f0), (long)IVar11 < 1)) {
//                       IVar11 = local_8f0;
//                       uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//                       uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
//                       if ((uVar6 & 1) != 0) {
//                         local_918 = (*(code *)PTR__objc_retain_00124190)(local_8f0);
//                         IVar11 = objc_stub::containsString_(local_918,&cf_5);
//                         bVar3 = (IVar11 & 1) != 0;
//                         if (bVar3) {
//                           local_549 = 1;
//                         }
//                         local_55c = (uint)bVar3;
//                         local_918 = 0;
//                         if (local_55c != 0) goto LAB_000d3c58;
//                       }
//                       goto LAB_000d3c50;
//                     }
//                     local_549 = 1;
//                     local_55c = 1;
//                   }
//                   else {
// LAB_000d3c50:
//                     local_55c = 0;
//                   }
// LAB_000d3c58:
//                   local_8f0 = 0;
//                   if (local_55c != 0) goto LAB_000d3ccc;
//                   local_e28 = local_e28 + 1;
//                 } while (local_e28 < local_e20);
//                 local_e20 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                       (IVar4,auStack_8e8,auStack_2a8,0x10);
//                 local_e28 = 0;
//               } while (local_e20 != 0);
//             }
//             local_55c = 0;
// LAB_000d3ccc:
//             (*(code *)PTR__objc_release_00124188)(IVar4);
//             if (local_55c == 0) {
//               _memset(auStack_960,0,0x40);
//               IVar4 = (*(code *)PTR__objc_retain_00124190)
//                                 (&PTR__OBJC_CLASS___NSConstantArray_00139520);
//               local_e98 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                     (IVar4,auStack_960,auStack_328,0x10);
//               if (local_e98 != 0) {
//                 lVar10 = *local_950;
//                 local_ea0 = 0;
//                 do {
//                   do {
//                     if (*local_950 - lVar10 != 0) {
//                       _objc_enumerationMutation(*local_950 - lVar10,IVar4);
//                     }
//                     local_920 = *(undefined8 *)(local_958 + local_ea0 * 8);
//                     IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_920);
//                     local_971 = false;
//                     if (IVar11 == 0) {
//                       bVar3 = local_568 == 0;
//                       if (bVar3) {
//                         local_ed0 = 0;
//                       }
//                       else {
//                         local_ed0 = objc_stub::objectForKeyedSubscript_(local_568,local_920);
//                         local_970 = local_ed0;
//                       }
//                       local_971 = !bVar3;
//                       local_ec8 = local_ed0;
//                     }
//                     else {
//                       local_ec8 = IVar11;
//                     }
//                     local_968 = (*(code *)PTR__objc_retain_00124190)(local_ec8);
//                     if ((local_971 & 1U) != 0) {
//                       (*(code *)PTR__objc_release_00124188)(local_970);
//                     }
//                     (*(code *)PTR__objc_release_00124188)(IVar11);
//                     IVar11 = local_968;
//                     local_981 = 0;
//                     bVar3 = false;
//                     uVar1 = local_968 != 0;
//                     if ((bool)uVar1) {
//                       local_980 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
//                       bVar3 = IVar11 != local_980;
//                       local_981 = uVar1;
//                       (*(code *)PTR__objc_release_00124188)(local_980);
//                       uVar1 = local_981;
//                     }
//                     local_981 = uVar1;
//                     IVar11 = local_968;
//                     if (bVar3) {
//                       uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//                       uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
//                       IVar11 = local_968;
//                       if ((uVar6 & 1) == 0) {
//                         uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//                         uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
//                         if ((uVar6 & 1) != 0) {
//                           local_998 = (*(code *)PTR__objc_retain_00124190)(local_968);
//                           _memset(auStack_9e0,0,0x40);
//                           IVar11 = objc_stub::allValues(local_998);
//                           local_f18 = objc_stub::countByEnumeratingWithState_objects_count_
//                                                 (IVar11,auStack_9e0,auStack_3a8,0x10);
//                           if (local_f18 != 0) {
//                             lVar12 = *local_9d0;
//                             local_f20 = 0;
//                             do {
//                               do {
//                                 if (*local_9d0 - lVar12 != 0) {
//                                   _objc_enumerationMutation(*local_9d0 - lVar12,IVar11);
//                                 }
//                                 uVar7 = *(undefined8 *)(local_9d8 + local_f20 * 8);
//                                 local_9a0 = uVar7;
//                                 uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//                                 uVar6 = _objc_opt_isKindOfClass(uVar7,uVar5);
//                                 if ((uVar6 & 1) != 0) {
//                                   local_9e8 = (*(code *)PTR__objc_retain_00124190)(local_9a0);
//                                   IVar8 = objc_stub::containsString_(local_9e8,&cf__5g);
//                                   if (((((IVar8 & 1) == 0) &&
//                                        (IVar8 = objc_stub::containsString_(local_9e8,&cf__5G),
//                                        (IVar8 & 1) == 0)) &&
//                                       (IVar8 = objc_stub::containsString_(local_9e8,&cf_5g),
//                                       (IVar8 & 1) == 0)) &&
//                                      (((IVar8 = objc_stub::containsString_(local_9e8,&cf_Y_m),
//                                        (IVar8 & 1) == 0 &&
//                                        (IVar8 = objc_stub::containsString_(local_9e8,&cf_reborn),
//                                        (IVar8 & 1) == 0)) &&
//                                       (IVar8 = objc_stub::containsString_(local_9e8,&cf_protect),
//                                       (IVar8 & 1) == 0)))) {
//                                     local_55c = 0;
//                                   }
//                                   else {
//                                     local_549 = 1;
//                                     local_55c = 1;
//                                   }
//                                   local_9e8 = 0;
//                                   if (local_55c != 0) goto LAB_000d42a4;
//                                 }
//                                 local_f20 = local_f20 + 1;
//                               } while (local_f20 < local_f18);
//                               local_f18 = objc_stub::countByEnumeratingWithState_objects_count_
//                                                     (IVar11,auStack_9e0,auStack_3a8,0x10);
//                               local_f20 = 0;
//                             } while (local_f18 != 0);
//                           }
//                           local_55c = 0;
// LAB_000d42a4:
//                           (*(code *)PTR__objc_release_00124188)(IVar11);
//                           if (local_55c == 0) {
//                             local_55c = 0;
//                           }
//                           local_998 = 0;
//                           if (local_55c != 0) goto LAB_000d42f8;
//                         }
//                         goto LAB_000d42f0;
//                       }
//                       local_990 = (*(code *)PTR__objc_retain_00124190)(local_968);
//                       IVar11 = objc_stub::containsString_(local_990,&cf__5g);
//                       if ((((IVar11 & 1) == 0) &&
//                           (IVar11 = objc_stub::containsString_(local_990,&cf__5G), (IVar11 & 1) == 0
//                           )) && ((IVar11 = objc_stub::containsString_(local_990,&cf_5g),
//                                  (IVar11 & 1) == 0 &&
//                                  (((IVar11 = objc_stub::containsString_(local_990,&cf_Y_m),
//                                    (IVar11 & 1) == 0 &&
//                                    (IVar11 = objc_stub::containsString_(local_990,&cf_reborn),
//                                    (IVar11 & 1) == 0)) &&
//                                   (IVar11 = objc_stub::containsString_(local_990,&cf_protect),
//                                   (IVar11 & 1) == 0)))))) {
//                         local_55c = 0;
//                       }
//                       else {
//                         local_549 = 1;
//                         local_55c = 1;
//                       }
//                       local_990 = 0;
//                       if (local_55c == 0) goto LAB_000d42f0;
//                     }
//                     else {
// LAB_000d42f0:
//                       local_55c = 0;
//                     }
// LAB_000d42f8:
//                     local_968 = 0;
//                     if (local_55c != 0) goto LAB_000d436c;
//                     local_ea0 = local_ea0 + 1;
//                   } while (local_ea0 < local_e98);
//                   local_e98 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                         (IVar4,auStack_960,auStack_328,0x10);
//                   local_ea0 = 0;
//                 } while (local_e98 != 0);
//               }
//               local_55c = 0;
// LAB_000d436c:
//               (*(code *)PTR__objc_release_00124188)(IVar4);
//               if (local_55c == 0) {
//                 _memset(auStack_a30,0,0x40);
//                 IVar4 = (*(code *)PTR__objc_retain_00124190)
//                                   (&PTR__OBJC_CLASS___NSConstantArray_00139538);
//                 local_f60 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                       (IVar4,auStack_a30,auStack_428,0x10);
//                 if (local_f60 != 0) {
//                   lVar10 = *local_a20;
//                   local_f68 = 0;
//                   do {
//                     do {
//                       if (*local_a20 - lVar10 != 0) {
//                         _objc_enumerationMutation(*local_a20 - lVar10,IVar4);
//                       }
//                       local_9f0 = *(undefined8 *)(local_a28 + local_f68 * 8);
//                       IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_9f0);
//                       local_a41 = false;
//                       if (IVar11 == 0) {
//                         bVar3 = local_568 == 0;
//                         if (bVar3) {
//                           local_f98 = 0;
//                         }
//                         else {
//                           local_f98 = objc_stub::objectForKeyedSubscript_(local_568,local_9f0);
//                           local_a40 = local_f98;
//                         }
//                         local_a41 = !bVar3;
//                         local_f90 = local_f98;
//                       }
//                       else {
//                         local_f90 = IVar11;
//                       }
//                       local_a38 = (*(code *)PTR__objc_retain_00124190)(local_f90);
//                       if ((local_a41 & 1U) != 0) {
//                         (*(code *)PTR__objc_release_00124188)(local_a40);
//                       }
//                       (*(code *)PTR__objc_release_00124188)(IVar11);
//                       uVar5 = local_a38;
//                       uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
//                       uVar6 = _objc_opt_isKindOfClass(uVar5,uVar7);
//                       if ((uVar6 & 1) == 0) {
// LAB_000d4780:
//                         local_55c = 0;
//                       }
//                       else {
//                         _memset(auStack_a90,0,0x40);
//                         IVar11 = (*(code *)PTR__objc_retain_00124190)(local_a38);
//                         local_fc0 = objc_stub::countByEnumeratingWithState_objects_count_
//                                               (IVar11,auStack_a90,auStack_4a8,0x10);
//                         if (local_fc0 != 0) {
//                           lVar12 = *local_a80;
//                           local_fc8 = 0;
//                           do {
//                             do {
//                               if (*local_a80 - lVar12 != 0) {
//                                 _objc_enumerationMutation(*local_a80 - lVar12,IVar11);
//                               }
//                               local_a50 = *(undefined8 *)(local_a88 + local_fc8 * 8);
//                               local_a98 = NSString::stringWithFormat_
//                                                     ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf___)
//                               ;
//                               IVar8 = NSString::containsString_(local_a98,&cf_protect);
//                               if ((((IVar8 & 1) == 0) &&
//                                   (IVar8 = objc_stub::containsString_(local_a98,&cf_reborn),
//                                   (IVar8 & 1) == 0)) &&
//                                  (((IVar8 = objc_stub::containsString_(local_a98,&cf_revive),
//                                    (IVar8 & 1) == 0 &&
//                                    ((IVar8 = objc_stub::containsString_(local_a98,&cf_fuhuo),
//                                     (IVar8 & 1) == 0 &&
//                                     (IVar8 = objc_stub::containsString_(local_a98,&cf_5g),
//                                     (IVar8 & 1) == 0)))) &&
//                                   (IVar8 = objc_stub::containsString_(local_a98,&cf_5G),
//                                   (IVar8 & 1) == 0)))) {
//                                 local_55c = 0;
//                               }
//                               else {
//                                 local_549 = 1;
//                                 local_55c = 1;
//                               }
//                               local_a98 = 0;
//                               if (local_55c != 0) goto LAB_000d475c;
//                               local_fc8 = local_fc8 + 1;
//                             } while (local_fc8 < local_fc0);
//                             local_fc0 = objc_stub::countByEnumeratingWithState_objects_count_
//                                                   (IVar11,auStack_a90,auStack_4a8,0x10);
//                             local_fc8 = 0;
//                           } while (local_fc0 != 0);
//                         }
//                         local_55c = 0;
// LAB_000d475c:
//                         (*(code *)PTR__objc_release_00124188)(IVar11);
//                         if (local_55c == 0) goto LAB_000d4780;
//                       }
//                       local_a38 = 0;
//                       if (local_55c != 0) goto LAB_000d47fc;
//                       local_f68 = local_f68 + 1;
//                     } while (local_f68 < local_f60);
//                     local_f60 = NSConstantArray::countByEnumeratingWithState_objects_count_
//                                           (IVar4,auStack_a30,auStack_428,0x10);
//                     local_f68 = 0;
//                   } while (local_f60 != 0);
//                 }
//                 local_55c = 0;
// LAB_000d47fc:
//                 (*(code *)PTR__objc_release_00124188)(IVar4);
//                 if (local_55c == 0) {
//                   local_540 = &_canReviveFriendBubble_onceExclude;
//                   local_548 = &___block_literal_global_3911;
//                   if (_canReviveFriendBubble_onceExclude + 1 != 0) {
//                     _dispatch_once(_canReviveFriendBubble_onceExclude + 1,
//                                    &_canReviveFriendBubble_onceExclude,&___block_literal_global_3911
//                                   );
//                   }
//                   local_548 = (undefined **)0x0;
//                   _memset(auStack_ae0,0,0x40);
//                   IVar4 = (*(code *)PTR__objc_retain_00124190)(local_558);
//                   local_1000 = objc_stub::countByEnumeratingWithState_objects_count_
//                                          (IVar4,auStack_ae0,auStack_528,0x10);
//                   if (local_1000 != 0) {
//                     lVar10 = *local_ad0;
//                     local_1008 = 0;
//                     do {
//                       do {
//                         if (*local_ad0 - lVar10 != 0) {
//                           _objc_enumerationMutation(*local_ad0 - lVar10,IVar4);
//                         }
//                         local_aa0 = *(ID *)(local_ad8 + local_1008 * 8);
//                         IVar11 = objc_stub::containsObject_
//                                            (_canReviveFriendBubble_excludedNameKeys,local_aa0);
//                         if ((IVar11 & 1) == 0) {
//                           IVar11 = objc_stub::objectForKeyedSubscript_(local_558,local_aa0);
//                           uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
//                           uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
//                           if ((uVar6 & 1) == 0) {
//                             uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSNumber_001417d0);
//                             uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
//                             if ((uVar6 & 1) != 0) {
//                               IVar8 = objc_stub::lowercaseString(local_aa0);
//                               IVar9 = objc_stub::containsString_(IVar8,&cf_reborn);
//                               if (((((IVar9 & 1) == 0) &&
//                                    (IVar9 = objc_stub::containsString_(IVar8,&cf_fuhuo),
//                                    (IVar9 & 1) == 0)) &&
//                                   ((IVar9 = objc_stub::containsString_(IVar8,&cf_protect),
//                                    (IVar9 & 1) == 0 ||
//                                    (IVar8 = objc_stub::containsString_(IVar8,&cf_shield),
//                                    (IVar8 & 1) != 0)))) ||
//                                  (IVar11 = objc_stub::boolValue(IVar11), (IVar11 & 1) == 0)) {
//                                 local_55c = 0;
//                               }
//                               else {
//                                 local_549 = 1;
//                                 local_55c = 1;
//                               }
//                               if (local_55c != 0) goto LAB_000d4c34;
//                             }
// LAB_000d4c2c:
//                             local_55c = 0;
//                           }
//                           else {
//                             IVar11 = (*(code *)PTR__objc_retain_00124190)(IVar11);
//                             IVar8 = objc_stub::containsString_(IVar11,&cf__5g);
//                             if (((IVar8 & 1) == 0) &&
//                                (IVar8 = objc_stub::containsString_(IVar11,&cf__5G), (IVar8 & 1) == 0
//                                )) {
//                               IVar8 = objc_stub::lowercaseString(local_aa0);
//                               IVar9 = objc_stub::containsString_(IVar8,&cf_reborn);
//                               if (((((IVar9 & 1) == 0) &&
//                                    (IVar9 = objc_stub::containsString_(IVar8,&cf_fuhuo),
//                                    (IVar9 & 1) == 0)) &&
//                                   ((IVar9 = objc_stub::containsString_(IVar8,&cf_protect),
//                                    (IVar9 & 1) == 0 ||
//                                    (IVar8 = objc_stub::containsString_(IVar8,&cf_shield),
//                                    (IVar8 & 1) != 0)))) ||
//                                  ((((IVar8 = objc_stub::isEqualToString_(IVar11,&cf_Y),
//                                     (IVar8 & 1) == 0 &&
//                                     (IVar8 = objc_stub::isEqualToString_(IVar11,&cf_1),
//                                     (IVar8 & 1) == 0)) &&
//                                    (IVar8 = objc_stub::caseInsensitiveCompare_(IVar11,&cf_true),
//                                    IVar8 != 0)) &&
//                                   (IVar11 = objc_stub::containsString_(IVar11,&cf_CAN),
//                                   (IVar11 & 1) == 0)))) {
//                                 local_55c = 0;
//                               }
//                               else {
//                                 local_549 = 1;
//                                 local_55c = 1;
//                               }
//                             }
//                             else {
//                               local_549 = 1;
//                               local_55c = 1;
//                             }
//                             if (local_55c == 0) goto LAB_000d4c2c;
//                           }
// LAB_000d4c34:
//                           if (local_55c != 0) goto LAB_000d4ca8;
//                         }
//                         local_1008 = local_1008 + 1;
//                       } while (local_1008 < local_1000);
//                       local_1000 = objc_stub::countByEnumeratingWithState_objects_count_
//                                              (IVar4,auStack_ae0,auStack_528,0x10);
//                       local_1008 = 0;
//                     } while (local_1000 != 0);
//                   }
//                   local_55c = 0;
// LAB_000d4ca8:
//                   (*(code *)PTR__objc_release_00124188)(IVar4);
//                   if (local_55c == 0) {
//                     local_549 = 0;
//                     local_55c = 1;
//                   }
//                 }
//               }
//             }
//           }
//         }
//       }
//       else {
//         IVar4 = objc_stub::objectForKeyedSubscript_(local_730,&cf_canProtectBubble);
//         IVar11 = objc_stub::boolValue(IVar4);
//         local_759 = 0;
//         local_769 = 0;
//         local_779 = 0;
//         local_789 = 0;
//         local_799 = 0;
//         local_7a9 = 0;
//         local_cfc = 1;
//         if ((IVar11 & 1) == 0) {
//           local_758 = objc_stub::objectForKeyedSubscript_(local_730,&cf_canReviveBubble);
//           local_759 = 1;
//           IVar11 = objc_stub::boolValue(local_758);
//           local_cfc = 1;
//           if ((IVar11 & 1) == 0) {
//             local_768 = objc_stub::objectForKeyedSubscript_(local_730,&cf_canProtect);
//             local_769 = 1;
//             IVar11 = objc_stub::boolValue(local_768);
//             local_cfc = 1;
//             if ((IVar11 & 1) == 0) {
//               local_778 = objc_stub::objectForKeyedSubscript_(local_730,&cf_canRebornBubble);
//               local_779 = 1;
//               IVar11 = objc_stub::boolValue(local_778);
//               local_cfc = 1;
//               if ((IVar11 & 1) == 0) {
//                 local_788 = objc_stub::objectForKeyedSubscript_(local_730,&cf_canReborn);
//                 local_789 = 1;
//                 IVar11 = objc_stub::boolValue(local_788);
//                 local_cfc = 1;
//                 if ((IVar11 & 1) == 0) {
//                   local_798 = objc_stub::objectForKeyedSubscript_(local_730,&cf_hasProtectBubble);
//                   local_799 = 1;
//                   IVar11 = objc_stub::boolValue(local_798);
//                   local_cfc = 1;
//                   if ((IVar11 & 1) == 0) {
//                     local_7a8 = objc_stub::objectForKeyedSubscript_(local_730,&cf_hasRebornBubble);
//                     local_7a9 = 1;
//                     IVar11 = objc_stub::boolValue(local_7a8);
//                     local_cfc = (uint)IVar11;
//                   }
//                 }
//               }
//             }
//           }
//         }
//         if ((local_7a9 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_7a8);
//         }
//         if ((local_799 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_798);
//         }
//         if ((local_789 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_788);
//         }
//         if ((local_779 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_778);
//         }
//         if ((local_769 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_768);
//         }
//         if ((local_759 & 1) != 0) {
//           (*(code *)PTR__objc_release_00124188)(local_758);
//         }
//         (*(code *)PTR__objc_release_00124188)(IVar4);
//         if ((local_cfc & 1) == 0) goto LAB_000d310c;
//         local_549 = 1;
//         local_55c = 1;
//       }
//       local_730 = 0;
//     }
//     else {
//       _memset(auStack_6d0,0,0x40);
//       IVar4 = (*(code *)PTR__objc_retain_00124190)(local_678);
//       local_c40 = objc_stub::countByEnumeratingWithState_objects_count_
//                             (IVar4,auStack_6d0,auStack_128,0x10);
//       if (local_c40 != 0) {
//         lVar10 = *local_6c0;
//         local_c48 = 0;
//         do {
//           do {
//             if (*local_6c0 - lVar10 != 0) {
//               _objc_enumerationMutation(*local_6c0 - lVar10,IVar4);
//             }
//             IVar11 = *(ID *)(local_6c8 + local_c48 * 8);
//             local_690 = IVar11;
//             uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//             uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
//             if ((uVar6 & 1) != 0) {
//               IVar11 = objc_stub::objectForKeyedSubscript_(local_690,&cf_extInfo);
//               uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//               uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
//               local_6e1 = false;
//               bVar3 = (uVar6 & 1) == 0;
//               if (bVar3) {
//                 local_c78 = 0;
//               }
//               else {
//                 local_c78 = objc_stub::objectForKeyedSubscript_(local_690,&cf_extInfo);
//                 local_6e0 = local_c78;
//               }
//               local_6e1 = !bVar3;
//               local_6d8 = (*(code *)PTR__objc_retain_00124190)(local_c78);
//               if ((local_6e1 & 1U) != 0) {
//                 (*(code *)PTR__objc_release_00124188)(local_6e0);
//               }
//               (*(code *)PTR__objc_release_00124188)(IVar11);
//               local_6f1 = 0;
//               bVar3 = false;
//               uVar1 = local_6d8 != 0;
//               if ((bool)uVar1) {
//                 local_6f0 = objc_stub::objectForKeyedSubscript_(local_6d8,&cf_notProtectReason);
//                 bVar3 = local_6f0 != 0;
//                 local_6f1 = uVar1;
//                 (*(code *)PTR__objc_release_00124188)(local_6f0);
//                 uVar1 = local_6f1;
//               }
//               local_6f1 = uVar1;
//               puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
//               if (bVar3) {
//                 local_55c = 5;
//               }
//               else {
//                 IVar11 = objc_stub::objectForKeyedSubscript_(local_690,&cf_bizType);
//                 local_700 = NSString::stringWithFormat_((ID)puVar2,&cf___);
//                 (*(code *)PTR__objc_release_00124188)(IVar11);
//                 puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
//                 IVar11 = objc_stub::objectForKeyedSubscript_(local_690,&cf_subBizType);
//                 local_708 = NSString::stringWithFormat_((ID)puVar2,&cf___);
//                 (*(code *)PTR__objc_release_00124188)(IVar11);
//                 IVar11 = objc_stub::objectForKeyedSubscript_(local_690,&cf_canProtect);
//                 IVar8 = objc_stub::boolValue(IVar11);
//                 local_711 = 0;
//                 local_721 = 0;
//                 local_cb4 = 1;
//                 if ((IVar8 & 1) == 0) {
//                   local_710 = objc_stub::objectForKeyedSubscript_(local_690,&cf_canRevive);
//                   local_711 = 1;
//                   IVar8 = objc_stub::boolValue(local_710);
//                   local_cb4 = 1;
//                   if ((IVar8 & 1) == 0) {
//                     local_720 = objc_stub::objectForKeyedSubscript_(local_690,&cf_canReborn);
//                     local_721 = 1;
//                     IVar8 = objc_stub::boolValue(local_720);
//                     local_cb4 = 1;
//                     if ((IVar8 & 1) == 0) {
//                       IVar8 = objc_stub::isEqualToString_(local_700,&cf_fuhuo);
//                       local_cb4 = 1;
//                       if ((IVar8 & 1) == 0) {
//                         IVar8 = objc_stub::containsString_(local_700,&cf_protect);
//                         local_cb4 = 1;
//                         if ((IVar8 & 1) == 0) {
//                           IVar8 = objc_stub::containsString_(local_700,&cf_reborn);
//                           local_cb4 = 1;
//                           if ((IVar8 & 1) == 0) {
//                             IVar8 = objc_stub::isEqualToString_(local_708,&cf_fuhuo);
//                             local_cb4 = 1;
//                             if ((IVar8 & 1) == 0) {
//                               IVar8 = objc_stub::containsString_(local_708,&cf_protect);
//                               local_cb4 = 1;
//                               if ((IVar8 & 1) == 0) {
//                                 IVar8 = objc_stub::containsString_(local_708,&cf_reborn);
//                                 local_cb4 = (uint)IVar8;
//                               }
//                             }
//                           }
//                         }
//                       }
//                     }
//                   }
//                 }
//                 if ((local_721 & 1) != 0) {
//                   (*(code *)PTR__objc_release_00124188)(local_720);
//                 }
//                 if ((local_711 & 1) != 0) {
//                   (*(code *)PTR__objc_release_00124188)(local_710);
//                 }
//                 (*(code *)PTR__objc_release_00124188)(IVar11);
//                 bVar3 = (local_cb4 & 1) != 0;
//                 if (bVar3) {
//                   local_549 = 1;
//                 }
//                 local_55c = (uint)bVar3;
//                 local_708 = 0;
//                 local_700 = 0;
//               }
//               local_6d8 = 0;
//               if ((local_55c != 0) && (local_55c != 5)) goto LAB_000d2c34;
//             }
//             local_c48 = local_c48 + 1;
//           } while (local_c48 < local_c40);
//           local_c40 = objc_stub::countByEnumeratingWithState_objects_count_
//                                 (IVar4,auStack_6d0,auStack_128,0x10);
//           local_c48 = 0;
//         } while (local_c40 != 0);
//       }
//       local_55c = 0;
// LAB_000d2c34:
//       (*(code *)PTR__objc_release_00124188)(IVar4);
//       if (local_55c == 0) goto LAB_000d2c58;
//     }
//     local_678 = 0;
//   }
//   else {
//     _memset(auStack_5d8,0,0x40);
//     IVar4 = (*(code *)PTR__objc_retain_00124190)(local_580);
//     local_b58 = objc_stub::countByEnumeratingWithState_objects_count_
//                           (IVar4,auStack_5d8,auStack_a8,0x10);
//     if (local_b58 != 0) {
//       lVar10 = *local_5c8;
//       local_b60 = 0;
//       do {
//         do {
//           if (*local_5c8 - lVar10 != 0) {
//             _objc_enumerationMutation(*local_5c8 - lVar10,IVar4);
//           }
//           IVar11 = *(ID *)(local_5d0 + local_b60 * 8);
//           local_598 = IVar11;
//           uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//           uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
//           if ((uVar6 & 1) != 0) {
//             IVar11 = objc_stub::objectForKeyedSubscript_(local_598,&cf_extInfo);
//             uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
//             uVar6 = _objc_opt_isKindOfClass(IVar11,uVar5);
//             local_5e9 = false;
//             bVar3 = (uVar6 & 1) == 0;
//             if (bVar3) {
//               local_b90 = 0;
//             }
//             else {
//               local_b90 = objc_stub::objectForKeyedSubscript_(local_598,&cf_extInfo);
//               local_5e8 = local_b90;
//             }
//             local_5e9 = !bVar3;
//             local_5e0 = (*(code *)PTR__objc_retain_00124190)(local_b90);
//             if ((local_5e9 & 1U) != 0) {
//               (*(code *)PTR__objc_release_00124188)(local_5e8);
//             }
//             (*(code *)PTR__objc_release_00124188)(IVar11);
//             local_5f9 = 0;
//             bVar3 = false;
//             uVar1 = local_5e0 != 0;
//             if ((bool)uVar1) {
//               local_5f8 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_notProtectReason);
//               bVar3 = local_5f8 != 0;
//               local_5f9 = uVar1;
//               (*(code *)PTR__objc_release_00124188)(local_5f8);
//               uVar1 = local_5f9;
//             }
//             local_5f9 = uVar1;
//             if (bVar3) {
//               local_55c = 3;
//             }
//             else {
//               IVar11 = objc_stub::objectForKeyedSubscript_(local_598,&cf_canProtect);
//               local_609 = 0;
//               local_b9c = 0;
//               if (IVar11 != 0) {
//                 local_608 = objc_stub::objectForKeyedSubscript_(local_598,&cf_canProtect);
//                 local_609 = 1;
//                 IVar8 = objc_stub::boolValue(local_608);
//                 local_b9c = (uint)IVar8 ^ 1;
//               }
//               if ((local_609 & 1) != 0) {
//                 (*(code *)PTR__objc_release_00124188)(local_608);
//               }
//               (*(code *)PTR__objc_release_00124188)(IVar11);
//               puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
//               if ((local_b9c & 1) == 0) {
//                 IVar11 = objc_stub::objectForKeyedSubscript_(local_598,&cf_bizType);
//                 local_618 = NSString::stringWithFormat_((ID)puVar2,&cf___);
//                 (*(code *)PTR__objc_release_00124188)(IVar11);
//                 puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
//                 IVar11 = objc_stub::objectForKeyedSubscript_(local_598,&cf_subBizType);
//                 local_620 = NSString::stringWithFormat_((ID)puVar2,&cf___);
//                 (*(code *)PTR__objc_release_00124188)(IVar11);
//                 IVar11 = objc_stub::objectForKeyedSubscript_(local_598,&cf_canProtect);
//                 IVar8 = objc_stub::boolValue(IVar11);
//                 local_629 = 0;
//                 local_639 = 0;
//                 local_649 = 0;
//                 local_659 = 0;
//                 local_669 = 0;
//                 local_be4 = 1;
//                 if ((IVar8 & 1) == 0) {
//                   local_628 = objc_stub::objectForKeyedSubscript_(local_598,&cf_canRevive);
//                   local_629 = 1;
//                   IVar8 = objc_stub::boolValue(local_628);
//                   local_be4 = 1;
//                   if ((IVar8 & 1) == 0) {
//                     local_638 = objc_stub::objectForKeyedSubscript_(local_598,&cf_canReborn);
//                     local_639 = 1;
//                     IVar8 = objc_stub::boolValue(local_638);
//                     local_be4 = 1;
//                     if ((IVar8 & 1) == 0) {
//                       local_648 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_canProtect);
//                       local_649 = 1;
//                       IVar8 = objc_stub::boolValue(local_648);
//                       local_be4 = 1;
//                       if ((IVar8 & 1) == 0) {
//                         local_658 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_canRevive);
//                         local_659 = 1;
//                         IVar8 = objc_stub::boolValue(local_658);
//                         local_be4 = 1;
//                         if ((IVar8 & 1) == 0) {
//                           local_668 = objc_stub::objectForKeyedSubscript_(local_5e0,&cf_canReborn);
//                           local_669 = 1;
//                           IVar8 = objc_stub::boolValue(local_668);
//                           local_be4 = 1;
//                           if ((IVar8 & 1) == 0) {
//                             IVar8 = objc_stub::isEqualToString_(local_618,&cf_fuhuo);
//                             local_be4 = 1;
//                             if ((IVar8 & 1) == 0) {
//                               IVar8 = objc_stub::containsString_(local_618,&cf_protect);
//                               local_be4 = 1;
//                               if ((IVar8 & 1) == 0) {
//                                 IVar8 = objc_stub::containsString_(local_618,&cf_reborn);
//                                 local_be4 = 1;
//                                 if ((IVar8 & 1) == 0) {
//                                   IVar8 = objc_stub::isEqualToString_(local_620,&cf_fuhuo);
//                                   local_be4 = 1;
//                                   if ((IVar8 & 1) == 0) {
//                                     IVar8 = objc_stub::containsString_(local_620,&cf_protect);
//                                     local_be4 = 1;
//                                     if ((IVar8 & 1) == 0) {
//                                       IVar8 = objc_stub::containsString_(local_620,&cf_reborn);
//                                       local_be4 = (uint)IVar8;
//                                     }
//                                   }
//                                 }
//                               }
//                             }
//                           }
//                         }
//                       }
//                     }
//                   }
//                 }
//                 if ((local_669 & 1) != 0) {
//                   (*(code *)PTR__objc_release_00124188)(local_668);
//                 }
//                 if ((local_659 & 1) != 0) {
//                   (*(code *)PTR__objc_release_00124188)(local_658);
//                 }
//                 if ((local_649 & 1) != 0) {
//                   (*(code *)PTR__objc_release_00124188)(local_648);
//                 }
//                 if ((local_639 & 1) != 0) {
//                   (*(code *)PTR__objc_release_00124188)(local_638);
//                 }
//                 if ((local_629 & 1) != 0) {
//                   (*(code *)PTR__objc_release_00124188)(local_628);
//                 }
//                 (*(code *)PTR__objc_release_00124188)(IVar11);
//                 bVar3 = (local_be4 & 1) != 0;
//                 if (bVar3) {
//                   local_549 = 1;
//                 }
//                 local_55c = (uint)bVar3;
//                 local_620 = 0;
//                 local_618 = 0;
//               }
//               else {
//                 local_55c = 3;
//               }
//             }
//             local_5e0 = 0;
//             if ((local_55c != 0) && (local_55c != 3)) goto LAB_000d24bc;
//           }
//           local_b60 = local_b60 + 1;
//         } while (local_b60 < local_b58);
//         local_b58 = objc_stub::countByEnumeratingWithState_objects_count_
//                               (IVar4,auStack_5d8,auStack_a8,0x10);
//         local_b60 = 0;
//       } while (local_b58 != 0);
//     }
//     local_55c = 0;
// LAB_000d24bc:
//     (*(code *)PTR__objc_release_00124188)(IVar4);
//     if (local_55c == 0) goto LAB_000d24e0;
//   }
//   local_580 = 0;
//   local_568 = 0;
// LAB_000d4d24:
//   local_558 = 0;
//   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
//   }
//   return local_549 & 1;
// }
//
void afp33_c_0xd19bc(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xd6c58 | waterTodayKey ----
// evidence: capture/decompiled-arm64/c-functions/000d6c58___waterTodayKey.c
//
// void _waterTodayKey(void)
//
// {
//   _getCurrentDateString();
//   return;
// }
//
void afp33_c_0xd6c58(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xd6f4c | CGRectMake ----
// evidence: capture/decompiled-arm64/c-functions/000d6f4c___CGRectMake.c
//
// undefined1  [16] _CGRectMake(ulong param_1)
//
// {
//   undefined1 auVar1 [16];
//
//   auVar1._8_8_ = 0;
//   auVar1._0_8_ = param_1;
//   return auVar1;
// }
//
void afp33_c_0xd6f4c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xd7608 | AFXExtOrder ----
// evidence: capture/decompiled-arm64/c-functions/000d7608___AFXExtOrder.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
//
// undefined8 _AFXExtOrder(void)
//
// {
//   if (_AFXExtOrder_once + 1 != 0) {
//     _dispatch_once(_AFXExtOrder_once + 1,&_AFXExtOrder_once,&___block_literal_global_140);
//   }
//   return _AFXExtOrder_order;
// }
//
void afp33_c_0xd7608(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xd77a4 | AFXExtMeta ----
// evidence: capture/decompiled-arm64/c-functions/000d77a4___AFXExtMeta.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
//
// undefined8 _AFXExtMeta(void)
//
// {
//   if (_AFXExtMeta_once + 1 != 0) {
//     _dispatch_once(_AFXExtMeta_once + 1,&_AFXExtMeta_once,&___block_literal_global_141);
//   }
//   return _AFXExtMeta_meta;
// }
//
void afp33_c_0xd77a4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xd9494 | AFXExtBodyForModule ----
// evidence: capture/decompiled-arm64/c-functions/000d9494___AFXExtBodyForModule.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _AFXExtBodyForModule(ID param_1)
//
// {
//   ID IVar1;
//   undefined8 local_18;
//
//   IVar1 = objc_stub::isEqualToString_(param_1,&cf_goldenbean);
//   if ((IVar1 & 1) == 0) {
//     IVar1 = objc_stub::isEqualToString_(param_1,&cf_antstall);
//     if ((IVar1 & 1) == 0) {
//       IVar1 = objc_stub::isEqualToString_(param_1,&cf_sports);
//       if ((IVar1 & 1) == 0) {
//         IVar1 = objc_stub::isEqualToString_(param_1,&cf_neverland);
//         if ((IVar1 & 1) == 0) {
//           IVar1 = objc_stub::isEqualToString_(param_1,&cf_loanpromo);
//           if ((IVar1 & 1) == 0) {
//             IVar1 = objc_stub::isEqualToString_(param_1,&cf_reading);
//             if ((IVar1 & 1) == 0) {
//               IVar1 = objc_stub::isEqualToString_(param_1,&cf_manor_game);
//               if ((IVar1 & 1) == 0) {
//                 IVar1 = objc_stub::isEqualToString_(param_1,&cf_dodo);
//                 if ((IVar1 & 1) == 0) {
//                   IVar1 = objc_stub::isEqualToString_(param_1,&cf_sesame);
//                   if ((IVar1 & 1) == 0) {
//                     local_18 = 0;
//                   }
//                   else {
//                     local_18 = _AFXExtJSSesame();
//                   }
//                 }
//                 else {
//                   local_18 = _AFXExtJSDodo();
//                 }
//               }
//               else {
//                 local_18 = _AFXExtJSManorGame();
//               }
//             }
//             else {
//               local_18 = _AFXExtJSReading();
//             }
//           }
//           else {
//             local_18 = _AFXExtJSLoanpromo();
//           }
//         }
//         else {
//           local_18 = _AFXExtJSNeverland();
//         }
//       }
//       else {
//         local_18 = _AFXExtJSSports();
//       }
//     }
//     else {
//       local_18 = _AFXExtJSAntstall();
//     }
//   }
//   else {
//     local_18 = _AFXExtJSGoldenbean();
//   }
//   return local_18;
// }
//
void afp33_c_0xd9494(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xd96d4 | AFXExtPrelude ----
// evidence: capture/decompiled-arm64/c-functions/000d96d4___AFXExtPrelude.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _AFXExtPrelude(undefined8 param_1,cfstringStruct *param_2,byte param_3)
//
// {
//   cfstringStruct *pcVar1;
//   ID self;
//   ID IVar2;
//   undefined8 uVar3;
//   cfstringStruct *local_60;
//
//   self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
//   NSMutableString::appendString_(self,&cf__function___);
//   NSMutableString::appendString_(self,&cf_varM__);
//   NSMutableString::appendString_(self,param_1);
//   NSMutableString::appendString_(self,&cf___);
//   NSMutableString::appendString_
//             (self,&cf_window___afxExt_window___afxExt___log____run____uid____allowTrigger_false__);
//   NSMutableString::appendString_(self,&cf_window___afxExt_uid__);
//   IVar2 = objc_stub::length((ID)param_2);
//   if (IVar2 == 0) {
//     local_60 = &cf___;
//   }
//   else {
//     local_60 = param_2;
//   }
//   NSMutableString::appendString_(self,local_60);
//   NSMutableString::appendString_(self,&cf___);
//   NSMutableString::appendString_(self,&cf_window___afxExt_allowTrigger_);
//   pcVar1 = &cf_true;
//   if ((param_3 & 1) == 0) {
//     pcVar1 = &cf_false;
//   }
//   NSMutableString::appendString_(self,pcVar1);
//   NSMutableString::appendString_(self,&cf__);
//   NSMutableString::appendString_(self,&cf_varLOG_window___afxExt_log_);
//   NSMutableString::appendString_
//             (self,&
//                   cf_functionL_s__try_LOG_push_____M_____s__if_LOG_length>120_LOG_splice_0_LOG_length_120___catch_e____
//             );
//   NSMutableString::appendString_(self,&cf_i);
//   NSMutableString::appendString_(self,&cf_window___afxExt_run_M__1_);
//   NSMutableString::appendString_(self,&cf_varB_window_AlipayJSBridge_);
//   NSMutableString::appendString_(self,&cf_i);
//   NSMutableString::appendString_
//             (self,&
//                   cf_varH___source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch___
//             );
//   NSMutableString::appendString_(self,&cf_varQ____IDX_0_GAP_1500_MAXQ_10_STARTED_0_);
//   NSMutableString::appendString_(self,&cf_functionwalk_o_key_out_d__);
//   NSMutableString::appendString_(self,&cf_if_o__null__d>6_returnout_);
//   NSMutableString::appendString_
//             (self,&
//                   cf_if_Object_prototype_toString_call_o______objectArray____for_vari_0_i<o_length_i__)walk(o[i],key,out,d_1)_returnout__
//             );
//   NSMutableString::appendString_(self,&cf_if_typeofo____object__returnout_);
//   NSMutableString::appendString_
//             (self,&
//                   cf_for_varkino__if__Object_prototype_hasOwnProperty_call_o_k__continue_if_k___key_out_push_o_k___walk_o_k__key_out_d_1___
//             );
//   NSMutableString::appendString_(self,&cf_returnout_);
//   NSMutableString::appendString_(self);
//   NSMutableString::appendString_(self,&cf_functionall_o_key__returnwalk_o_key____0___);
//   NSMutableString::appendString_
//             (self,&cf_functionfirst_o_key_def__vara_all_o_key__returna_length_a_0__def__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_functionstrs_o_key_lim__vara_all_o_key__r____seen____for_vari_0_i<a_length_i__)_varv_a[i]_if(typeofv____string____v__v_length>120_continue_if_seen_v__continue_seen_v__1_r_push_v__if_lim__r_length>_lim_break__returnr__
//             );
//   NSMutableString::appendString_(self,&cf_f);
//   NSMutableString::appendString_(self,&cf_f);
//   NSMutableString::appendString_(self,&cf_functionnext___);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_vart_Q_IDX____STARTED___);
//   NSMutableString::appendString_(self,&cf_varbrief_String_t_op__split______slice__2__join______);
//   NSMutableString::appendString_(self,&cf_L_____IDX____brief__);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf__);
//   NSMutableString::appendString_(self,&cf_functionrun___next____);
//   uVar3 = (*(code *)PTR__objc_retain_00124190)(self);
//   return uVar3;
// }
//
void afp33_c_0xd96d4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xd9ae0 | AFXExtEpilogue ----
// evidence: capture/decompiled-arm64/c-functions/000d9ae0___AFXExtEpilogue.c
//
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
//
// cfstringStruct * _AFXExtEpilogue(void)
//
// {
//   return &cf______;
// }
//
void afp33_c_0xd9ae0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xd9fa4 | AFXExtTargetsFromBridge ----
// evidence: capture/decompiled-arm64/c-functions/000d9fa4___AFXExtTargetsFromBridge.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// ID _AFXExtTargetsFromBridge(ID param_1)
//
// {
//   undefined *puVar1;
//   uint uVar2;
//   ID self;
//   ID IVar3;
//   ID local_18;
//
//   self = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
//   puVar1 = PTR_s_evaluateJavaScript_completionHan_00141670;
//   if (param_1 == 0) {
//     local_18 = NSMutableSet::allObjects(self);
//   }
//   else {
//     uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_contentView_0013f7e8);
//     if ((uVar2 & 1) != 0) {
//       IVar3 = _objc_msgSend(param_1,PTR_s_contentView_0013f7e8);
//       if ((IVar3 != 0) && (uVar2 = _objc_opt_respondsToSelector(IVar3,puVar1), (uVar2 & 1) != 0)) {
//         NSMutableSet::addObject_(self,IVar3);
//       }
//       if ((((IVar3 != 0) &&
//            (uVar2 = _objc_opt_respondsToSelector(IVar3,PTR_s_webView_00141650), (uVar2 & 1) != 0))
//           && (IVar3 = _objc_msgSend(IVar3,PTR_s_webView_00141650), IVar3 != 0)) &&
//          (uVar2 = _objc_opt_respondsToSelector(IVar3,puVar1), (uVar2 & 1) != 0)) {
//         NSMutableSet::addObject_(self,IVar3);
//       }
//     }
//     uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_webView_00141650);
//     if ((((uVar2 & 1) != 0) && (IVar3 = _objc_msgSend(param_1,PTR_s_webView_00141650), IVar3 != 0))
//        && (uVar2 = _objc_opt_respondsToSelector(IVar3,puVar1), (uVar2 & 1) != 0)) {
//       NSMutableSet::addObject_(self,IVar3);
//     }
//     local_18 = NSMutableSet::allObjects(self);
//   }
//   return local_18;
// }
//
void afp33_c_0xd9fa4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xda30c | __copy_helper_block_e8_32s40s48s56s64w ----
// evidence: capture/decompiled-arm64/c-functions/000da30c_____copy_helper_block_e8_32s40s48s56s64w.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___copy_helper_block_e8_32s40s48s56s64w(long param_1,long param_2)
//
// {
//   undefined8 uVar1;
//
//   uVar1 = *(undefined8 *)(param_2 + 0x20);
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   *(undefined8 *)(param_1 + 0x20) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x28);
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x28) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x30);
//   *(undefined8 *)(param_1 + 0x30) = 0;
//   *(undefined8 *)(param_1 + 0x30) = uVar1;
//   uVar1 = *(undefined8 *)(param_2 + 0x38);
//   *(undefined8 *)(param_1 + 0x38) = 0;
//   *(undefined8 *)(param_1 + 0x38) = uVar1;
//   _objc_copyWeak(param_1 + 0x40,param_2 + 0x40);
//   return;
// }
//
void afp33_c_0xda30c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xda3a8 | __destroy_helper_block_e8_32s40s48s56s64w ----
// evidence: capture/decompiled-arm64/c-functions/000da3a8_____destroy_helper_block_e8_32s40s48s56s64w.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void ___destroy_helper_block_e8_32s40s48s56s64w(long param_1)
//
// {
//   _objc_destroyWeak(param_1 + 0x40);
//   *(undefined8 *)(param_1 + 0x38) = 0;
//   *(undefined8 *)(param_1 + 0x30) = 0;
//   *(undefined8 *)(param_1 + 0x28) = 0;
//   *(undefined8 *)(param_1 + 0x20) = 0;
//   return;
// }
//
void afp33_c_0xda3a8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xda780 | AFXExtDrainJS ----
// evidence: capture/decompiled-arm64/c-functions/000da780___AFXExtDrainJS.c
//
// /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
//     */
//
// cfstringStruct * _AFXExtDrainJS(void)
//
// {
//   return &
//          cf__function___try_vara__window___afxExt__window___afxExt_log______if_window___afxExt_window___afxExt_log____returna_join___n____catch_e__return________
//   ;
// }
//
void afp33_c_0xda780(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdb240 | AFXExtJSGoldenbean ----
// evidence: capture/decompiled-arm64/c-functions/000db240___AFXExtJSGoldenbean.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _AFXExtJSGoldenbean(void)
//
// {
//   ID self;
//   undefined8 uVar1;
//
//   self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_alipay_goldenbean_index____bizType__MASTER__darwinSceneList___indexLayoutTwo___indexPreRequestCacheAB___taskFlowHandGuide___source__babafarm__version__20260803_01____function_r__
//             );
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_varsk_first_r__signKey______);
//   NSMutableString::appendString_(self,&cf_varsigned_first_r__signed__null__);
//   NSMutableString::appendString_(self,&cf_if_signed___null_signed_first_r__signStatus__null__);
//   NSMutableString::appendString_(self,&cf_if_signed___null_signed_first_r__todaySigned__null__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_if_sk___signed_push__com_alipay_goldenbean_sign____bizType__MASTER__signKey_String_sk__source__babafarm__version__20260803_01_____
//             );
//   NSMutableString::appendString_(self,&cf_varaids_strs_r__assetId__20__);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_if_window___afxExt_allowTrigger__);
//   NSMutableString::appendString_(self,&cf_vartids_strs_r__taskId__5__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_for_vari_0_i<tids_length_i__)push(_com_alipay_goldenbean_trigger_,[_bizType:_MASTER_,source:_babafarm_,taskId:tids[i],triggerType:_FINISH_,version:_20260803_01__])_
//             );
//   NSMutableString::appendString_(self,&cf__);
//   NSMutableString::appendString_(self,&cf_run___);
//   NSMutableString::appendString_(self,&cf____);
//   uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
//   return uVar1;
// }
//
void afp33_c_0xdb240(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdb3cc | AFXExtJSAntstall ----
// evidence: capture/decompiled-arm64/c-functions/000db3cc___AFXExtJSAntstall.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _AFXExtJSAntstall(void)
//
// {
//   ID self;
//   undefined8 uVar1;
//
//   self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
//   NSMutableString::appendString_(self,&cf_varV__0_1_2409191354_26__S__ch_appcenter__chsub_9patch__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_alipay_antstall_sign_today____source_S_systemType__android__version_V___function___
//             );
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_alipay_antstall_task_list____source_S_systemType__android__version_V___function_r2__
//             );
//   NSMutableString::appendString_(self,&cf_vartypes_strs_r2__taskType__8__);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_for_vari_0_i<types_length_i__)_);
//   NSMutableString::appendString_(self,&cf__function_t__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_push__com_alipay_antstall_task_finish____source_S_systemType__android__taskType_t_version_V___function_r3__
//             );
//   NSMutableString::appendString_
//             (self,&
//                   cf_varpid_first_r3__prizeId______varamt_first_r3__amount__0__if__amt_amt_first_r3__prizeAmount__0__
//             );
//   NSMutableString::appendString_
//             (self,&
//                   cf_if_pid_push__com_alipay_antstall_task_award____amount_String_amt__1__prizeId_String_pid__source_S_systemType__android__taskType_t_version_V____
//             );
//   NSMutableString::appendString_(self,&cf____);
//   NSMutableString::appendString_(self,&cf____types_i___);
//   NSMutableString::appendString_(self,&cf__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_push__com_alipay_antstall_manure_collectManure____source_S_systemType__android__version_V____
//             );
//   NSMutableString::appendString_(self,&cf_run___);
//   NSMutableString::appendString_(self,&cf____);
//   NSMutableString::appendString_(self,&cf____);
//   uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
//   return uVar1;
// }
//
void afp33_c_0xdb3cc(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdb594 | AFXExtJSSports ----
// evidence: capture/decompiled-arm64/c-functions/000db594___AFXExtJSSports.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _AFXExtJSSports(void)
//
// {
//   ID self;
//   undefined8 uVar1;
//
//   self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
//   NSMutableString::appendString_(self,&cf_varuid_window___afxExt_uid_____);
//   NSMutableString::appendString_
//             (self,&
//                   cf_varPH___apiVersion___energy___canAddHome__false__chInfo___medical_health___clientAuthStatus___not_support___clientOS___android___features____DAILY_STEPS_RANK_V2___STEP_BATTLE___CLUB_HOME_CARD___NEW_HOME_PAGE_STATIC___CLOUD_SDK_AUTH___STAY_ON_COMPLETE___EXTRA_TREASURE_BOX___SUPPORT_AI____source___chInfo_ch_appcenter__chsub_9patch___userId__uid__
//             );
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_alipay_sportshealth_biz_rpc_SportsHealthCoinTaskRpc_queryCoinTaskPanel___PH__function_r__
//             );
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_if_window___afxExt_allowTrigger__);
//   NSMutableString::appendString_(self,&cf_vartids_strs_r__taskId__4__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_for_vari_0_i<tids_length_i__)push(_com_alipay_sportshealth_biz_rpc_SportsHealthCoinTaskRpc_completeTask_,[_taskId:tids[i],taskAction:_RECEIVE__])_
//             );
//   NSMutableString::appendString_(self,&cf__);
//   NSMutableString::appendString_(self,&cf_run___);
//   NSMutableString::appendString_(self,&cf____);
//   uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
//   return uVar1;
// }
//
void afp33_c_0xdb594(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdb6d0 | AFXExtJSNeverland ----
// evidence: capture/decompiled-arm64/c-functions/000db6d0___AFXExtJSNeverland.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _AFXExtJSNeverland(void)
//
// {
//   ID self;
//   undefined8 uVar1;
//
//   self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
//   NSMutableString::appendString_
//             (self,&cf_rpc__com_alipay_neverland_biz_rpc_queryBaseinfo_______function___);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_alipay_neverland_biz_rpc_querySign____source__jkdprizesign____function_r2__
//             );
//   NSMutableString::appendString_(self,&cf_varsigned_first_r2__signed__null__);
//   NSMutableString::appendString_(self,&cf_if_signed___null_signed_first_r2__signStatus__null__);
//   NSMutableString::appendString_(self,&cf_if_signed___null_signed_first_r2__hasSign__null__);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_
//             (self,&
//                   cf_if_signed___null__signed___false__signed___0__signed____false__push__com_alipay_neverland_biz_rpc_takeSign____signType_3_source__jkdprizesign_____
//             );
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_alipay_neverland_biz_rpc_queryTaskCenter____isAdvertisement_true___function_r3__
//             );
//   NSMutableString::appendString_(self,&cf_varids_strs_r3__medEnergyBallInfoRecordId__12__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_if_ids_length_push__com_alipay_neverland_biz_rpc_pickBubbleTaskEnergy____medEnergyBallInfoRecordIds_ids_pickAllEnergyBall_false____
//             );
//   NSMutableString::appendString_
//             (self,&
//                   cf_elsepush__com_alipay_neverland_biz_rpc_pickBubbleTaskEnergy____pickAllEnergyBall_true____
//             );
//   NSMutableString::appendString_(self,&cf_run___);
//   NSMutableString::appendString_(self,&cf____);
//   NSMutableString::appendString_(self,&cf____);
//   NSMutableString::appendString_(self,&cf____);
//   uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
//   return uVar1;
// }
//
void afp33_c_0xdb6d0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdb870 | AFXExtJSLoanpromo ----
// evidence: capture/decompiled-arm64/c-functions/000db870___AFXExtJSLoanpromo.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _AFXExtJSLoanpromo(void)
//
// {
//   ID self;
//   undefined8 uVar1;
//
//   self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_alipay_loanpromoweb_promo_signin_query____cycleCount_7_cycleType__d__extInfo____needContinuous_1_sceneId__loanpromo____function_r__
//             );
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_varsigned_first_r__signed__null__);
//   NSMutableString::appendString_(self,&cf_if_signed___null_signed_first_r__todaySigned__null__);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_
//             (self,&
//                   cf_if_window___afxExt_allowTrigger___signed___false__signed___0__signed____false___push__com_alipay_loanpromoweb_promo_signin_trigger________
//             );
//   NSMutableString::appendString_(self,&cf_run___);
//   NSMutableString::appendString_(self,&cf____);
//   uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
//   return uVar1;
// }
//
void afp33_c_0xdb870(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdb970 | AFXExtJSReading ----
// evidence: capture/decompiled-arm64/c-functions/000db970___AFXExtJSReading.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _AFXExtJSReading(void)
//
// {
//   ID self;
//   undefined8 uVar1;
//
//   self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
//   NSMutableString::appendString_
//             (self,&cf_varC__ch_appcenter__chsub_9patch__MC__1_0_0__YV__1_0_1397__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_alipay_antbookpromo_taskcenter_queryTaskCenterPage____bannerId____chInfo_C_hasAddHome_false_miniClientVersion_MC_supportFeatures___prize_task_20230831___yuyanVersion_YV___function_r__
//             );
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_vartids_strs_r__taskId__6__tts_strs_r__taskType__6__);
//   NSMutableString::appendString_(self,&cf_varn_Math_min_tids_length_tts_length__);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_for_vari_0_i<n_i__)_);
//   NSMutableString::appendString_(self,&cf__function_tid_tt__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_push__com_alipay_antbookpromo_taskcenter_taskFinish____chInfo_C_miniClientVersion_MC_taskId_tid_taskType_tt_yuyanVersion_YV___function___
//             );
//   NSMutableString::appendString_
//             (self,&
//                   cf_push__com_alipay_antbookpromo_taskcenter_collectTaskPrize____chInfo_C_miniClientVersion_MC_taskId_tid_taskType_tt_yuyanVersion_YV____
//             );
//   NSMutableString::appendString_(self,&cf____);
//   NSMutableString::appendString_(self,&cf____tids_i__tts_i___);
//   NSMutableString::appendString_(self,&cf__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_push__com_alipay_antbookpromo_taskcenter_queryTreasureBox____chInfo_C_miniClientVersion_MC_yuyanVersion_YV___function_r2__
//             );
//   NSMutableString::appendString_(self,&cf_varcd_first_r2__countdownSeconds__0__);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_
//             (self,&
//                   cf_if__cd__Number_cd_<_0)push(_com_alipay_antbookpromo_taskcenter_openTreasureBox_,[_chInfo:C,miniClientVersion:MC,yuyanVersion:YV_])_
//             );
//   NSMutableString::appendString_(self,&cf____);
//   NSMutableString::appendString_(self,&cf_run___);
//   NSMutableString::appendString_(self,&cf____);
//   uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
//   return uVar1;
// }
//
void afp33_c_0xdb970(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdbb60 | AFXExtJSManorGame ----
// evidence: capture/decompiled-arm64/c-functions/000dbb60___AFXExtJSManorGame.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _AFXExtJSManorGame(void)
//
// {
//   ID self;
//   undefined8 uVar1;
//
//   self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
//   NSMutableString::appendString_(self,&cf_varV__1_8_2302070202_46__);
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_alipay_charitygamecenter_queryGameList____bizType__ANTFARM__commonDegradeFilterRequest__deviceLevel__high__platform__Android__unityDeviceLevel__high___recentAppRecordList____requestType__NORMAL__sceneCode__ANTFARM__source__H5__version_V___function___
//             );
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_alipay_charitygamecenter_queryOptionalPlay____bizType__ANTFARM__commonDegradeFilterRequest__appMode__normal__deviceLevel__high__initialized_true_platform__Android__unityDeviceLevel__high___playTypeList___TASK_TRIGGER___TOP_UP_COUPON___recentAppRecordList____requestType__NORMAL__sceneCode__ANTFARM_COMMON__source__H5__version_V___function_r2__
//             );
//   NSMutableString::appendString_
//             (self,&cf_vartimes_Number_first_r2__drawTimes__0___first_r2__remainDrawTimes__0___0__);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_run___);
//   NSMutableString::appendString_(self,&cf____);
//   NSMutableString::appendString_(self,&cf____);
//   uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
//   return uVar1;
// }
//
void afp33_c_0xdbb60(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdbc88 | AFXExtJSDodo ----
// evidence: capture/decompiled-arm64/c-functions/000dbc88___AFXExtJSDodo.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _AFXExtJSDodo(void)
//
// {
//   ID self;
//   undefined8 uVar1;
//
//   self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
//   NSMutableString::appendString_
//             (self,&cf_rpc__alipay_antdodo_rpc_h5_taskList____version__20241203____function_r__);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_
//             (self,&cf_varscenes_strs_r__sceneCode__3__vartypes_strs_r__taskType__6__);
//   NSMutableString::appendString_(self,&cf_varsc_scenes_length_scenes_0___ANTFOREST_VITALITY_TASK__);
//   NSMutableString::appendString_(self,&cf_varuid_window___afxExt_uid_____);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_(self,&cf_for_vari_0_i<types_length_i__)_);
//   NSMutableString::appendString_(self,&cf__function_t__);
//   NSMutableString::appendString_(self,&cf_varobn__dodo___t_____Date_now___);
//   NSMutableString::appendString_
//             (self,&
//                   cf_push__com_alipay_antiep_finishTask____outBizNo_obn_requestType__rpc__sceneCode_sc_source__af_biodiversity__taskType_t_uniqueId_uid___function___
//             );
//   NSMutableString::appendString_
//             (self,&
//                   cf_push__com_alipay_antiep_receiveTaskAward____ignoreLimit_0_requestType__rpc__sceneCode_sc_source__af_biodiversity__taskType_t____
//             );
//   NSMutableString::appendString_(self,&cf____);
//   NSMutableString::appendString_(self,&cf____types_i___);
//   NSMutableString::appendString_(self,&cf__);
//   NSMutableString::appendString_(self,&cf_run___);
//   NSMutableString::appendString_(self,&cf____);
//   uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
//   return uVar1;
// }
//
void afp33_c_0xdbc88(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdbe28 | AFXExtJSSesame ----
// evidence: capture/decompiled-arm64/c-functions/000dbe28___AFXExtJSSesame.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _AFXExtJSSesame(void)
//
// {
//   ID self;
//   undefined8 uVar1;
//
//   self = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_antgroup_zmxy_zmmemberop_biz_rpc_AlchemyRpcManager_queryHome_______function___
//             );
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_
//             (self,&
//                   cf_push__com_antgroup_zmxy_zmmemberop_biz_rpc_AlchemyRpcManager_alchemy____outerNewHand_false____
//             );
//   NSMutableString::appendString_
//             (self,&
//                   cf_push__com_antgroup_zmxy_zmmemberop_biz_rpc_AlchemyRpcManager_claimAward________
//             );
//   NSMutableString::appendString_
//             (self,&
//                   cf_rpc__com_antgroup_zmxy_zmmemberop_biz_rpc_PointHomeRpcManager_queryTreasureBox_______function_r2__
//             );
//   NSMutableString::appendString_(self,&cf_varcd_first_r2__countdownSeconds__0__);
//   NSMutableString::appendString_(self,&cf_space_s_);
//   NSMutableString::appendString_
//             (self,&
//                   cf_if__cd__Number_cd_<_0)push(_com_antgroup_zmxy_zmmemberop_biz_rpc_PointHomeRpcManager_openTreasureBox_,[__])_
//             );
//   NSMutableString::appendString_(self,&cf_run___);
//   NSMutableString::appendString_(self,&cf____);
//   NSMutableString::appendString_(self,&cf____);
//   uVar1 = (*(code *)PTR__objc_retain_00124190)(self);
//   return uVar1;
// }
//
void afp33_c_0xdbe28(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdcb38 | stepSimulatorHookMarker ----
// evidence: capture/decompiled-arm64/c-functions/000dcb38___stepSimulatorHookMarker.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
//
// void _stepSimulatorHookMarker(void)
//
// {
//   return;
// }
//
void afp33_c_0xdcb38(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdccf0 | stepSimulatorAPStepInfoNumberOfSteps ----
// evidence: capture/decompiled-arm64/c-functions/000dccf0___stepSimulatorAPStepInfoNumberOfSteps.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// long_long _stepSimulatorAPStepInfoNumberOfSteps(undefined8 param_1,undefined8 param_2)
//
// {
//   long_long lVar1;
//   ID IVar2;
//   long_long local_48;
//
//   if (_originalAPStepInfoNumberOfSteps == (code *)0x0) {
//     local_48 = 0;
//   }
//   else {
//     local_48 = (*_originalAPStepInfoNumberOfSteps)(param_1,param_2);
//   }
//   lVar1 = _AFStepSimulatorValue(local_48);
//   IVar2 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
//   AFStepSimulator::reportReadFrom_realStep_simulatedStep_(IVar2,0x136ab8,local_48,lVar1);
//   (*(code *)PTR__objc_release_00124188)(IVar2);
//   return lVar1;
// }
//
void afp33_c_0xdccf0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdcdd4 | stepSimulatorCMPedometerDataNumberOfSteps ----
// evidence: capture/decompiled-arm64/c-functions/000dcdd4___stepSimulatorCMPedometerDataNumberOfSteps.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _stepSimulatorCMPedometerDataNumberOfSteps(undefined8 param_1,undefined8 param_2)
//
// {
//   bool bVar1;
//   bool bVar2;
//   ulong uVar3;
//   ID IVar4;
//   ID IVar5;
//   long_long lVar6;
//   ID local_90;
//   undefined8 local_80;
//   ID local_60;
//   undefined8 local_38;
//   undefined8 local_18;
//
//   bVar1 = _originalCMPedometerDataNumberOfSteps == (code *)0x0;
//   if (bVar1) {
//     local_80 = 0;
//   }
//   else {
//     local_80 = (*_originalCMPedometerDataNumberOfSteps)(param_1,param_2);
//     local_38 = local_80;
//   }
//   local_90 = (*(code *)PTR__objc_retain_00124190)(local_80);
//   if (!bVar1) {
//     (*(code *)PTR__objc_release_00124188)(local_38);
//   }
//   uVar3 = _objc_opt_respondsToSelector(local_90,PTR_s_integerValue_0013fd28);
//   if ((uVar3 & 1) == 0) {
//     local_18 = (*(code *)PTR__objc_retain_00124190)(local_90);
//   }
//   else {
//     IVar4 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
//     IVar5 = objc_stub::integerValue(local_90);
//     lVar6 = _AFStepSimulatorValue(IVar5);
//     AFStepSimulator::reportReadFrom_realStep_simulatedStep_(IVar4,0x136af8,IVar5,lVar6);
//     bVar2 = AFStepSimulator::enabled(IVar4);
//     bVar1 = (bVar2 & 1) == 0;
//     if (!bVar1) {
//       local_90 = NSNumber::numberWithInteger_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,lVar6);
//       local_60 = local_90;
//     }
//     local_18 = (*(code *)PTR__objc_retain_00124190)(local_90);
//     if (!bVar1) {
//       (*(code *)PTR__objc_release_00124188)(local_60);
//     }
//   }
//   return local_18;
// }
//
void afp33_c_0xdcdd4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdd010 | stepSimulatorHKStatisticsSumQuantity ----
// evidence: capture/decompiled-arm64/c-functions/000dd010___stepSimulatorHKStatisticsSumQuantity.c
//
// /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
// /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
//
// undefined8 _stepSimulatorHKStatisticsSumQuantity(undefined8 param_1,undefined8 param_2)
//
// {
//   bool bVar1;
//   bool bVar2;
//   ID IVar3;
//   ulong uVar4;
//   ID IVar5;
//   ID self;
//   SEL op;
//   SEL op_00;
//   SEL op_01;
//   long_long lVar6;
//   double extraout_d0;
//   ID local_c0;
//   undefined8 local_a8;
//   undefined8 local_38;
//   undefined8 local_18;
//
//   bVar1 = _originalHKStatisticsSumQuantity == (code *)0x0;
//   if (bVar1) {
//     local_a8 = 0;
//   }
//   else {
//     local_a8 = (*_originalHKStatisticsSumQuantity)(param_1,param_2);
//     local_38 = local_a8;
//   }
//   local_c0 = (*(code *)PTR__objc_retain_00124190)(local_a8);
//   if (!bVar1) {
//     (*(code *)PTR__objc_release_00124188)(local_38);
//   }
//   IVar3 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
//   bVar2 = AFStepSimulator::enabled(IVar3);
//   if (((bVar2 & 1) == 0) ||
//      (uVar4 = _objc_opt_respondsToSelector(local_c0,PTR_s_doubleValueForUnit__00141690),
//      (uVar4 & 1) == 0)) {
//     local_18 = (*(code *)PTR__objc_retain_00124190)(local_c0);
//   }
//   else {
//     IVar5 = _NSClassFromString(&cf_HKUnit);
//     self = _NSClassFromString(&cf_HKQuantity);
//     op = (SEL)_NSSelectorFromString(&cf_countUnit);
//     op_00 = (SEL)_NSSelectorFromString(&cf_doubleValueForUnit_);
//     op_01 = (SEL)_NSSelectorFromString(&cf_quantityWithUnit_doubleValue_);
//     if ((((IVar5 == 0) || (self == 0)) ||
//         (uVar4 = _objc_opt_respondsToSelector(IVar5,op), (uVar4 & 1) == 0)) ||
//        (uVar4 = _objc_opt_respondsToSelector(self,op_01), (uVar4 & 1) == 0)) {
//       local_18 = (*(code *)PTR__objc_retain_00124190)(local_c0);
//     }
//     else {
//       IVar5 = _objc_msgSend(IVar5,op);
//       if (IVar5 == 0) {
//         local_18 = (*(code *)PTR__objc_retain_00124190)(local_c0);
//       }
//       else {
//         _objc_msgSend(local_c0,op_00,IVar5);
//         lVar6 = _AFStepSimulatorValue((long)extraout_d0);
//         AFStepSimulator::reportReadFrom_realStep_simulatedStep_
//                   (IVar3,0x136b38,(long)extraout_d0,lVar6);
//         IVar3 = _objc_msgSend(self,op_01,(double)(long)lVar6,IVar5);
//         if (IVar3 != 0) {
//           local_c0 = IVar3;
//         }
//         local_18 = (*(code *)PTR__objc_retain_00124190)(local_c0);
//         (*(code *)PTR__objc_release_00124188)(IVar3);
//       }
//     }
//   }
//   return local_18;
// }
//
void afp33_c_0xdd010(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xdda34 | AFStepSimulatorValue ----
// evidence: capture/decompiled-arm64/c-functions/000dda34___AFStepSimulatorValue.c
//
// /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
//    _objc_retain_fixup */
//
// long_long _AFStepSimulatorValue(long_long param_1)
//
// {
//   ID IVar1;
//   long_long lVar2;
//
//   IVar1 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
//   lVar2 = AFStepSimulator::simulatedStepForRealStep_(IVar1,param_1);
//   (*(code *)PTR__objc_release_00124188)(IVar1);
//   return lVar2;
// }
//
void afp33_c_0xdda34(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe0220 | CGRectMake ----
// evidence: capture/decompiled-arm64/c-functions/000e0220___CGRectMake.c
//
// undefined1  [16] _CGRectMake(ulong param_1)
//
// {
//   undefined1 auVar1 [16];
//
//   auVar1._8_8_ = 0;
//   auVar1._0_8_ = param_1;
//   return auVar1;
// }
//
void afp33_c_0xe0220(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe026c | CGSizeMake ----
// evidence: capture/decompiled-arm64/c-functions/000e026c___CGSizeMake.c
//
// undefined1  [16] _CGSizeMake(ulong param_1)
//
// {
//   undefined1 auVar1 [16];
//
//   auVar1._8_8_ = 0;
//   auVar1._0_8_ = param_1;
//   return auVar1;
// }
//
void afp33_c_0xe026c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe0ab4 | CGPointMake ----
// evidence: capture/decompiled-arm64/c-functions/000e0ab4___CGPointMake.c
//
// undefined1  [16] _CGPointMake(ulong param_1)
//
// {
//   undefined1 auVar1 [16];
//
//   auVar1._8_8_ = 0;
//   auVar1._0_8_ = param_1;
//   return auVar1;
// }
//
void afp33_c_0xe0ab4(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2488 | __isOSVersionAtLeast ----
// evidence: capture/decompiled-arm64/c-functions/000e2488_____isOSVersionAtLeast.c
//
// bool ___isOSVersionAtLeast(int param_1,int param_2,int param_3)
//
// {
//   int iVar1;
//
//   if (DAT_00142b10 == -1) {
//     iVar1 = __MergedGlobals - param_1;
//   }
//   else {
//     ___isOSVersionAtLeast_cold_1();
//     iVar1 = __MergedGlobals - param_1;
//   }
//   if (param_1 < __MergedGlobals) {
//     return true;
//   }
//   if (iVar1 < 0 != SBORROW4(__MergedGlobals,param_1)) {
//     return false;
//   }
//   if (param_2 < DAT_00142b04) {
//     return true;
//   }
//   if (DAT_00142b04 < param_2) {
//     return false;
//   }
//   return param_3 <= DAT_00142b08;
// }
//
void afp33_c_0xe2488(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2538 | compatibilityInitializeAvailabilityCheck ----
// evidence: capture/decompiled-arm64/c-functions/000e2538___compatibilityInitializeAvailabilityCheck.c
//
// void _compatibilityInitializeAvailabilityCheck(void)
//
// {
//   __initializeAvailabilityCheck(1);
//   return;
// }
//
void afp33_c_0xe2538(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2540 | __isPlatformVersionAtLeast ----
// evidence: capture/decompiled-arm64/c-functions/000e2540_____isPlatformVersionAtLeast.c
//
// void ___isPlatformVersionAtLeast(undefined4 param_1,int param_2,uint param_3,uint param_4)
//
// {
//   int iVar1;
//   ulong uVar2;
//   long lVar3;
//   undefined4 local_40;
//   uint uStack_3c;
//   long local_38;
//
//   local_38 = *(long *)PTR____stack_chk_guard_00124230;
//   if (DAT_00142b18 != -1) {
//     ___isPlatformVersionAtLeast_cold_1();
//   }
//   if (DAT_00142b20 != 0) {
//     uStack_3c = param_2 << 0x10 | (param_3 & 0xff) << 8 | param_4 & 0xff;
//     local_40 = param_1;
//     uVar2 = __availability_version_check(1,&local_40);
//     if (*(long *)PTR____stack_chk_guard_00124230 == local_38) {
//       return;
//     }
//     goto LAB_000e2694;
//   }
//   if (DAT_00142b10 == -1) {
//     iVar1 = __MergedGlobals - param_2;
//   }
//   else {
//     ___isPlatformVersionAtLeast_cold_2();
//     iVar1 = __MergedGlobals - param_2;
//   }
//   if (param_2 < __MergedGlobals) {
// LAB_000e2638:
//     uVar2 = 1;
//     lVar3 = *(long *)PTR____stack_chk_guard_00124230;
//   }
//   else if (iVar1 < 0 == SBORROW4(__MergedGlobals,param_2)) {
//     if ((int)param_3 < DAT_00142b04) goto LAB_000e2638;
//     if (DAT_00142b04 < (int)param_3) goto LAB_000e2608;
//     uVar2 = (ulong)((int)param_4 <= DAT_00142b08);
//     lVar3 = *(long *)PTR____stack_chk_guard_00124230;
//   }
//   else {
// LAB_000e2608:
//     uVar2 = 0;
//     lVar3 = *(long *)PTR____stack_chk_guard_00124230;
//   }
//   if (lVar3 == local_38) {
//     return;
//   }
// LAB_000e2694:
//                     /* WARNING: Subroutine does not return */
//   ___stack_chk_fail(uVar2);
// }
//
void afp33_c_0xe2540(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe26c8 | initializeAvailabilityCheck ----
// evidence: capture/decompiled-arm64/c-functions/000e26c8___initializeAvailabilityCheck.c
//
// void _initializeAvailabilityCheck(void)
//
// {
//   __initializeAvailabilityCheck(0);
//   return;
// }
//
void afp33_c_0xe26c8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe26d0 | _initializeAvailabilityCheck ----
// evidence: capture/decompiled-arm64/c-functions/000e26d0____initializeAvailabilityCheck.c
//
// void __initializeAvailabilityCheck(code *param_1)
//
// {
//   int iVar1;
//   uint uVar2;
//   undefined8 *puVar3;
//   code *pcVar4;
//   code *pcVar5;
//   code *pcVar6;
//   code *pcVar7;
//   code *pcVar8;
//   code *pcVar9;
//   code *pcVar10;
//   code *pcVar11;
//   code *pcVar12;
//   FILE *pFVar13;
//   size_t sVar14;
//   void *pvVar15;
//   size_t sVar16;
//   long lVar17;
//   long lVar18;
//   long lVar19;
//   long lVar20;
//   long lVar21;
//   undefined8 uVar22;
//   char acStack_88 [32];
//   long local_68;
//
//   local_68 = *(long *)PTR____stack_chk_guard_00124230;
//   if (DAT_00142b20 == (undefined *)0x0 || (int)param_1 != 0) {
//     if (PTR___availability_version_check_00124238 != (undefined *)0x0) {
//       DAT_00142b20 = PTR___availability_version_check_00124238;
//     }
//     if (DAT_00142b20 == (undefined *)0x0 || (int)param_1 != 0) {
//       puVar3 = (undefined8 *)_dlsym(0xfffffffffffffffe,"kCFAllocatorNull");
//       param_1 = (code *)0x0;
//       if (puVar3 != (undefined8 *)0x0) {
//         uVar22 = *puVar3;
//         pcVar4 = (code *)_dlsym(0xfffffffffffffffe,"CFDataCreateWithBytesNoCopy");
//         param_1 = (code *)0x0;
//         if (pcVar4 != (code *)0x0) {
//           pcVar5 = (code *)_dlsym(0xfffffffffffffffe,"CFPropertyListCreateWithData");
//           pcVar6 = (code *)_dlsym(0xfffffffffffffffe,"CFPropertyListCreateFromXMLData");
//           param_1 = pcVar6;
//           if (pcVar5 != (code *)0x0 || pcVar6 != (code *)0x0) {
//             pcVar7 = (code *)_dlsym(0xfffffffffffffffe,"CFStringCreateWithCStringNoCopy");
//             param_1 = (code *)0x0;
//             if (pcVar7 != (code *)0x0) {
//               pcVar8 = (code *)_dlsym(0xfffffffffffffffe,"CFDictionaryGetValue");
//               param_1 = (code *)0x0;
//               if (pcVar8 != (code *)0x0) {
//                 pcVar9 = (code *)_dlsym(0xfffffffffffffffe,"CFGetTypeID");
//                 param_1 = (code *)0x0;
//                 if (pcVar9 != (code *)0x0) {
//                   pcVar10 = (code *)_dlsym(0xfffffffffffffffe,"CFStringGetTypeID");
//                   param_1 = (code *)0x0;
//                   if (pcVar10 != (code *)0x0) {
//                     pcVar11 = (code *)_dlsym(0xfffffffffffffffe,"CFStringGetCString");
//                     param_1 = (code *)0x0;
//                     if (pcVar11 != (code *)0x0) {
//                       pcVar12 = (code *)_dlsym(0xfffffffffffffffe,"CFRelease");
//                       param_1 = (code *)0x0;
//                       if (pcVar12 != (code *)0x0) {
//                         pFVar13 = _fopen("/System/Library/CoreServices/SystemVersion.plist","r");
//                         param_1 = (code *)0x0;
//                         if (pFVar13 != (FILE *)0x0) {
//                           _fseek(pFVar13,0,2);
//                           sVar14 = _ftell(pFVar13);
//                           if ((long)sVar14 < 0) {
//                             pvVar15 = (void *)0x0;
//                           }
//                           else {
//                             _rewind(pFVar13);
//                             pvVar15 = _malloc(sVar14);
//                             if (((pvVar15 != (void *)0x0) &&
//                                 (sVar16 = _fread(pvVar15,1,sVar14,pFVar13), sVar16 == sVar14)) &&
//                                (lVar17 = (*pcVar4)(0,pvVar15,sVar14,uVar22), lVar17 != 0)) {
//                               if (pcVar5 == (code *)0x0) {
//                                 lVar18 = (*pcVar6)(0,lVar17,0,0);
//                               }
//                               else {
//                                 lVar18 = (*pcVar5)();
//                               }
//                               if (lVar18 != 0) {
//                                 lVar19 = (*pcVar7)(0,"ProductVersion",0x600,uVar22);
//                                 if (lVar19 != 0) {
//                                   lVar20 = (*pcVar8)(lVar18,lVar19);
//                                   (*pcVar12)(lVar19);
//                                   if (lVar20 != 0) {
//                                     lVar19 = (*pcVar9)(lVar20);
//                                     lVar21 = (*pcVar10)();
//                                     if ((lVar19 == lVar21) &&
//                                        (iVar1 = (*pcVar11)(lVar20,acStack_88,0x20,0x8000100),
//                                        iVar1 != 0)) {
//                                       _sscanf(acStack_88,"%d.%d.%d",&__MergedGlobals,&DAT_00142b04,
//                                               &DAT_00142b08);
//                                     }
//                                   }
//                                 }
//                                 (*pcVar12)(lVar18);
//                               }
//                               (*pcVar12)(lVar17);
//                             }
//                           }
//                           _free(pvVar15);
//                           uVar2 = _fclose(pFVar13);
//                           param_1 = (code *)(ulong)uVar2;
//                         }
//                       }
//                     }
//                   }
//                 }
//               }
//             }
//           }
//         }
//       }
//     }
//   }
//   if (*(long *)PTR____stack_chk_guard_00124230 != local_68) {
//                     /* WARNING: Subroutine does not return */
//     ___stack_chk_fail(param_1);
//   }
//   return;
// }
//
void afp33_c_0xe26d0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe29f0 | OUTLINED_FUNCTION_0 ----
// evidence: capture/decompiled-arm64/c-functions/000e29f0___OUTLINED_FUNCTION_0.c
//
// void _OUTLINED_FUNCTION_0(dispatch_once_t *param_1,undefined8 param_2,dispatch_function_t param_3)
//
// {
//   _dispatch_once_f(param_1,(void *)0x0,param_3);
//   return;
// }
//
void afp33_c_0xe29f0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe29f8 | __isOSVersionAtLeast.cold.1 ----
// evidence: capture/decompiled-arm64/c-functions/000e29f8_____isOSVersionAtLeast.cold.1.c
//
// void ___isOSVersionAtLeast_cold_1(undefined8 param_1,undefined8 param_2)
//
// {
//   _OUTLINED_FUNCTION_0(&DAT_00142b10,param_2,_compatibilityInitializeAvailabilityCheck);
//   return;
// }
//
void afp33_c_0xe29f8(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2a0c | __isPlatformVersionAtLeast.cold.1 ----
// evidence: capture/decompiled-arm64/c-functions/000e2a0c_____isPlatformVersionAtLeast.cold.1.c
//
// void ___isPlatformVersionAtLeast_cold_1(undefined8 param_1,undefined8 param_2)
//
// {
//   _OUTLINED_FUNCTION_0(&DAT_00142b18,param_2,_initializeAvailabilityCheck);
//   return;
// }
//
void afp33_c_0xe2a0c(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2a20 | __isPlatformVersionAtLeast.cold.2 ----
// evidence: capture/decompiled-arm64/c-functions/000e2a20_____isPlatformVersionAtLeast.cold.2.c
//
// void ___isPlatformVersionAtLeast_cold_2(undefined8 param_1,undefined8 param_2)
//
// {
//   _OUTLINED_FUNCTION_0(&DAT_00142b10,param_2,_compatibilityInitializeAvailabilityCheck);
//   return;
// }
//
void afp33_c_0xe2a20(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2dc0 | objc_msgSend$Alert: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_Alert_.c
//
// void objc_msgSend_Alert_(undefined8 param_1)
//
// {
//                     /* WARNING: Could not recover jumptable at 0x000e2dd0. Too many branches */
//                     /* WARNING: Treating indirect jump as call */
//   (*(code *)PTR__objc_msgSend_00124150)(param_1,PTR_s_Alert__0013f418);
//   return;
// }
//
void afp33_c_0xe2dc0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2de0 | objc_msgSend$CGColor ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_CGColor.c
//
// ID __objc_msgSend_stub objc_stub::CGColor(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_CGColor_0013f420);
//   return IVar1;
// }
//
void afp33_c_0xe2de0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2e00 | objc_msgSend$CGPointValue ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_CGPointValue.c
//
// ID __objc_msgSend_stub objc_stub::CGPointValue(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_CGPointValue_0013f428);
//   return IVar1;
// }
//
void afp33_c_0xe2e00(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2e20 | objc_msgSend$JSONObjectWithData:options:error: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_JSONObjectWithData_options_error_.c
//
// ID __objc_msgSend_stub objc_stub::JSONObjectWithData_options_error_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)
//                     (self,PTR_s_JSONObjectWithData_options_error_0013f430);
//   return IVar1;
// }
//
void afp33_c_0xe2e20(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2e40 | objc_msgSend$URL ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_URL.c
//
// ID __objc_msgSend_stub objc_stub::url(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_url_00140e80);
//   return IVar1;
// }
//
void afp33_c_0xe2e40(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2e60 | objc_msgSend$URLWithString: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_URLWithString_.c
//
// ID __objc_msgSend_stub objc_stub::URLWithString_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_URLWithString__0013f440);
//   return IVar1;
// }
//
void afp33_c_0xe2e60(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2e80 | objc_msgSend$UTF8String ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_UTF8String.c
//
// ID __objc_msgSend_stub objc_stub::UTF8String(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_UTF8String_0013f448);
//   return IVar1;
// }
//
void afp33_c_0xe2e80(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2ea0 | objc_msgSend$UUID ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_UUID.c
//
// ID __objc_msgSend_stub objc_stub::UUID(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_UUID_0013f450);
//   return IVar1;
// }
//
void afp33_c_0xe2ea0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2ec0 | objc_msgSend$UUIDString ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_UUIDString.c
//
// ID __objc_msgSend_stub objc_stub::UUIDString(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_UUIDString_0013f458);
//   return IVar1;
// }
//
void afp33_c_0xe2ec0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2ee0 | objc_msgSend$_doFlushMessageQueue:url: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend__doFlushMessageQueue_url_.c
//
// ID __objc_msgSend_stub objc_stub::_doFlushMessageQueue_url_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s__doFlushMessageQueue_url__0013f460);
//   return IVar1;
// }
//
void afp33_c_0xe2ee0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2f00 | objc_msgSend$absoluteString ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_absoluteString.c
//
// ID __objc_msgSend_stub objc_stub::absoluteString(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_absoluteString_0013f468);
//   return IVar1;
// }
//
void afp33_c_0xe2f00(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2f20 | objc_msgSend$actionWithHandler: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_actionWithHandler_.c
//
// ID __objc_msgSend_stub objc_stub::actionWithHandler_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_actionWithHandler__0013f470);
//   return IVar1;
// }
//
void afp33_c_0xe2f20(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2f40 | objc_msgSend$actionWithTitle:style:handler: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_actionWithTitle_style_handler_.c
//
// ID __objc_msgSend_stub objc_stub::actionWithTitle_style_handler_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_actionWithTitle_style_handler__0013f478);
//   return IVar1;
// }
//
void afp33_c_0xe2f40(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2f60 | objc_msgSend$activateConstraints: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_activateConstraints_.c
//
// ID __objc_msgSend_stub objc_stub::activateConstraints_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_activateConstraints__0013f480);
//   return IVar1;
// }
//
void afp33_c_0xe2f60(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2f80 | objc_msgSend$activitySize ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_activitySize.c
//
// ID __objc_msgSend_stub objc_stub::activitySize(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_activitySize_0013f488);
//   return IVar1;
// }
//
void afp33_c_0xe2f80(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2fa0 | objc_msgSend$addAction: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addAction_.c
//
// ID __objc_msgSend_stub objc_stub::addAction_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addAction__0013f490);
//   return IVar1;
// }
//
void afp33_c_0xe2fa0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2fc0 | objc_msgSend$addAction:forControlEvents: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addAction_forControlEvents_.c
//
// ID __objc_msgSend_stub objc_stub::addAction_forControlEvents_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addAction_forControlEvents__0013f498);
//   return IVar1;
// }
//
void afp33_c_0xe2fc0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe2fe0 | objc_msgSend$addArrangedSubview: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addArrangedSubview_.c
//
// ID __objc_msgSend_stub objc_stub::addArrangedSubview_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addArrangedSubview__0013f4a0);
//   return IVar1;
// }
//
void afp33_c_0xe2fe0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3000 | objc_msgSend$addEntriesFromDictionary: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addEntriesFromDictionary_.c
//
// ID __objc_msgSend_stub objc_stub::addEntriesFromDictionary_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addEntriesFromDictionary__0013f4a8);
//   return IVar1;
// }
//
void afp33_c_0xe3000(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3020 | objc_msgSend$addGestureRecognizer: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addGestureRecognizer_.c
//
// ID __objc_msgSend_stub objc_stub::addGestureRecognizer_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addGestureRecognizer__0013f4b0);
//   return IVar1;
// }
//
void afp33_c_0xe3020(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3040 | objc_msgSend$addIndex: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addIndex_.c
//
// ID __objc_msgSend_stub objc_stub::addIndex_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addIndex__0013f4b8);
//   return IVar1;
// }
//
void afp33_c_0xe3040(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3060 | objc_msgSend$addLog: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addLog_.c
//
// ID __objc_msgSend_stub objc_stub::addLog_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addLog__0013f4c0);
//   return IVar1;
// }
//
void afp33_c_0xe3060(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3080 | objc_msgSend$addObject: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addObject_.c
//
// ID __objc_msgSend_stub objc_stub::addObject_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addObject__0013f4c8);
//   return IVar1;
// }
//
void afp33_c_0xe3080(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe30a0 | objc_msgSend$addObjectsFromArray: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addObjectsFromArray_.c
//
// ID __objc_msgSend_stub objc_stub::addObjectsFromArray_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addObjectsFromArray__0013f4d0);
//   return IVar1;
// }
//
void afp33_c_0xe30a0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe30c0 | objc_msgSend$addObserver:selector:name:object: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addObserver_selector_name_object_.c
//
// ID __objc_msgSend_stub objc_stub::addObserver_selector_name_object_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)
//                     (self,PTR_s_addObserver_selector_name_object_0013f4d8);
//   return IVar1;
// }
//
void afp33_c_0xe30c0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe30e0 | objc_msgSend$addObserverForName:object:queue:usingBlock: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addObserverForName_object_queue_usingBlock_.c
//
// ID __objc_msgSend_stub objc_stub::addObserverForName_object_queue_usingBlock_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)
//                     (self,PTR_s_addObserverForName_object_queue__0013f4e0);
//   return IVar1;
// }
//
void afp33_c_0xe30e0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3100 | objc_msgSend$addSublayer: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addSublayer_.c
//
// ID __objc_msgSend_stub objc_stub::addSublayer_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addSublayer__0013f4e8);
//   return IVar1;
// }
//
void afp33_c_0xe3100(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3120 | objc_msgSend$addSubview: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addSubview_.c
//
// ID __objc_msgSend_stub objc_stub::addSubview_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addSubview__0013f4f0);
//   return IVar1;
// }
//
void afp33_c_0xe3120(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3140 | objc_msgSend$addTarget:action:forControlEvents: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addTarget_action_forControlEvents_.c
//
// ID __objc_msgSend_stub objc_stub::addTarget_action_forControlEvents_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)
//                     (self,PTR_s_addTarget_action_forControlEvent_0013f4f8);
//   return IVar1;
// }
//
void afp33_c_0xe3140(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3160 | objc_msgSend$addTimer:forMode: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_addTimer_forMode_.c
//
// ID __objc_msgSend_stub objc_stub::addTimer_forMode_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_addTimer_forMode__0013f500);
//   return IVar1;
// }
//
void afp33_c_0xe3160(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3180 | objc_msgSend$advanceTakeLookForFriend: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_advanceTakeLookForFriend_.c
//
// ID __objc_msgSend_stub objc_stub::advanceTakeLookForFriend_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_advanceTakeLookForFriend__0013f508);
//   return IVar1;
// }
//
void afp33_c_0xe3180(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe31a0 | objc_msgSend$afpFindValueForKey:inObject:depth: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_afpFindValueForKey_inObject_depth_.c
//
// ID __objc_msgSend_stub objc_stub::afpFindValueForKey_inObject_depth_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)
//                     (self,PTR_s_afpFindValueForKey_inObject_dept_0013f510);
//   return IVar1;
// }
//
void afp33_c_0xe31a0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe31c0 | objc_msgSend$afpOrchardTaobaoData: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_afpOrchardTaobaoData_.c
//
// ID __objc_msgSend_stub objc_stub::afpOrchardTaobaoData_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_afpOrchardTaobaoData__0013f518);
//   return IVar1;
// }
//
void afp33_c_0xe31c0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe31e0 | objc_msgSend$afpProbeWuaFromNativeClasses ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_afpProbeWuaFromNativeClasses.c
//
// ID __objc_msgSend_stub objc_stub::afpProbeWuaFromNativeClasses(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_afpProbeWuaFromNativeClasses_0013f520);
//   return IVar1;
// }
//
void afp33_c_0xe31e0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3200 | objc_msgSend$aiFishBridge ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_aiFishBridge.c
//
// ID __objc_msgSend_stub objc_stub::aiFishBridge(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_aiFishBridge_0013f528);
//   return IVar1;
// }
//
void afp33_c_0xe3200(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3220 | objc_msgSend$aiFishH5Url ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_aiFishH5Url.c
//
// ID __objc_msgSend_stub objc_stub::aiFishH5Url(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_aiFishH5Url_0013f530);
//   return IVar1;
// }
//
void afp33_c_0xe3220(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3240 | objc_msgSend$alertControllerWithTitle:message:preferredStyle: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_alertControllerWithTitle_message_preferredStyle_.c
//
// ID __objc_msgSend_stub objc_stub::alertControllerWithTitle_message_preferredStyle_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)
//                     (self,PTR_s_alertControllerWithTitle_message_0013f538);
//   return IVar1;
// }
//
void afp33_c_0xe3240(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3260 | objc_msgSend$allKeys ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_allKeys.c
//
// ID __objc_msgSend_stub objc_stub::allKeys(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_allKeys_0013f540);
//   return IVar1;
// }
//
void afp33_c_0xe3260(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3280 | objc_msgSend$allObjects ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_allObjects.c
//
// ID __objc_msgSend_stub objc_stub::allObjects(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_allObjects_0013f548);
//   return IVar1;
// }
//
void afp33_c_0xe3280(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe32a0 | objc_msgSend$allValues ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_allValues.c
//
// ID __objc_msgSend_stub objc_stub::allValues(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_allValues_0013f550);
//   return IVar1;
// }
//
void afp33_c_0xe32a0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe32c0 | objc_msgSend$alpha ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_alpha.c
//
// ID __objc_msgSend_stub objc_stub::alpha(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_alpha_0013f558);
//   return IVar1;
// }
//
void afp33_c_0xe32c0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe32e0 | objc_msgSend$animateWithDuration:delay:options:animations:completion: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_animateWithDuration_delay_options_animations_completion_.c
//
// ID __objc_msgSend_stub
// objc_stub::animateWithDuration_delay_options_animations_completion_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)
//                     (self,PTR_s_animateWithDuration_delay_option_0013f560);
//   return IVar1;
// }
//
void afp33_c_0xe32e0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3300 | objc_msgSend$answerManorClassroomQuestion ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_answerManorClassroomQuestion.c
//
// ID __objc_msgSend_stub objc_stub::answerManorClassroomQuestion(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_answerManorClassroomQuestion_0013f568);
//   return IVar1;
// }
//
void afp33_c_0xe3300(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3320 | objc_msgSend$appendAttributedString: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_appendAttributedString_.c
//
// ID __objc_msgSend_stub objc_stub::appendAttributedString_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_appendAttributedString__0013f570);
//   return IVar1;
// }
//
void afp33_c_0xe3320(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3340 | objc_msgSend$appendFormat: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_appendFormat_.c
//
// ID __objc_msgSend_stub objc_stub::appendFormat_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_appendFormat__0013f578);
//   return IVar1;
// }
//
void afp33_c_0xe3340(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3360 | objc_msgSend$appendString: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_appendString_.c
//
// ID __objc_msgSend_stub objc_stub::appendString_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_appendString__0013f580);
//   return IVar1;
// }
//
void afp33_c_0xe3360(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3380 | objc_msgSend$applicationState ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_applicationState.c
//
// ID __objc_msgSend_stub objc_stub::applicationState(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_applicationState_0013f588);
//   return IVar1;
// }
//
void afp33_c_0xe3380(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe33a0 | objc_msgSend$applyButtonHighlight ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_applyButtonHighlight.c
//
// ID __objc_msgSend_stub objc_stub::applyButtonHighlight(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_applyButtonHighlight_0013f590);
//   return IVar1;
// }
//
void afp33_c_0xe33a0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe33c0 | objc_msgSend$applyVitalityTask:sceneCode:taskTitle: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_applyVitalityTask_sceneCode_taskTitle_.c
//
// ID __objc_msgSend_stub objc_stub::applyVitalityTask_sceneCode_taskTitle_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)
//                     (self,PTR_s_applyVitalityTask_sceneCode_task_0013f598);
//   return IVar1;
// }
//
void afp33_c_0xe33c0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe33e0 | objc_msgSend$archivedDataWithRootObject:requiringSecureCoding:error: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_archivedDataWithRootObject_requiringSecureCoding_error_.c
//
// ID __objc_msgSend_stub
// objc_stub::archivedDataWithRootObject_requiringSecureCoding_error_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)
//                     (self,PTR_s_archivedDataWithRootObject_requi_0013f5a0);
//   return IVar1;
// }
//
void afp33_c_0xe33e0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3400 | objc_msgSend$arrangedSubviews ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_arrangedSubviews.c
//
// ID __objc_msgSend_stub objc_stub::arrangedSubviews(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_arrangedSubviews_0013f5a8);
//   return IVar1;
// }
//
void afp33_c_0xe3400(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3420 | objc_msgSend$array ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_array.c
//
// ID __objc_msgSend_stub objc_stub::array(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_array_0013f5b0);
//   return IVar1;
// }
//
void afp33_c_0xe3420(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3440 | objc_msgSend$arrayForKey: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_arrayForKey_.c
//
// ID __objc_msgSend_stub objc_stub::arrayForKey_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_arrayForKey__0013f5b8);
//   return IVar1;
// }
//
void afp33_c_0xe3440(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3460 | objc_msgSend$arrayWithCapacity: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_arrayWithCapacity_.c
//
// ID __objc_msgSend_stub objc_stub::arrayWithCapacity_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_arrayWithCapacity__0013f5c0);
//   return IVar1;
// }
//
void afp33_c_0xe3460(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3480 | objc_msgSend$arrayWithObject: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_arrayWithObject_.c
//
// ID __objc_msgSend_stub objc_stub::arrayWithObject_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_arrayWithObject__0013f5c8);
//   return IVar1;
// }
//
void afp33_c_0xe3480(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe34a0 | objc_msgSend$arrayWithObjects:count: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_arrayWithObjects_count_.c
//
// ID __objc_msgSend_stub objc_stub::arrayWithObjects_count_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_arrayWithObjects_count__0013f5d0);
//   return IVar1;
// }
//
void afp33_c_0xe34a0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe34c0 | objc_msgSend$autoCollectBubbles ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_autoCollectBubbles.c
//
// ID __objc_msgSend_stub objc_stub::autoCollectBubbles(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_autoCollectBubbles_0013f5d8);
//   return IVar1;
// }
//
void afp33_c_0xe34c0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe34e0 | objc_msgSend$autoCollectBubblesWithRush: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_autoCollectBubblesWithRush_.c
//
// ID __objc_msgSend_stub objc_stub::autoCollectBubblesWithRush_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_autoCollectBubblesWithRush__0013f5e0);
//   return IVar1;
// }
//
void afp33_c_0xe34e0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3500 | objc_msgSend$autoCollectTimer ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_autoCollectTimer.c
//
// ID __objc_msgSend_stub objc_stub::autoCollectTimer(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_autoCollectTimer_0013f5e8);
//   return IVar1;
// }
//
void afp33_c_0xe3500(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3520 | objc_msgSend$backgroundColor ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_backgroundColor.c
//
// ID __objc_msgSend_stub objc_stub::backgroundColor(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_backgroundColor_0013f5f0);
//   return IVar1;
// }
//
void afp33_c_0xe3520(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3540 | objc_msgSend$backgroundTimeRemaining ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_backgroundTimeRemaining.c
//
// ID __objc_msgSend_stub objc_stub::backgroundTimeRemaining(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_backgroundTimeRemaining_0013f5f8);
//   return IVar1;
// }
//
void afp33_c_0xe3540(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3560 | objc_msgSend$badgeColorForLevel: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_badgeColorForLevel_.c
//
// ID __objc_msgSend_stub objc_stub::badgeColorForLevel_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_badgeColorForLevel__0013f600);
//   return IVar1;
// }
//
void afp33_c_0xe3560(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3580 | objc_msgSend$badgeTextForLevel: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_badgeTextForLevel_.c
//
// ID __objc_msgSend_stub objc_stub::badgeTextForLevel_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_badgeTextForLevel__0013f608);
//   return IVar1;
// }
//
void afp33_c_0xe3580(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe35a0 | objc_msgSend$beginBackgroundTaskWithExpirationHandler: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_beginBackgroundTaskWithExpirationHandler_.c
//
// ID __objc_msgSend_stub objc_stub::beginBackgroundTaskWithExpirationHandler_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)
//                     (self,PTR_s_beginBackgroundTaskWithExpiratio_0013f610);
//   return IVar1;
// }
//
void afp33_c_0xe35a0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe35c0 | objc_msgSend$blackColor ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_blackColor.c
//
// ID __objc_msgSend_stub objc_stub::blackColor(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_blackColor_0013f618);
//   return IVar1;
// }
//
void afp33_c_0xe35c0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe35e0 | objc_msgSend$blindTrigger ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_blindTrigger.c
//
// ID __objc_msgSend_stub objc_stub::blindTrigger(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_blindTrigger_0013f620);
//   return IVar1;
// }
//
void afp33_c_0xe35e0(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3600 | objc_msgSend$boldSystemFontOfSize: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_boldSystemFontOfSize_.c
//
// ID __objc_msgSend_stub objc_stub::boldSystemFontOfSize_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_boldSystemFontOfSize__0013f628);
//   return IVar1;
// }
//
void afp33_c_0xe3600(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3620 | objc_msgSend$boolForKey: ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_boolForKey_.c
//
// ID __objc_msgSend_stub objc_stub::boolForKey_(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_boolForKey__0013f630);
//   return IVar1;
// }
//
void afp33_c_0xe3620(void) {
    // TODO: structural stub — behaviour not recovered.
}

// ---- 0xe3640 | objc_msgSend$boolValue ----
// evidence: capture/decompiled-arm64/c-functions/objc_msgSend_boolValue.c
//
// ID __objc_msgSend_stub objc_stub::boolValue(ID self,...)
//
// {
//   ID IVar1;
//
//   IVar1 = (*(code *)PTR__objc_msgSend_00124150)(self,PTR_s_boolValue_0013f638);
//   return IVar1;
// }
//
void afp33_c_0xe3640(void) {
    // TODO: structural stub — behaviour not recovered.
}

