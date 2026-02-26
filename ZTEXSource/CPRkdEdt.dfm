inherited FrmCPRkdEdt: TFrmCPRkdEdt
  Caption = #25104#21697#20837#24211#21333#32534#36753
  ClientHeight = 632
  ClientWidth = 1049
  ExplicitTop = 8
  ExplicitWidth = 1065
  ExplicitHeight = 671
  PixelsPerInch = 96
  TextHeight = 12
  inherited FrameSignRS1: TFrameSignRS
    TabOrder = 4
  end
  inherited AutoPanel1: TAutoPanel
    Width = 1049
    ExplicitWidth = 1049
    inherited Label1: TLabel
      Left = 822
      Top = 12
      Width = 48
      Caption = #20837#24211#21333#21495
      ExplicitLeft = 822
      ExplicitTop = 12
      ExplicitWidth = 48
    end
    inherited Image1: TImage
      Top = 1
      ExplicitTop = 1
    end
    inherited QSImg: TImage
      Left = 42
      ExplicitLeft = 42
    end
    object btnScan: TSpeedButton [3]
      Left = 176
      Top = 7
      Width = 65
      Height = 22
      Cursor = crHandPoint
      Caption = #24320#22987#25195#30721
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = btnScanClick
    end
    inherited TtlLbl: TcxLabel
      Left = 468
      Caption = #25104#21697#20837#24211#21333
      Style.IsFontAssigned = True
      ExplicitLeft = 468
      ExplicitWidth = 114
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      Left = 880
      Top = 8
      ExplicitLeft = 880
      ExplicitTop = 8
      ExplicitWidth = 145
      ExplicitHeight = 20
      Width = 145
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 560
    Width = 1049
    ExplicitTop = 560
    ExplicitWidth = 1049
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
    inherited NewBtn: TBitBtn
      TabOrder = 5
    end
    inherited SaveBtn: TBitBtn
      Left = 258
      TabOrder = 1
      ExplicitLeft = 258
    end
    inherited SaveAsBtn: TBitBtn
      Left = 526
      TabOrder = 6
      ExplicitLeft = 526
    end
    inherited DelBtn: TBitBtn
      Left = 658
      Top = 5
      TabOrder = 3
      ExplicitLeft = 658
      ExplicitTop = 5
    end
    inherited PrintBtn: TBitBtn
      Left = 791
      Top = 5
      TabOrder = 4
      ExplicitLeft = 791
      ExplicitTop = 5
    end
    inherited ExitBtn: TBitBtn
      Left = 924
      ExplicitLeft = 924
    end
    inherited SubmitBtn: TBitBtn
      Left = 393
      TabOrder = 2
      ExplicitLeft = 393
    end
  end
  inherited PnlHdr: TAutoPanel
    Width = 1049
    Height = 38
    ExplicitWidth = 1049
    ExplicitHeight = 38
    object Label2: TLabel
      Left = 17
      Top = 13
      Width = 48
      Height = 12
      Caption = #21046#21333#26085#26399
    end
    object Label4: TLabel
      Left = 286
      Top = 13
      Width = 48
      Height = 12
      Caption = #36865#36135#26085#26399
    end
    object Label3: TLabel
      Left = 822
      Top = 13
      Width = 48
      Height = 12
      Caption = #25152#23646#20844#21496
    end
    object LabelCK: TLabel
      Left = 556
      Top = 13
      Width = 48
      Height = 12
      Caption = #20179#24211#21517#31216
    end
    object ZDRQBox: TcxDBDateEdit
      Left = 71
      Top = 9
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 145
    end
    object SHRQBox: TcxDBDateEdit
      Left = 341
      Top = 9
      DataBinding.DataField = #36865#36135#26085#26399
      DataBinding.DataSource = dsMain
      Properties.ShowTime = False
      TabOrder = 1
      Width = 145
    end
    object GSTTBox: TcxDBComboBox
      Left = 880
      Top = 9
      DataBinding.DataField = #20844#21496#25260#22836
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 145
    end
    object StockBox: TcxDBComboBox
      Left = 610
      Top = 9
      DataBinding.DataField = #20179#24211#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 145
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 73
    Width = 1049
    Height = 487
    ExplicitTop = 73
    ExplicitWidth = 1049
    ExplicitHeight = 487
    inherited PnlTool: TAutoPanel
      Left = 966
      Height = 483
      ExplicitLeft = 966
      ExplicitHeight = 483
      object btn4: TSpeedButton
        Tag = 99
        Left = 6
        Top = 235
        Width = 72
        Height = 19
        Cursor = crHandPoint
        Hint = #26681#25454#24403#21069#20837#24211#21333#20840#37096#29983#25104#20986#24211#21333
        Caption = #20840#37096#20986#24211
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = [fsUnderline]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btn4Click
      end
    end
    inherited cxGrid1: TcxGrid
      Width = 964
      Height = 483
      ExplicitWidth = 964
      ExplicitHeight = 483
      inherited View1: TcxGridDBTableView
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#34892
            Kind = skCount
            FieldName = #20135#21697#21517#31216
            Column = View1CPMC
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #31665#25968
            Column = View1XS
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #32467#31639#25968#37327
            Column = View1JSSL
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #21547#31246#37329#39069
            Column = View1Amount
          end>
        object View1LZM: TcxGridDBColumn
          DataBinding.FieldName = #27969#36716#30721
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1LZMPropertiesButtonClick
          Properties.OnValidate = View1LZMPropertiesValidate
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DDH: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1DDHPropertiesButtonClick
          Properties.OnValidate = View1DDHPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YWY: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1SCBM: TcxGridDBColumn
          DataBinding.FieldName = #29983#20135#37096#38376
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1CPBHPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CPTM: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#26465#30721
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1CPTMPropertiesButtonClick
          Properties.OnValidate = View1CPTMPropertiesValidate
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1CPMCPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1HXMC: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1COLOR: TcxGridDBColumn
          DataBinding.FieldName = #39068#33394
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1SLDW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1XS: TcxGridDBColumn
          DataBinding.FieldName = #31665#25968
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1XSPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1MXSL: TcxGridDBColumn
          DataBinding.FieldName = #27599#31665#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1MXSLPropertiesValidate
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Styles.Content = SvData.cxStyle11
          Width = 80
        end
        object View1ZXSL: TcxGridDBColumn
          DataBinding.FieldName = #35013#31665#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1MXSLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1JSSL: TcxGridDBColumn
          DataBinding.FieldName = #32467#31639#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1JSSLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1SLC: TcxGridDBColumn
          DataBinding.FieldName = #27425#21697#25968#37327
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1Price: TcxGridDBColumn
          DataBinding.FieldName = #21547#31246#21333#20215
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1PricePropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1Amount: TcxGridDBColumn
          DataBinding.FieldName = #21547#31246#37329#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0.00'
          Properties.OnValidate = View1AmountPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CFQ: TcxGridDBColumn
          DataBinding.FieldName = #24211#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1NW: TcxGridDBColumn
          DataBinding.FieldName = #37325#37327
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1PKNW: TcxGridDBColumn
          DataBinding.FieldName = #21253#35013#37325#37327
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1PKSIZE: TcxGridDBColumn
          DataBinding.FieldName = #32440#31665#23610#23544
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1MT: TcxGridDBColumn
          DataBinding.FieldName = #21787#22836
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Width = 80
        end
      end
    end
  end
  inherited MsgPnl: TAutoPanel
    Left = 341
    Top = 359
    Width = 334
    Height = 73
    TabOrder = 5
    ExplicitLeft = 341
    ExplicitTop = 359
    ExplicitWidth = 334
    ExplicitHeight = 73
  end
  inherited PnlQs: TAutoPanel
    Top = 596
    Width = 1049
    ExplicitTop = 596
    ExplicitWidth = 1049
    inherited QSBtn: TBitBtn
      Left = 215
      ExplicitLeft = 215
    end
    inherited unQSBtn: TBitBtn
      Left = 494
      ExplicitLeft = 494
    end
    inherited BitBtn1: TBitBtn
      Left = 806
      ExplicitLeft = 806
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
    inherited BitBtn2: TBitBtn
      TabOrder = 3
    end
  end
  inherited attGrpBox: TAutoGrpBox
    TabOrder = 3
    inherited cxListView1: TcxListView
      Style.IsFontAssigned = True
    end
  end
  inherited ClassTimer: TTimer
    Left = 542
    Top = 318
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#25104#21697#20837#24211#21333' WHERE ID=0')
    Left = 446
    Top = 286
  end
  inherited dsMain: TDataSource
    Left = 574
    Top = 286
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    AfterOpen = cdsDtlAfterOpen
    AfterPost = cdsDtlAfterPost
    SQL.Strings = (
      'Select * From '#20179#24211'_'#25104#21697#20837#24211#21333#26126#32454' '
      'WHERE ID=0'
      'ORDER BY '#20837#24211#21333#21495','#24207#21495)
    Left = 478
    Top = 286
  end
  inherited dsDtl: TDataSource
    Left = 542
    Top = 286
  end
  inherited OpenTimer: TTimer
    Left = 510
    Top = 318
  end
  inherited POPMustInPut: TPopupMenu
    Left = 478
    Top = 318
    object N1: TMenuItem
      Caption = '-'
    end
    object hxscMnu: TMenuItem
      Caption = #33258#21160#26680#38144#29983#20135#25968#25454
      OnClick = hxscMnuClick
    end
  end
  inherited cxMenu1: TcxGridPopupMenu
    Left = 510
    Top = 286
  end
  inherited GridSaveMenu: TPopupMenu
    Left = 446
    Top = 318
  end
end
