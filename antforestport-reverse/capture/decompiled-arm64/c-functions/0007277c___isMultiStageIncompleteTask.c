
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined1 _isMultiStageIncompleteTask(ID param_1,long param_2,long param_3)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  undefined8 extraout_x1;
  undefined8 extraout_x1_00;
  long lVar4;
  undefined1 local_51;
  
  lVar4 = param_3 + -1;
  if ((lVar4 == 0 || param_3 < 1) || (lVar4 = param_2 - param_3, param_3 <= param_2)) {
    IVar1 = objc_stub::length(param_1,lVar4);
    if (IVar1 == 0) {
      local_51 = 0;
    }
    else {
      if (_isMultiStageIncompleteTask_onceToken + 1 != 0) {
        _dispatch_once(_isMultiStageIncompleteTask_onceToken + 1,
                       &_isMultiStageIncompleteTask_onceToken,&___block_literal_global_3291);
      }
      IVar1 = _isMultiStageIncompleteTask_stageRegex;
      IVar2 = objc_stub::length(param_1);
      IVar1 = objc_stub::firstMatchInString_options_range_(IVar1,param_1,0,0,IVar2);
      if ((IVar1 != 0) && (IVar2 = objc_stub::numberOfRanges(IVar1), 2 < IVar2)) {
        IVar2 = objc_stub::rangeAtIndex_(IVar1,1);
        IVar2 = objc_stub::substringWithRange_(param_1,IVar2,extraout_x1);
        IVar3 = objc_stub::integerValue(IVar2);
        (*(code *)PTR__objc_release_00124188)(IVar2);
        IVar1 = objc_stub::rangeAtIndex_(IVar1,2);
        IVar1 = objc_stub::substringWithRange_(param_1,IVar1,extraout_x1_00);
        IVar2 = objc_stub::integerValue(IVar1);
        (*(code *)PTR__objc_release_00124188)(IVar1);
        if ((1 < (long)IVar2) && ((long)IVar3 < (long)IVar2)) {
          return 1;
        }
      }
      local_51 = 0;
    }
  }
  else {
    local_51 = 1;
  }
  return local_51;
}

