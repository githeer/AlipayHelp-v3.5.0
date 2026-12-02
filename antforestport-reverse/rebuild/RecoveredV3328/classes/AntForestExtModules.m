// AFP33 v3.3.28-ci recovered implementation (GPLv3)
// 29 selectors recovered; stubs are structural placeholders.
#import "AntForestExtModules.h"

@implementation AntForestExtModules

+ (id)shared {
    // AFP33 L1 | addr 0xd739c | AntForestExtModules +[shared]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/shared.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::shared(ID param_1,SEL param_2)
    //
    // {
    //   if (_shared_once + 1 != 0) {
    //     _dispatch_once(_shared_once + 1,&_shared_once,&___block_literal_global);
    //   }
    //   return _shared_inst;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)init {
    // AFP33 L2 | addr 0xd7464 | AntForestExtModules -[init]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/init.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::init(ID param_1,SEL param_2)
    //
    // {
    //   ID IVar1;
    //   undefined8 uVar2;
    //   ID local_30;
    //   undefined *local_28;
    //   SEL local_20;
    //   ID local_18;
    //
    //   local_18 = 0;
    //   local_28 = PTR_AntForestExtModules_001419f0;
    //   local_30 = param_1;
    //   local_20 = param_2;
    //   local_18 = NSObject::init((ID)&local_30,PTR_s_init_00141678);
    //   if (local_18 != 0) {
    //     IVar1 = NSMapTable::strongToWeakObjectsMapTable((ID)PTR__OBJC_CLASS___NSMapTable_00141960);
    //     uVar2 = *(undefined8 *)(local_18 + 0x10);
    //     *(ID *)(local_18 + 0x10) = IVar1;
    //     (*(code *)PTR__objc_release_00124188)(uVar2);
    //     IVar1 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    //     uVar2 = *(undefined8 *)(local_18 + 0x18);
    //     *(ID *)(local_18 + 0x18) = IVar1;
    //     (*(code *)PTR__objc_release_00124188)(uVar2);
    //     IVar1 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    //     uVar2 = *(undefined8 *)(local_18 + 0x20);
    //     *(ID *)(local_18 + 0x20) = IVar1;
    //     (*(code *)PTR__objc_release_00124188)(uVar2);
    //     IVar1 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    //     uVar2 = *(undefined8 *)(local_18 + 0x28);
    //     *(ID *)(local_18 + 0x28) = IVar1;
    //     (*(code *)PTR__objc_release_00124188)(uVar2);
    //     *(undefined1 *)(local_18 + 8) = 0;
    //   }
    //   IVar1 = (*(code *)PTR__objc_retain_00124190)(local_18);
    //   return IVar1;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

+ (id)allModuleIds {
    // AFP33 L1 | addr 0xd75e4 | AntForestExtModules +[allModuleIds]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/allModuleIds.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::allModuleIds(ID param_1,SEL param_2)
    //
    // {
    //   ID IVar1;
    //
    //   IVar1 = _AFXExtOrder();
    //   return IVar1;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

+ (id)titleForModule:(id)a0 {
    // AFP33 L2 | addr 0xd767c | AntForestExtModules +[titleForModule:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/titleForModule_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // ID AntForestExtModules::titleForModule_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   ID local_60;
    //   cfstringStruct *local_48;
    //
    //   IVar1 = _AFXExtMeta();
    //   if (param_3 == 0) {
    //     local_48 = &cf___;
    //   }
    //   else {
    //     local_48 = (cfstringStruct *)param_3;
    //   }
    //   IVar2 = objc_stub::objectForKeyedSubscript_(IVar1,local_48);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_title);
    //   if (IVar1 == 0) {
    //     local_60 = param_3;
    //   }
    //   else {
    //     local_60 = IVar1;
    //   }
    //   IVar2 = (*(code *)PTR__objc_retain_00124190)(local_60);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   return IVar2;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

+ (id)moduleIdForURL:(id)a0 {
    // AFP33 L3 | addr 0xd7818 | AntForestExtModules +[moduleIdForURL:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/moduleIdForURL_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // ID AntForestExtModules::moduleIdForURL_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   bool bVar1;
    //   ID IVar2;
    //   cfstringStruct *pcVar3;
    //   ID IVar4;
    //   ID IVar5;
    //   ID IVar6;
    //   long lVar7;
    //   long lVar8;
    //   ulong local_280;
    //   ulong local_278;
    //   ulong local_238;
    //   ulong local_230;
    //   cfstringStruct *local_210;
    //   undefined1 auStack_1f0 [8];
    //   long local_1e8;
    //   long *local_1e0;
    //   ID local_1b0;
    //   ID local_1a8;
    //   undefined1 auStack_1a0 [8];
    //   long local_198;
    //   long *local_190;
    //   undefined8 local_160;
    //   ID local_158;
    //   int local_14c;
    //   ID local_148;
    //   SEL local_140;
    //   ID local_138;
    //   ID local_130;
    //   undefined1 auStack_128 [128];
    //   undefined1 auStack_a8 [128];
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   local_140 = param_2;
    //   local_138 = param_1;
    //   if (param_3 == 0) {
    //     local_130 = 0;
    //     local_14c = 1;
    //   }
    //   else {
    //     local_148 = param_3;
    //     IVar2 = objc_stub::absoluteString(param_3);
    //     pcVar3 = (cfstringStruct *)objc_stub::lowercaseString(IVar2);
    //     if (pcVar3 == (cfstringStruct *)0x0) {
    //       local_210 = &cf___;
    //     }
    //     else {
    //       local_210 = pcVar3;
    //     }
    //     local_158 = (*(code *)PTR__objc_retain_00124190)(local_210);
    //     (*(code *)PTR__objc_release_00124188)(pcVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     IVar2 = objc_stub::length(local_158);
    //     if (IVar2 == 0) {
    //       local_130 = 0;
    //       local_14c = 1;
    //     }
    //     else {
    //       IVar2 = objc_stub::containsString_(local_158,&cf_180020010001247580);
    //       if (((IVar2 & 1) == 0) &&
    //          (IVar2 = objc_stub::containsString_(local_158,&cf_60000002), (IVar2 & 1) == 0)) {
    //         IVar2 = objc_stub::containsString_(local_158,&cf_antocean);
    //         if (((IVar2 & 1) == 0) &&
    //            (IVar2 = objc_stub::containsString_(local_158,&cf_2021003115672468), (IVar2 & 1) == 0)) {
    //           bVar1 = AntForestManager::isManorURL_((ID)PTR_AntForestManager_001416e8,local_148);
    //           if ((bVar1 & 1) == 0) {
    //             IVar2 = objc_stub::containsString_(local_158,&cf_antforest);
    //             if (((IVar2 & 1) == 0) &&
    //                (IVar2 = objc_stub::containsString_(local_158,&cf_antmember_forest), (IVar2 & 1) == 0
    //                )) {
    //               _memset(auStack_1a0,0,0x40);
    //               IVar2 = _AFXExtOrder();
    //               local_230 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                     (IVar2,auStack_1a0,auStack_a8,0x10);
    //               if (local_230 != 0) {
    //                 lVar7 = *local_190;
    //                 local_238 = 0;
    //                 do {
    //                   do {
    //                     if (*local_190 - lVar7 != 0) {
    //                       _objc_enumerationMutation(*local_190 - lVar7,IVar2);
    //                     }
    //                     local_160 = *(undefined8 *)(local_198 + local_238 * 8);
    //                     IVar4 = _AFXExtMeta();
    //                     local_1a8 = objc_stub::objectForKeyedSubscript_(IVar4,local_160);
    //                     (*(code *)PTR__objc_release_00124188)(IVar4);
    //                     _memset(auStack_1f0,0,0x40);
    //                     IVar4 = objc_stub::objectForKeyedSubscript_(local_1a8,&cf_urlKeys);
    //                     local_278 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                           (IVar4,auStack_1f0,auStack_128,0x10);
    //                     if (local_278 != 0) {
    //                       lVar8 = *local_1e0;
    //                       local_280 = 0;
    //                       do {
    //                         do {
    //                           if (*local_1e0 - lVar8 != 0) {
    //                             _objc_enumerationMutation(*local_1e0 - lVar8,IVar4);
    //                           }
    //                           IVar6 = local_158;
    //                           local_1b0 = *(ID *)(local_1e8 + local_280 * 8);
    //                           IVar5 = objc_stub::lowercaseString(local_1b0);
    //                           IVar6 = objc_stub::containsString_(IVar6);
    //                           (*(code *)PTR__objc_release_00124188)(IVar5);
    //                           if ((IVar6 & 1) != 0) {
    //                             local_130 = (*(code *)PTR__objc_retain_00124190)(local_160);
    //                             local_14c = 1;
    //                             goto LAB_000d7c8c;
    //                           }
    //                           local_280 = local_280 + 1;
    //                         } while (local_280 < local_278);
    //                         local_278 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                               (IVar4,auStack_1f0,auStack_128,0x10);
    //                         local_280 = 0;
    //                       } while (local_278 != 0);
    //                     }
    //                     local_14c = 0;
    // LAB_000d7c8c:
    //                     (*(code *)PTR__objc_release_00124188)(IVar4);
    //                     if (local_14c == 0) {
    //                       local_14c = 0;
    //                     }
    //                     local_1a8 = 0;
    //                     if (local_14c != 0) goto LAB_000d7d28;
    //                     local_238 = local_238 + 1;
    //                   } while (local_238 < local_230);
    //                   local_230 = objc_stub::countByEnumeratingWithState_objects_count_
    //                                         (IVar2,auStack_1a0,auStack_a8,0x10);
    //                   local_238 = 0;
    //                 } while (local_230 != 0);
    //               }
    //               local_14c = 0;
    // LAB_000d7d28:
    //               (*(code *)PTR__objc_release_00124188)(IVar2);
    //               if (local_14c == 0) {
    //                 local_130 = 0;
    //                 local_14c = 1;
    //               }
    //             }
    //             else {
    //               local_130 = 0;
    //               local_14c = 1;
    //             }
    //           }
    //           else {
    //             local_130 = 0;
    //             local_14c = 1;
    //           }
    //         }
    //         else {
    //           local_130 = 0;
    //           local_14c = 1;
    //         }
    //       }
    //       else {
    //         local_130 = 0;
    //         local_14c = 1;
    //       }
    //     }
    //     local_158 = 0;
    //   }
    //   local_148 = 0;
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //   }
    //   return local_130;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)registerBridge:(id)a0 url:(id)a1 moduleId:(id)a2 {
    // AFP33 L2 | addr 0xd7db0 | AntForestExtModules -[registerBridge:url:moduleId:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/registerBridge_url_moduleId_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x28 bytes */
    //
    // void AntForestExtModules::registerBridge_url_moduleId_
    //                (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5)
    //
    // {
    //   undefined *self;
    //   ID IVar1;
    //   ulong uVar2;
    //   ID IVar3;
    //   ID IVar4;
    //
    //   IVar1 = objc_stub::length(param_5);
    //   if (((IVar1 != 0) && (param_3 != 0)) &&
    //      ((uVar2 = _objc_opt_respondsToSelector(param_3,PTR_s__doFlushMessageQueue_url__0013f460),
    //       (uVar2 & 1) != 0 ||
    //       (uVar2 = _objc_opt_respondsToSelector(param_3,PTR_s_contentView_0013f7e8), (uVar2 & 1) != 0)))
    //      ) {
    //     IVar1 = bridges(param_1);
    //     objc_stub::setObject_forKey_(IVar1,param_3,param_5);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     IVar1 = objc_stub::length(param_4);
    //     if (IVar1 != 0) {
    //       IVar1 = urls(param_1);
    //       objc_stub::setObject_forKeyedSubscript_(IVar1,param_4,param_5);
    //       (*(code *)PTR__objc_release_00124188)(IVar1);
    //     }
    //     IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //     self = PTR__OBJC_CLASS___NSString_001416d0;
    //     IVar3 = titleForModule_((ID)PTR_AntForestExtModules_001418a8,param_5);
    //     IVar4 = NSString::stringWithFormat_((ID)self,&cf_ibU_);
    //     AntForestManager::recordStage_(IVar1,IVar4);
    //     (*(code *)PTR__objc_release_00124188)(IVar4);
    //     (*(code *)PTR__objc_release_00124188)(IVar3);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    (void)a2;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)unregisterModule:(id)a0 {
    // AFP33 L2 | addr 0xd7fec | AntForestExtModules -[unregisterModule:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/unregisterModule_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestExtModules::unregisterModule_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   ID IVar1;
    //
    //   IVar1 = objc_stub::length(param_3);
    //   if (IVar1 != 0) {
    //     IVar1 = bridges(param_1);
    //     objc_stub::removeObjectForKey_(IVar1,param_3);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     IVar1 = urls(param_1);
    //     objc_stub::removeObjectForKey_(IVar1,param_3);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)hasBridgeForModule:(id)a0 {
    // AFP33 L2 | addr 0xd80bc | AntForestExtModules -[hasBridgeForModule:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/hasBridgeForModule_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // bool AntForestExtModules::hasBridgeForModule_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   bool bVar1;
    //   uint uVar2;
    //   ID IVar3;
    //   ID self;
    //   byte local_11;
    //
    //   IVar3 = bridges(param_1);
    //   self = objc_stub::objectForKey_(IVar3,param_3);
    //   (*(code *)PTR__objc_release_00124188)(IVar3);
    //   if (self == 0) {
    //     local_11 = 0;
    //     goto LAB_000d8300;
    //   }
    //   uVar2 = _objc_opt_respondsToSelector(self,PTR_s_contentView_0013f7e8);
    //   if ((uVar2 & 1) != 0) {
    //     IVar3 = _objc_msgSend(self,PTR_s_contentView_0013f7e8);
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
    //         if (IVar3 == 0) goto LAB_000d8284;
    //       }
    //       bVar1 = false;
    //     }
    // LAB_000d8284:
    //     if (bVar1) goto LAB_000d8300;
    //   }
    //   local_11 = 1;
    // LAB_000d8300:
    //   return local_11 & 1;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)enabledForModule:(id)a0 {
    // AFP33 L2 | addr 0xd8338 | AntForestExtModules -[enabledForModule:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/enabledForModule_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // bool AntForestExtModules::enabledForModule_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   bool bVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   byte local_11;
    //
    //   IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //   IVar3 = objc_stub::isEqualToString_(param_3,&cf_goldenbean);
    //   if ((IVar3 & 1) == 0) {
    //     IVar3 = objc_stub::isEqualToString_(param_3,&cf_antstall);
    //     if ((IVar3 & 1) == 0) {
    //       IVar3 = objc_stub::isEqualToString_(param_3,&cf_sports);
    //       if ((IVar3 & 1) == 0) {
    //         IVar3 = objc_stub::isEqualToString_(param_3,&cf_neverland);
    //         if ((IVar3 & 1) == 0) {
    //           IVar3 = objc_stub::isEqualToString_(param_3,&cf_loanpromo);
    //           if ((IVar3 & 1) == 0) {
    //             IVar3 = objc_stub::isEqualToString_(param_3,&cf_reading);
    //             if ((IVar3 & 1) == 0) {
    //               IVar3 = objc_stub::isEqualToString_(param_3,&cf_dodo);
    //               if ((IVar3 & 1) == 0) {
    //                 IVar3 = objc_stub::isEqualToString_(param_3,&cf_sesame);
    //                 if ((IVar3 & 1) == 0) {
    //                   IVar3 = objc_stub::isEqualToString_(param_3,&cf_manor_game);
    //                   if ((IVar3 & 1) == 0) {
    //                     local_11 = 0;
    //                   }
    //                   else {
    //                     bVar1 = AntForestManager::enableAutoManor(IVar2);
    //                     local_11 = (byte)bVar1 & 1;
    //                   }
    //                 }
    //                 else {
    //                   bVar1 = AntForestManager::enableModuleSesame(IVar2);
    //                   local_11 = (byte)bVar1 & 1;
    //                 }
    //               }
    //               else {
    //                 bVar1 = AntForestManager::enableModuleDodo(IVar2);
    //                 local_11 = (byte)bVar1 & 1;
    //               }
    //             }
    //             else {
    //               bVar1 = AntForestManager::enableModuleReading(IVar2);
    //               local_11 = (byte)bVar1 & 1;
    //             }
    //           }
    //           else {
    //             bVar1 = AntForestManager::enableModuleLoanpromo(IVar2);
    //             local_11 = (byte)bVar1 & 1;
    //           }
    //         }
    //         else {
    //           bVar1 = AntForestManager::enableModuleNeverland(IVar2);
    //           local_11 = (byte)bVar1 & 1;
    //         }
    //       }
    //       else {
    //         bVar1 = AntForestManager::enableModuleSports(IVar2);
    //         local_11 = (byte)bVar1 & 1;
    //       }
    //     }
    //     else {
    //       bVar1 = AntForestManager::enableModuleAntstall(IVar2);
    //       local_11 = (byte)bVar1 & 1;
    //     }
    //   }
    //   else {
    //     bVar1 = AntForestManager::enableModuleGoldenbean(IVar2);
    //     local_11 = (byte)bVar1 & 1;
    //   }
    //   return (uint)local_11;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)todayKey {
    // AFP33 L2 | addr 0xd85e4 | AntForestExtModules -[todayKey]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/todayKey.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::todayKey(ID param_1,SEL param_2)
    //
    // {
    //   ID IVar1;
    //   ID IVar2;
    //
    //   IVar1 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
    //   NSDateFormatter::setDateFormat_(IVar1,&cf_yyyy_MM_dd);
    //   IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //   IVar1 = NSDateFormatter::stringFromDate_(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   return IVar1;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)cooldownPassedForModule:(id)a0 now:(id)a1 {
    // AFP33 L2 | addr 0xd8694 | AntForestExtModules -[cooldownPassedForModule:now:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/cooldownPassedForModule_now_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // bool AntForestExtModules::cooldownPassedForModule_now_
    //                (ID param_1,SEL param_2,ID param_3,double param_4)
    //
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   double extraout_d0;
    //   bool local_11;
    //
    //   IVar1 = lastRun(param_1);
    //   IVar2 = objc_stub::objectForKeyedSubscript_(IVar1,param_3);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   if (IVar2 == 0) {
    //     local_11 = true;
    //   }
    //   else {
    //     objc_stub::doubleValue(IVar2);
    //     if (1800.0 <= param_4 - extraout_d0) {
    //       IVar1 = daily(param_1);
    //       IVar2 = objc_stub::objectForKeyedSubscript_(IVar1,param_3);
    //       (*(code *)PTR__objc_release_00124188)(IVar1);
    //       IVar1 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_day);
    //       IVar3 = todayKey(param_1);
    //       IVar4 = objc_stub::isEqualToString_(IVar1);
    //       local_11 = false;
    //       if ((IVar4 & 1) != 0) {
    //         IVar2 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_count);
    //         IVar4 = objc_stub::integerValue(IVar2);
    //         local_11 = 0xb < (long)IVar4;
    //         (*(code *)PTR__objc_release_00124188)(IVar2);
    //       }
    //       (*(code *)PTR__objc_release_00124188)(IVar3);
    //       (*(code *)PTR__objc_release_00124188)(IVar1);
    //       local_11 = !local_11;
    //     }
    //     else {
    //       local_11 = false;
    //     }
    //   }
    //   return (uint)local_11;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)markRunForModule:(id)a0 now:(id)a1 {
    // AFP33 L2 | addr 0xd8944 | AntForestExtModules -[markRunForModule:now:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/markRunForModule_now_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // void AntForestExtModules::markRunForModule_now_(ID param_1,SEL param_2,ID param_3,double param_4)
    //
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   ID IVar4;
    //   long local_c8;
    //   bool local_89;
    //   ID local_88;
    //   cfstringStruct *local_48;
    //   cfstringStruct *local_40;
    //   ID local_38;
    //   ID local_30;
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   IVar1 = NSNumber::numberWithDouble_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,param_4);
    //   IVar2 = lastRun(param_1);
    //   objc_stub::setObject_forKeyedSubscript_(IVar2,IVar1,param_3);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = todayKey(param_1);
    //   IVar2 = daily(param_1);
    //   IVar3 = objc_stub::objectForKeyedSubscript_(IVar2,param_3);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   IVar2 = objc_stub::objectForKeyedSubscript_(IVar3,&cf_day);
    //   IVar4 = objc_stub::isEqualToString_(IVar2,IVar1);
    //   local_89 = (IVar4 & 1) == 0;
    //   if (local_89) {
    //     local_c8 = 1;
    //   }
    //   else {
    //     local_88 = objc_stub::objectForKeyedSubscript_(IVar3,&cf_count);
    //     IVar3 = objc_stub::integerValue(local_88);
    //     local_c8 = IVar3 + 1;
    //   }
    //   local_89 = !local_89;
    //   if (local_89) {
    //     (*(code *)PTR__objc_release_00124188)(local_88);
    //   }
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   local_48 = &cf_day;
    //   local_40 = &cf_count;
    //   local_38 = IVar1;
    //   IVar1 = NSNumber::numberWithInteger_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,local_c8);
    //   local_30 = IVar1;
    //   IVar2 = NSDictionary::dictionaryWithObjects_forKeys_count_
    //                     ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_38,&local_48,2);
    //   IVar3 = daily(param_1);
    //   objc_stub::setObject_forKeyedSubscript_(IVar3,IVar2,param_3);
    //   (*(code *)PTR__objc_release_00124188)(IVar3);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)resetCooldownForModule:(id)a0 {
    // AFP33 L2 | addr 0xd8c64 | AntForestExtModules -[resetCooldownForModule:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/resetCooldownForModule_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestExtModules::resetCooldownForModule_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   ID IVar1;
    //
    //   IVar1 = objc_stub::length(param_3);
    //   if (IVar1 != 0) {
    //     IVar1 = lastRun(param_1);
    //     objc_stub::removeObjectForKey_(IVar1,param_3);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //     IVar1 = daily(param_1);
    //     objc_stub::removeObjectForKey_(IVar1,param_3);
    //     (*(code *)PTR__objc_release_00124188)(IVar1);
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)resetAllCooldowns {
    // AFP33 L2 | addr 0xd8d34 | AntForestExtModules -[resetAllCooldowns]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/resetAllCooldowns.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestExtModules::resetAllCooldowns(ID param_1,SEL param_2)
    //
    // {
    //   ID IVar1;
    //
    //   IVar1 = lastRun(param_1);
    //   objc_stub::removeAllObjects(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = daily(param_1);
    //   objc_stub::removeAllObjects(IVar1);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)runModule:(id)a0 {
    // AFP33 L3 | addr 0xd8db4 | AntForestExtModules -[runModule:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/runModule_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    //     */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestExtModules::runModule_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   undefined *puVar1;
    //   ID IVar2;
    //   ID IVar3;
    //   cfstringStruct *pcVar4;
    //   ID IVar5;
    //   undefined8 uVar6;
    //   undefined8 extraout_d0;
    //   cfstringStruct *local_138;
    //   cfstringStruct *local_120;
    //   undefined *local_c8;
    //   undefined4 local_c0;
    //   undefined4 local_bc;
    //   code *local_b8;
    //   undefined *local_b0;
    //   undefined8 local_a8;
    //   undefined8 local_a0;
    //   undefined8 local_98;
    //   undefined8 local_90;
    //   undefined1 auStack_88 [8];
    //   undefined1 auStack_80 [8];
    //   ID local_78;
    //   undefined8 local_70;
    //   undefined8 local_68;
    //   ID local_60;
    //   ID local_58;
    //   undefined8 local_50;
    //   ID local_48;
    //   ID local_38;
    //   SEL local_30;
    //   ID local_28;
    //
    //   local_38 = param_3;
    //   local_30 = param_2;
    //   local_28 = param_1;
    //   IVar2 = objc_stub::length(param_3);
    //   if (IVar2 != 0) {
    //     local_48 = titleForModule_((ID)PTR_AntForestExtModules_001418a8,local_38);
    //     IVar2 = objc_stub::enabledForModule_(local_28,local_38);
    //     if ((IVar2 & 1) == 0) {
    //       IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //       IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_ibU_);
    //       AntForestManager::recordStage_(IVar2,IVar3);
    //       (*(code *)PTR__objc_release_00124188)(IVar3);
    //       (*(code *)PTR__objc_release_00124188)(IVar2);
    //     }
    //     else {
    //       IVar2 = objc_stub::hasBridgeForModule_(local_28,local_38);
    //       if ((IVar2 & 1) == 0) {
    //         IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //         IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_ibU_);
    //         AntForestManager::recordStage_(IVar2,IVar3);
    //         (*(code *)PTR__objc_release_00124188)(IVar3);
    //         (*(code *)PTR__objc_release_00124188)(IVar2);
    //       }
    //       else {
    //         IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    //         NSDate::timeIntervalSince1970(IVar2);
    //         (*(code *)PTR__objc_release_00124188)(IVar2);
    //         local_50 = extraout_d0;
    //         IVar2 = objc_stub::cooldownPassedForModule_now_(local_28,extraout_d0,local_38);
    //         if ((IVar2 & 1) != 0) {
    //           local_58 = _AFXExtBodyForModule(local_38);
    //           IVar2 = objc_stub::length(local_58);
    //           if (IVar2 != 0) {
    //             IVar2 = objc_stub::bridges(local_28);
    //             local_60 = objc_stub::objectForKey_(IVar2,local_38);
    //             (*(code *)PTR__objc_release_00124188)(IVar2);
    //             IVar2 = objc_stub::urls(local_28);
    //             pcVar4 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar2,local_38);
    //             if (pcVar4 == (cfstringStruct *)0x0) {
    //               local_120 = &cf___;
    //             }
    //             else {
    //               local_120 = pcVar4;
    //             }
    //             local_68 = (*(code *)PTR__objc_retain_00124190)(local_120);
    //             (*(code *)PTR__objc_release_00124188)(pcVar4);
    //             (*(code *)PTR__objc_release_00124188)(IVar2);
    //             IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //             pcVar4 = (cfstringStruct *)AntForestManager::myUserId(IVar2);
    //             if (pcVar4 == (cfstringStruct *)0x0) {
    //               local_138 = &cf___;
    //             }
    //             else {
    //               local_138 = pcVar4;
    //             }
    //             local_70 = (*(code *)PTR__objc_retain_00124190)(local_138);
    //             (*(code *)PTR__objc_release_00124188)(pcVar4);
    //             (*(code *)PTR__objc_release_00124188)(IVar2);
    //             IVar3 = NSMutableString::string((ID)PTR__OBJC_CLASS___NSMutableString_001417e0);
    //             IVar2 = local_38;
    //             uVar6 = local_70;
    //             local_78 = IVar3;
    //             IVar5 = objc_stub::blindTrigger(local_28);
    //             uVar6 = _AFXExtPrelude(IVar2,uVar6,IVar5);
    //             NSMutableString::appendString_(IVar3);
    //             (*(code *)PTR__objc_release_00124188)(uVar6);
    //             objc_stub::appendString_(local_78,local_58);
    //             IVar2 = local_78;
    //             uVar6 = _AFXExtEpilogue();
    //             objc_stub::appendString_(IVar2);
    //             (*(code *)PTR__objc_release_00124188)(uVar6);
    //             objc_stub::markRunForModule_now_(local_28,local_50,local_38);
    //             IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //             IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_ibU_);
    //             AntForestManager::recordStage_(IVar2,IVar3);
    //             (*(code *)PTR__objc_release_00124188)(IVar3);
    //             (*(code *)PTR__objc_release_00124188)(IVar2);
    //             _objc_initWeak(auStack_80,local_28);
    //             puVar1 = PTR___dispatch_main_q_00124240;
    //             local_c8 = PTR___NSConcreteStackBlock_00124210;
    //             local_c0 = 0xc2000000;
    //             local_bc = 0;
    //             local_b8 = ___33__AntForestExtModules_runModule___block_invoke;
    //             local_b0 = &___block_descriptor_72_e8_32s40s48s56s64w_e5_v8__0l;
    //             local_a8 = (*(code *)PTR__objc_retain_00124190)(local_60);
    //             local_a0 = (*(code *)PTR__objc_retain_00124190)(local_48);
    //             local_98 = (*(code *)PTR__objc_retain_00124190)(local_78);
    //             _objc_copyWeak(auStack_88,auStack_80);
    //             local_90 = (*(code *)PTR__objc_retain_00124190)(local_38);
    //             _dispatch_async(puVar1,&local_c8);
    //             (*(code *)PTR__objc_release_00124188)(puVar1);
    //             local_90 = 0;
    //             _objc_destroyWeak(auStack_88);
    //             local_98 = 0;
    //             local_a0 = 0;
    //             local_a8 = 0;
    //             _objc_destroyWeak(auStack_80);
    //           }
    //         }
    //       }
    //     }
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)drainLogForModule:(id)a0 bridge:(id)a1 {
    // AFP33 L2 | addr 0xda418 | AntForestExtModules -[drainLogForModule:bridge:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/drainLogForModule_bridge_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x20 bytes */
    //
    // void AntForestExtModules::drainLogForModule_bridge_(ID param_1,SEL param_2,ID param_3,ID param_4)
    //
    // {
    //   ID self;
    //   SEL op;
    //   uint uVar1;
    //   ID IVar2;
    //   undefined8 uVar3;
    //   long lVar4;
    //   ulong local_188;
    //   ulong local_180;
    //   undefined1 auStack_128 [8];
    //   long local_120;
    //   long *local_118;
    //   ID local_e8;
    //   SEL local_e0;
    //   undefined4 local_d4;
    //   ID local_d0;
    //   ID local_c8;
    //   ID local_c0;
    //   SEL local_b8;
    //   ID local_b0;
    //   undefined1 auStack_a8 [128];
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   local_c8 = param_4;
    //   local_c0 = param_3;
    //   local_b8 = param_2;
    //   local_b0 = param_1;
    //   local_d0 = _AFXExtTargetsFromBridge(param_4);
    //   IVar2 = objc_stub::count(local_d0);
    //   if (IVar2 == 0) {
    //     local_d4 = 1;
    //   }
    //   else {
    //     local_e0 = PTR_s_evaluateJavaScript_completionHan_00141670;
    //     _memset(auStack_128,0,0x40);
    //     IVar2 = (*(code *)PTR__objc_retain_00124190)(local_d0);
    //     local_180 = objc_stub::countByEnumeratingWithState_objects_count_
    //                           (IVar2,auStack_128,auStack_a8,0x10);
    //     if (local_180 != 0) {
    //       lVar4 = *local_118;
    //       local_188 = 0;
    //       do {
    //         do {
    //           if (*local_118 - lVar4 != 0) {
    //             _objc_enumerationMutation(*local_118 - lVar4,IVar2);
    //           }
    //           local_e8 = *(ID *)(local_120 + local_188 * 8);
    //           uVar1 = _objc_opt_respondsToSelector(local_e8,local_e0);
    //           op = local_e0;
    //           self = local_e8;
    //           if ((uVar1 & 1) != 0) {
    //             uVar3 = _AFXExtDrainJS();
    //             _objc_msgSend(self,op,uVar3,&___block_literal_global_70);
    //             (*(code *)PTR__objc_release_00124188)(uVar3);
    //           }
    //           local_188 = local_188 + 1;
    //         } while (local_188 < local_180);
    //         local_180 = objc_stub::countByEnumeratingWithState_objects_count_
    //                               (IVar2,auStack_128,auStack_a8,0x10);
    //         local_188 = 0;
    //       } while (local_180 != 0);
    //     }
    //     (*(code *)PTR__objc_release_00124188)(IVar2);
    //     local_d4 = 0;
    //   }
    //   local_d0 = 0;
    //   local_c8 = 0;
    //   local_c0 = 0;
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    (void)a1;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)runAllRegisteredModules {
    // AFP33 L2 | addr 0xdab0c | AntForestExtModules -[runAllRegisteredModules]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/runAllRegisteredModules.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // void AntForestExtModules::runAllRegisteredModules(ID param_1,SEL param_2)
    //
    // {
    //   ID IVar1;
    //   ID IVar2;
    //   long lVar3;
    //   ulong local_138;
    //   ulong local_130;
    //   undefined1 auStack_108 [8];
    //   long local_100;
    //   long *local_f8;
    //   undefined8 local_c8;
    //   long local_c0;
    //   SEL local_b8;
    //   ID local_b0;
    //   undefined1 auStack_a8 [128];
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   local_c0 = 0;
    //   local_b8 = param_2;
    //   local_b0 = param_1;
    //   _memset(auStack_108,0,0x40);
    //   IVar1 = _AFXExtOrder();
    //   local_130 = objc_stub::countByEnumeratingWithState_objects_count_
    //                         (IVar1,auStack_108,auStack_a8,0x10);
    //   if (local_130 != 0) {
    //     lVar3 = *local_f8;
    //     local_138 = 0;
    //     do {
    //       do {
    //         if (*local_f8 - lVar3 != 0) {
    //           _objc_enumerationMutation(*local_f8 - lVar3,IVar1);
    //         }
    //         local_c8 = *(undefined8 *)(local_100 + local_138 * 8);
    //         IVar2 = objc_stub::hasBridgeForModule_(local_b0,local_c8);
    //         if ((IVar2 & 1) != 0) {
    //           objc_stub::runModule_(local_b0,local_c8);
    //           local_c0 = local_c0 + 1;
    //         }
    //         local_138 = local_138 + 1;
    //       } while (local_138 < local_130);
    //       local_130 = objc_stub::countByEnumeratingWithState_objects_count_
    //                             (IVar1,auStack_108,auStack_a8,0x10);
    //       local_138 = 0;
    //     } while (local_130 != 0);
    //   }
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    //   IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_ibU_);
    //   AntForestManager::recordStage_(IVar1,IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar2);
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //   }
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)statusSummary {
    // AFP33 L2 | addr 0xdad2c | AntForestExtModules -[statusSummary]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/statusSummary.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
    //    _objc_retain_fixup */
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::statusSummary(ID param_1,SEL param_2)
    //
    // {
    //   ID self;
    //   ID IVar1;
    //   ID IVar2;
    //   long lVar3;
    //   ulong local_148;
    //   ulong local_140;
    //   undefined1 auStack_108 [8];
    //   long local_100;
    //   long *local_f8;
    //   ID local_c8;
    //   ID local_c0;
    //   SEL local_b8;
    //   ID local_b0;
    //   undefined1 auStack_a8 [128];
    //   long local_28;
    //
    //   local_28 = *(long *)PTR____stack_chk_guard_00124230;
    //   local_b8 = param_2;
    //   local_b0 = param_1;
    //   local_c0 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
    //   _memset(auStack_108,0,0x40);
    //   IVar1 = _AFXExtOrder();
    //   local_140 = objc_stub::countByEnumeratingWithState_objects_count_
    //                         (IVar1,auStack_108,auStack_a8,0x10);
    //   if (local_140 != 0) {
    //     lVar3 = *local_f8;
    //     local_148 = 0;
    //     do {
    //       do {
    //         if (*local_f8 - lVar3 != 0) {
    //           _objc_enumerationMutation(*local_f8 - lVar3,IVar1);
    //         }
    //         local_c8 = *(ID *)(local_100 + local_148 * 8);
    //         titleForModule_((ID)PTR_AntForestExtModules_001418a8,local_c8);
    //         objc_stub::enabledForModule_(local_b0,local_c8);
    //         objc_stub::hasBridgeForModule_(local_b0,local_c8);
    //         self = local_c0;
    //         IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_______);
    //         objc_stub::addObject_(self);
    //         (*(code *)PTR__objc_release_00124188)(IVar2);
    //         local_148 = local_148 + 1;
    //       } while (local_148 < local_140);
    //       local_140 = objc_stub::countByEnumeratingWithState_objects_count_
    //                             (IVar1,auStack_108,auStack_a8,0x10);
    //       local_148 = 0;
    //     } while (local_140 != 0);
    //   }
    //   (*(code *)PTR__objc_release_00124188)(IVar1);
    //   IVar1 = objc_stub::componentsJoinedByString_(local_c0,&cf__);
    //   local_c0 = 0;
    //   if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
    //                     /* WARNING: Subroutine does not return */
    //     ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
    //   }
    //   return IVar1;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)bridges {
    // AFP33 L1 | addr 0xdafe0 | AntForestExtModules -[bridges]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/bridges.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::bridges(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x10);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _iv_0x10;
}

- (void)setBridges:(id)a0 {
    // AFP33 L1 | addr 0xdaffc | AntForestExtModules -[setBridges:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/setBridges_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestExtModules::setBridges_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x10) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _iv_0x10 = a0;
}

- (id)urls {
    // AFP33 L1 | addr 0xdb030 | AntForestExtModules -[urls]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/urls.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::urls(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x18);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _iv_0x18;
}

- (void)setUrls:(id)a0 {
    // AFP33 L1 | addr 0xdb04c | AntForestExtModules -[setUrls:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/setUrls_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestExtModules::setUrls_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x18) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _iv_0x18 = a0;
}

- (id)lastRun {
    // AFP33 L1 | addr 0xdb080 | AntForestExtModules -[lastRun]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/lastRun.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::lastRun(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x20);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _iv_0x20;
}

- (void)setLastRun:(id)a0 {
    // AFP33 L1 | addr 0xdb09c | AntForestExtModules -[setLastRun:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/setLastRun_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestExtModules::setLastRun_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x20) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _iv_0x20 = a0;
}

- (id)daily {
    // AFP33 L1 | addr 0xdb0d0 | AntForestExtModules -[daily]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/daily.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::daily(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x28);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _iv_0x28;
}

- (void)setDaily:(id)a0 {
    // AFP33 L1 | addr 0xdb0ec | AntForestExtModules -[setDaily:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/setDaily_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestExtModules::setDaily_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x28) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _iv_0x28 = a0;
}

- (id)blindTrigger {
    // AFP33 L1 | addr 0xdb120 | AntForestExtModules -[blindTrigger]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/blindTrigger.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // bool AntForestExtModules::blindTrigger(ID param_1,SEL param_2)
    //
    // {
    //   return *(byte *)(param_1 + 8) & 1;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setBlindTrigger:(id)a0 {
    // AFP33 L1 | addr 0xdb140 | AntForestExtModules -[setBlindTrigger:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/setBlindTrigger_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x14 bytes */
    //
    // void AntForestExtModules::setBlindTrigger_(ID param_1,SEL param_2,bool param_3)
    //
    // {
    //   *(byte *)(param_1 + 8) = (byte)param_3 & 1;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

@end
