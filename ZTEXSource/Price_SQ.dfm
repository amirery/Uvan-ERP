inherited FrmPriceSQ: TFrmPriceSQ
  Caption = #20215#26684#23457#25209#30003#35831#34920
  ClientHeight = 569
  ExplicitHeight = 608
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Height = 569
    ExplicitWidth = 760
    ExplicitHeight = 569
    inherited PnlTool: TAutoPanel
      ExplicitWidth = 756
    end
    inherited cxGrid1: TcxGrid
      Height = 521
      ExplicitLeft = 6
      ExplicitWidth = 756
      ExplicitHeight = 521
      inherited View1: TcxGridDBTableView
        object View1PCH: TcxGridDBColumn
          DataBinding.FieldName = #20215#26684#25209#27425
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1RQ: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1LX: TcxGridDBColumn
          DataBinding.FieldName = #31867#22411
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 43
        end
        object View1PMJS: TcxGridDBColumn
          DataBinding.FieldName = #21697#21517#31616#36848
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 180
        end
        object View1ZT: TcxGridDBColumn
          DataBinding.FieldName = #31614#23457#29366#24577
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1BM: TcxGridDBColumn
          DataBinding.FieldName = #21046#21333#37096#38376
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZDR: TcxGridDBColumn
          DataBinding.FieldName = #21046#21333#20154
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1TJ: TcxGridDBColumn
          DataBinding.FieldName = #25552#20132
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1WC: TcxGridDBColumn
          DataBinding.FieldName = #23436#25104
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          FooterAlignmentHorz = taCenter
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
    Height = 569
    ExplicitHeight = 569
  end
  inherited AutoPanel1: TAutoPanel
    Height = 569
    ExplicitHeight = 569
    inherited Splitter1: TSplitter
      Top = 412
      ExplicitTop = 412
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
      Height = 343
      ExplicitHeight = 343
      Columns = <
        item
          Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
          Position = 0
          Width = 252
          WideText = #21517#31216
        end>
    end
    inherited cxDBImage1: TcxDBImage
      Top = 413
      ExplicitTop = 413
    end
    inherited PnlTimeCount: TAutoPanel
      Top = 537
      ExplicitTop = 537
      inherited chkDtlMx: TcxCheckBox
        Style.IsFontAssigned = True
        ExplicitHeight = 26
      end
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      'SELECT '#20215#26684#25209#27425','#26085#26399','#31867#22411','#21697#21517#31616#36848','#31614#23457#29366#24577','#21046#21333#37096#38376','#21046#21333#20154','#25552#20132','#23436#25104',ID FROM '#20215#26684#23457#25209#34920
      'WHERE ID=0')
  end
end
