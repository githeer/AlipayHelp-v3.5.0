ID AntForestExtModules::titleForModule_(ID param_1,SEL param_2,ID param_3)
{
  IVar1 = _AFXExtMeta();
  if (param_3 == 0) {
    local_48 = &cf___;
  }
  else {
    local_48 = (cfstringStruct *)param_3;
  }
  IVar2 = objc_stub::objectForKeyedSubscript_(IVar1,local_48);
  IVar1 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_title);
  if (IVar1 == 0) {
    local_60 = param_3;
  }
  else {
    local_60 = IVar1;
  }
  return IVar2;
}