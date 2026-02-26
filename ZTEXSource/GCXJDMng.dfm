inherited FrmGCXJDMng: TFrmGCXJDMng
  Caption = #20379#24212#21830#25253#20215#21015#34920
  ClientWidth = 1089
  ExplicitWidth = 1105
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Width = 821
    ExplicitWidth = 821
    inherited PnlTool: TAutoPanel
      Width = 817
      ExplicitWidth = 817
      inherited AddBtn: TBitBtn
        Left = 40
        ExplicitLeft = 40
      end
    end
    inherited cxGrid1: TcxGrid
      Width = 817
      ExplicitWidth = 817
      inherited View1: TcxGridDBTableView
        object View1XJDH: TcxGridDBColumn
          DataBinding.FieldName = #35810#20215#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.CellMerging = True
          Width = 80
        end
        object View1XJRQ: TcxGridDBColumn
          DataBinding.FieldName = #35810#20215#26085#26399
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.CellMerging = True
          Width = 80
        end
        object View1DDH: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.CellMerging = True
          Width = 80
        end
        object View1JJTK: TcxGridDBColumn
          DataBinding.FieldName = #20215#26684#26465#27454
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object View1KHJC: TcxGridDBColumn
          Caption = #20379#24212#21830
          DataBinding.FieldName = #23458#25143#31616#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.CellMerging = True
          Width = 80
        end
        object View1CPLB: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#31867#21035
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1BB: TcxGridDBColumn
          DataBinding.FieldName = #24065#21035
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPDJ: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21333#20215
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SLDW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1HS: TcxGridDBColumn
          DataBinding.FieldName = #21547#31246
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1HYF: TcxGridDBColumn
          DataBinding.FieldName = #21547#36816#36153
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JGYXQ: TcxGridDBColumn
          DataBinding.FieldName = #20215#26684#26377#25928#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1YWYMC: TcxGridDBColumn
          Caption = #25253#20215#20154
          DataBinding.FieldName = #19994#21153#21592#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
    end
  end
  inherited AutoPanel1: TAutoPanel
    inherited AutoPanel2: TAutoPanel
      inherited BmBtn: TSpeedButton
        Down = False
      end
      inherited GCBtn: TSpeedButton
        Down = True
      end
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
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      'Select top 1 *  From '#24037#21378#35810#20215#21333'VIEW')
  end
end
