
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___addLogButton_block_invoke(long param_1)

{
  ulong uVar1;
  
  uVar1 = _buttonIsCollapsed(*(undefined8 *)(param_1 + 0x20));
  if ((uVar1 & 1) == 0) {
    _showLogPanel(*(undefined8 *)(param_1 + 0x20));
  }
  else {
    _expandButton(*(undefined8 *)(param_1 + 0x20));
    _scheduleButtonCollapse(*(undefined8 *)(param_1 + 0x20));
  }
  return;
}

