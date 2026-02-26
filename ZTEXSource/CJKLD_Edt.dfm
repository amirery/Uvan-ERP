inherited FrmCjkldEdt: TFrmCjkldEdt
  Caption = #35009#21098#24320#26009#21333#32534#36753
  ExplicitWidth = 320
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited Label1: TLabel
      Caption = #24320#26009#21333#21495':'
    end
    inherited TtlLbl: TcxLabel
      Caption = #35009#21098#24320#26009#21333
      Style.IsFontAssigned = True
      ExplicitWidth = 114
    end
  end
  inherited AutoPanel2: TAutoPanel
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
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
    Height = 38
    ExplicitHeight = 38
    object Label2: TLabel
      Left = 24
      Top = 13
      Width = 30
      Height = 12
      Caption = #32452#21495':'
    end
    object Label3: TLabel
      Left = 256
      Top = 13
      Width = 42
      Height = 12
      Caption = #35746#21333#21495':'
    end
    object Label4: TLabel
      Left = 498
      Top = 13
      Width = 54
      Height = 12
      Caption = #24320#21333#26085#26399':'
    end
    object BoxZH: TcxDBComboBox
      Left = 60
      Top = 9
      DataBinding.DataField = #32452#21495
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 154
    end
    object BoxDDH: TcxDBButtonEdit
      Left = 304
      Top = 9
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxDDHPropertiesButtonClick
      Properties.OnValidate = BoxDDHPropertiesValidate
      TabOrder = 1
      Width = 154
    end
    object BoxRQ: TcxDBDateEdit
      Left = 552
      Top = 9
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 154
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 73
    Height = 470
    ExplicitTop = 73
    ExplicitHeight = 470
    inherited PnlTool: TAutoPanel
      Height = 466
      ExplicitHeight = 466
    end
    inherited cxGrid1: TcxGrid
      Height = 466
      ExplicitHeight = 466
      inherited View1: TcxGridDBTableView
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '0'#26465#35760#24405
            Kind = skCount
            FieldName = #20135#21697#32534#21495
            Column = View1CPBH
          end
          item
            Kind = skSum
            FieldName = #35009#21098#24320#21333#25968
            Column = View1CJKDS
          end>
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
          Width = 96
        end
        object View1KHCPBH: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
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
          Width = 118
        end
        object View1HXMC: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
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
          Width = 118
        end
        object View1CPGG: TcxGridDBColumn
          Caption = #25104#21697#23610#23544'('#35268#26684')'
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 120
        end
        object View1ZJCC: TcxGridDBColumn
          DataBinding.FieldName = #35009#21098#23610#23544
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 98
        end
        object View1DDSL: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Width = 80
        end
        object View1DWYL: TcxGridDBColumn
          DataBinding.FieldName = #21333#20301#29992#26009
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1DWYLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CJKDS: TcxGridDBColumn
          DataBinding.FieldName = #35009#21098#24320#21333#25968
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1CJKDSPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1LJ1: TcxGridDBColumn
          DataBinding.FieldName = #32047#35745#35009#21098#24320#21333#25968
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Width = 90
        end
        object View1JHYL: TcxGridDBColumn
          DataBinding.FieldName = #35745#21010#29992#26009
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1JHYLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1SJCJS: TcxGridDBColumn
          DataBinding.FieldName = #23454#38469#35009#21098#25968
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1SJCJSPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1LJ2: TcxGridDBColumn
          DataBinding.FieldName = #32047#35745#23454#38469#35009#21098#25968
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Width = 90
        end
        object View1SJLLYL: TcxGridDBColumn
          DataBinding.FieldName = #23454#38469#29702#35770#29992#26009
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1SJLLYLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 105
        end
        object View1SJTL: TcxGridDBColumn
          DataBinding.FieldName = #23454#38469#25302#26009
          PropertiesClassName = 'TcxTextEditProperties'
          GroupSummaryAlignment = taCenter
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
      end
    end
  end
  inherited PnlQs: TAutoPanel
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'SELECT * FROM '#35009#21098#24320#26009#21333' WHERE ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    BeforePost = cdsDtlBeforePost
    SQL.Strings = (
      'SELECT * FROM '#35009#21098#24320#26009#21333#26126#32454' WHERE ID=0')
  end
end
