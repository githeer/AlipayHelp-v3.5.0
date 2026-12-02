
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined1 _isStrictPkOperationName(ID param_1)

{
  ID IVar1;
  ID IVar2;
  undefined1 local_11;
  
  IVar1 = objc_stub::length(param_1);
  if (IVar1 == 0) {
    local_11 = 0;
  }
  else {
    IVar1 = objc_stub::lowercaseString(param_1);
    IVar2 = objc_stub::containsString_(IVar1,&cf_energychallenge);
    if ((((((IVar2 & 1) == 0) &&
          (IVar2 = objc_stub::containsString_(IVar1,&cf_challengerank), (IVar2 & 1) == 0)) &&
         (IVar2 = objc_stub::containsString_(IVar1,&cf_pvphome), (IVar2 & 1) == 0)) &&
        ((IVar2 = objc_stub::containsString_(IVar1,&cf_energypvp), (IVar2 & 1) == 0 &&
         (IVar2 = objc_stub::containsString_(IVar1,&cf_matchpvp), (IVar2 & 1) == 0)))) &&
       (IVar2 = objc_stub::containsString_(IVar1,&cf_filluserrobflag), (IVar2 & 1) == 0)) {
      IVar2 = objc_stub::hasSuffix_(IVar1,&cf__pk);
      if ((((IVar2 & 1) == 0) &&
          (IVar2 = objc_stub::containsString_(IVar1,&cf__pk_), (IVar2 & 1) == 0)) &&
         (IVar1 = objc_stub::containsString_(IVar1,&cf_pkhome), (IVar1 & 1) == 0)) {
        local_11 = 0;
      }
      else {
        local_11 = 1;
      }
    }
    else {
      local_11 = 1;
    }
  }
  return local_11;
}

