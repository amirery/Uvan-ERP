inherited FrmPayReqEdt: TFrmPayReqEdt
  Caption = #20184#27454#30003#35831#21333#32534#36753
  ClientWidth = 1023
  OnShow = FormShow
  ExplicitWidth = 1039
  PixelsPerInch = 96
  TextHeight = 12
  inherited FrameSignRS1: TFrameSignRS [0]
    TabOrder = 3
  end
  inherited AutoPanel1: TAutoPanel [1]
    Width = 1023
    ExplicitWidth = 1023
    inherited Label1: TLabel
      Left = 771
      Width = 48
      Caption = #30003#35831#21333#21495
      ExplicitLeft = 771
      ExplicitWidth = 48
    end
    inherited TtlLbl: TcxLabel
      Caption = ' '#20184#27454#30003#35831#21333
      Style.IsFontAssigned = True
      ExplicitWidth = 120
    end
    inherited NoBox: TcxButtonEdit
      Left = 837
      ExplicitLeft = 837
    end
  end
  inherited AutoPanel2: TAutoPanel [2]
    Width = 1023
    TabOrder = 4
    ExplicitWidth = 1023
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
    inherited NewBtn: TBitBtn
      Left = 91
      Top = 7
      TabOrder = 2
      ExplicitLeft = 91
      ExplicitTop = 7
    end
    inherited SaveBtn: TBitBtn
      Left = 230
      Top = 7
      TabOrder = 3
      ExplicitLeft = 230
      ExplicitTop = 7
    end
    inherited SaveAsBtn: TBitBtn
      Left = 508
      Top = 7
      ExplicitLeft = 508
      ExplicitTop = 7
    end
    inherited DelBtn: TBitBtn
      Left = 646
      Top = 7
      TabOrder = 5
      ExplicitLeft = 646
      ExplicitTop = 7
    end
    inherited PrintBtn: TBitBtn
      Left = 785
      Top = 7
      TabOrder = 6
      ExplicitLeft = 785
      ExplicitTop = 7
    end
    inherited ExitBtn: TBitBtn
      Left = 924
      Top = 7
      TabOrder = 7
      ExplicitLeft = 924
      ExplicitTop = 7
    end
    inherited SubmitBtn: TBitBtn
      Left = 365
      TabOrder = 1
      ExplicitLeft = 365
    end
  end
  inherited MsgPnl: TAutoPanel [3]
    Width = 313
    Height = 89
    TabOrder = 2
    ExplicitWidth = 313
    ExplicitHeight = 89
  end
  inherited PnlQs: TAutoPanel [4]
    Width = 1023
    TabOrder = 5
    ExplicitWidth = 1023
    inherited QSBtn: TBitBtn
      Left = 221
      ExplicitLeft = 221
    end
    inherited unQSBtn: TBitBtn
      Left = 420
      ExplicitLeft = 420
    end
    inherited BitBtn1: TBitBtn
      Left = 814
      ExplicitLeft = 814
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
    inherited BitBtn2: TBitBtn
      Left = 617
      ExplicitLeft = 617
    end
  end
  object PnlMain: TAutoPanel [5]
    Left = 0
    Top = 35
    Width = 1023
    Height = 445
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    object Bevel1: TBevel
      Left = 16
      Top = 120
      Width = 993
      Height = 57
    end
    object Label2: TLabel
      Left = 16
      Top = 16
      Width = 48
      Height = 12
      Caption = #30003#35831#26085#26399
    end
    object Label18: TLabel
      Left = 287
      Top = 16
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label4: TLabel
      Left = 16
      Top = 43
      Width = 48
      Height = 12
      Caption = #27454#39033#20869#23481
    end
    object Label9: TLabel
      Left = 17
      Top = 136
      Width = 42
      Height = 21
      Caption = #37329#39069
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -21
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 16
      Top = 69
      Width = 48
      Height = 12
      Caption = #30003#35831#20107#30001
    end
    object Label5: TLabel
      Left = 425
      Top = 135
      Width = 84
      Height = 21
      Caption = #20184#27454#26041#24335
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -21
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 766
      Top = 16
      Width = 72
      Height = 12
      Caption = #32422#23450#20184#27454#26085#26399
    end
    object Label7: TLabel
      Left = 766
      Top = 67
      Width = 72
      Height = 12
      Caption = #25253' '#38144'  '#20973' '#35777
    end
    object Label8: TLabel
      Left = 563
      Top = 16
      Width = 48
      Height = 12
      Caption = #25152#23646#25260#22836
    end
    object Label10: TLabel
      Left = 16
      Top = 94
      Width = 48
      Height = 12
      Caption = #25910#27454#21333#20301
    end
    object Label11: TLabel
      Left = 287
      Top = 95
      Width = 48
      Height = 12
      Caption = #25910#27454#38134#34892
    end
    object Label12: TLabel
      Left = 766
      Top = 96
      Width = 72
      Height = 12
      Caption = #25910' '#27454'  '#36134' '#21495
    end
    object Label13: TLabel
      Left = 766
      Top = 42
      Width = 72
      Height = 12
      Caption = #23454#38469#20184#27454#26102#38388
    end
    object Label14: TLabel
      Left = 563
      Top = 68
      Width = 48
      Height = 12
      Caption = #32463' '#21150' '#20154
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 72
      Top = 13
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 200
    end
    object DDHBox: TcxDBButtonEdit
      Left = 342
      Top = 13
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.MaxLength = 0
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      Properties.OnValidate = DDHBoxPropertiesValidate
      TabOrder = 1
      Width = 200
    end
    object ZyBox: TcxDBTextEdit
      Left = 72
      Top = 39
      DataBinding.DataField = #27454#39033#20869#23481
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 683
    end
    object BBBox: TcxDBComboBox
      Left = 70
      Top = 132
      DataBinding.DataField = #24065#21035
      DataBinding.DataSource = dsMain
      ParentFont = False
      Properties.DropDownListStyle = lsEditFixedList
      Properties.MaxLength = 0
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -21
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 12
      Width = 65
    end
    object ZFJEBox: TcxDBCurrencyEdit
      Left = 142
      Top = 132
      DataBinding.DataField = #37329#39069
      DataBinding.DataSource = dsMain
      ParentFont = False
      Properties.AssignedValues.EditFormat = True
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = ',0.00'
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -21
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 13
      Width = 266
    end
    object SYBox: TcxDBTextEdit
      Left = 72
      Top = 65
      DataBinding.DataField = #30003#35831#20107#30001
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 470
    end
    object BoxFKFS: TcxDBComboBox
      Left = 515
      Top = 132
      DataBinding.DataField = #20184#27454#26041#24335
      DataBinding.DataSource = dsMain
      ParentFont = False
      Properties.Items.Strings = (
        #29616#37329
        #36716#36134)
      Properties.MaxLength = 0
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -21
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 14
      Width = 123
    end
    object cxDBDateEdit2: TcxDBDateEdit
      Left = 841
      Top = 13
      DataBinding.DataField = #32422#23450#20184#27454#26399
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 171
    end
    object ZFFSBox: TcxDBComboBox
      Left = 841
      Top = 65
      DataBinding.DataField = #25253#38144#20973#35777
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #26377#31080
        #26080#31080)
      Properties.MaxLength = 0
      TabOrder = 8
      Width = 171
    end
    object BoxSSGS: TcxDBComboBox
      Left = 617
      Top = 13
      DataBinding.DataField = #25152#23646#20844#21496
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #29616#37329
        #29616#37329#25903#31080
        #36716#24080#25903#31080
        #38134#34892#27719#31080
        #30005#27719)
      Properties.MaxLength = 0
      TabOrder = 2
      Width = 138
    end
    object BoxSKDW: TcxDBButtonEdit
      Tag = 99
      Left = 72
      Top = 91
      DataBinding.DataField = #25910#27454#21333#20301
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.MaxLength = 0
      Properties.ReadOnly = True
      Properties.OnButtonClick = cxDBButtonEdit1PropertiesButtonClick
      Properties.OnValidate = BoxSKDWPropertiesValidate
      Style.Color = clActiveCaption
      TabOrder = 9
      Width = 200
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 342
      Top = 91
      DataBinding.DataField = #25910#27454#38134#34892
      DataBinding.DataSource = dsMain
      TabOrder = 10
      Width = 413
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 841
      Top = 92
      DataBinding.DataField = #25910#27454#36134#21495
      DataBinding.DataSource = dsMain
      TabOrder = 11
      Width = 171
    end
    object cxDBDateEdit3: TcxDBDateEdit
      Left = 841
      Top = 39
      DataBinding.DataField = #23454#38469#20184#27454#26102#38388
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 171
    end
    object ChkHasPay: TcxDBCheckBox
      Left = 763
      Top = 132
      Hint = '"'#26159#21542#24050#20184'" '#20165#36130#21153#20154#21592#21487#20197#32534#36753#65281
      Caption = #26159#21542#24050#20184
      DataBinding.DataField = #26159#21542#24050#20184
      DataBinding.DataSource = dsMain
      ParentFont = False
      ParentShowHint = False
      Properties.Glyph.Data = {
        36090000424D3609000000000000360000002800000030000000100000000100
        18000000000000090000C40E0000C40E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000FFFFFFFFFFFF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000FFFFFFFFFFFF00000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFF0000000000FF00
        0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFF0000000000FF0000FF0000FF000000FFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF0000000000FF0000FF0000FF00
        00FF0000FF000000FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFF0000FF0000FF0000FFFFFFFF0000FF0000FF0000FF000000FFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF0000FF0000FFFFFFFFFFFFFFFF
        FFFF0000FF0000FF0000FF000000FFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000
        00FFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000FFFFFFFFFFFF00000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000FFFFFFFFFFFF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      Properties.GlyphCount = 3
      ShowHint = True
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -21
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 15
      OnClick = ChkHasPayClick
      Width = 121
    end
    object MemoGrpBox: TAutoGrpBox
      Left = 16
      Top = 188
      Width = 739
      Height = 251
      Caption = #20854#20182#35828#26126' ('#22791#27880')'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 16
      object cxDBMemo1: TcxDBMemo
        Left = 2
        Top = 21
        Align = alClient
        DataBinding.DataField = #22791#27880
        DataBinding.DataSource = dsMain
        ParentFont = False
        Properties.ScrollBars = ssVertical
        Style.Font.Charset = ANSI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -19
        Style.Font.Name = #23435#20307
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Height = 228
        Width = 735
      end
    end
    object attGrpBox: TAutoGrpBox
      Left = 761
      Top = 188
      Width = 251
      Height = 251
      Caption = #38543#20184#21333#25454' ('#38468#20214')'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 17
      object PnlAttach: TAutoPanel
        Left = 2
        Top = 21
        Width = 247
        Height = 38
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object btnAddAttach1: TSpeedButton
          Left = 14
          Top = 10
          Width = 69
          Height = 22
          Cursor = crHandPoint
          Caption = #28155#21152
          Flat = True
          Glyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000003000000000000000000
            80000080000000808000800000008000800080800000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
            DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
            DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
            B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
            DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
          OnClick = btnAddAttach1Click
        end
        object btn2: TSpeedButton
          Left = 89
          Top = 8
          Width = 69
          Height = 22
          Cursor = crHandPoint
          Caption = #21024#38500
          Flat = True
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF00
            00FF0000FF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FFFFFFFFFFFFFF0000FF00
            00FF0000FF0000FFFFFFFFFFFFFF0000FF0000FFFFFFFFFFFFFFFFFFFF0000FF
            0000FFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFF
            FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF0000FF
            0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000
            FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FF0000FF0000FFFFFFFFFF
            FFFFFFFFFFFFFFFF0000FF0000FF0000FF0000FF0000FFFFFFFFFFFFFF0000FF
            0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000
            FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF0000FF
            0000FFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFF
            FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF0000FF00
            00FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFF
            0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000
            FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000FF00
            00FF0000FF0000FF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          OnClick = btn2Click
        end
        object btn3: TSpeedButton
          Tag = 99
          Left = 168
          Top = 8
          Width = 69
          Height = 22
          Cursor = crHandPoint
          Caption = #19979#36733
          Flat = True
          Glyph.Data = {
            DE000000424DDE0000000000000076000000280000000D0000000D0000000100
            0400000000006800000000000000000000001000000000000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777077777
            7000777770607777700077770666077770007770660660777000770660606607
            7000700006660000700077706666607770007706666666077000700006660000
            7000777706660777700077770666077770007777066607777000777700000777
            7000}
          OnClick = btn3Click
        end
      end
      object cxListView1: TcxListView
        Tag = 99
        Left = 2
        Top = 59
        Width = 247
        Height = 190
        Cursor = crHandPoint
        Hint = #21452#20987#25991#20214#21517#30452#25509#19979#36733#24182#39044#35272
        Align = alClient
        Columns = <
          item
            Caption = #25991#20214#21517#31216
            Width = 240
          end>
        ParentFont = False
        ParentShowHint = False
        ReadOnly = True
        RowSelect = True
        ShowColumnHeaders = False
        ShowHint = True
        Style.Color = clBtnFace
        Style.Font.Charset = ANSI_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -19
        Style.Font.Name = #23435#20307
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
        ViewStyle = vsReport
        OnDblClick = cxListView1DblClick
      end
    end
    object BoxJBR: TcxDBComboBox
      Left = 617
      Top = 65
      DataBinding.DataField = #32463#21150#20154
      DataBinding.DataSource = dsMain
      Properties.MaxLength = 0
      TabOrder = 7
      Width = 138
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    BeforePost = cdsMainBeforePost
    SQL.Strings = (
      'Select * From '#20184#27454#30003#35831#21333
      'Where ID=0')
  end
end
