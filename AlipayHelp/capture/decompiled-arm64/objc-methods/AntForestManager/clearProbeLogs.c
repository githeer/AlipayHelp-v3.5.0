
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::clearProbeLogs(ID param_1,SEL param_2)

{
  undefined8 uVar1;
  dispatch_queue_t pdVar2;
  
  uVar1 = (*(code *)PTR__objc_retain_00124190)(_patrolProbeLogs);
  _objc_sync_enter();
  objc_stub::removeAllObjects(_patrolProbeLogs);
  _objc_sync_exit(uVar1);
  (*(code *)PTR__objc_release_00124188)(uVar1);
  pdVar2 = _dispatch_get_global_queue(-0x8000,0);
  _dispatch_async(pdVar2,&___block_literal_global_414);
  (*(code *)PTR__objc_release_00124188)(pdVar2);
  return;
}

