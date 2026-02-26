object FrmMoveRec: TFrmMoveRec
  Left = 245
  Top = 266
  BorderStyle = bsDialog
  Caption = #31227#21160#35760#24405
  ClientHeight = 92
  ClientWidth = 220
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 12
  object Label1: TLabel
    Left = 10
    Top = 10
    Width = 108
    Height = 12
    Caption = #24403#21069#25968#25454#35760#24405#20301#20110#31532
  end
  object LineLbl: TLabel
    Left = 120
    Top = 9
    Width = 19
    Height = 12
    Alignment = taCenter
    AutoSize = False
    Caption = '1'
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -12
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 141
    Top = 10
    Width = 12
    Height = 12
    Caption = #34892
  end
  object Label3: TLabel
    Left = 8
    Top = 32
    Width = 138
    Height = 12
    Caption = #35831#36755#20837#24744#35201#31227#21040#30340#34892#21495':'#31532
  end
  object Label4: TLabel
    Left = 203
    Top = 31
    Width = 12
    Height = 12
    Caption = #34892
  end
  object ToBox: TcxSpinEdit
    Left = 147
    Top = 27
    Properties.MaxValue = 9999.000000000000000000
    Properties.MinValue = 1.000000000000000000
    TabOrder = 0
    Value = 1
    Width = 54
  end
  object BitBtn1: TBitBtn
    Left = 16
    Top = 56
    Width = 71
    Height = 25
    Caption = #30830#35748'(&O)'
    TabOrder = 1
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 129
    Top = 56
    Width = 71
    Height = 25
    Caption = #21462#28040'(&X)'
    TabOrder = 2
    Kind = bkCancel
  end
end
