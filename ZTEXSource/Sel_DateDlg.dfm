object FrmSelDate: TFrmSelDate
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #36873#25321#26085#26399
  ClientHeight = 157
  ClientWidth = 320
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object AutoGrpBox1: TAutoGrpBox
    Left = 19
    Top = 24
    Width = 281
    Height = 81
    Caption = #36873#25321#26085#26399
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 34
      Width = 28
      Height = 13
      Caption = #26085#26399':'
    end
    object cxDateEdit1: TcxDateEdit
      Left = 56
      Top = 32
      TabOrder = 0
      Width = 201
    end
  end
  object btnOK: TBitBtn
    Left = 19
    Top = 116
    Width = 97
    Height = 33
    Caption = #30830#35748'(&O)'
    TabOrder = 1
    Kind = bkOK
  end
  object BitBtn1: TBitBtn
    Left = 203
    Top = 116
    Width = 97
    Height = 33
    Caption = #21462#28040'(&X)'
    TabOrder = 2
    Kind = bkCancel
  end
end
