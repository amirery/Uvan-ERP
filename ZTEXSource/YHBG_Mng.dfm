inherited FrmYHBGMng: TFrmYHBGMng
  Caption = #39564#36135#25253#21578#21015#34920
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
        object View1DBColumn: TcxGridDBColumn
          DataBinding.FieldName = #39564#36135#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn1: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn2: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 180
        end
        object View1DBColumn3: TcxGridDBColumn
          DataBinding.FieldName = #29366#24577
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn7: TcxGridDBColumn
          DataBinding.FieldName = #39564#36135#31181#31867
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn8: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#20998#31867
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn9: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn10: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn11: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn12: TcxGridDBColumn
          DataBinding.FieldName = #21378#23478#31616#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn13: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn14: TcxGridDBColumn
          DataBinding.FieldName = #24050#23436#25104#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn15: TcxGridDBColumn
          DataBinding.FieldName = #25277#26816#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn16: TcxGridDBColumn
          DataBinding.FieldName = #19981#21512#26684#25968
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn17: TcxGridDBColumn
          DataBinding.FieldName = #19981#21512#26684#38382#39064
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn18: TcxGridDBColumn
          DataBinding.FieldName = #26816#39564#32467#26524
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn19: TcxGridDBColumn
          DataBinding.FieldName = #22788#29702#24847#35265
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn20: TcxGridDBColumn
          DataBinding.FieldName = #25171#21360
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn21: TcxGridDBColumn
          DataBinding.FieldName = #38145#23450
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn22: TcxGridDBColumn
          DataBinding.FieldName = #25552#20132
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1MxID: TcxGridDBColumn
          DataBinding.FieldName = 'MxID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn4: TcxGridDBColumn
          DataBinding.FieldName = #39564#36135#20154#21592
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn5: TcxGridDBColumn
          DataBinding.FieldName = #37096#38376#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn6: TcxGridDBColumn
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
      'Select '#39564#36135#21333#21495','#26085#26399','#35746#21333#21495','#29366#24577','
      '       '#39564#36135#31181#31867','#20135#21697#20998#31867','#20135#21697#21517#31216','#20135#21697#35268#26684','#20135#21697#32534#21495','#21378#23478#31616#31216','#35746#21333#25968#37327','
      '       '#24050#23436#25104#25968#37327','#25277#26816#25968#37327','#19981#21512#26684#25968','#19981#21512#26684#38382#39064','#26816#39564#32467#26524','#22788#29702#24847#35265','
      '       '#39564#36135#20154#21592','#37096#38376#21517#31216','#19994#21153#21592#21517#31216','#25171#21360','#38145#23450','#25552#20132',MxID'
      'FROM '#39564#36135#25253#21578'View'
      'WHERE MXID=0')
  end
end
