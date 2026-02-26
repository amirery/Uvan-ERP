inherited FrmAutoFX: TFrmAutoFX
  BorderStyle = bsDialog
  Caption = #33258#21160#20998#31665
  ClientHeight = 234
  ClientWidth = 354
  Font.Height = -19
  Font.Name = #24494#36719#38597#40657
  OnShow = FormShow
  ExplicitWidth = 360
  ExplicitHeight = 263
  PixelsPerInch = 96
  TextHeight = 25
  object AutoGrpBox1: TAutoGrpBox [0]
    Left = 0
    Top = 0
    Width = 354
    Height = 156
    Align = alClient
    Caption = #20998#31665#37197#32622
    TabOrder = 0
    object Label1: TLabel
      Left = 21
      Top = 48
      Width = 171
      Height = 25
      Caption = #25152#26377#20135#21697#22343#34913#20998#31665#33267
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 268
      Top = 48
      Width = 57
      Height = 25
      Caption = #20010#20179#24211
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object CKNumBox: TcxSpinEdit
      Left = 197
      Top = 46
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taBottomJustify
      Properties.MaxValue = 9.000000000000000000
      Properties.MinValue = 1.000000000000000000
      TabOrder = 0
      Value = 5
      Width = 65
    end
    object chkShow: TCheckBox
      Left = 40
      Top = 108
      Width = 273
      Height = 17
      Caption = #33258#21160#20998#31665#32467#26463#21518#26174#31034#32467#26524#25991#20214
      TabOrder = 1
      OnClick = chkShowClick
    end
  end
  object AutoPanel1: TAutoPanel [1]
    Left = 0
    Top = 173
    Width = 354
    Height = 61
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    object FxBtn: TBitBtn
      Left = 40
      Top = 10
      Width = 121
      Height = 41
      Caption = #24320#22987#20998#31665
      TabOrder = 0
      OnClick = FxBtnClick
    end
    object exitBtn: TBitBtn
      Left = 195
      Top = 10
      Width = 121
      Height = 41
      Caption = #36864#20986'(&X)'
      TabOrder = 1
      OnClick = exitBtnClick
    end
  end
  object ProgressBar1: TProgressBar [2]
    Left = 0
    Top = 156
    Width = 354
    Height = 17
    Align = alBottom
    TabOrder = 2
  end
  inherited ClassTimer: TTimer
    Enabled = False
    Left = 32
    Top = 32
  end
end
