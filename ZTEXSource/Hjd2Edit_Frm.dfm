inherited FrmHJD2Edt: TFrmHJD2Edt
  Caption = #26680#20215#21333#32534#36753'2'
  ClientHeight = 520
  ClientWidth = 909
  ExplicitWidth = 925
  ExplicitHeight = 558
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 909
    ExplicitWidth = 909
    inherited Label1: TLabel
      Left = 686
      Caption = #26680#20215#32534#21495':'
      ExplicitLeft = 686
    end
    object Label2: TLabel [3]
      Left = 104
      Top = 12
      Width = 36
      Height = 12
      Caption = #26085#26399#65306
    end
    inherited TtlLbl: TcxLabel
      Caption = #20135#21697#26680#20215#21333
      Style.IsFontAssigned = True
      ExplicitWidth = 114
      ExplicitHeight = 21
    end
    inherited NoBox: TcxButtonEdit
      Left = 758
      ExplicitLeft = 758
      ExplicitWidth = 140
      ExplicitHeight = 21
      Width = 140
    end
    object BoxRQ: TcxDBDateEdit
      Left = 136
      Top = 8
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 121
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 448
    Width = 909
    ExplicitTop = 484
    ExplicitWidth = 909
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
    inherited NewBtn: TBitBtn
      Left = 222
      ExplicitLeft = 222
    end
    inherited SaveBtn: TBitBtn
      Left = 322
      ExplicitLeft = 322
    end
    inherited SaveAsBtn: TBitBtn
      Left = 524
      ExplicitLeft = 524
    end
    inherited DelBtn: TBitBtn
      Left = 624
      ExplicitLeft = 624
    end
    inherited PrintBtn: TBitBtn
      Left = 725
      ExplicitLeft = 725
    end
    inherited ExitBtn: TBitBtn
      Left = 826
      ExplicitLeft = 826
    end
    inherited SubmitBtn: TBitBtn
      Left = 423
      ExplicitLeft = 423
    end
  end
  inherited MsgPnl: TAutoPanel
    Left = 322
    Top = 288
    ExplicitLeft = 322
    ExplicitTop = 288
  end
  object ScrollBox1: TScrollBox [3]
    Left = 0
    Top = 35
    Width = 909
    Height = 413
    Align = alClient
    TabOrder = 5
    ExplicitHeight = 449
    object LBLCCWid: TAutoPanel
      Left = 0
      Top = 0
      Width = 905
      Height = 113
      Align = alTop
      BevelInner = bvLowered
      PopupMenu = POPMustInPut
      TabOrder = 0
      object LblCPMC: TLabel
        Left = 9
        Top = 9
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #20135' '#21697' '#21517#31216':'
      end
      object LBLCCK: TLabel
        Left = 473
        Top = 9
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #23610#23544#23485'(cm):'
      end
      object Label5: TLabel
        Left = 704
        Top = 9
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #23610#23544#39640'(cm):'
      end
      object LBLML: TLabel
        Left = 9
        Top = 35
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #38754'      '#26009':'
      end
      object LBLYH: TLabel
        Left = 241
        Top = 35
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #21360#33457#26041#24335':'
      end
      object Label8: TLabel
        Left = 473
        Top = 35
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #38376'      '#24133':'
      end
      object Label9: TLabel
        Left = 9
        Top = 87
        Width = 66
        Height = 12
        Hint = #38754#26009#25104#26412'/'#31859'='#22383#24067#20215#26684'*(1+'#32553#29575')'
        Alignment = taRightJustify
        AutoSize = False
        Caption = #38754#26009#25104#26412'/'#31859
        ParentShowHint = False
        ShowHint = True
      end
      object Label10: TLabel
        Left = 240
        Top = 87
        Width = 66
        Height = 12
        Hint = #22383#24067#20215#26684'*'#65288'1+'#32553#29575'12%)+'#28418#30333'+'#21360#33457'+'#38450#27700'+'#28034#23618
        Alignment = taRightJustify
        AutoSize = False
        Caption = #24067#30340#25104#26412':'
        ParentShowHint = False
        ShowHint = True
      end
      object Label11: TLabel
        Left = 704
        Top = 35
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #32463' '#32428' '#21521':'
      end
      object Label12: TLabel
        Left = 473
        Top = 88
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #25253'      '#20215':'
      end
      object Label13: TLabel
        Left = 704
        Top = 88
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #19981#21547#36816#31246#20215':'
      end
      object Label14: TLabel
        Left = 9
        Top = 60
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #29992'    '#26009':'
      end
      object Label15: TLabel
        Left = 240
        Top = 60
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #32553'    '#29575':'
      end
      object Label3: TLabel
        Left = 473
        Top = 62
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #22383#24067#20215#26684'/m:'
      end
      object Label4: TLabel
        Left = 705
        Top = 60
        Width = 66
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #24037#24207#25104#26412':'
      end
      object BoxCPMC: TcxDBComboBox
        Left = 80
        Top = 6
        DataBinding.DataField = #20135#21697#21517#31216
        DataBinding.DataSource = dsMain
        Properties.OnCloseUp = BoxCPMCPropertiesCloseUp
        Properties.OnValidate = BoxCPMCPropertiesValidate
        TabOrder = 0
        Width = 353
      end
      object BoxWid: TcxDBTextEdit
        Left = 544
        Top = 6
        DataBinding.DataField = #23610#23544#23485
        DataBinding.DataSource = dsMain
        Properties.OnValidate = BoxWidPropertiesValidate
        TabOrder = 1
        Width = 121
      end
      object boxGao: TcxDBTextEdit
        Left = 776
        Top = 6
        DataBinding.DataField = #23610#23544#39640
        DataBinding.DataSource = dsMain
        Properties.OnValidate = boxGaoPropertiesValidate
        TabOrder = 2
        Width = 121
      end
      object BoxML: TcxDBComboBox
        Left = 80
        Top = 32
        DataBinding.DataField = #38754#26009
        DataBinding.DataSource = dsMain
        Properties.OnCloseUp = BoxMLPropertiesCloseUp
        Properties.OnValidate = BoxMLPropertiesValidate
        TabOrder = 3
        Width = 121
      end
      object BoxYHFS: TcxDBComboBox
        Left = 313
        Top = 32
        DataBinding.DataField = #21360#33457#26041#24335
        DataBinding.DataSource = dsMain
        Properties.OnCloseUp = BoxYHFSPropertiesCloseUp
        Properties.OnValidate = BoxYHFSPropertiesValidate
        TabOrder = 4
        Width = 121
      end
      object BoxMF: TcxDBComboBox
        Left = 544
        Top = 32
        DataBinding.DataField = #38376#24133
        DataBinding.DataSource = dsMain
        Properties.OnCloseUp = BoxMFPropertiesCloseUp
        Properties.OnValidate = BoxMFPropertiesValidate
        TabOrder = 5
        Width = 121
      end
      object BoxMLPerPrice: TcxDBCurrencyEdit
        Left = 80
        Top = 84
        Hint = #38754#26009#25104#26412'/'#31859'='#22383#24067#20215#26684'*(1+'#32553#29575')'
        DataBinding.DataField = #27599#31859#30340#38754#26009#25104#26412
        DataBinding.DataSource = dsMain
        ParentShowHint = False
        Properties.DisplayFormat = ',0.00'
        Properties.OnValidate = cxDBCurrencyEdit1PropertiesValidate
        ShowHint = True
        TabOrder = 11
        Width = 121
      end
      object cxDBCurrencyEdit2: TcxDBCurrencyEdit
        Left = 312
        Top = 84
        Hint = #22383#24067#20215#26684'*'#65288'1+'#32553#29575'12%)+'#28418#30333'+'#21360#33457'+'#38450#27700'+'#28034#23618
        DataBinding.DataField = #24067#30340#25104#26412
        DataBinding.DataSource = dsMain
        ParentShowHint = False
        Properties.DisplayFormat = ',0.00'
        Properties.OnValidate = cxDBCurrencyEdit2PropertiesValidate
        ShowHint = True
        TabOrder = 12
        Width = 121
      end
      object BoxJWX: TcxDBComboBox
        Left = 776
        Top = 32
        DataBinding.DataField = #32463#32428#21521
        DataBinding.DataSource = dsMain
        Properties.Items.Strings = (
          #32463#21521
          #32428#21521)
        Properties.OnValidate = BoxJWXPropertiesValidate
        TabOrder = 6
        Width = 121
      end
      object BoxPrice: TcxDBCurrencyEdit
        Left = 544
        Top = 84
        DataBinding.DataField = #25253#20215
        DataBinding.DataSource = dsMain
        Properties.DisplayFormat = 'USD 0.00'
        TabOrder = 13
        Width = 121
      end
      object BoxPeiceNoTax: TcxDBCurrencyEdit
        Left = 776
        Top = 84
        DataBinding.DataField = #19981#21547#36816#31246#20215
        DataBinding.DataSource = dsMain
        Properties.DisplayFormat = ',0.00'
        TabOrder = 14
        Width = 121
      end
      object BoxYongLiao: TcxDBCurrencyEdit
        Left = 80
        Top = 57
        DataBinding.DataField = #29992#26009
        DataBinding.DataSource = dsMain
        Properties.DisplayFormat = ',0.00'
        Properties.OnValidate = BoxYongLiaoPropertiesValidate
        TabOrder = 7
        Width = 121
      end
      object BoxSouLiu: TcxDBCurrencyEdit
        Left = 312
        Top = 58
        DataBinding.DataField = #32553#29575
        DataBinding.DataSource = dsMain
        Properties.DisplayFormat = '0%'
        Properties.OnValidate = BoxSouLiuPropertiesValidate
        TabOrder = 9
        Width = 121
      end
      object boxMLPrice: TcxDBCurrencyEdit
        Tag = 89
        Left = 544
        Top = 57
        DataBinding.DataField = #22383#24067#20215#26684
        DataBinding.DataSource = dsMain
        Properties.DisplayFormat = ',0.00'
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 8
        Width = 121
      end
      object BoxLRL: TcxDBCurrencyEdit
        Tag = 89
        Left = 777
        Top = 58
        DataBinding.DataField = #24037#24207#25104#26412
        DataBinding.DataSource = dsMain
        Properties.DisplayFormat = '0.00'
        Properties.ReadOnly = True
        Properties.OnValidate = BoxSouLiuPropertiesValidate
        Style.Color = clBtnFace
        TabOrder = 10
        Width = 121
      end
    end
    object PnlGX: TAutoPanel
      Left = 0
      Top = 113
      Width = 905
      Height = 331
      Align = alTop
      BevelInner = bvLowered
      PopupMenu = POPMustInPut
      TabOrder = 1
      object GroupBox1: TGroupBox
        Left = 4
        Top = 4
        Width = 444
        Height = 51
        Hint = #28418#30333
        Caption = #28418#30333#20215
        TabOrder = 0
        object Label16: TLabel
          Tag = -1
          Left = 8
          Top = 23
          Width = 66
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #38754'      '#26009':'
        end
        object Label17: TLabel
          Left = 237
          Top = 23
          Width = 66
          Height = 12
          Alignment = taRightJustify
          AutoSize = False
          Caption = #29992'    '#26009':'
        end
        object MLCombox: TcxComboBox
          Left = 80
          Top = 20
          Properties.OnCloseUp = MLComboxPropertiesCloseUp
          Properties.OnValidate = MLComboxPropertiesValidate
          TabOrder = 0
          Text = 'MLCombox'
          Width = 121
        end
        object cxCurrencyEdit1: TcxCurrencyEdit
          Left = 309
          Top = 20
          Properties.OnValidate = cxCurrencyEdit1PropertiesValidate
          TabOrder = 1
          Width = 121
        end
      end
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 484
    Width = 909
    ExplicitTop = 484
    ExplicitWidth = 909
    inherited QSBtn: TBitBtn
      TabOrder = 0
    end
    inherited unQSBtn: TBitBtn
      Left = 121
      TabOrder = 1
      ExplicitLeft = 121
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
  end
  inherited ClassTimer: TTimer
    Left = 336
    Top = 192
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#20135#21697#26680#20215#34920' Where ID=0')
    Left = 280
    Top = 184
  end
  inherited dsMain: TDataSource
    Left = 328
    Top = 184
  end
  inherited cdsDtl: TADOQuery
    SQL.Strings = (
      'Select * From '#20135#21697#26680#20215#34920'_'#26126#32454' Where ID=0')
    Left = 280
    Top = 224
  end
  inherited dsDtl: TDataSource
    Left = 328
    Top = 224
  end
  inherited POPMustInPut: TPopupMenu
    Left = 136
    Top = 208
    object N1: TMenuItem
      Caption = '-'
    end
    object Hj2SetMnu: TMenuItem
      Caption = #26032#26680#20215#21333#37197#32622'(&S)'
      OnClick = Hj2SetMnuClick
    end
  end
  inherited cxMenu1: TcxGridPopupMenu
    Left = 392
    Top = 176
  end
  object PopupMenu1: TPopupMenu
    OnPopup = POPMustInPutPopup
    Left = 600
    Top = 193
    object MenuItem1: TMenuItem
      Caption = #35774#32622#24517#22635#23383#27573'(&M)'
      OnClick = MnuSetMustInputClick
    end
    object MenuItem2: TMenuItem
      Caption = #28165#38500#21382#21490#34920#26684#26684#24335
      OnClick = BaseClearGridMnuClick
    end
    object MenuItem3: TMenuItem
      Caption = #20648#23384#24403#21069#34920#26684#26684#24335
      OnClick = BaseSaveGridMnuClick
    end
  end
  object CalcUnit1: TCalcUnit
    Tag = 1
    Left = 720
    Top = 264
  end
end
