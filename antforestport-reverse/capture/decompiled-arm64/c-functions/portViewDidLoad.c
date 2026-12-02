
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _portViewDidLoad(ID param_1,undefined8 param_2)

{
  bool bVar1;
  undefined8 uVar2;
  ID IVar3;
  ulong uVar4;
  double dVar5;
  double extraout_d0;
  
  (*_originalViewDidLoad)(param_1,param_2);
  if (_portViewDidLoad_onceToken + 1 != 0) {
    _dispatch_once(_portViewDidLoad_onceToken + 1,&_portViewDidLoad_onceToken,
                   &___block_literal_global_1910);
  }
  uVar2 = _urlFromController(param_1);
  IVar3 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  dVar5 = AntForestManager::lastSilentTaskTransitTimestamp(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  bVar1 = false;
  if (0.0 < dVar5) {
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar3);
    bVar1 = extraout_d0 - dVar5 < 10.0;
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  if (((bVar1) && (uVar4 = _isSilentTransitTaskURL(uVar2), (uVar4 & 1) != 0)) &&
     (uVar4 = _objc_opt_respondsToSelector(param_1,PTR_s_view_00140eb0), (uVar4 & 1) != 0)) {
    IVar3 = objc_stub::view(param_1);
    objc_stub::setAlpha_(IVar3,DAT_000ec3a0);
    objc_stub::setHidden_(IVar3,1);
  }
  return;
}

