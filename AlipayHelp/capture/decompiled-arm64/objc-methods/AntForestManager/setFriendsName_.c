
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::setFriendsName_(ID param_1,SEL param_2,ID param_3)

{
  ID local_48;
  ID local_30;
  
  if (param_3 == 0) {
    local_48 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    local_30 = local_48;
  }
  else {
    local_48 = param_3;
  }
  *(ID *)(param_1 + 0x38) = local_48;
  if (param_3 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_30);
  }
  return;
}

