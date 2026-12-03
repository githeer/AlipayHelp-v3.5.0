
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _handleButtonPan(undefined1 param_1 [16],double param_2,undefined1 param_3 [16],double param_4,
                     undefined8 param_5,undefined8 param_6,ID param_7)

{
  bool bVar1;
  ID self;
  ID IVar2;
  ulong uVar3;
  ID IVar4;
  double extraout_d0;
  double extraout_d0_00;
  double extraout_d0_01;
  double dVar5;
  double dVar6;
  double local_1d0;
  double local_1c8;
  double local_1c0;
  double local_1b8;
  
  self = objc_stub::view(param_7);
  IVar2 = objc_stub::superview(self);
  if (IVar2 == 0) {
    return;
  }
  objc_stub::translationInView_(param_7,IVar2);
  uVar3 = _buttonIsCollapsed(self);
  if ((uVar3 & 1) != 0) {
    uVar3 = _buttonIsOnLeft(self);
    if ((uVar3 & 1) == 0) {
      bVar1 = extraout_d0 < -10.0;
    }
    else {
      bVar1 = 10.0 < extraout_d0;
    }
    if (!bVar1) {
      IVar2 = objc_stub::state(param_7);
      if ((IVar2 - 3 == 0) || (IVar2 = objc_stub::state(param_7,IVar2 - 3), IVar2 == 4)) {
        _scheduleButtonCollapse(0,self);
        return;
      }
      return;
    }
    _expandButton(self);
    objc_stub::setTranslation_inView_
              (param_7,*(undefined8 *)PTR__CGPointZero_001240a0,
               *(undefined8 *)(PTR__CGPointZero_001240a0 + 8),IVar2);
    return;
  }
  IVar4 = objc_stub::state(param_7);
  if (IVar4 == 1) {
    _expandButton(0,self);
  }
  IVar4 = objc_stub::state(param_7);
  if (IVar4 - 2 != 0) {
    IVar4 = objc_stub::state(param_7,IVar4 - 2);
    if ((IVar4 - 3 != 0) && (IVar4 = objc_stub::state(param_7,IVar4 - 3), IVar4 != 4))
    goto LAB_00031810;
  }
  objc_stub::center(self,0);
  local_1c8 = extraout_d0;
  objc_stub::center(self);
  local_1c8 = local_1c8 + param_2;
  local_1b8 = (double)_CGPointMake(extraout_d0_00 + extraout_d0);
  dVar5 = local_1c8;
  objc_stub::safeAreaInsets(IVar2);
  if (local_1b8 < dVar5 + 24.0) {
    local_1b8 = dVar5 + 24.0;
  }
  dVar5 = param_2;
  dVar6 = param_4;
  objc_stub::bounds(IVar2);
  local_1c0 = (dVar5 - param_4) - 24.0;
  if (local_1b8 < local_1c0) {
    local_1c0 = local_1b8;
  }
  if (local_1c8 < extraout_d0_01 + 24.0) {
    local_1c8 = extraout_d0_01 + 24.0;
  }
  objc_stub::bounds(IVar2);
  local_1d0 = (dVar6 - param_2) - 24.0;
  if (local_1c8 < local_1d0) {
    local_1d0 = local_1c8;
  }
  objc_stub::setCenter_(self,local_1c0,local_1d0);
  objc_stub::setTranslation_inView_
            (param_7,*(undefined8 *)PTR__CGPointZero_001240a0,
             *(undefined8 *)(PTR__CGPointZero_001240a0 + 8),IVar2);
LAB_00031810:
  IVar2 = objc_stub::state(param_7);
  if ((IVar2 - 3 == 0) || (IVar2 = objc_stub::state(param_7,IVar2 - 3), IVar2 == 4)) {
    _dockButton(0,self);
  }
  return;
}

