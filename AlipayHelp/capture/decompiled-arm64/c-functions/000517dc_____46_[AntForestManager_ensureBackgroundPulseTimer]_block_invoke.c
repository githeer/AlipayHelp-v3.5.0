
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */

void ___46__AntForestManager_ensureBackgroundPulseTimer__block_invoke(long param_1)

{
  dispatch_object_t dVar1;
  dispatch_object_t dVar2;
  dispatch_time_t start;
  undefined *local_58;
  undefined4 local_50;
  undefined4 local_4c;
  code *local_48;
  undefined *local_40;
  undefined1 auStack_38 [8];
  undefined1 auStack_30 [8];
  dispatch_queue_t local_28;
  long local_20;
  long local_18;
  
  local_20 = param_1;
  local_18 = param_1;
  local_28 = _dispatch_queue_create("com.antforest.backgroundPulse",(dispatch_queue_attr_t)0x0);
  dVar2._os_obj =
       (_os_object_s *)
       _dispatch_source_create
                 ((dispatch_source_type_t)PTR___dispatch_source_type_timer_00124248,0,0,local_28);
  dVar1._os_obj = _sBackgroundPulseTimer._os_obj;
  _sBackgroundPulseTimer._os_obj = (_os_object_s *)dVar2;
  (*(code *)PTR__objc_release_00124188)(dVar1._os_obj);
  dVar1._os_obj = _sBackgroundPulseTimer._os_obj;
  start = _dispatch_time(0,0);
  _dispatch_source_set_timer((dispatch_source_t)dVar1._os_obj,start,5000000000,100000000);
  _objc_initWeak(auStack_30,*(undefined8 *)(param_1 + 0x20));
  dVar1 = _sBackgroundPulseTimer;
  local_58 = PTR___NSConcreteStackBlock_00124210;
  local_50 = 0xc2000000;
  local_4c = 0;
  local_48 = ___46__AntForestManager_ensureBackgroundPulseTimer__block_invoke_2;
  local_40 = &___block_descriptor_40_e8_32w_e5_v8__0l;
  _objc_copyWeak(auStack_38,auStack_30);
  _dispatch_source_set_event_handler(dVar1._os_obj,&local_58);
  _dispatch_resume(_sBackgroundPulseTimer);
  _objc_destroyWeak(auStack_38);
  _objc_destroyWeak(auStack_30);
  return;
}

