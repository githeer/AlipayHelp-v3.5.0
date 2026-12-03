
/* Function Stack Size: 0x14 bytes */

void AntForestWaterPanel::viewWillAppear_(ID param_1,SEL param_2,bool param_3)

{
  ID local_38;
  undefined *local_30;
  undefined1 local_21;
  SEL local_20;
  ID local_18;
  
  local_21 = (undefined1)param_3;
  local_30 = PTR_AntForestWaterPanel_001419b8;
  local_38 = param_1;
  local_20 = param_2;
  local_18 = param_1;
  UIViewController::viewWillAppear_
            ((ID)&local_38,PTR_s_viewWillAppear__00141508,(ulong)(param_3 & 1));
  objc_stub::reloadFriends(local_18);
  return;
}

