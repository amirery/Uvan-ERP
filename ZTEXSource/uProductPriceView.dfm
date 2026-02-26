object FrmProductPriceView: TFrmProductPriceView
  Left = 26
  Top = 103
  Caption = #20135#21697#20215#26684#26597#35810
  ClientHeight = 525
  ClientWidth = 739
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  ScreenSnap = True
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 739
    Height = 30
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Panel3: TPanel
      Left = 355
      Top = 0
      Width = 384
      Height = 30
      Align = alClient
      TabOrder = 0
      object Label2: TLabel
        Left = 8
        Top = 8
        Width = 48
        Height = 12
        Caption = #20135#21697#21517#31216
        FocusControl = DBEdit1
      end
      object Label3: TLabel
        Left = 205
        Top = 8
        Width = 48
        Height = 12
        Caption = #20013#25991#21517#31216
        FocusControl = DBEdit2
      end
      object SBtnProductInfo: TSpeedButton
        Left = 403
        Top = 3
        Width = 23
        Height = 22
        Hint = #20135#21697#35814#32454#20449#24687
        Flat = True
        Glyph.Data = {
          4E000000424D4E000000000000003E000000280000000F000000040000000100
          010000000000100000000000000000000000020000000200000000000000FFFF
          FF00FFFE00009CE600009CE60000FFFE0000}
        ParentShowHint = False
        ShowHint = True
        OnClick = SBtnProductInfoClick
      end
      object DBEdit1: TDBEdit
        Left = 57
        Top = 4
        Width = 145
        Height = 20
        Color = clBtnFace
        DataField = #20135#21697#21517#31216
        DataSource = dsProduct
        ReadOnly = True
        TabOrder = 0
      end
      object DBEdit2: TDBEdit
        Left = 256
        Top = 4
        Width = 145
        Height = 20
        Color = clBtnFace
        DataField = #20013#25991#21517#31216
        DataSource = dsProduct
        ReadOnly = True
        TabOrder = 1
      end
    end
    object Panel4: TPanel
      Left = 0
      Top = 0
      Width = 355
      Height = 30
      Align = alLeft
      Caption = 'Panel4'
      TabOrder = 1
      object sbtnExit: TSpeedButton
        Left = 291
        Top = 2
        Width = 58
        Height = 22
        Caption = #36864#20986
        Flat = True
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          18000000000000030000120B0000120B00000000000000000000757455757455
          757455757455757455757455757455989879727224807F687574557574557574
          55757455757455757455757455757455757455757455757455757455757455AD
          AD78D8D80090900B71702E7F7F67757455757455757455757455777657777657
          777657777657757455757455757455AAAA79CFCF00C2C200C4C40095950B7171
          287F7E6675745575745585857985857985857982817068686385846B757455AA
          A97ACECE00BCBC00BFBF00C4C400C5C5009B9B0B5D5D3478775D757455757455
          7574557574558F8F7B5D5D5D8281799E9E66D6D601BCBC00BFBF00BFBF00BFBF
          00CACA0072722175745575745575745575745575745593927D41414065657195
          955DD7D700C6C600C4C400BEBE00BFBF00C6C600707024757455757455757455
          75745575745574749559595382828D9E9E66D6D6006F6F00999900C5C500BFBF
          00C6C6007070247574557A795B7B7A5C7F7E627F7E622727EE3232A582827EA3
          A362C3C30B51516E747406CBCB00BFBF00C6C6007070247574559191F27C7CF0
          0F0FE20F0FE20303FD0000FB3636B19D9D62DBDB03A0A02E9B9B03C4C400BFBF
          00C6C6007070247574558080FF6868FF0000FF0000FF0000FF0000FF0909F090
          9068D9D900C1C100C4C400BEBE00BFBF00C6C6007070247574558A89828B8A8A
          7B7BB77B7BB71717FF0E0EF0696996A2A261D5D500BCBC00BFBF00BFBF00BFBF
          00C6C6007070247574557574557574557574557574554747C651517B8282819F
          9F63DFDF00BABA00BEBE00BFBF00BFBF00C6C600707024757455757455757455
          75745575745589897754544D8282898B8B74C4C435D6D605CACA00BDBD00BEBE
          00C6C6007070247574557574557574557574557574558B8A755353538585857C
          7C81797987939370C0C037D6D606CACA00C4C4006F6F24757455757455757455
          7574557574558A89755959598E8E8E88888888888884848C8282909A9A7BC7C7
          44E7E70E7878247574557574557574557574557574558A89743737374E4E4E4B
          4B4B4B4B4B4B4B4A4A4A4B47474E45455360603B606033757455}
        OnClick = sbtnExitClick
      end
      object sbtnFind: TSpeedButton
        Left = 232
        Top = 2
        Width = 58
        Height = 22
        Caption = #26597#35810
        Flat = True
        Glyph.Data = {
          42020000424D4202000000000000420000002800000010000000100000000100
          1000030000000002000000000000000000000000000000000000007C0000E003
          00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C0000000000001F7C1F7C1F7C1F7C1F7C1F7C00000000
          00001F7C1F7C1F7C0000C05AC05AC05A00001F7C1F7C1F7C1F7C0000C05AC05A
          C05A00001F7C0000C05A46670263E15EC05A00001F7C1F7C0000C05A46670263
          E15EC05A00000000F17F8B7325670263C05A00001F7C1F7C0000F17F8B732567
          0263C05A00000000686F896F8B73686F45670000492549250000686F896F8B73
          686F456700000000B256686FF17FCE7BB2560000000000000000B256686FF17F
          CE7BB25600000000600C000000000000600C00001F7C1F7C0000600C00000000
          0000600C00001F7C420829251F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C292542081F7C1F7C420829251F7C1F7C000021041F7C210442081F7C1F7C
          292500001F7C1F7C1F7C1F7C420829251F7CCD3521041F7C4208CD351F7C2925
          00001F7C1F7C1F7C1F7C1F7C1F7C42082925CD3521041F7C4208CD3529250000
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C4208CD3521041F7C1F7C420842081F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C00001F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
          1F7C1F7C1F7C}
        OnClick = sbtnFindClick
      end
      object Label1: TLabel
        Left = 3
        Top = 8
        Width = 54
        Height = 12
        Caption = #20135#21697#32534#21495':'
      end
      object EditPID: TMyEdit
        Left = 57
        Top = 3
        Width = 174
        Height = 20
        ItemIndex = 0
        AutoComplete = False
        CaseSensitive = False
        HistoryCount = 7
        AutoLoadandSaveHistory = False
        TabOrder = 1
        Text = 'EditPID'
        OnKeyDown = EditPIDKeyDown
      end
      object BtnSelectProduct: TBitBtn
        Left = 210
        Top = 4
        Width = 20
        Height = 18
        TabOrder = 0
        OnClick = BtnSelectProductClick
        Glyph.Data = {
          4E000000424D4E000000000000003E000000280000000F000000040000000100
          010000000000100000000000000000000000020000000200000000000000FFFF
          FF00FFFE00009CE600009CE60000FFFE0000}
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 30
    Width = 739
    Height = 495
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitHeight = 503
    object Splitter2: TSplitter
      Left = 0
      Top = 369
      Width = 739
      Height = 3
      Cursor = crVSplit
      Align = alTop
    end
    object Splitter3: TSplitter
      Left = 0
      Top = 394
      Width = 739
      Height = 3
      Cursor = crVSplit
      Align = alTop
    end
    object Splitter4: TSplitter
      Left = 0
      Top = 419
      Width = 739
      Height = 3
      Cursor = crVSplit
      Align = alTop
    end
    object PgtPanel1: TPgtPanel
      Left = 0
      Top = 0
      Width = 739
      Height = 369
      Performance = kspNoBuffer
      Transparent = False
      OnDblClick = PgtPanel1DblClick
      Align = alTop
      AnimateRoll = False
      BevelWidth = 1
      BorderWidth = 3
      ButtonCursor = crDefault
      ButtonKind = pbkRoll
      Caption = #21378#21830#21382#21490#20215#26684
      CaptionCursor = crHandPoint
      Rolled = False
      ParentRoll = False
      ShowBevel = True
      ShowButton = False
      ShowCaption = True
      Button1Enabled = True
      Button2Enabled = True
      Button1Show = False
      Button2Show = False
      CaptionColor = clBtnFace
      TabOrder = 0
      NormalHeight = {00000000}
      object cxGrid1: TcxGrid
        Left = 4
        Top = 24
        Width = 731
        Height = 341
        Align = alClient
        TabOrder = 0
        object cxGrid1DBTableView1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = DataSource1
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          object cxGrid1DBTableView1DBColumn: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#32534#21495
            Width = 100
          end
          object cxGrid1DBTableView1DBColumn1: TcxGridDBColumn
            DataBinding.FieldName = #20013#25991#21517#31216
            Width = 100
          end
          object cxGrid1DBTableView1DBColumn2: TcxGridDBColumn
            DataBinding.FieldName = #21378#23478#32534#21495
            Width = 100
          end
          object cxGrid1DBTableView1DBColumn3: TcxGridDBColumn
            DataBinding.FieldName = #21378#23478#21517#31216
            Width = 100
          end
          object cxGrid1DBTableView1DBColumn4: TcxGridDBColumn
            DataBinding.FieldName = #20215#26684#26085#26399
            Width = 100
          end
          object cxGrid1DBTableView1DBColumn5: TcxGridDBColumn
            DataBinding.FieldName = #21378#23478#20215#26684
            Width = 100
          end
          object cxGrid1DBTableView1DBColumn6: TcxGridDBColumn
            DataBinding.FieldName = #22791#27880
            Width = 100
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
    end
    object PgtPanel2: TPgtPanel
      Left = 0
      Top = 372
      Width = 739
      Height = 22
      Performance = kspNoBuffer
      Transparent = False
      OnDblClick = PgtPanel1DblClick
      Align = alTop
      AnimateRoll = False
      BevelWidth = 1
      BorderWidth = 3
      ButtonCursor = crDefault
      ButtonKind = pbkRoll
      Caption = #37319#36141#21382#21490#20215#26684
      CaptionCursor = crHandPoint
      Rolled = False
      ParentRoll = False
      ShowBevel = True
      ShowButton = False
      ShowCaption = True
      Button1Enabled = True
      Button2Enabled = True
      Button1Show = False
      Button2Show = False
      CaptionColor = clBtnFace
      TabOrder = 1
      NormalHeight = {6E000000}
      object cxGrid2: TcxGrid
        Left = 4
        Top = 24
        Width = 731
        Height = 82
        Align = alClient
        TabOrder = 0
        object cxGridDBTableView1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = DataSource2
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          object cxGridDBTableView1DBColumn: TcxGridDBColumn
            Caption = #37319#36141#21512#21516#21495
            DataBinding.FieldName = #21512#21516#32534#21495
            Width = 100
          end
          object cxGridDBTableView1DBColumn1: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#32534#21495
            Width = 100
          end
          object cxGridDBTableView1DBColumn2: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#21517#31216
            Width = 100
          end
          object cxGridDBTableView1DBColumn4: TcxGridDBColumn
            DataBinding.FieldName = #25968#37327
            Width = 100
          end
          object cxGridDBTableView1DBColumn5: TcxGridDBColumn
            DataBinding.FieldName = #25968#37327#21333#20301
            Width = 100
          end
          object cxGridDBTableView1DBColumn6: TcxGridDBColumn
            DataBinding.FieldName = #21333#20215
            Width = 100
          end
          object cxGridDBTableView1DBColumn7: TcxGridDBColumn
            DataBinding.FieldName = #37329#39069
            Width = 100
          end
          object cxGridDBTableView1DBColumn8: TcxGridDBColumn
            DataBinding.FieldName = #20132#36135#26102#38388
            Width = 100
          end
          object cxGridDBTableView1DBColumn9: TcxGridDBColumn
            DataBinding.FieldName = #20132#36135#25968#37327
            Width = 100
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
    end
    object PgtPanel3: TPgtPanel
      Left = 0
      Top = 397
      Width = 739
      Height = 22
      Performance = kspNoBuffer
      Transparent = False
      OnDblClick = PgtPanel1DblClick
      Align = alTop
      AnimateRoll = False
      BevelWidth = 1
      BorderWidth = 3
      ButtonCursor = crDefault
      ButtonKind = pbkRoll
      Caption = #20986#21475#21382#21490#20215#26684
      CaptionCursor = crHandPoint
      Rolled = False
      ParentRoll = False
      ShowBevel = True
      ShowButton = False
      ShowCaption = True
      Button1Enabled = True
      Button2Enabled = True
      Button1Show = False
      Button2Show = False
      CaptionColor = clBtnFace
      TabOrder = 2
      NormalHeight = {6E000000}
      object cxGrid3: TcxGrid
        Left = 4
        Top = 24
        Width = 731
        Height = 82
        Align = alClient
        TabOrder = 0
        object cxGridDBTableView2: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = DataSource3
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          object cxGridDBTableView2DBColumn: TcxGridDBColumn
            DataBinding.FieldName = #21512#21516#21495
            Width = 100
          end
          object cxGridDBTableView2DBColumn2: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#32534#21495
            Width = 100
          end
          object cxGridDBTableView2DBColumn4: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#21517#31216
            Width = 100
          end
          object cxGridDBTableView2DBColumn1: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#25968#37327
            Width = 100
          end
          object cxGridDBTableView2DBColumn17: TcxGridDBColumn
            DataBinding.FieldName = #25968#37327#21333#20301
            Width = 100
          end
          object cxGridDBTableView2DBColumn18: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#21333#20215
            Width = 100
          end
          object cxGridDBTableView2DBColumn19: TcxGridDBColumn
            DataBinding.FieldName = #24635#37329#39069
            Width = 100
          end
        end
        object cxGridLevel2: TcxGridLevel
          GridView = cxGridDBTableView2
        end
      end
    end
    object PgtPanel4: TPgtPanel
      Left = 0
      Top = 422
      Width = 739
      Height = 22
      Performance = kspNoBuffer
      Transparent = False
      OnDblClick = PgtPanel1DblClick
      Align = alTop
      AnimateRoll = False
      BevelWidth = 1
      BorderWidth = 3
      ButtonCursor = crDefault
      ButtonKind = pbkRoll
      Caption = #21333#35777#21382#21490#20215#26684
      CaptionCursor = crHandPoint
      Rolled = False
      ParentRoll = False
      ShowBevel = True
      ShowButton = False
      ShowCaption = True
      Button1Enabled = True
      Button2Enabled = True
      Button1Show = False
      Button2Show = False
      CaptionColor = clBtnFace
      TabOrder = 3
      NormalHeight = {6E000000}
      object cxGrid4: TcxGrid
        Left = 4
        Top = 24
        Width = 731
        Height = 82
        Align = alClient
        TabOrder = 0
        object cxGridDBTableView3: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = DataSource4
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          object cxGridDBTableView3DBColumn: TcxGridDBColumn
            DataBinding.FieldName = #21457#31080#21495
            Width = 100
          end
          object cxGridDBTableView3DBColumn6: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#32534#21495
            Width = 100
          end
          object cxGridDBTableView3DBColumn8: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#21517#31216
            Width = 100
          end
          object cxGridDBTableView3DBColumn9: TcxGridDBColumn
            DataBinding.FieldName = #20013#25991#21517#31216
            Width = 100
          end
          object cxGridDBTableView3DBColumn14: TcxGridDBColumn
            DataBinding.FieldName = #25968#37327
            Width = 100
          end
          object cxGridDBTableView3DBColumn15: TcxGridDBColumn
            DataBinding.FieldName = #25968#37327#21333#20301
            Width = 100
          end
          object cxGridDBTableView3DBColumn16: TcxGridDBColumn
            DataBinding.FieldName = #21333#20215
            Width = 100
          end
          object cxGridDBTableView3DBColumn19: TcxGridDBColumn
            DataBinding.FieldName = #37329#39069
            Width = 100
          end
          object cxGridDBTableView3DBColumn17: TcxGridDBColumn
            DataBinding.FieldName = #25910#36141#21333#20215
            Width = 100
          end
          object cxGridDBTableView3DBColumn18: TcxGridDBColumn
            DataBinding.FieldName = #25910#36141#37329#39069
            Width = 100
          end
        end
        object cxGridLevel3: TcxGridLevel
          GridView = cxGridDBTableView3
        end
      end
    end
  end
  object TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
  end
  object TcxGridPopupMenu
    Grid = cxGrid2
    PopupMenus = <>
  end
  object TcxGridPopupMenu
    Grid = cxGrid3
    PopupMenus = <>
  end
  object PopupMenu: TcxGridPopupMenu
    Grid = cxGrid4
    PopupMenus = <>
  end
  object adqProduct: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'PID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 20
        Value = Null
      end>
    SQL.Strings = (
      'select * from ProductTable where '#20135#21697#32534#21495'=:PID')
    Left = 88
    Top = 64
    object adqProductDSDesigner: TStringField
      FieldName = #20135#21697#32534#21495
    end
    object adqProductOEM: TStringField
      FieldName = 'OEM'#21495
    end
    object adqProductDSDesigner2: TStringField
      FieldName = #23458#25143#21495
    end
    object adqProductDSDesigner1: TStringField
      FieldName = #21378#23478#21495'1'
    end
    object adqProductDSDesigner22: TStringField
      FieldName = #21378#23478#21495'2'
    end
    object adqProductDSDesigner3: TStringField
      FieldName = #21378#23478#21495'3'
    end
    object adqProductDSDesigner4: TStringField
      FieldName = #20135#21697#21517#31216
      Size = 180
    end
    object adqProductDSDesigner5: TStringField
      FieldName = #20013#25991#21517#31216
      Size = 180
    end
    object adqProductDSDesigner6: TStringField
      FieldName = #20135#21697#35268#26684
      Size = 50
    end
    object adqProductDSDesigner7: TStringField
      FieldName = #22806#22411#23610#23544
      Size = 50
    end
    object adqProductDSDesigner8: TStringField
      FieldName = #28023#20851#32534#30721
      Size = 15
    end
    object adqProductDSDesigner9: TStringField
      FieldName = #20135#21697#26465#30721
      Size = 50
    end
    object adqProductDSDesigner10: TStringField
      FieldName = #25968#37327#21333#20301
    end
    object adqProductDSDesigner11: TFloatField
      FieldName = #21333#20214#27611#37325
    end
    object adqProductDSDesigner12: TFloatField
      FieldName = #21333#20214#20928#37325
    end
    object adqProductDSDesigner13: TFloatField
      FieldName = #21333#20214#20307#31215
    end
    object adqProductDSDesigner14: TStringField
      FieldName = #31867#21035
      Size = 200
    end
    object adqProductDSDesigner23: TStringField
      FieldName = #31867#21035'2'
      Size = 200
    end
    object adqProductDSDesigner15: TMemoField
      FieldName = #22791#27880
      BlobType = ftMemo
    end
    object adqProductDSDesigner16: TBlobField
      FieldName = #20135#21697#22270#29255
    end
    object adqProductID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
  end
  object dsProduct: TDataSource
    DataSet = adqProduct
    Left = 152
    Top = 80
  end
  object ADOQuery1: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'PID'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 20
        Value = Null
      end>
    SQL.Strings = (
      'select * from '#21378#23478#20215#26684' where '#20135#21697#32534#21495'=:PID')
    Left = 64
    Top = 146
  end
  object ADOQuery2: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'PID'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 20
        Value = Null
      end>
    SQL.Strings = (
      'select * from '#36141#38144#21512#21516#26126#32454' where '#20135#21697#32534#21495'=:PID')
    Left = 88
    Top = 240
  end
  object ADOQuery3: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'PID'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 20
        Value = Null
      end>
    SQL.Strings = (
      'select * from ContractDetail where '#20135#21697#32534#21495'=:PID')
    Left = 88
    Top = 350
  end
  object ADOQuery4: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'PID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 30
        Value = Null
      end>
    SQL.Strings = (
      'select * from '#26126#32454#25968#25454#19968' where '#20135#21697#32534#21495'=:PID')
    Left = 88
    Top = 470
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 136
    Top = 164
  end
  object DataSource2: TDataSource
    DataSet = ADOQuery2
    Left = 176
    Top = 242
  end
  object DataSource3: TDataSource
    DataSet = ADOQuery3
    Left = 184
    Top = 360
  end
  object DataSource4: TDataSource
    DataSet = ADOQuery4
    Left = 160
    Top = 478
  end
  object adqtemp: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 376
    Top = 146
  end
end
