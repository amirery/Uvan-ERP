inherited FrmBillYFMng: TFrmBillYFMng
  Caption = #35746#21333#36153#29992#31649#29702
  ClientWidth = 1096
  ExplicitWidth = 1112
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Width = 828
    ExplicitWidth = 828
    inherited PnlTool: TAutoPanel
      Width = 824
      ExplicitWidth = 824
      inherited AddBtn: TBitBtn
        Left = 40
        ExplicitLeft = 40
      end
    end
    inherited cxGrid1: TcxGrid
      Width = 824
      ExplicitWidth = 824
      inherited View1: TcxGridDBTableView
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465
            Kind = skCount
            Column = View1DBColumn
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #21512#35745#37329#39069
            Column = View1JE
          end>
        object View1DBColumn2: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 95
        end
        object View1DBColumn: TcxGridDBColumn
          DataBinding.FieldName = #21457#31080#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn1: TcxGridDBColumn
          DataBinding.FieldName = #24207#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 48
        end
        object View1DBColumn4: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn5: TcxGridDBColumn
          DataBinding.FieldName = #36153#29992#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 111
        end
        object View1JE: TcxGridDBColumn
          DataBinding.FieldName = #37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 98
        end
        object View1DBColumn3: TcxGridDBColumn
          Caption = #32467#31639#21333#20301
          DataBinding.FieldName = #36135#20195#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 134
        end
        object View1DBColumn9: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
    end
  end
  inherited AutoPanel1: TAutoPanel
    inherited AutoPanel2: TAutoPanel
      inherited cxDateEdit1: TcxDateEdit
        ExplicitHeight = 20
      end
      inherited cxDateEdit2: TcxDateEdit
        ExplicitHeight = 20
      end
    end
    inherited PnlTimeCount: TAutoPanel
      inherited chkDtlMx: TcxCheckBox
        Style.IsFontAssigned = True
      end
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      'Select * From '#21457#31080#36153#29992#26126#32454' where id=0')
  end
end
