
/* WARNING: Function: _objc_loadWeakRetained replaced with injection: _objc_load_fixup */

void ___44__AntForestManager_ensureMaturedBubbleTimer__block_invoke_3(long param_1)

{
  ID self;
  
  self = *(ID *)(param_1 + 0x20);
  objc_stub::collectMaturedWaitingBubbles(self);
  (*(code *)PTR__objc_release_00124188)(self);
  return;
}

