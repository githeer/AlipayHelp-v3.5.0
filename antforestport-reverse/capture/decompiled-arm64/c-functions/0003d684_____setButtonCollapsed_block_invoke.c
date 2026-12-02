
void ___setButtonCollapsed_block_invoke(long param_1)

{
  ID self;
  undefined8 uVar1;
  undefined1 auStack_80 [48];
  undefined1 auStack_50 [48];
  long local_20;
  long local_18;
  
  local_20 = param_1;
  local_18 = param_1;
  if ((*(byte *)(param_1 + 0x40) & 1) == 0) {
    _memcpy(auStack_50,PTR__CGAffineTransformIdentity_00124090,0x30);
  }
  else {
    _CGAffineTransformMakeScale
              (auStack_50,*(undefined8 *)(param_1 + 0x28),*(undefined8 *)(param_1 + 0x28));
  }
  self = *(ID *)(param_1 + 0x20);
  _memcpy(auStack_80,auStack_50,0x30);
  objc_stub::setTransform_(self,auStack_80);
  uVar1 = DAT_000ec3a8;
  if ((*(byte *)(param_1 + 0x40) & 1) == 0) {
    uVar1 = 0x3ff0000000000000;
  }
  objc_stub::setAlpha_(*(ID *)(param_1 + 0x20),uVar1);
  objc_stub::setCenter_
            (*(ID *)(param_1 + 0x20),*(undefined8 *)(param_1 + 0x30),*(undefined8 *)(param_1 + 0x38)
            );
  return;
}

