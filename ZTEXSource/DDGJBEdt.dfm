inherited FrmDDGJBEdt: TFrmDDGJBEdt
  Caption = #24037#20215#34920#32534#36753
  ExplicitWidth = 320
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited Label1: TLabel
      Caption = #21046#21333#32534#21495':'
    end
    inherited TtlLbl: TcxLabel
      Caption = #24037#20215#34920
      Style.IsFontAssigned = True
      ExplicitWidth = 70
    end
  end
  inherited AutoPanel2: TAutoPanel
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited PnlHdr: TAutoPanel
    Height = 28
    BevelInner = bvNone
    BevelOuter = bvNone
    ExplicitHeight = 28
    object Label2: TLabel
      Left = 198
      Top = 8
      Width = 48
      Height = 12
      Caption = #21046#21333#26085#26399
    end
    object Label3: TLabel
      Left = 394
      Top = 8
      Width = 72
      Height = 12
      Caption = #26368#26032#20462#25913#26085#26399
    end
    object Label4: TLabel
      Left = 16
      Top = 8
      Width = 36
      Height = 12
      Caption = #35746#21333#21495
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 254
      Top = 4
      DataBinding.DataField = #21046#21333#26085#26399
      DataBinding.DataSource = dsMain
      Properties.ShowTime = False
      TabOrder = 1
      Width = 125
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Tag = 99
      Left = 478
      Top = 4
      TabStop = False
      DataBinding.DataField = #26368#26032#20462#25913#26085#26399
      DataBinding.DataSource = dsMain
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 217
    end
    object DDHBox: TcxDBButtonEdit
      Left = 56
      Top = 4
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      Properties.OnValidate = DDHBoxPropertiesValidate
      TabOrder = 0
      Width = 121
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 63
    Height = 480
    ExplicitTop = 63
    ExplicitHeight = 421
    inherited PnlTool: TAutoPanel
      Height = 417
      ExplicitHeight = 417
    end
    inherited cxGrid1: TcxGrid
      Height = 417
      ExplicitHeight = 417
      inherited View1: TcxGridDBTableView
        inherited View1XH: TcxGridDBColumn
          Visible = False
          Options.Editing = False
        end
        object View1SGXH: TcxGridDBColumn
          DataBinding.FieldName = #25163#24037#24207#21495
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object View1GX: TcxGridDBColumn
          DataBinding.FieldName = #24037#24207
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.OnCloseUp = View1CPMCPropertiesCloseUp
          Properties.OnValidate = View1CPMCPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 226
        end
        object View1TJPM: TcxGridDBColumn
          DataBinding.FieldName = #32479#35745#21697#21517
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 132
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 151
        end
        object View1GJ: TcxGridDBColumn
          DataBinding.FieldName = #24037#20215
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DecimalPlaces = 3
          Properties.DisplayFormat = ',0.000;-,0.000'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 123
        end
      end
    end
  end
  inherited PnlQs: TAutoPanel
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited attGrpBox: TAutoGrpBox
    inherited cxListView1: TcxListView
      Style.IsFontAssigned = True
    end
  end
  inherited cdsMain: TADOQuery
    BeforePost = cdsMainBeforePost
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#24037#20215#26126#32454#34920' Where ID=0')
  end
end
