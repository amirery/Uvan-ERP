inherited FrmXPRecMng: TFrmXPRecMng
  Caption = #35810#30424#35760#24405#34920
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    inherited PnlTool: TAutoPanel
      inherited AddBtn: TBitBtn
        Left = 40
        ExplicitLeft = 40
      end
    end
    inherited cxGrid1: TcxGrid
      inherited View1: TcxGridDBTableView
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465
            Kind = skCount
            FieldName = #35810#30424#21333#21495
            Column = View1DBColumn
          end>
        object View1DBColumn: TcxGridDBColumn
          DataBinding.FieldName = #35810#30424#21333#21495
          Width = 70
        end
        object View1DBColumn1: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          Width = 70
        end
        object View1DBColumn2: TcxGridDBColumn
          DataBinding.FieldName = #35810#30424#26469#28304
          Width = 70
        end
        object View1DBColumn3: TcxGridDBColumn
          DataBinding.FieldName = #32852#31995#20154
          Width = 70
        end
        object View1DBColumn4: TcxGridDBColumn
          DataBinding.FieldName = #37038#31665
          Width = 70
        end
        object View1DBColumn5: TcxGridDBColumn
          DataBinding.FieldName = #32852#31995#26041#24335
          Width = 70
        end
        object View1DBColumn6: TcxGridDBColumn
          DataBinding.FieldName = #20844#21496#21517#31216
          Width = 70
        end
        object View1DBColumn7: TcxGridDBColumn
          DataBinding.FieldName = #20844#21496#32593#31449
          Width = 70
        end
        object View1DBColumn8: TcxGridDBColumn
          DataBinding.FieldName = #22269#23478
          Width = 70
        end
        object View1DBColumn9: TcxGridDBColumn
          DataBinding.FieldName = #37319#36141#20869#23481
          Width = 70
        end
        object View1DBColumn10: TcxGridDBColumn
          DataBinding.FieldName = #36319#36827#26102#38388
          Width = 70
        end
        object View1DBColumn11: TcxGridDBColumn
          DataBinding.FieldName = #37325#35201#23458#25143
          Width = 70
        end
        object View1DBColumn12: TcxGridDBColumn
          DataBinding.FieldName = #36319#21333#20154
          Width = 70
        end
        object View1DBColumn16: TcxGridDBColumn
          Caption = #35760#24405#21592
          DataBinding.FieldName = #19994#21153#21592#21517#31216
          Width = 70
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
      'Select *  From  '#35810#30424#35760#24405#34920' Where ID='#39#39)
  end
end
