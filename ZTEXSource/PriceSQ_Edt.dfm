inherited FrmPriceSQEdt: TFrmPriceSQEdt
  Caption = #20215#26684#23457#25209#34920
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited Label1: TLabel
      Caption = #25209#27425#21495#30721':'
    end
    inherited TtlLbl: TcxLabel
      Caption = #20215#26684#23457#25209#34920
      Style.IsFontAssigned = True
      ExplicitWidth = 114
    end
  end
  inherited AutoPanel2: TAutoPanel
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited PnlHdr: TAutoPanel
    Height = 32
    ExplicitHeight = 32
    object Label2: TLabel
      Left = 215
      Top = 9
      Width = 54
      Height = 12
      Caption = #20215#26684#31867#22411':'
    end
    object Label3: TLabel
      Left = 8
      Top = 9
      Width = 54
      Height = 12
      Caption = #25552#20132#26085#26399':'
    end
    object Label4: TLabel
      Left = 422
      Top = 9
      Width = 54
      Height = 12
      Caption = #31614#23457#29366#24577':'
    end
    object Label5: TLabel
      Left = 629
      Top = 9
      Width = 54
      Height = 12
      Caption = #21046' '#21333' '#20154':'
    end
    object BoxLX: TcxDBComboBox
      Left = 271
      Top = 6
      DataBinding.DataField = #31867#22411
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #22806#38144
        #38144#21806
        #37319#36141)
      Properties.OnCloseUp = BoxLXPropertiesCloseUp
      Properties.OnValidate = BoxLXPropertiesValidate
      TabOrder = 1
      Width = 121
    end
    object BoxRQ: TcxDBDateEdit
      Left = 64
      Top = 6
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 121
    end
    object BoxZT: TcxDBTextEdit
      Tag = 99
      Left = 479
      Top = 6
      DataBinding.DataField = #31614#23457#29366#24577
      DataBinding.DataSource = dsMain
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 121
    end
    object BoxZD: TcxDBTextEdit
      Tag = 99
      Left = 686
      Top = 6
      DataBinding.DataField = #21046#21333#20154
      DataBinding.DataSource = dsMain
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 3
      Width = 121
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 67
    Height = 476
    ExplicitTop = 67
    ExplicitHeight = 476
    inherited PnlTool: TAutoPanel
      Height = 472
      ExplicitHeight = 472
      inherited btnAtt: TSpeedButton
        Top = 443
        ExplicitTop = 443
      end
      object BoxLSJG: TcxDBMemo
        Left = 3
        Top = 212
        DataBinding.DataField = #21382#21490#20215#26684
        DataBinding.DataSource = dsDtl
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 0
        Height = 225
        Width = 77
      end
    end
    inherited cxGrid1: TcxGrid
      Height = 472
      ExplicitHeight = 472
      inherited View1: TcxGridDBTableView
        object View1LX: TcxGridDBColumn
          DataBinding.FieldName = #31867#22411
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1RQ: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.SaveTime = False
          Properties.ShowTime = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1KH: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#31616#31216
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1BH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1BHPropertiesButtonClick
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1KB: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1MC: TcxGridDBColumn
          Caption = #20013#25991#21517#31216
          DataBinding.FieldName = #20135#21697#20013#25991#21517#31216
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1GG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YS: TcxGridDBColumn
          DataBinding.FieldName = #39068#33394
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DW: TcxGridDBColumn
          DataBinding.FieldName = #21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 51
        end
        object View1BB: TcxGridDBColumn
          DataBinding.FieldName = #24065#21035
          PropertiesClassName = 'TcxComboBoxProperties'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 47
        end
        object View1DJ: TcxGridDBColumn
          DataBinding.FieldName = #21333#20215
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1DJPropertiesValidate
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1BZ: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 120
        end
        object View1ZT: TcxGridDBColumn
          Tag = 99
          DataBinding.FieldName = #31614#23457#29366#24577
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Options.Editing = False
          Width = 80
        end
        object View1ID: TcxGridDBColumn
          Tag = 99
          DataBinding.FieldName = 'ID'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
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
    Left = 198
    Top = 256
    TabOrder = 4
    ExplicitLeft = 198
    ExplicitTop = 256
  end
  inherited PnlQs: TAutoPanel
    inherited QSBtn: TBitBtn
      TabOrder = 1
    end
    inherited unQSBtn: TBitBtn
      TabOrder = 2
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited attGrpBox: TAutoGrpBox
    TabOrder = 3
    inherited cxListView1: TcxListView
      Style.IsFontAssigned = True
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    AfterPost = cdsMainAfterPost
    SQL.Strings = (
      'SELECT * FROM '#20215#26684#23457#25209#25209#27425' WHERE ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    AfterOpen = cdsDtlAfterOpen
    AfterPost = cdsDtlAfterPost
    SQL.Strings = (
      'SELECT * FROM '#20215#26684#23457#25209#34920
      'ORDER BY '#20215#26684#25209#27425','#24207#21495)
  end
end
