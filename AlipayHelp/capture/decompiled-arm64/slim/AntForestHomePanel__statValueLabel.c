ID AntForestHomePanel::statValueLabel(ID param_1,SEL param_2)
{
  IVar1 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
  IVar2 = UIFont::systemFontOfSize_weight_
                    ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x403a000000000000,
  UILabel::setFont_(IVar1);
  IVar2 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  UILabel::setTextColor_(IVar1);
  UILabel::setTranslatesAutoresizingMaskIntoConstraints_(IVar1,0);
  return IVar1;
}