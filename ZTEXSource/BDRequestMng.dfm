inherited FrmBDRequestMng: TFrmBDRequestMng
  Caption = #34917#21333#30003#35831#34920#31649#29702
  ClientHeight = 635
  ExplicitHeight = 674
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Height = 635
    ExplicitHeight = 635
    inherited cxGrid1: TcxGrid
      Height = 587
      ExplicitHeight = 587
      inherited View1: TcxGridDBTableView
        object View1BDH: TcxGridDBColumn
          DataBinding.FieldName = #34917#21333#21495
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
        object View1DDH: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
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
        object View1PM: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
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
        object View1BDYY: TcxGridDBColumn
          DataBinding.FieldName = #34917#21333#21407#22240
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1SQR: TcxGridDBColumn
          DataBinding.FieldName = #30003#35831#20154
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZGQZ: TcxGridDBColumn
          DataBinding.FieldName = #20027#31649#31614#23383
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZRBMQZ: TcxGridDBColumn
          DataBinding.FieldName = #36131#20219#37096#38376#31614#23383
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZJLQZ: TcxGridDBColumn
          DataBinding.FieldName = #24635#32463#29702#31614#23383
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DY: TcxGridDBColumn
          DataBinding.FieldName = #25171#21360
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
        object View1BMMC: TcxGridDBColumn
          DataBinding.FieldName = #37096#38376#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YWYMC: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592#21517#31216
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
  inherited cxSplitter1: TcxSplitter
    Height = 635
    ExplicitHeight = 635
  end
  inherited AutoPanel1: TAutoPanel
    Height = 635
    ExplicitHeight = 635
    inherited Splitter1: TSplitter
      Top = 478
      ExplicitTop = 491
    end
    inherited AutoPanel2: TAutoPanel
      inherited cxDateEdit1: TcxDateEdit
        ExplicitHeight = 20
      end
      inherited cxDateEdit2: TcxDateEdit
        ExplicitHeight = 20
      end
    end
    inherited Vst: TVirtualStringTree
      Height = 409
      ExplicitHeight = 409
      Columns = <
        item
          Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
          Position = 0
          Width = 252
          WideText = #21517#31216
        end>
    end
    inherited cxDBImage1: TcxDBImage
      Top = 479
      ExplicitTop = 479
    end
    inherited PnlTimeCount: TAutoPanel
      Top = 603
      ExplicitTop = 603
      inherited chkDtlMx: TcxCheckBox
        Style.IsFontAssigned = True
      end
    end
  end
  inherited BllLst: TADOQuery
    Active = True
    SQL.Strings = (
      'Select * FROM '#34917#21333#30003#35831#34920
      'WHERE (1=2)')
  end
end
