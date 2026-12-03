
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte ___36__AntForestWaterPanel_reloadFriends__block_invoke(long param_1,ID param_2)

{
  ID IVar1;
  ID IVar2;
  byte local_48;
  ID local_40;
  
  IVar1 = objc_stub::length(param_2);
  local_48 = 0;
  if (IVar1 != 0) {
    local_40 = objc_stub::myUserId(*(ID *)(param_1 + 0x20));
    IVar2 = objc_stub::isEqualToString_(param_2);
    local_48 = (byte)IVar2 ^ 1;
  }
  if (IVar1 != 0) {
    (*(code *)PTR__objc_release_00124188)(local_40);
  }
  return local_48 & 1;
}

