inherited FrmFLJHMng: TFrmFLJHMng
  Caption = #36741#26009#35745#21010#34920#31649#29702
  ClientHeight = 563
  ClientWidth = 1096
  ExplicitWidth = 1112
  ExplicitHeight = 602
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Width = 828
    Height = 563
    ExplicitWidth = 828
    ExplicitHeight = 563
    object cxTab1: TcxTabControl [0]
      Left = 2
      Top = 540
      Width = 824
      Height = 21
      Align = alBottom
      TabIndex = 0
      TabOrder = 3
      TabPosition = tpBottom
      Tabs.Strings = (
        #37319#36141#28165#21333)
      OnDblClick = cxTab1DblClick
      ClientRectBottom = 4
      ClientRectLeft = 4
      ClientRectRight = 820
      ClientRectTop = 4
    end
    inherited PnlTool: TAutoPanel
      Width = 824
      ExplicitWidth = 824
      inherited AddBtn: TBitBtn
        Left = 40
        ExplicitLeft = 40
      end
    end
    inherited cxGrid1: TcxGrid
      Width = 824
      Height = 494
      ExplicitWidth = 824
      ExplicitHeight = 494
      inherited View1: TcxGridDBTableView
        OnMouseUp = View1MouseUp
        OnCellClick = View1CellClick
        OnFocusedRecordChanged = View1FocusedRecordChanged
        object View1JHH: TcxGridDBColumn
          DataBinding.FieldName = #35745#21010#21495
          Visible = False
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
        object View1RQ: TcxGridDBColumn
          Caption = #35745#21010#26085#26399
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1KHDDH: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1KHJC: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#31616#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XDRQ: TcxGridDBColumn
          DataBinding.FieldName = #19979#21333#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JGDW: TcxGridDBColumn
          DataBinding.FieldName = #21152#24037#21333#20301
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
        object View1GCJQ: TcxGridDBColumn
          DataBinding.FieldName = #24037#21378#20132#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CZR: TcxGridDBColumn
          DataBinding.FieldName = #25805#20316#20154
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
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
        object View1Status: TcxGridDBColumn
          DataBinding.FieldName = #29366#24577
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Alignment.Vert = taVCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1CGHTHS: TcxGridDBColumn
          Caption = #37319#36141#28165#21333
          DataBinding.FieldName = #37319#36141#21512#21516
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
      end
    end
  end
  inherited cxSplitter1: TcxSplitter
    Height = 563
    ExplicitHeight = 563
  end
  inherited AutoPanel1: TAutoPanel
    Height = 563
    ExplicitHeight = 563
    inherited Splitter1: TSplitter
      Top = 419
      ExplicitTop = 436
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
      Height = 350
      ExplicitHeight = 350
      Columns = <
        item
          Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
          Position = 0
          Width = 252
          WideText = #21517#31216
        end>
    end
    inherited cxDBImage1: TcxDBImage
      Top = 437
      ExplicitTop = 437
    end
    inherited PnlTimeCount: TAutoPanel
      Top = 420
      ExplicitTop = 420
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      'Select '#35745#21010#21495','#35746#21333#21495','#26085#26399','#21152#24037#21333#20301','#22791#27880','#37096#38376#21517#31216','#19994#21153#21592#21517#31216' From '#36741#26009#35745#21010#20027#34920' Where ID=0')
  end
  object PopupHthsMnu: TPopupMenu
    OnPopup = PopupHthsMnuPopup
    Left = 512
    Top = 216
    object FLCGHthMnu: TMenuItem
      Caption = #36741#26009#37319#36141#28165#21333
      Enabled = False
      OnClick = FLCGHthMnuClick
    end
  end
end
