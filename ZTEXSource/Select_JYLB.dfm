object FrmSelectJYLB: TFrmSelectJYLB
  Left = 216
  Top = 133
  BorderStyle = bsDialog
  Caption = #32463#33829#31867#21035
  ClientHeight = 245
  ClientWidth = 324
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object chkboxJYLB: TCheckListBox
    Left = 8
    Top = 9
    Width = 225
    Height = 224
    ItemHeight = 12
    TabOrder = 0
  end
  object BtnOk: TBitBtn
    Left = 240
    Top = 9
    Width = 75
    Height = 25
    TabOrder = 1
    Kind = bkOK
  end
  object BtnCancel: TBitBtn
    Left = 240
    Top = 51
    Width = 75
    Height = 25
    TabOrder = 2
    Kind = bkCancel
  end
  object adqtemp: TADOQuery
    Connection = SvData.ADOC
    Parameters = <>
    SQL.Strings = (
      'Select Distinct '#37096#38376#21517#31216' from '#37096#38376#34920' order by '#37096#38376#21517#31216)
    Left = 264
    Top = 120
  end
end
