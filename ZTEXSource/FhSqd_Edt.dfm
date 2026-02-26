inherited FrmFhSqdEdt: TFrmFhSqdEdt
  Caption = #21457#36135#30003#35831#21333#32534#36753
  ExplicitWidth = 320
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited Label1: TLabel
      Caption = #30003#35831#21333#21495':'
    end
    inherited TtlLbl: TcxLabel
      Left = 451
      Caption = #21457#36135#30003#35831#21333
      Style.IsFontAssigned = True
      ExplicitLeft = 451
      ExplicitWidth = 114
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      ExplicitHeight = 20
    end
  end
  inherited AutoPanel2: TAutoPanel
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
    inherited SaveBtn: TBitBtn
      TabOrder = 2
    end
    inherited SaveAsBtn: TBitBtn
      TabOrder = 4
    end
    inherited DelBtn: TBitBtn
      TabOrder = 5
    end
    inherited PrintBtn: TBitBtn
      TabOrder = 6
    end
    inherited ExitBtn: TBitBtn
      TabOrder = 7
    end
    inherited SubmitBtn: TBitBtn
      TabOrder = 3
    end
  end
  inherited PnlHdr: TAutoPanel
    Height = 37
    ExplicitTop = 48
    ExplicitHeight = 37
    object Label2: TLabel
      Left = 11
      Top = 13
      Width = 48
      Height = 12
      Caption = #30003#35831#26085#26399
    end
    object Label3: TLabel
      Left = 189
      Top = 13
      Width = 48
      Height = 12
      Caption = #20080#26041#31616#31216
    end
    object Label4: TLabel
      Left = 367
      Top = 13
      Width = 48
      Height = 12
      Caption = #20080#26041#21517#31216
    end
    object Label7: TLabel
      Left = 832
      Top = 13
      Width = 48
      Height = 12
      Caption = #20844#21496#25260#22836
    end
    object Label5: TLabel
      Left = 663
      Top = 13
      Width = 36
      Height = 12
      Caption = #30003#35831#20154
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
      DataBinding.DataField = #20080#26041#31616#31216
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
      DataBinding.DataField = #20080#26041#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 228
    end
    object GSJCBox: TcxDBComboBox
      Left = 885
      Top = 9
      DataBinding.DataField = #21334#26041#31616#31216
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 108
    end
    object SQRBox: TcxDBComboBox
      Left = 706
      Top = 9
      DataBinding.DataField = #30003#35831#20154
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 108
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 72
    Height = 471
    ExplicitTop = 72
    ExplicitHeight = 471
    inherited PnlTool: TAutoPanel
      Height = 467
      ExplicitHeight = 467
    end
    inherited cxGrid1: TcxGrid
      Height = 467
      ExplicitHeight = 467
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
          Options.Editing = False
          Styles.Content = SvData.cxStyle10
          Width = 90
        end
        object View1CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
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
          Width = 90
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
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
          Width = 120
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
        object View1COLOR: TcxGridDBColumn
          DataBinding.FieldName = #39068#33394
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle10
          Width = 70
        end
        object View1SLDW: TcxGridDBColumn
          Caption = #21333#20301
          DataBinding.FieldName = #25968#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle10
          Width = 50
        end
        object View1CHSL: TcxGridDBColumn
          DataBinding.FieldName = #20986#36135#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1CHSLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1DJ: TcxGridDBColumn
          DataBinding.FieldName = #21333#20215
          PropertiesClassName = 'TcxTextEditProperties'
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
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle10
          Width = 100
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 150
        end
      end
    end
  end
  inherited MsgPnl: TAutoPanel
    Width = 353
    Height = 121
    ExplicitWidth = 353
    ExplicitHeight = 121
  end
  inherited PnlQs: TAutoPanel
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'SELECT * FROM '#21457#36135#30003#35831#21333' WHERE ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'SELECT * FROM '#21457#36135#30003#35831#21333#26126#32454' '
      'WHERE ID=0'
      'ORDER BY '#30003#35831#21333#21495','#24207#21495)
  end
end
