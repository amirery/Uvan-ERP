inherited FrmSKRecMng: TFrmSKRecMng
  Caption = #25910#27454#35760#24405#31649#29702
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
        object View1BH: TcxGridDBColumn
          DataBinding.FieldName = #25910#27454#32534#21495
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
        object View1LB: TcxGridDBColumn
          DataBinding.FieldName = #36134#30446#31867#21035
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZY: TcxGridDBColumn
          DataBinding.FieldName = #25688#35201
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 180
        end
        object View1FKR: TcxGridDBColumn
          DataBinding.FieldName = #20184#27454#20154
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 120
        end
        object View1BB: TcxGridDBColumn
          DataBinding.FieldName = #24065#21035
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1JE: TcxGridDBColumn
          DataBinding.FieldName = #37329#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1KX: TcxGridDBColumn
          DataBinding.FieldName = #27454#39033#31867#21035
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1SKR: TcxGridDBColumn
          DataBinding.FieldName = #25910#27454#20154
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1SKYH: TcxGridDBColumn
          DataBinding.FieldName = #25910#27454#38134#34892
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
        object View1PRN: TcxGridDBColumn
          DataBinding.FieldName = #25171#21360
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
        object View1ZDY: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592#21517#31216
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
      
        'SELECT '#25910#27454#32534#21495','#26085#26399','#36134#30446#31867#21035','#25688#35201','#20184#27454#20154','#25910#27454#24065#21035','#25910#27454#37329#39069','#27454#39033#31867#21035','#25910#27454#20154','#25910#27454#38134#34892','#25552#20132','#25171#21360','#31614#23457#29366#24577','#37096#38376 +
        #21517#31216','#19994#21153#21592#21517#31216
      'FROM '#25910#27454#35760#24405
      'Where ID=0')
  end
end
