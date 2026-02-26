inherited FrmFhdMng: TFrmFhdMng
  Caption = #21457#36135#21333#31649#29702
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    inherited PnlTool: TAutoPanel
      inherited EdtBtn: TBitBtn
        Left = 205
        ExplicitLeft = 205
      end
      inherited DelBtn: TBitBtn
        Left = 498
        TabOrder = 3
        ExplicitLeft = 498
      end
      inherited ExtBtn: TBitBtn
        TabOrder = 4
      end
      object BtnIMPort: TBitBtn
        Left = 352
        Top = 7
        Width = 100
        Height = 31
        Cursor = crHandPoint
        Caption = #23548#20837#21457#36135#21333
        TabOrder = 2
        OnClick = BtnIMPortClick
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
          000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
          0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
          080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
      end
    end
    inherited cxGrid1: TcxGrid
      inherited View1: TcxGridDBTableView
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849' 0 '#26465
            Kind = skCount
            FieldName = #30003#35831#21333#21495
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #21512#35745#25968#37327
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #21512#35745#37329#39069
          end>
        object View1FHDH: TcxGridDBColumn
          DataBinding.FieldName = #21457#36135#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1RQ: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1KHJC: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#31616#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1KHMC: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YWY: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CHXS: TcxGridDBColumn
          DataBinding.FieldName = #20986#36135#31665#25968
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1CHRQ: TcxGridDBColumn
          DataBinding.FieldName = #20986#36135#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DESP: TcxGridDBColumn
          DataBinding.FieldName = #21830#21697#25551#36848
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZDY: TcxGridDBColumn
          DataBinding.FieldName = #21046#21333#21592#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1TJ: TcxGridDBColumn
          DataBinding.FieldName = #25552#20132
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1QSZT: TcxGridDBColumn
          DataBinding.FieldName = #31614#23457#29366#24577
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1WC: TcxGridDBColumn
          DataBinding.FieldName = #23436#25104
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
      'SELECT '#21457#36135#21333#21495','#26085#26399','#23458#25143#31616#31216','#23458#25143#21517#31216','#19994#21153#21592','#20986#36135#31665#25968','#20986#36135#26085#26399','#21830#21697#25551#36848','#21046#21333#21592#21517#31216','#25552#20132','#31614#23457#29366#24577','#23436#25104',ID'
      'FROM '#21457#36135#21333
      'WHERE ID=0')
  end
end
