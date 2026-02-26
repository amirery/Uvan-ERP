inherited FrmTsbEdt: TFrmTsbEdt
  Caption = #36864#31246#34920#32534#36753
  ClientHeight = 460
  ClientWidth = 809
  ExplicitWidth = 825
  ExplicitHeight = 498
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 809
    ExplicitWidth = 809
    inherited Label1: TLabel
      Top = 11
      Width = 42
      Caption = #21457#31080#21495':'
      ExplicitTop = 11
      ExplicitWidth = 42
    end
    inherited TtlLbl: TcxLabel
      Caption = #36864#31246#34920#32534#36753
      Style.IsFontAssigned = True
      ExplicitWidth = 114
      ExplicitHeight = 21
    end
    inherited NoBox: TcxButtonEdit
      Properties.OnButtonClick = NoBoxPropertiesButtonClick
      ExplicitHeight = 21
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 388
    Width = 809
    ExplicitTop = 424
    ExplicitWidth = 809
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
  end
  object PnlMain: TAutoPanel [2]
    Left = 0
    Top = 35
    Width = 809
    Height = 353
    AutoChildHeight = True
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitHeight = 389
    object Label2: TLabel
      Left = 18
      Top = 17
      Width = 48
      Height = 12
      Caption = #30331#35760#26085#26399
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 221
      Top = 17
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label4: TLabel
      Left = 18
      Top = 95
      Width = 48
      Height = 12
      Caption = #25253#20851#21333#21495
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 421
      Top = 43
      Width = 48
      Height = 12
      Caption = #21457#31080#37329#39069
    end
    object Label6: TLabel
      Left = 616
      Top = 43
      Width = 48
      Height = 12
      Caption = #25253#20851#37329#39069
    end
    object Label7: TLabel
      Left = 221
      Top = 68
      Width = 48
      Height = 12
      Caption = #25253#20851#21697#21517
    end
    object Label8: TLabel
      Left = 18
      Top = 68
      Width = 48
      Height = 12
      Caption = #25253#20851#25968#37327
    end
    object Label9: TLabel
      Left = 221
      Top = 95
      Width = 48
      Height = 12
      Caption = #36864#31246#27604#20363
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 421
      Top = 95
      Width = 48
      Height = 12
      Caption = #36864#31246#37329#39069
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 621
      Top = 95
      Width = 48
      Height = 12
      Caption = #36864#31246#26085#26399
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 18
      Top = 122
      Width = 48
      Height = 12
      Caption = #25253#21333#26085#26399
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 221
      Top = 122
      Width = 48
      Height = 12
      Caption = #25253#21333#37329#39069
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 408
      Top = 16
      Width = 60
      Height = 12
      Caption = #23458#25143#35746#21333#21495
    end
    object Label15: TLabel
      Left = 616
      Top = 16
      Width = 48
      Height = 12
      Caption = #23458#25143#31616#31216
    end
    object Label16: TLabel
      Left = 18
      Top = 43
      Width = 48
      Height = 12
      Caption = #21457#31080#26085#26399
    end
    object Label17: TLabel
      Left = 221
      Top = 43
      Width = 48
      Height = 12
      Caption = #25152#23646#20154#21592
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 72
      Top = 14
      DataBinding.DataField = #30331#35760#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 121
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 272
      Top = 14
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsFP
      Properties.ReadOnly = True
      Style.Color = clMenuBar
      TabOrder = 3
      Width = 121
    end
    object cxDBCurrencyEdit1: TcxDBCurrencyEdit
      Left = 472
      Top = 40
      DataBinding.DataField = #21457#31080#37329#39069
      DataBinding.DataSource = dsFP
      Properties.DisplayFormat = '$,0.00;$-,0.00'
      Properties.ReadOnly = True
      Style.Color = clMenuBar
      TabOrder = 6
      Width = 121
    end
    object cxDBCurrencyEdit2: TcxDBCurrencyEdit
      Left = 670
      Top = 40
      DataBinding.DataField = #25253#20851#37329#39069
      DataBinding.DataSource = dsFP
      Properties.DisplayFormat = '$,0.00;$-,0.00'
      Properties.ReadOnly = True
      Style.Color = clMenuBar
      TabOrder = 7
      Width = 121
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 72
      Top = 92
      DataBinding.DataField = #25253#20851#21333#21495
      DataBinding.DataSource = dsMain
      TabOrder = 10
      Width = 121
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 272
      Top = 65
      DataBinding.DataField = #25253#20851#21697#21517
      DataBinding.DataSource = dsFP
      Properties.ReadOnly = True
      Style.Color = clMenuBar
      TabOrder = 9
      Width = 521
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 72
      Top = 65
      DataBinding.DataField = #25253#20851#25968#37327
      DataBinding.DataSource = dsFP
      Properties.ReadOnly = True
      Style.Color = clMenuBar
      TabOrder = 8
      Width = 121
    end
    object cxDBCurrencyEdit3: TcxDBCurrencyEdit
      Left = 272
      Top = 92
      DataBinding.DataField = #36864#31246#27604#20363
      DataBinding.DataSource = dsMain
      Properties.DisplayFormat = '0%'
      TabOrder = 11
      Width = 121
    end
    object cxDBCurrencyEdit4: TcxDBCurrencyEdit
      Tag = 99
      Left = 472
      Top = 92
      DataBinding.DataField = #36864#31246#37329#39069
      DataBinding.DataSource = dsMain
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 12
      Width = 121
    end
    object cxDBDateEdit2: TcxDBDateEdit
      Tag = 99
      Left = 672
      Top = 92
      DataBinding.DataField = #36864#31246#26085#26399
      DataBinding.DataSource = dsMain
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 13
      Width = 121
    end
    object cxDBDateEdit3: TcxDBDateEdit
      Left = 72
      Top = 119
      DataBinding.DataField = #25253#21333#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 14
      Width = 121
    end
    object cxDBCurrencyEdit5: TcxDBCurrencyEdit
      Left = 272
      Top = 119
      DataBinding.DataField = #25253#21333#37329#39069
      DataBinding.DataSource = dsMain
      TabOrder = 15
      Width = 121
    end
    object cxGroupBox1: TcxGroupBox
      Left = 18
      Top = 145
      Caption = #22791#27880
      TabOrder = 16
      Height = 230
      Width = 775
      object cxDBMemo1: TcxDBMemo
        Left = 2
        Top = 17
        Align = alClient
        DataBinding.DataField = #22791#27880
        DataBinding.DataSource = dsMain
        Properties.ScrollBars = ssVertical
        TabOrder = 0
        Height = 211
        Width = 771
      end
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 472
      Top = 13
      DataBinding.DataField = #23458#25143#35746#21333#21495
      DataBinding.DataSource = dsFP
      Properties.ReadOnly = True
      Style.Color = clMenuBar
      TabOrder = 0
      Width = 121
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 670
      Top = 13
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = dsFP
      Properties.ReadOnly = True
      Style.Color = clMenuBar
      TabOrder = 1
      Width = 121
    end
    object cxDBDateEdit4: TcxDBDateEdit
      Left = 72
      Top = 40
      DataBinding.DataField = #21457#31080#26085#26399
      DataBinding.DataSource = dsFP
      Properties.ReadOnly = True
      Properties.ShowTime = False
      Style.Color = clMenuBar
      TabOrder = 4
      Width = 121
    end
    object cxDBTextEdit7: TcxDBTextEdit
      Left = 272
      Top = 40
      DataBinding.DataField = #19994#21153#21592#21517#31216
      DataBinding.DataSource = dsFP
      Properties.ReadOnly = True
      Style.Color = clMenuBar
      TabOrder = 5
      Width = 121
    end
  end
  inherited MsgPnl: TAutoPanel
    TabOrder = 5
  end
  inherited PnlQs: TAutoPanel
    Top = 424
    Width = 809
    inherited QSBtn: TBitBtn
      TabOrder = 0
    end
    inherited unQSBtn: TBitBtn
      TabOrder = 1
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
    inherited BitBtn2: TBitBtn
      TabOrder = 2
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select top 0 * From '#36864#31246#34920' ')
  end
  object cdsFP: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsMainAfterOpen
    AfterEdit = cdsMainAfterEdit
    OnNewRecord = cdsMainNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#21457#31080#37329#39069#27719#24635'View'
      'Where '#21457#31080#21495'='#39#39)
    Left = 288
    Top = 232
  end
  object dsFP: TDataSource
    DataSet = cdsFP
    Left = 336
    Top = 232
  end
end
