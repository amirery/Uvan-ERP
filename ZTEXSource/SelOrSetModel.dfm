object FrmSelSetModel: TFrmSelSetModel
  Left = 166
  Top = 115
  Caption = #36873#25321#25110#35774#32622#21512#21516#27169#26495
  ClientHeight = 340
  ClientWidth = 497
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter
    Left = 151
    Top = 0
    Height = 301
    ExplicitHeight = 304
  end
  object btmPnl: TAutoPanel
    Left = 0
    Top = 301
    Width = 497
    Height = 39
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 2
    ExplicitTop = 304
    object EditBtn: TSpeedButton
      Left = 10
      Top = 8
      Width = 52
      Height = 22
      Cursor = crHandPoint
      Hint = #32534#36753#29366#24577
      AllowAllUp = True
      GroupIndex = 1
      Caption = #32534#36753'(&E)'
      ParentShowHint = False
      ShowHint = True
      OnClick = EditBtnClick
    end
    object addBtn: TSpeedButton
      Left = 66
      Top = 8
      Width = 52
      Height = 22
      Cursor = crHandPoint
      Caption = #22686#21152'(&N)'
      Visible = False
      OnClick = addBtnClick
    end
    object DelBtn: TSpeedButton
      Left = 122
      Top = 8
      Width = 52
      Height = 22
      Cursor = crHandPoint
      Caption = #21024#38500'(&D)'
      Visible = False
      OnClick = DelBtnClick
    end
    object SaveBtn: TSpeedButton
      Left = 178
      Top = 8
      Width = 71
      Height = 22
      Cursor = crHandPoint
      Caption = #20445#23384'(&S)'
      Enabled = False
      Visible = False
      OnClick = SaveBtnClick
    end
    object Btn1: TBitBtn
      Left = 296
      Top = 7
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #36873#25321'(&O)'
      Default = True
      TabOrder = 0
      OnClick = Btn1Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object Btn2: TBitBtn
      Left = 392
      Top = 7
      Width = 75
      Height = 25
      Cursor = crHandPoint
      Caption = #21462#28040'(&X)'
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Mpnl: TAutoPanel
    Left = 154
    Top = 0
    Width = 343
    Height = 301
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitHeight = 304
    object AutoPanel1: TAutoPanel
      Left = 2
      Top = 2
      Width = 339
      Height = 50
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 0
      object Label1: TLabel
        Left = 224
        Top = 8
        Width = 30
        Height = 12
        Caption = #32534#30721':'
      end
      object Label2: TLabel
        Left = 8
        Top = 8
        Width = 54
        Height = 12
        Caption = #21512#21516#31867#22411':'
      end
      object Label3: TLabel
        Left = 8
        Top = 30
        Width = 54
        Height = 12
        Caption = #21512#21516#26631#39064':'
      end
      object lxBox: TcxDBTextEdit
        Left = 61
        Top = 5
        DataBinding.DataField = #21512#21516#31867#22411
        DataBinding.DataSource = FQTHTs
        Properties.OnValidate = lxBoxPropertiesValidate
        TabOrder = 0
        Width = 160
      end
      object BmBox: TcxDBTextEdit
        Left = 256
        Top = 5
        DataBinding.DataField = #32534#30721
        DataBinding.DataSource = FQTHTs
        TabOrder = 1
        Width = 79
      end
      object BTBox: TcxDBTextEdit
        Left = 61
        Top = 27
        DataBinding.DataField = #21512#21516#26631#39064
        DataBinding.DataSource = FQTHTs
        TabOrder = 2
        Width = 275
      end
    end
    object Editor: TDBRichEdit
      Left = 2
      Top = 52
      Width = 339
      Height = 250
      Align = alClient
      DataField = #21512#21516#27169#26495
      DataSource = FQTHTs
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      ScrollBars = ssVertical
      TabOrder = 1
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 151
    Height = 301
    Align = alLeft
    Caption = #21512#21516#31867#22411
    TabOrder = 0
    ExplicitHeight = 304
    object ListBox1: TListBox
      Left = 2
      Top = 14
      Width = 147
      Height = 288
      Align = alClient
      ItemHeight = 12
      TabOrder = 0
    end
  end
  object FQTHT: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = FQTHTAfterEdit
    OnNewRecord = FQTHTNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From F_'#20854#20182#21512#21516' Where ID=0')
    Left = 210
    Top = 104
  end
  object FQTHTs: TDataSource
    DataSet = FQTHT
    Left = 274
    Top = 104
  end
end
