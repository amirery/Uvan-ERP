inherited FrmGYSinquireMng: TFrmGYSinquireMng
  Caption = #20379#24212#21830#35843#26597#34920#31649#29702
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
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = #20379#24212#21830'ID'
          Visible = False
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1BH: TcxGridDBColumn
          DataBinding.FieldName = #20379#24212#21830#32534#21495
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1RQ: TcxGridDBColumn
          DataBinding.FieldName = #22635#34920#26085#26399
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1MC: TcxGridDBColumn
          DataBinding.FieldName = #20379#24212#21830#21517#31216
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1TEL: TcxGridDBColumn
          DataBinding.FieldName = #32852#31995#30005#35805
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1LXR: TcxGridDBColumn
          DataBinding.FieldName = #32852#31995#20154
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZCZB: TcxGridDBColumn
          DataBinding.FieldName = #27880#20876#36164#26412#39069
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1BANK: TcxGridDBColumn
          DataBinding.FieldName = #24320#25143#38134#34892
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1EMPS: TcxGridDBColumn
          DataBinding.FieldName = #21592#24037#20154#25968
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1XSE: TcxGridDBColumn
          DataBinding.FieldName = #24180#38144#21806#24635#39069
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1TJ: TcxGridDBColumn
          DataBinding.FieldName = #25552#20132
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1PRN: TcxGridDBColumn
          DataBinding.FieldName = #25171#21360
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZSZT: TcxGridDBColumn
          DataBinding.FieldName = #31614#23457#29366#24577
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1BMMC: TcxGridDBColumn
          DataBinding.FieldName = #37096#38376#21517#31216
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YWYMC: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592#21517#31216
          GroupSummaryAlignment = taCenter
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
      
        'SELECT '#20379#24212#21830'ID,'#20379#24212#21830#32534#21495','#22635#34920#26085#26399','#20379#24212#21830#21517#31216','#32852#31995#30005#35805','#32852#31995#20154','#27880#20876#36164#26412#39069','#24320#25143#38134#34892','#21592#24037#20154#25968','#24180#38144#21806#24635#39069','#25552#20132',' +
        #25171#21360','#31614#23457#29366#24577','#37096#38376#21517#31216','#19994#21153#21592#21517#31216
      'FROM '#20379#24212#21830#35843#26597#34920' WHERE ID=0')
  end
end
