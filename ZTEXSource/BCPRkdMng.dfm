inherited FrmBCPRkdMng: TFrmBCPRkdMng
  Caption = #20179#24211'_'#21322#25104#21697#20837#24211#21333#31649#29702
  ClientHeight = 590
  ExplicitHeight = 629
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Height = 590
    ExplicitHeight = 590
    inherited cxGrid1: TcxGrid
      Height = 542
      ExplicitHeight = 542
      inherited View1: TcxGridDBTableView
        object View1RKDH: TcxGridDBColumn
          DataBinding.FieldName = #20837#24211#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1RQ: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DDHS: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1PMJS: TcxGridDBColumn
          DataBinding.FieldName = #21697#21517#31616#36848
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1HJSL: TcxGridDBColumn
          DataBinding.FieldName = #21512#35745#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1HJJE: TcxGridDBColumn
          DataBinding.FieldName = #21512#35745#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CKMC: TcxGridDBColumn
          DataBinding.FieldName = #20179#24211#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1TJ: TcxGridDBColumn
          DataBinding.FieldName = #25552#20132
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1QSZT: TcxGridDBColumn
          DataBinding.FieldName = #31614#23457#29366#24577
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1ZDYMC: TcxGridDBColumn
          DataBinding.FieldName = #21046#21333#21592#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SHRQ: TcxGridDBColumn
          DataBinding.FieldName = #36865#36135#26085#26399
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
          Width = 80
        end
      end
    end
  end
  inherited cxSplitter1: TcxSplitter
    Height = 590
    ExplicitHeight = 590
  end
  inherited AutoPanel1: TAutoPanel
    Height = 590
    ExplicitHeight = 590
    inherited Splitter1: TSplitter
      Top = 446
      ExplicitTop = 446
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
      Height = 377
      ExplicitHeight = 377
      Columns = <
        item
          Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
          Position = 0
          Width = 252
          WideText = #21517#31216
        end>
    end
    inherited cxDBImage1: TcxDBImage
      Top = 447
      ExplicitTop = 447
    end
    inherited PnlTimeCount: TAutoPanel
      Top = 571
      ExplicitTop = 571
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      'Select '#20837#24211#21333#21495','#26085#26399','#36865#36135#26085#26399','#35746#21333#21495','#20179#24211#21517#31216','#21697#21517#31616#36848','#21512#35745#25968#37327','#21512#35745#37329#39069','#25552#20132','#31614#23457#29366#24577','#21046#21333#21592#21517#31216',ID'
      ' From '#20179#24211'_'#21322#25104#21697#20837#24211#21333
      'WHERE ID=0')
  end
end
