inherited FrmTSQRMng: TFrmTSQRMng
  Caption = #36864#31246#30830#35748#34920
  ClientWidth = 1097
  ExplicitWidth = 1113
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Width = 829
    ExplicitWidth = 829
    inherited PnlTool: TAutoPanel
      Width = 825
      ExplicitWidth = 825
    end
    inherited cxGrid1: TcxGrid
      Width = 825
      ExplicitWidth = 825
      inherited View1: TcxGridDBTableView
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465
            Kind = skCount
            FieldName = #30830#35748#21333#21495
            Column = View1DH
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #23454#38469#36864#31246#37329#39069
            Column = View1SJTSJE
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #20813#25269#37329#39069
            Column = View1MDJE
          end>
        object View1DH: TcxGridDBColumn
          DataBinding.FieldName = #30830#35748#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1YEAMON: TcxGridDBColumn
          DataBinding.FieldName = #26376#20221
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1ZDRQ: TcxGridDBColumn
          DataBinding.FieldName = #21046#21333#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DZRQ: TcxGridDBColumn
          DataBinding.FieldName = #21040#36134#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SJTSJE: TcxGridDBColumn
          DataBinding.FieldName = #23454#38469#36864#31246#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1MDJE: TcxGridDBColumn
          DataBinding.FieldName = #20813#25269#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XGDDH: TcxGridDBColumn
          DataBinding.FieldName = #30456#20851#35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1YWYMC: TcxGridDBColumn
          Caption = #21046#21333#21592
          DataBinding.FieldName = #19994#21153#21592#21517#31216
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
    inherited Vst: TVirtualStringTree
      Columns = <
        item
          Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
          Position = 0
          Width = 252
          WideText = #21517#31216
        end>
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      
        'Select '#30830#35748#21333#21495',CONVERT(varchar(6),'#21040#36134#26085#26399',112) as '#26376#20221','#21046#21333#26085#26399','#21040#36134#26085#26399','#23454#38469#36864#31246#37329#39069',' +
        #20813#25269#37329#39069','#30456#20851#35746#21333#21495','#19994#21153#21592#21517#31216
      'From '#36864#31246#30830#35748#34920' Where ID=0')
  end
end
