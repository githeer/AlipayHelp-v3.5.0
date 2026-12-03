
undefined1 _hookMethod(long param_1,long param_2,long param_3,long *param_4)

{
  long lVar1;
  long lVar2;
  undefined1 local_11;
  
  if (((param_1 == 0) || (param_2 == 0)) || (param_3 == 0)) {
    local_11 = 0;
  }
  else {
    lVar1 = _class_getInstanceMethod(param_1,param_2);
    if (lVar1 == 0) {
      local_11 = 0;
    }
    else {
      lVar2 = _method_getImplementation(lVar1);
      if (lVar2 - param_3 == 0) {
        local_11 = 0;
      }
      else {
        lVar1 = _method_setImplementation(lVar2 - param_3,lVar1,param_3);
        if ((param_4 != (long *)0x0) && (*param_4 == 0)) {
          *param_4 = lVar1;
        }
        local_11 = 1;
      }
    }
  }
  return local_11;
}

