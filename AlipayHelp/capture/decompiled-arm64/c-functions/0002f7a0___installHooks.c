
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_unsafeClaimAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

void _installHooks(void)

{
  undefined *puVar1;
  byte bVar2;
  int iVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  ID IVar8;
  ID IVar9;
  dispatch_time_t dVar10;
  long lVar11;
  void *pvVar12;
  long local_140;
  int local_84;
  
  uVar4 = _objc_autoreleasePoolPush();
  uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSProcessInfo_00141858);
  _objc_sync_enter();
  uVar6 = _objc_opt_class(PTR__OBJC_CLASS___NSProcessInfo_00141858);
  uVar7 = _sel_registerName("antforestPortHooksInstalled");
  bVar2 = _class_addMethod(uVar6,uVar7,_portInstallMarker,"v@:");
  _objc_sync_exit(uVar5);
  (*(code *)PTR__objc_release_00124188)(uVar5);
  if ((bVar2 & 1) != 0) {
    _initializeManager();
    IVar8 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
    NSDateFormatter::setDateFormat_(IVar8,&cf_MM_ddHH_mm_ss);
    IVar9 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDateFormatter::stringFromDate_(IVar8);
    (*(code *)PTR__objc_release_00124188)(IVar9);
    IVar8 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    IVar9 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__);
    AntForestManager::recordStage_(IVar8,IVar9);
    (*(code *)PTR__objc_release_00124188)(IVar9);
    (*(code *)PTR__objc_release_00124188)(IVar8);
    IVar8 = NSNotificationCenter::defaultCenter((ID)PTR__OBJC_CLASS___NSNotificationCenter_001417a8)
    ;
    uVar5 = *(undefined8 *)PTR__UIApplicationDidBecomeActiveNotification_00124040;
    IVar9 = NSOperationQueue::mainQueue((ID)PTR__OBJC_CLASS___NSOperationQueue_00141860);
    NSNotificationCenter::addObserverForName_object_queue_usingBlock_
              (IVar8,uVar5,0,IVar9,&___block_literal_global_1743);
    (*(code *)PTR__objc_release_00124188)(IVar9);
    (*(code *)PTR__objc_release_00124188)(IVar8);
    IVar8 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
    AFStepSimulator::installAvailableHooks(IVar8);
    (*(code *)PTR__objc_release_00124188)(IVar8);
    dVar10 = _dispatch_time(0,3000000000);
    puVar1 = PTR___dispatch_main_q_00124240;
    _dispatch_after(dVar10,PTR___dispatch_main_q_00124240,&___block_literal_global_1744);
    (*(code *)PTR__objc_release_00124188)(puVar1);
    lVar11 = _NSClassFromString(&cf_H5WebViewController);
    if (lVar11 != 0) {
      _class_addMethod(lVar11,PTR_s_antforestHandlePan__00141630,_handleButtonPan,"v@:@");
      _hookMethod(lVar11,PTR_s_viewDidLoad_001414b8,_portViewDidLoad,&_originalViewDidLoad);
      _hookMethod(lVar11,PTR_s_viewDidAppear__00141638,_portViewDidAppear,&_originalViewDidAppear);
    }
    lVar11 = _NSClassFromString(&cf_DTViewController);
    if (lVar11 != 0) {
      _class_addMethod(lVar11,PTR_s_antforestHandlePan__00141630,_handleButtonPan,"v@:@");
      _hookMethod(lVar11,PTR_s_viewDidAppear__00141638,_portDTViewDidAppear,
                  &_originalDTViewDidAppear);
    }
    lVar11 = _NSClassFromString(&cf_PSDJsBridge);
    local_140 = _NSClassFromString(&cf_RVKJsBridge);
    if (lVar11 != 0) {
      local_140 = lVar11;
    }
    if (local_140 != 0) {
      _hookMethod(local_140,PTR_s_transformResponseData__00141640,_portTransformResponseData,
                  &_originalTransformResponseData);
      _hookMethod(local_140,PTR_s_updateBridgeReadyStatus__00141648,_portUpdateBridgeReadyStatus,
                  &_originalUpdateBridgeReadyStatus);
      _hookMethod(local_140,PTR_s__doFlushMessageQueue_url__0013f460,_portDoFlushMessageQueue,
                  &_originalDoFlushMessageQueue);
    }
    iVar3 = _objc_getClassList(0,0);
    if ((0 < iVar3) && (pvVar12 = _malloc((long)iVar3 * 8), pvVar12 != (void *)0x0)) {
      iVar3 = _objc_getClassList(pvVar12,iVar3);
      for (local_84 = 0; local_84 < iVar3; local_84 = local_84 + 1) {
        _hookRPCProbeMethod(*(undefined8 *)((long)pvVar12 + (long)local_84 * 8));
      }
      _free(pvVar12);
    }
    _NSLog(&cf__AntForestPort_Bridgeandcontrollershookedsafely_);
  }
  _objc_autoreleasePoolPop(uVar4);
  return;
}

