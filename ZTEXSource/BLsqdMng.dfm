inherited FrmBLsqdMng: TFrmBLsqdMng
  Caption = #22791#26009#30003#35831#34920#31649#29702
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
        object View1SQH: TcxGridDBColumn
          DataBinding.FieldName = #22791#26009#30003#35831#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1RQ: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1PM: TcxGridDBColumn
          DataBinding.FieldName = #21697#21517#31616#36848
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 357
        end
        object View1YWY: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1ZT: TcxGridDBColumn
          DataBinding.FieldName = #31614#23457#29366#24577
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1ZGQM: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#20027#31649#31614#21517
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1GYBQM: TcxGridDBColumn
          DataBinding.FieldName = #20379#24212#37096#31614#21517
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1ZJLQM: TcxGridDBColumn
          DataBinding.FieldName = #24635#32463#29702#31614#21517
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1TJ: TcxGridDBColumn
          DataBinding.FieldName = #25552#20132
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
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
      Top = 491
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
      Height = 422
      ExplicitHeight = 422
      Columns = <
        item
          Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
          Position = 0
          Width = 252
          WideText = #21517#31216
        end>
    end
    inherited cxDBImage1: TcxDBImage
      Top = 492
      ExplicitTop = 492
    end
    inherited PnlTimeCount: TAutoPanel
      Top = 616
      ExplicitTop = 616
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      'SELECT '#22791#26009#30003#35831#21495','#26085#26399','#21697#21517','#25968#37327','#19994#21153#21592','#31614#23457#29366#24577','#19994#21153#20027#31649#31614#21517','#20379#24212#37096#31614#21517','#24635#32463#29702#31614#21517','#25552#20132',ID'
      'FROM '#22791#26009#30003#35831#34920
      'WHERE ID=0')
  end
end
