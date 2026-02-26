inherited FrmSelSCEmp: TFrmSelSCEmp
  BorderStyle = bsDialog
  Caption = #36873#25321#21592#24037
  ClientHeight = 395
  ClientWidth = 350
  ExplicitWidth = 356
  ExplicitHeight = 423
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel [0]
    Left = 0
    Top = 354
    Width = 350
    Height = 41
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 0
    ExplicitLeft = 24
    ExplicitTop = 352
    ExplicitWidth = 185
    object Button1: TButton
      Left = 48
      Top = 8
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #30830#35748'(&O)'
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 216
      Top = 6
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #21462#28040'(&X)'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object chkListBox1: TCheckListBox [1]
    Left = 0
    Top = 0
    Width = 350
    Height = 354
    Align = alClient
    ItemHeight = 12
    TabOrder = 1
  end
  object OpenTimer: TTimer
    Interval = 400
    OnTimer = OpenTimerTimer
    Left = 56
    Top = 80
  end
end
