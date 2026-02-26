inherited FrmCGSQMng: TFrmCGSQMng
  Caption = #37319#36141#30003#35831#34920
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
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn: TcxGridDBColumn
          DataBinding.FieldName = #30003#35831#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn1: TcxGridDBColumn
          DataBinding.FieldName = #30003#35831#37096#38376
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn2: TcxGridDBColumn
          DataBinding.FieldName = #30003#35831#20154
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn3: TcxGridDBColumn
          DataBinding.FieldName = #37319#36141#23436#25104#26102#38388
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn4: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#31616#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn5: TcxGridDBColumn
          DataBinding.FieldName = #37319#36141#21608#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn6: TcxGridDBColumn
          DataBinding.FieldName = #32452#38271#23457#26680
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn7: TcxGridDBColumn
          DataBinding.FieldName = #24635#32463#29702#23457#26680
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn8: TcxGridDBColumn
          DataBinding.FieldName = #37319#36141#20027#31649#23457#26680
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
      end
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      
        ' Select uuid,'#30003#35831#26085#26399','#30003#35831#37096#38376','#30003#35831#20154','#37319#36141#23436#25104#26102#38388','#23458#25143#31616#31216','#37319#36141#21608#26399','#32452#38271#23457#26680','#24635#32463#29702#23457#26680','#37319#36141#20027#31649#23457#26680','#37096#38376 +
        #21517#31216','#19994#21153#21592#21517#31216',ID'
      '  from '#37319#36141#30003#35831#34920
      '  Where ID=0')
  end
end
