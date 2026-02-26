inherited FrmXSHTMng: TFrmXSHTMng
  Caption = #38144#21806#21512#21516#31649#29702
  ClientHeight = 627
  ExplicitHeight = 666
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Height = 627
    ExplicitHeight = 627
    inherited PnlTool: TAutoPanel
      inherited AddBtn: TBitBtn
        Left = 40
        ExplicitLeft = 40
      end
    end
    inherited cxGrid1: TcxGrid
      Height = 579
      ExplicitHeight = 579
      inherited View1: TcxGridDBTableView
        object View1HTH: TcxGridDBColumn
          DataBinding.FieldName = #21512#21516#21495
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
        object View1DESP: TcxGridDBColumn
          DataBinding.FieldName = #21830#21697#25551#36848
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 150
        end
        object View1BUYER: TcxGridDBColumn
          DataBinding.FieldName = #20080#26041#31616#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 90
        end
        object View1JHRQ: TcxGridDBColumn
          DataBinding.FieldName = #20132#36135#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1PT: TcxGridDBColumn
          DataBinding.FieldName = #38144#21806#24179#21488
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YW: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1HJSL: TcxGridDBColumn
          DataBinding.FieldName = #21512#35745#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1HJJE: TcxGridDBColumn
          DataBinding.FieldName = #21512#35745#37329#39069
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
        object View1STATE: TcxGridDBColumn
          DataBinding.FieldName = #31614#23457#29366#24577
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object View1BMMC: TcxGridDBColumn
          DataBinding.FieldName = #37096#38376#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YWY: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1PRN: TcxGridDBColumn
          DataBinding.FieldName = #25171#21360
          Visible = False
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
        end
      end
    end
  end
  inherited cxSplitter1: TcxSplitter
    Height = 627
    ExplicitHeight = 627
  end
  inherited AutoPanel1: TAutoPanel
    Height = 627
    ExplicitHeight = 627
    inherited Splitter1: TSplitter
      Top = 470
      ExplicitTop = 483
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
      Height = 401
      ExplicitHeight = 401
      Columns = <
        item
          Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
          Position = 0
          Width = 252
          WideText = #21517#31216
        end>
    end
    inherited cxDBImage1: TcxDBImage
      Top = 471
      ExplicitTop = 471
    end
    inherited PnlTimeCount: TAutoPanel
      Top = 595
      ExplicitTop = 595
      inherited chkDtlMx: TcxCheckBox
        Style.IsFontAssigned = True
      end
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      
        'SELECT '#21512#21516#21495','#26085#26399','#35746#21333#21495','#20132#36135#26085#26399','#20080#26041#31616#31216','#38144#21806#24179#21488','#19994#21153#21592','#21830#21697#25551#36848','#21512#35745#25968#37327','#21512#35745#37329#39069','#37096#38376#21517#31216','#19994#21153#21592#21517#31216','#25171 +
        #21360','#25552#20132','#31614#23457#29366#24577',ID'
      'FROM '#38144#21806#21512#21516
      'WHERE ID=0'
      'ORDER BY '#21512#21516#21495' DESC')
  end
  inherited DataPopupMenu1: TPopupMenu
    object mnuSetYWY: TMenuItem [2]
      Caption = #35774#32622'"'#38144#21806#24179#21488'/'#19994#21153#21592'"'
      OnClick = mnuSetYWYClick
    end
    object N2: TMenuItem [3]
      Caption = '-'
    end
  end
end
