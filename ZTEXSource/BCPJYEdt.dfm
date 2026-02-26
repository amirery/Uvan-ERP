inherited FrmBcpjylEdt: TFrmBcpjylEdt
  Caption = #21322#25104#21697#26816#26597#25253#21578
  ExplicitWidth = 811
  ExplicitHeight = 551
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    object Label3: TLabel [3]
      Left = 98
      Top = 12
      Width = 24
      Height = 12
      Caption = #26085#26399
    end
    inherited TtlLbl: TcxLabel
      Caption = #21322#25104#21697#26816#39564#25253#21578
      Style.IsFontAssigned = True
      ExplicitWidth = 158
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      ExplicitHeight = 20
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 128
      Top = 9
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 121
    end
  end
  inherited AutoPanel2: TAutoPanel
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited PnlHdr: TAutoPanel
    Height = 38
    ExplicitHeight = 38
    object Label11: TLabel
      Left = 10
      Top = 13
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label2: TLabel
      Left = 226
      Top = 13
      Width = 48
      Height = 12
      Caption = #26816' '#39564' '#21592
    end
    object DDHBox: TcxDBButtonEdit
      Left = 64
      Top = 9
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      TabOrder = 0
      Width = 145
    end
    object BoxSQR: TcxDBComboBox
      Left = 280
      Top = 9
      DataBinding.DataField = #26816#39564#21592
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 145
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 73
    Height = 470
    ExplicitTop = 73
    ExplicitHeight = 411
    inherited PnlTool: TAutoPanel
      Height = 407
      ExplicitHeight = 407
    end
    inherited cxGrid1: TcxGrid
      Height = 407
      ExplicitHeight = 407
      inherited View1: TcxGridDBTableView
        object View1DBColumn1: TcxGridDBColumn
          DataBinding.FieldName = #26816#39564#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1GX: TcxGridDBColumn
          DataBinding.FieldName = #24037#24207
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn4: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn5: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#23610#23544
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn6: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn7: TcxGridDBColumn
          DataBinding.FieldName = #25277#26816#25968
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn8: TcxGridDBColumn
          DataBinding.FieldName = #27425#21697#25968
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn9: TcxGridDBColumn
          DataBinding.FieldName = #38382#39064#28857
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn10: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
  inherited attGrpBox: TAutoGrpBox
    inherited cxListView1: TcxListView
      Style.IsFontAssigned = True
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select *'
      'from '#21322#25104#21697#26816#39564#25253#21578
      'Where ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select *'
      'from '#21322#25104#21697#26816#39564#25253#21578#26126#32454
      'Where ID=0')
  end
end
