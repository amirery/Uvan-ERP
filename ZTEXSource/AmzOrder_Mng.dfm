inherited FrmAmzOrderMng: TFrmAmzOrderMng
  Caption = 'AMZ Order'
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    inherited cxGrid1: TcxGrid
      inherited View1: TcxGridDBTableView
        object View1DDH: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1TXM: TcxGridDBColumn
          DataBinding.FieldName = #26465#24418#30721
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 120
        end
        object View1HX: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 217
        end
        object View1YS: TcxGridDBColumn
          DataBinding.FieldName = #39068#33394
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1GG: TcxGridDBColumn
          DataBinding.FieldName = #35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DW: TcxGridDBColumn
          DataBinding.FieldName = #21333#20301
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZXSL: TcxGridDBColumn
          DataBinding.FieldName = #35013#31665#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1XS: TcxGridDBColumn
          DataBinding.FieldName = #31665#25968
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1SKU: TcxGridDBColumn
          DataBinding.FieldName = 'SKU'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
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
    inherited PnlTimeCount: TAutoPanel
      inherited chkDtlMx: TcxCheckBox
        Style.IsFontAssigned = True
        ExplicitHeight = 26
      end
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      
        'SELECT '#35746#21333#21495','#26465#24418#30721','#33457#22411#20013#25991#21517#31216','#39068#33394','#35268#26684','#25968#37327','#21333#20301','#35013#31665#25968#37327','#31665#25968',SKU,'#22791#27880',ID FROM AMZ'#35746#21333' W' +
        'HERE ID=0')
  end
end
