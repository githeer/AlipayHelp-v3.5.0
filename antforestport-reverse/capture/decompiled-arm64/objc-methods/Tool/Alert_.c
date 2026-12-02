
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x18 bytes */

void Tool::Alert_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  
  IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIAlertView_00141970);
  IVar1 = UIAlertView::initWithTitle_message_delegate_cancelButtonTitle_otherButtonTitles_
                    (IVar1,param_3,0,param_1,&cf_Ok);
  UIAlertView::show(IVar1);
  return;
}

