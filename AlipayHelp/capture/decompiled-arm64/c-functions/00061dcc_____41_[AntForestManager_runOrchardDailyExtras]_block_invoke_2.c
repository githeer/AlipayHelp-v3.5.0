
/* WARNING: Function: _objc_loadWeakRetained replaced with injection: _objc_load_fixup */

void ___41__AntForestManager_runOrchardDailyExtras__block_invoke_2(long param_1)

{
  ID self;
  
  self = *(ID *)(param_1 + 0x20);
  objc_stub::spreadOrchardManureIfPossible(self);
  (*(code *)PTR__objc_release_00124188)(self);
  return;
}

