inherited FrmCGSQEdt: TFrmCGSQEdt
  Caption = #37319#36141#30003#35831#34920
  ExplicitWidth = 811
  ExplicitHeight = 551
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited Label1: TLabel
      Caption = #30003#35831#32534#21495':'
    end
    object Label3: TLabel [3]
      Left = 98
      Top = 11
      Width = 48
      Height = 12
      Caption = #30003#35831#26085#26399
    end
    inherited TtlLbl: TcxLabel
      Caption = #37319#36141#30003#35831#34920
      Style.IsFontAssigned = True
      ExplicitWidth = 114
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      ExplicitHeight = 20
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 152
      Top = 8
      DataBinding.DataField = #30003#35831#26085#26399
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
    ExplicitTop = 36
    object LabelCK: TLabel
      Left = 10
      Top = 12
      Width = 48
      Height = 12
      Caption = #30003#35831#37096#38376
    end
    object Label2: TLabel
      Left = 226
      Top = 12
      Width = 48
      Height = 12
      Caption = #30003' '#35831' '#20154
    end
    object Label4: TLabel
      Left = 441
      Top = 12
      Width = 72
      Height = 12
      Caption = #37319#36141#23436#25104#26102#38388
    end
    object Label11: TLabel
      Left = 10
      Top = 38
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label5: TLabel
      Left = 227
      Top = 38
      Width = 48
      Height = 12
      Caption = #23458#25143#31616#31216
    end
    object cxDBDateEdit2: TcxDBDateEdit
      Left = 519
      Top = 9
      DataBinding.DataField = #37319#36141#23436#25104#26102#38388
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 145
    end
    object DDHBox: TcxDBButtonEdit
      Left = 64
      Top = 36
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      TabOrder = 1
      Width = 145
    end
    object GFJCBox: TcxDBButtonEdit
      Left = 280
      Top = 35
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = GFJCBoxPropertiesButtonClick
      TabOrder = 2
      Width = 145
    end
    object BoxSQBM: TcxDBComboBox
      Left = 64
      Top = 10
      DataBinding.DataField = #30003#35831#37096#38376
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 145
    end
    object BoxSQR: TcxDBComboBox
      Left = 280
      Top = 9
      DataBinding.DataField = #30003#35831#20154
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 145
    end
  end
  inherited PnlDtl: TAutoPanel
    inherited cxGrid1: TcxGrid
      inherited View1: TcxGridDBTableView
        object View1DBColumn2: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 230
        end
        object View1DBColumn3: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 172
        end
        object View1DBColumn4: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object View1Column1: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 150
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
      'Select * from '#37319#36141#30003#35831#34920' Where ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#37319#36141#30003#35831#34920#26126#32454' Where ID=0')
  end
end
