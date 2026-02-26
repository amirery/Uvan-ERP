inherited FrmWfJgdEdt: TFrmWfJgdEdt
  Caption = #22806#21457#21152#24037#21333
  ExplicitWidth = 811
  ExplicitHeight = 551
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited Label1: TLabel
      Caption = #21152#24037#21333#21495':'
    end
    inherited TtlLbl: TcxLabel
      Caption = #22806#21457#21152#24037#21333
      Style.IsFontAssigned = True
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
    end
  end
  inherited PnlHdr: TAutoPanel
    Height = 34
    ExplicitHeight = 34
    object lbl1: TLabel
      Left = 16
      Top = 8
      Width = 48
      Height = 12
      Caption = #21152#24037#21333#20301
    end
    object lbl2: TLabel
      Left = 277
      Top = 8
      Width = 48
      Height = 12
      Caption = #20132#36135#26085#26399
    end
    object lbl3: TLabel
      Left = 442
      Top = 8
      Width = 36
      Height = 12
      Caption = #35746#21333#21495
    end
    object lbl4: TLabel
      Left = 590
      Top = 8
      Width = 60
      Height = 12
      Caption = #22806#21457#36127#36131#20154
    end
    object JGDWBox: TcxDBButtonEdit
      Left = 72
      Top = 6
      DataBinding.DataField = #21152#24037#21333#20301
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = JGDWBoxPropertiesButtonClick
      TabOrder = 0
      Width = 200
    end
    object JHRQBox: TcxDBDateEdit
      Left = 333
      Top = 6
      DataBinding.DataField = #20132#36135#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 100
    end
    object DDHBox: TcxDBButtonEdit
      Left = 484
      Top = 6
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      TabOrder = 2
      Width = 100
    end
    object wffzrBox: TcxDBComboBox
      Left = 656
      Top = 6
      DataBinding.DataField = #22806#21457#36127#36131#20154
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 100
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 69
    Height = 474
    ExplicitTop = 69
    ExplicitHeight = 415
    inherited PnlTool: TAutoPanel
      Height = 411
      ExplicitHeight = 411
    end
    inherited cxGrid1: TcxGrid
      Height = 411
      ExplicitHeight = 411
      inherited View1: TcxGridDBTableView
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
          Width = 80
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JLDW: TcxGridDBColumn
          DataBinding.FieldName = #35745#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DJYL: TcxGridDBColumn
          DataBinding.FieldName = #21333#20214#29992#26009
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          MinWidth = 60
          Width = 80
        end
        object View1JGDJ: TcxGridDBColumn
          DataBinding.FieldName = #21152#24037#21333#20215
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1MF: TcxGridDBColumn
          DataBinding.FieldName = #38376#24133
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          MinWidth = 60
          Width = 80
        end
        object View1KZ: TcxGridDBColumn
          DataBinding.FieldName = #20811#37325
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          MinWidth = 60
          Width = 80
        end
        object View1MLSL: TcxGridDBColumn
          DataBinding.FieldName = #38754#26009#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          MinWidth = 60
          Width = 80
        end
        object View1MLJLDW: TcxGridDBColumn
          DataBinding.FieldName = #38754#26009#35745#37327#21333#20301
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          MinWidth = 60
          Width = 80
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1ZGYQ: TcxGridDBColumn
          DataBinding.FieldName = #20570#24037#35201#27714
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XB: TcxGridDBColumn
          DataBinding.FieldName = #27927#26631
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XM: TcxGridDBColumn
          DataBinding.FieldName = #27927#21787
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          MinWidth = 60
          Width = 80
        end
        object View1CK: TcxGridDBColumn
          DataBinding.FieldName = #24425#21345
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          MinWidth = 60
          Width = 80
        end
        object View1BZD: TcxGridDBColumn
          DataBinding.FieldName = #21253#35013#34955
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          MinWidth = 60
          Width = 80
        end
        object View1CB: TcxGridDBColumn
          DataBinding.FieldName = #34924#26495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          MinWidth = 60
          Width = 80
        end
        object View1BGJ: TcxGridDBColumn
          DataBinding.FieldName = #19981#24178#33014
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          MinWidth = 60
          Width = 80
        end
        object View1ZX: TcxGridDBColumn
          DataBinding.FieldName = #32440#31665
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          MinWidth = 60
          Width = 80
        end
        object View1CHEN: TcxGridDBColumn
          DataBinding.FieldName = #34924
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1QX: TcxGridDBColumn
          DataBinding.FieldName = #38085#32447
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XPT: TcxGridDBColumn
          DataBinding.FieldName = #27233#30382#26465
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          VisibleForCustomization = False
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
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#22806#21457#21152#24037#21333' Where ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#22806#21457#21152#24037#21333#26126#32454' Where ID=0')
  end
end
