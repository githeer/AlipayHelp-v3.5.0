
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8
___36__AntForestWaterPanel_reloadFriends__block_invoke_375
          (long param_1,undefined8 param_2,undefined8 param_3)

{
  undefined8 uVar1;
  ID self;
  ID self_00;
  ID IVar2;
  ID self_01;
  ID self_02;
  ID IVar3;
  
  self = objc_stub::friendsRank(*(ID *)(param_1 + 0x20));
  self_00 = objc_stub::objectForKeyedSubscript_(self,param_2);
  IVar2 = objc_stub::integerValue(self_00);
  self_01 = objc_stub::friendsRank(*(ID *)(param_1 + 0x20));
  self_02 = objc_stub::objectForKeyedSubscript_(self_01,param_3);
  IVar3 = objc_stub::integerValue(self_02);
  uVar1 = 1;
  if ((long)IVar2 < (long)IVar3) {
    uVar1 = 0xffffffffffffffff;
  }
  (*(code *)PTR__objc_release_00124188)(self_02);
  (*(code *)PTR__objc_release_00124188)(self_01);
  (*(code *)PTR__objc_release_00124188)(self_00);
  (*(code *)PTR__objc_release_00124188)(self);
  return uVar1;
}

