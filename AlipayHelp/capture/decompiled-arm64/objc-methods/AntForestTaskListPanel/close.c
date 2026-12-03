
/* Function Stack Size: 0x10 bytes */

int AntForestTaskListPanel::close(int param_1)

{
  ID IVar1;
  
  IVar1 = objc_stub::dismissViewControllerAnimated_completion_((ulong)(uint)param_1,1,0);
  return (int)IVar1;
}

