inherited FrmFHJHEdt: TFrmFHJHEdt
  Caption = #21457#36135#35745#21010#32534#36753
  ClientHeight = 628
  ExplicitTop = 8
  ExplicitHeight = 667
  PixelsPerInch = 96
  TextHeight = 12
  inherited MsgPnl: TAutoPanel [0]
    Width = 353
    Height = 121
    TabOrder = 2
    ExplicitWidth = 353
    ExplicitHeight = 121
  end
  inherited FrameSignRS1: TFrameSignRS [1]
  end
  inherited AutoPanel1: TAutoPanel [2]
    inherited Label1: TLabel
      Caption = #35745#21010#21495#30721':'
    end
    inherited TtlLbl: TcxLabel
      Left = 434
      Top = 4
      Caption = #21457#36135#35745#21010
      Style.IsFontAssigned = True
      ExplicitLeft = 434
      ExplicitTop = 4
      ExplicitWidth = 92
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      ExplicitHeight = 20
    end
  end
  inherited AutoPanel2: TAutoPanel [3]
    Top = 556
    ExplicitTop = 556
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
    inherited SaveBtn: TBitBtn
      TabOrder = 1
    end
    inherited SaveAsBtn: TBitBtn
      TabOrder = 4
    end
    inherited SubmitBtn: TBitBtn
      TabOrder = 2
    end
  end
  inherited PnlHdr: TAutoPanel [4]
    Height = 112
    ExplicitHeight = 112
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
      Left = 367
      Top = 39
      Width = 48
      Height = 12
      Caption = #25152#23646#20844#21496
    end
    object Label5: TLabel
      Left = 11
      Top = 39
      Width = 48
      Height = 12
      Caption = #19994' '#21153' '#21592
    end
    object lbl1: TLabel
      Left = 189
      Top = 40
      Width = 48
      Height = 12
      Caption = #38144#21806#31867#22411
    end
    object lbl2: TLabel
      Left = 665
      Top = 39
      Width = 48
      Height = 12
      Caption = #22791'   '#27880'1'
    end
    object lbl4: TLabel
      Left = 11
      Top = 13
      Width = 48
      Height = 12
      Caption = #21457' '#31080' '#21495
    end
    object lbl3: TLabel
      Left = 11
      Top = 64
      Width = 48
      Height = 12
      Caption = #21046#21333#26085#26399
    end
    object lbl5: TLabel
      Left = 189
      Top = 64
      Width = 48
      Height = 12
      Caption = #21457#36135#26085#26399
    end
    object lbl6: TLabel
      Left = 367
      Top = 66
      Width = 48
      Height = 12
      Caption = #24065'    '#21035
    end
    object lbl7: TLabel
      Left = 513
      Top = 66
      Width = 48
      Height = 12
      Caption = #35013#31665#31665#22411
    end
    object lbl8: TLabel
      Left = 665
      Top = 13
      Width = 48
      Height = 12
      Hint = #26159#21542#20998#25209#35013#36816
      Caption = #20998#25209#35013#36816
    end
    object lbl9: TLabel
      Left = 833
      Top = 13
      Width = 48
      Height = 12
      Hint = #28322#30701#35013
      Caption = #28322#30701#35013#29575
    end
    object Bevel1: TBevel
      Left = 4
      Top = 85
      Width = 645
      Height = 2
      Shape = bsTopLine
    end
    object Label2: TLabel
      Left = 11
      Top = 92
      Width = 48
      Height = 12
      Caption = #39564#36135#29366#24577
    end
    object Label6: TLabel
      Left = 189
      Top = 93
      Width = 48
      Height = 12
      Caption = #39564' '#36135' '#20154
    end
    object Label8: TLabel
      Left = 367
      Top = 91
      Width = 48
      Height = 12
      Caption = #39564#36135#26085#26399
    end
    object Label9: TLabel
      Left = 665
      Top = 78
      Width = 48
      Height = 12
      Caption = #22791'   '#27880'2'
    end
    object KHJCBox: TcxDBButtonEdit
      Left = 243
      Top = 9
      DataBinding.DataField = #20080#26041#31616#31216
      DataBinding.DataSource = dsMain
      ParentShowHint = False
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.CharCase = ecUpperCase
      Properties.OnButtonClick = KHJCBoxPropertiesButtonClick
      Properties.OnValidate = KHJCBoxPropertiesValidate
      ShowHint = True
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
      Left = 421
      Top = 35
      DataBinding.DataField = #25152#23646#20844#21496
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 228
    end
    object YWYBox: TcxDBComboBox
      Left = 65
      Top = 35
      DataBinding.DataField = #19994#21153#21592
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 108
    end
    object XSLXBox: TcxDBComboBox
      Left = 243
      Top = 35
      DataBinding.DataField = #38144#21806#31867#22411
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #20869#38144
        #22806#38144)
      TabOrder = 6
      Width = 108
    end
    object cxDBMemo1: TcxDBMemo
      Left = 719
      Top = 35
      DataBinding.DataField = #22791#27880
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      OnDblClick = cxDBMemo1DblClick
      Height = 37
      Width = 274
    end
    object FPHBox: TcxDBButtonEdit
      Left = 65
      Top = 9
      DataBinding.DataField = #21457#31080#21495
      DataBinding.DataSource = dsMain
      ParentShowHint = False
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = FPHBoxPropertiesButtonClick
      ShowHint = True
      TabOrder = 0
      Width = 108
    end
    object RQBox: TcxDBDateEdit
      Left = 65
      Top = 61
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 9
      Width = 108
    end
    object FHRQBox: TcxDBDateEdit
      Left = 243
      Top = 61
      DataBinding.DataField = #21457#36135#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 10
      Width = 108
    end
    object BBBox: TcxDBComboBox
      Left = 421
      Top = 61
      DataBinding.DataField = #24065#21035
      DataBinding.DataSource = dsMain
      TabOrder = 11
      Width = 84
    end
    object boxXX: TcxDBComboBox
      Left = 565
      Top = 61
      DataBinding.DataField = #35013#31665#31665#22411
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        'CY'
        'CFS')
      TabOrder = 12
      Width = 84
    end
    object BoxFP: TcxDBComboBox
      Left = 719
      Top = 9
      DataBinding.DataField = #26159#21542#20998#25209#35013#36816
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #26159
        #21542)
      TabOrder = 3
      Width = 108
    end
    object BoxYDZ: TcxDBComboBox
      Left = 885
      Top = 9
      DataBinding.DataField = #28322#30701#35013
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #177'0%'
        #177'5%'
        #177'10%')
      TabOrder = 4
      Width = 108
    end
    object YHZTBox: TcxDBComboBox
      Left = 65
      Top = 88
      DataBinding.DataField = #39564#36135#29366#24577
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        '--'
        #39564#36135#20013
        #24050#39564#36135
        #39564#36135#24322#24120)
      TabOrder = 14
      Width = 108
    end
    object YHRBox: TcxDBComboBox
      Left = 243
      Top = 88
      DataBinding.DataField = #39564#36135#20154
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #20869#38144
        #22806#38144)
      TabOrder = 15
      Width = 108
    end
    object YHRQBox: TcxDBDateEdit
      Left = 421
      Top = 88
      DataBinding.DataField = #39564#36135#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 16
      Width = 108
    end
    object cxDBMemo2: TcxDBMemo
      Left = 719
      Top = 74
      DataBinding.DataField = #22791#27880'2'
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssVertical
      TabOrder = 13
      OnDblClick = cxDBMemo2DblClick
      Height = 37
      Width = 274
    end
  end
  inherited PnlDtl: TAutoPanel [5]
    Top = 147
    Height = 409
    TabOrder = 3
    ExplicitTop = 147
    ExplicitHeight = 409
    inherited PnlTool: TAutoPanel
      Height = 405
      ExplicitHeight = 405
    end
    inherited cxGrid1: TcxGrid
      Height = 405
      PopupMenu = GridPopMenu
      ExplicitHeight = 405
      inherited View1: TcxGridDBTableView
        PopupMenu = GridPopMenu
        OptionsView.HeaderHeight = 40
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
          Styles.Content = SvData.cxStyle10
          Width = 90
        end
        object View1CPBH: TcxGridDBColumn
          Caption = 'SKU'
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
        object View1KB: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1HH: TcxGridDBColumn
          DataBinding.FieldName = #36135#21495
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1KHPO: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143'PO'#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1TM: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#26465#30721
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
          Properties.ReadOnly = True
          Properties.OnButtonClick = View1CPBHPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Styles.Content = SvData.cxStyle10
          Width = 120
        end
        object View1ZWMC: TcxGridDBColumn
          DataBinding.FieldName = #20013#25991#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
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
        object View1MF: TcxGridDBColumn
          DataBinding.FieldName = #38376#24133
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 57
        end
        object View1KZ: TcxGridDBColumn
          DataBinding.FieldName = #20811#37325
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 63
        end
        object View1SLDW: TcxGridDBColumn
          Caption = #21333#20301
          DataBinding.FieldName = #25968#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.OnValidate = View1SLDWPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle10
          Width = 50
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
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
          Properties.OnValidate = View1DJPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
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
          Styles.Content = SvData.cxStyle10
          Width = 100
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
        object View1DXS: TcxGridDBColumn
          Caption = #21253#35013'/'#21333#31665#25968
          DataBinding.FieldName = #21333#31665#25968
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1DXSPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1XG: TcxGridDBColumn
          Caption = #31665#35268'('#38271'x'#23485'x'#39640'cm)'
          DataBinding.FieldName = #31665#35268
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1XGPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 125
        end
        object View1DT: TcxGridDBColumn
          DataBinding.FieldName = #21333#20214#20307#31215
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DecimalPlaces = 3
          Properties.DisplayFormat = '0.000'
          Properties.OnValidate = View1DTPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1TJ: TcxGridDBColumn
          DataBinding.FieldName = #20307#31215
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DecimalPlaces = 3
          Properties.DisplayFormat = '0.000'
          Properties.OnValidate = View1TJPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DGW: TcxGridDBColumn
          Caption = #21333#31665#27611#37325
          DataBinding.FieldName = #21333#20214#27611#37325
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1DGWPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DNW: TcxGridDBColumn
          Caption = #21333#31665#20928#37325
          DataBinding.FieldName = #21333#20214#20928#37325
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1DNWPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1GW: TcxGridDBColumn
          DataBinding.FieldName = #27611#37325
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1GWPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1NW: TcxGridDBColumn
          DataBinding.FieldName = #20928#37325
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1NWPropertiesValidate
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
        object View1dwTS: TcxGridDBColumn
          DataBinding.FieldName = #21333#20301#26465#25968
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1dwTSPropertiesValidate
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1dtSL: TcxGridDBColumn
          DataBinding.FieldName = #21333#26465#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1dtSLPropertiesValidate
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
      end
    end
  end
  inherited attGrpBox: TAutoGrpBox [6]
    inherited cxListView1: TcxListView
      Style.IsFontAssigned = True
    end
  end
  inherited PnlQs: TAutoPanel [7]
    Top = 592
    ExplicitTop = 592
    inherited QSBtn: TBitBtn
      TabOrder = 1
    end
    inherited unQSBtn: TBitBtn
      TabOrder = 2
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
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'SELECT * FROM '#21457#36135#35745#21010' WHERE ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    BeforePost = cdsDtlBeforePost
    SQL.Strings = (
      'SELECT * FROM '#21457#36135#35745#21010#26126#32454' '
      'WHERE ID=0'
      'ORDER BY '#35745#21010#21495','#24207#21495)
  end
  inherited actlstPub1: TActionList
    Left = 552
    Top = 208
  end
  object GridPopMenu: TPopupMenu
    OnPopup = GridPopMenuPopup
    Left = 171
    Top = 294
    object SKU1: TMenuItem
      Caption = 'SKU='#23458#25143#20135#21697#32534#21495
      Hint = #23458#25143#20135#21697#32534#21495
      Visible = False
      OnClick = SKU1Click
    end
    object SKU2: TMenuItem
      Caption = 'SKU='#23458#25143'PO'#21495
      Hint = #23458#25143'PO'#21495
      Visible = False
      OnClick = SKU1Click
    end
    object SKU3: TMenuItem
      Caption = 'SKU='#36135#21495
      Hint = #36135#21495
      Visible = False
      OnClick = SKU1Click
    end
    object N1: TMenuItem
      Caption = '-'
      Visible = False
    end
    object SKU4: TMenuItem
      Caption = 'SKU-'#36861#21152'-'#36135#21495
      Hint = #36135#21495
      Visible = False
      OnClick = SKU1Click
    end
    object SKU5: TMenuItem
      Caption = 'SKU-'#36861#21152'-'#23458#25143'PO'#21495
      Hint = #23458#25143'PO'#21495
      Visible = False
      OnClick = SKU1Click
    end
    object SKU6: TMenuItem
      Caption = 'SKU-'#36861#21152'-'#23458#25143#20135#21697#32534#21495
      Hint = #23458#25143#20135#21697#32534#21495
      Visible = False
      OnClick = SKU1Click
    end
    object N2: TMenuItem
      Caption = '-'
      Visible = False
    end
    object SKUSet: TMenuItem
      Caption = 'SKU'#21462#20540#35268#21017#35774#32622
      Visible = False
      OnClick = SKUSetClick
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object ExportMnu: TMenuItem
      Caption = #23548#20986#34920#26684#25968#25454'(&E)'
      OnClick = ExportMnuClick
    end
    object N3spc: TMenuItem
      Caption = '-'
    end
    object MnuFreshPrice: TMenuItem
      Caption = #37325#26032'('#20174#21512#21516')'#21047#26032#21333#20215'(&R)'
      OnClick = MnuFreshPriceClick
    end
  end
end
