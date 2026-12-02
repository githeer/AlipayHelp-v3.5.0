
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x28 bytes */

void AntForestManager::webView_decidePolicyForNavigationAction_decisionHandler_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5,undefined4 param_6)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = objc_stub::request(param_4);
  IVar2 = objc_stub::URL(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = objc_stub::scheme(IVar2);
  IVar2 = objc_stub::lowercaseString(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = objc_stub::isEqualToString_(IVar2,&cf_http);
  if (((IVar1 & 1) == 0) && (IVar1 = objc_stub::isEqualToString_(IVar2,&cf_https), (IVar1 & 1) == 0)
     ) {
    (**(code **)(param_5 + 0x10))(param_5,0);
  }
  else {
    (**(code **)(param_5 + 0x10))(param_5,1);
  }
  return;
}

