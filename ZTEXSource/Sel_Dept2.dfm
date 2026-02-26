inherited FrmSelDept2: TFrmSelDept2
  BorderStyle = bsDialog
  Caption = #36873#25321#37096#38376'/'#32452#21035
  ClientHeight = 310
  ClientWidth = 335
  ExplicitWidth = 341
  ExplicitHeight = 338
  PixelsPerInch = 96
  TextHeight = 12
  object ListBox1: TcxCheckListBox [0]
    Left = 0
    Top = 0
    Width = 335
    Height = 269
    Align = alClient
    Items = <>
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 8
    ExplicitWidth = 289
    ExplicitHeight = 177
  end
  object AutoPanel1: TAutoPanel [1]
    Left = 0
    Top = 269
    Width = 335
    Height = 41
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitTop = 275
    object CheckBox1: TCheckBox
      Left = 8
      Top = 14
      Width = 49
      Height = 17
      Cursor = crHandPoint
      Caption = #20840#36873
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = CheckBox1Click
    end
    object Button1: TButton
      Left = 136
      Top = 8
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #30830#35748'(&O)'
      TabOrder = 1
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 248
      Top = 7
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #21462#28040'(&X)'
      TabOrder = 2
      OnClick = Button2Click
    end
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 80
    Top = 64
  end
end
