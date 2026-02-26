inherited FrmFhdEdt: TFrmFhdEdt
  Caption = #21457#36135#21333#32534#36753
  ClientHeight = 675
  ExplicitWidth = 320
  ExplicitHeight = 714
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited Label1: TLabel
      Caption = #30003#35831#21333#21495':'
    end
    inherited TtlLbl: TcxLabel
      Left = 451
      Caption = #21457#36135#21333
      Style.IsFontAssigned = True
      ExplicitLeft = 451
      ExplicitWidth = 70
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      ExplicitHeight = 20
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 603
    TabOrder = 7
    ExplicitTop = 603
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
  end
  inherited PnlHdr: TAutoPanel
    object Label2: TLabel
      Left = 11
      Top = 13
      Width = 48
      Height = 12
      Caption = #21046#21333#26085#26399
    end
    object Label3: TLabel
      Left = 189
      Top = 13
      Width = 48
      Height = 12
      Caption = #23458#25143#31616#31216
    end
    object Label4: TLabel
      Left = 367
      Top = 13
      Width = 48
      Height = 12
      Caption = #23458#25143#21517#31216
    end
    object Label7: TLabel
      Left = 655
      Top = 39
      Width = 48
      Height = 12
      Caption = #20844#21496#25260#22836
    end
    object Label5: TLabel
      Left = 11
      Top = 38
      Width = 48
      Height = 12
      Caption = #25910#36135#22320#22336
    end
    object Label6: TLabel
      Left = 367
      Top = 39
      Width = 48
      Height = 12
      Caption = #21697'    '#29260
    end
    object Label8: TLabel
      Left = 655
      Top = 13
      Width = 48
      Height = 12
      Hint = #19994#21153#21592
      Caption = #30003' '#35831' '#20154
    end
    object Label9: TLabel
      Left = 831
      Top = 13
      Width = 48
      Height = 12
      Caption = #20986#36135#26085#26399
    end
    object RQBox: TcxDBDateEdit
      Left = 65
      Top = 9
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 108
    end
    object KHJCBox: TcxDBButtonEdit
      Left = 243
      Top = 9
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = KHJCBoxPropertiesButtonClick
      Properties.OnValidate = KHJCBoxPropertiesValidate
      TabOrder = 1
      Width = 108
    end
    object KHMCBox: TcxDBTextEdit
      Left = 421
      Top = 9
      DataBinding.DataField = #23458#25143#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 228
    end
    object GSJCBox: TcxDBComboBox
      Left = 708
      Top = 35
      DataBinding.DataField = #20844#21496#25260#22836
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 285
    end
    object ShdzBox: TcxDBTextEdit
      Left = 65
      Top = 35
      DataBinding.DataField = #25910#36135#22320#22336
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 286
    end
    object PPBox: TcxDBTextEdit
      Left = 421
      Top = 35
      DataBinding.DataField = #21697#29260
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 228
    end
    object YwyBox: TcxDBComboBox
      Left = 708
      Top = 9
      DataBinding.DataField = #19994#21153#21592
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 108
    end
    object CHRQBox: TcxDBDateEdit
      Left = 885
      Top = 9
      DataBinding.DataField = #20986#36135#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 108
    end
  end
  inherited PnlDtl: TAutoPanel
    Height = 401
    ExplicitHeight = 401
    inherited PnlTool: TAutoPanel
      Height = 397
      ExplicitHeight = 397
      inherited btnAtt: TSpeedButton
        Top = 232
        ExplicitTop = 232
      end
    end
    inherited cxGrid1: TcxGrid
      Height = 397
      ExplicitHeight = 397
      inherited View1: TcxGridDBTableView
        inherited View1XH: TcxGridDBColumn
          Options.Editing = False
          Styles.Content = SvData.cxStyle10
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
          Width = 90
        end
        object View1HXMC: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1HXMCPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 114
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.ReadOnly = True
          Properties.OnButtonClick = View1CPBHPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Styles.Content = SvData.cxStyle10
          Width = 100
        end
        object View1CPTM: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#26465#30721
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZXSL: TcxGridDBColumn
          DataBinding.FieldName = #35013#31665#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1ZXSLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1XIANH: TcxGridDBColumn
          DataBinding.FieldName = #31665#21495
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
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
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1SLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1XZ: TcxGridDBColumn
          DataBinding.FieldName = #31665#37325
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1XZPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZXZ: TcxGridDBColumn
          DataBinding.FieldName = #24635#31665#37325
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1ZXZPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DJ: TcxGridDBColumn
          DataBinding.FieldName = #21333#20215
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1DJPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle10
          Width = 90
        end
        object View1JE: TcxGridDBColumn
          DataBinding.FieldName = #37329#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0.00'
          Properties.OnValidate = View1JEPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle10
          Width = 100
        end
        object View1XG: TcxGridDBColumn
          DataBinding.FieldName = #31665#35268
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1XGPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1TJ: TcxGridDBColumn
          DataBinding.FieldName = #20307#31215
          PropertiesClassName = 'TcxTextEditProperties'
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
          Width = 150
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
      end
    end
  end
  inherited MsgPnl: TAutoPanel
    Left = 318
    Top = 312
    Width = 353
    Height = 121
    TabOrder = 4
    ExplicitLeft = 318
    ExplicitTop = 312
    ExplicitWidth = 353
    ExplicitHeight = 121
  end
  inherited PnlQs: TAutoPanel
    Top = 639
    TabOrder = 8
    ExplicitTop = 639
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
  object GrpMemo1: TAutoGrpBox [8]
    Left = 0
    Top = 498
    Width = 1015
    Height = 105
    Align = alBottom
    Caption = #22791#27880
    TabOrder = 6
    object MemoBox: TcxDBMemo
      Left = 2
      Top = 14
      Align = alClient
      DataBinding.DataField = #22791#27880
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssVertical
      TabOrder = 0
      Height = 89
      Width = 1011
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'SELECT * FROM '#21457#36135#21333' WHERE ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'SELECT * FROM '#21457#36135#21333#26126#32454' '
      'WHERE ID=0'
      'ORDER BY '#21457#36135#21333#21495','#24207#21495)
  end
end
