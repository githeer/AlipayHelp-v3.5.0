
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___34__AntForestManager_clearProbeLogs__block_invoke(void)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = _NSSearchPathForDirectoriesInDomains(9,1,1);
  IVar2 = objc_stub::firstObject(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = objc_stub::stringByAppendingPathComponent_(IVar2,&cf_AntForestPatrolProbe_log);
  IVar2 = NSFileManager::defaultManager((ID)PTR__OBJC_CLASS___NSFileManager_001418f8);
  NSFileManager::removeItemAtPath_error_(IVar2,IVar1,0);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  return;
}

