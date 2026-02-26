inherited FrmCPRkdMng: TFrmCPRkdMng
  Caption = #20179#24211'_'#25104#21697#20837#24211#21333#31649#29702
  ClientHeight = 590
  ExplicitHeight = 629
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Height = 590
    ExplicitHeight = 590
    inherited PnlTool: TAutoPanel
      inherited AddBtn: TBitBtn
        Left = 199
        TabOrder = 1
        ExplicitLeft = 199
      end
      inherited EdtBtn: TBitBtn
        Left = 347
        TabOrder = 2
        ExplicitLeft = 347
      end
      inherited DelBtn: TBitBtn
        Left = 496
        TabOrder = 3
        ExplicitLeft = 496
      end
      inherited ExtBtn: TBitBtn
        TabOrder = 4
      end
      object smBtn: TBitBtn
        Left = 51
        Top = 7
        Width = 100
        Height = 31
        Cursor = crHandPoint
        Caption = #25195#30721#20837#24211
        TabOrder = 0
        OnClick = smBtnClick
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          7777777777777777777777777780087777777800000000000087708800888800
          880770880888888088077088087888808807708808E78880880770FF00888800
          FF0770FFF000000FFF0770000000000000077700780FF0870077777777800877
          7777777777777777777777777777777777777777777777777777}
      end
    end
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
      Top = 433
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
      Height = 364
      ExplicitHeight = 364
      Columns = <
        item
          Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
          Position = 0
          Width = 252
          WideText = #21517#31216
        end>
    end
    inherited cxDBImage1: TcxDBImage
      Top = 434
      ExplicitTop = 434
    end
    inherited PnlTimeCount: TAutoPanel
      Top = 558
      ExplicitTop = 558
      inherited chkDtlMx: TcxCheckBox
        Style.IsFontAssigned = True
        ExplicitHeight = 26
      end
    end
  end
  inherited MsgPnl: TAutoPanel
    Left = 336
    Top = 235
    Width = 529
    Height = 121
    ExplicitLeft = 336
    ExplicitTop = 235
    ExplicitWidth = 529
    ExplicitHeight = 121
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      'Select '#20837#24211#21333#21495','#26085#26399','#36865#36135#26085#26399','#35746#21333#21495','#20179#24211#21517#31216','#21697#21517#31616#36848','#21512#35745#25968#37327','#21512#35745#37329#39069','#25552#20132','#31614#23457#29366#24577','#21046#21333#21592#21517#31216',ID'
      ' From '#20179#24211'_'#25104#21697#20837#24211#21333
      'WHERE ID=0')
  end
  inherited DataPopupMenu1: TPopupMenu
    object N2: TMenuItem
      Caption = '-'
    end
    object ReScRkhxMnu: TMenuItem
      Caption = #26465#30721#29983#20135#20837#24211#37325#26032#26680#38144'(&R)'
      OnClick = ReScRkhxMnuClick
    end
  end
end
