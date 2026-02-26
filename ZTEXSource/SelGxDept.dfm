object FrmSelGXDept: TFrmSelGXDept
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #36873#25321#25253#24037#37096#38376
  ClientHeight = 384
  ClientWidth = 410
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 14
  object pnl1: TPanel
    Left = 0
    Top = 336
    Width = 410
    Height = 48
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    object chk1: TCheckBox
      Left = 16
      Top = 16
      Width = 49
      Height = 17
      Cursor = crHandPoint
      Caption = #20840#36873' '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsUnderline]
      ParentFont = False
      TabOrder = 2
      OnClick = chk1Click
    end
    object btn1: TButton
      Left = 168
      Top = 12
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #30830#35748'(&O)'
      TabOrder = 1
      OnClick = btn1Click
    end
    object btn2: TButton
      Left = 288
      Top = 11
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #21462#28040'(&X)'
      TabOrder = 0
      OnClick = btn2Click
    end
  end
  object ListBox1: TcxCheckListBox
    Left = 0
    Top = 0
    Width = 410
    Height = 336
    Align = alClient
    Items = <>
    TabOrder = 0
    OnDblClick = ListBox1DblClick
  end
  object tmrOpen: TTimer
    Interval = 300
    OnTimer = tmrOpenTimer
    Left = 88
    Top = 64
  end
end
