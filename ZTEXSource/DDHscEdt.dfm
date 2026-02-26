inherited FrmDDHscEdt: TFrmDDHscEdt
  Caption = #35746#21333#36710#38388#25968#25454#32479#35745#34920
  ExplicitWidth = 819
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited Label1: TLabel
      Width = 42
      Caption = #35746#21333#21495':'
      ExplicitWidth = 42
    end
    inherited TtlLbl: TcxLabel
      Left = 301
      Caption = #35746#21333#36710#38388#25968#25454#32479#35745#34920
      Style.IsFontAssigned = True
      ExplicitLeft = 301
      ExplicitWidth = 202
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
          Visible = False
        end>
      Properties.ReadOnly = True
      ExplicitHeight = 20
    end
  end
  inherited AutoPanel2: TAutoPanel
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
    inherited NewBtn: TBitBtn
      Visible = False
    end
    inherited DelBtn: TBitBtn
      Visible = True
    end
  end
  inherited PnlHdr: TAutoPanel
    Height = 38
    ExplicitHeight = 38
    object lbl1: TLabel
      Left = 16
      Top = 13
      Width = 66
      Height = 12
      Caption = #32479#35745#24320#22987#26085':'
    end
    object lbl2: TLabel
      Left = 208
      Top = 13
      Width = 66
      Height = 12
      Caption = #32479#35745#32467#26463#26085':'
    end
    object lbl3: TLabel
      Left = 408
      Top = 13
      Width = 54
      Height = 12
      Caption = #19994' '#21153' '#21592':'
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 80
      Top = 9
      TabOrder = 0
      Width = 121
    end
    object cxDBDateEdit2: TcxDBDateEdit
      Left = 272
      Top = 9
      TabOrder = 1
      Width = 121
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 464
      Top = 9
      TabOrder = 2
      Width = 121
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 73
    Height = 470
    ExplicitTop = 73
    ExplicitHeight = 411
    inherited PnlTool: TAutoPanel
      Height = 407
      Visible = False
      ExplicitHeight = 407
    end
    inherited cxGrid1: TcxGrid
      Height = 407
      ExplicitHeight = 407
      inherited View1: TcxGridDBTableView
        OnFocusedItemChanged = View1FocusedItemChanged
        inherited View1XH: TcxGridDBColumn
          Visible = False
          Styles.Content = SvData.cxStyle10
        end
        object View1HXZWMC: TcxGridDBColumn
          Tag = 99
          DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Styles.Content = SvData.cxStyle10
          Width = 80
        end
        object View1CPGG: TcxGridDBColumn
          Tag = 99
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Styles.Content = SvData.cxStyle10
          Width = 80
        end
        object View1DBColumn4: TcxGridDBColumn
          Tag = 99
          DataBinding.FieldName = #39068#33394
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Styles.Content = SvData.cxStyle10
          Width = 80
        end
        object View1SLDW: TcxGridDBColumn
          Tag = 99
          DataBinding.FieldName = #25968#37327#21333#20301
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Styles.Content = SvData.cxStyle10
          Width = 80
        end
        object View1SL: TcxGridDBColumn
          Tag = 99
          DataBinding.FieldName = #25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Styles.Content = SvData.cxStyle10
          Width = 80
        end
        object View1CJS: TcxGridDBColumn
          DataBinding.FieldName = #35009#21098#25968
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1CJSPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CJSLRR: TcxGridDBColumn
          DataBinding.FieldName = #35009#21098#25968#24405#20837#20154
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle10
          Width = 80
        end
        object View1FRS: TcxGridDBColumn
          DataBinding.FieldName = #32541#32427#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1FRSLRR: TcxGridDBColumn
          DataBinding.FieldName = #32541#32427#25968#24405#20837#20154
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
        object View1JYS: TcxGridDBColumn
          DataBinding.FieldName = #26816#39564#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1JYSLRR: TcxGridDBColumn
          DataBinding.FieldName = #26816#39564#25968#24405#20837#20154
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
        object View1KKS: TcxGridDBColumn
          DataBinding.FieldName = #25335#25187#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1KKSLRR: TcxGridDBColumn
          DataBinding.FieldName = #25335#25187#25968#24405#20837#20154
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
        object View1BZS: TcxGridDBColumn
          DataBinding.FieldName = #21253#35013#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1BZSLRR: TcxGridDBColumn
          DataBinding.FieldName = #21253#35013#25968#24405#20837#20154
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
        object View1DKS: TcxGridDBColumn
          DataBinding.FieldName = #25171#23380#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DKSLRR: TcxGridDBColumn
          DataBinding.FieldName = #25171#23380#25968#24405#20837#20154
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
        object View1YKS: TcxGridDBColumn
          DataBinding.FieldName = #39564#25187#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YKSLRR: TcxGridDBColumn
          DataBinding.FieldName = #39564#25187#25968#24405#20837#20154
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
        object View1CPS: TcxGridDBColumn
          DataBinding.FieldName = #27425#21697#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CPSLRR: TcxGridDBColumn
          DataBinding.FieldName = #27425#21697#25968#24405#20837#20154
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
        object View1DXS: TcxGridDBColumn
          DataBinding.FieldName = #25171#31665#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DXSLRR: TcxGridDBColumn
          DataBinding.FieldName = #25171#31665#25968#24405#20837#20154
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
        object View1WHS: TcxGridDBColumn
          DataBinding.FieldName = #23614#36135#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1WHSLRR: TcxGridDBColumn
          DataBinding.FieldName = #23614#36135#25968#24405#20837#20154
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
      end
    end
  end
  inherited PnlQs: TAutoPanel
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
    inherited BitBtn2: TBitBtn
      TabOrder = 2
    end
  end
  inherited cdsMain: TADOQuery
    SQL.Strings = (
      'Select * from '#35746#21333#21495#34920
      'Where ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * from '#35746#21333#36710#38388#25968#25454#32479#35745#34920
      'Where '#35746#21333#21495'='#39#39
      'Order By '#20256#36882#21333#26126#32454'ID')
  end
end
