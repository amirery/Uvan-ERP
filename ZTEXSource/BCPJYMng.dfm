inherited FrmBCPJYMng: TFrmBCPJYMng
  Caption = #21322#25104#21697#26816#39564#25253#21578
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
        object View1uuid: TcxGridDBColumn
          DataBinding.FieldName = 'uuid'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1DBColumn: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 104
        end
        object View1DBColumn1: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1DBColumn2: TcxGridDBColumn
          DataBinding.FieldName = #21322#25104#21697
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 303
        end
        object View1DBColumn3: TcxGridDBColumn
          DataBinding.FieldName = #26816#39564#21592
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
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
      'Select uuid,'#26085#26399','#35746#21333#21495','#21322#25104#21697','#26816#39564#21592',ID'
      'from '#21322#25104#21697#26816#39564#25253#21578
      'Where ID=0')
  end
end
