inherited FrmGysBjbMng: TFrmGysBjbMng
  Caption = #20379#24212#21830#25253#20215#34920#31649#29702
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    inherited cxGrid1: TcxGrid
      inherited View1: TcxGridDBTableView
        OnFocusedRecordChanged = View1FocusedRecordChanged
        object View1DBColumn: TcxGridDBColumn
          DataBinding.FieldName = #25253#20215#34920#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn1: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn2: TcxGridDBColumn
          DataBinding.FieldName = #21697#21517#31616#36848
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 180
        end
        object View1DBColumn3: TcxGridDBColumn
          Caption = #20379#24212#21830#21015#34920
          DataBinding.FieldName = #24037#21378#21015#34920
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn4: TcxGridDBColumn
          DataBinding.FieldName = #37096#38376#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn6: TcxGridDBColumn
          DataBinding.FieldName = #21046#21333#21592#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn7: TcxGridDBColumn
          DataBinding.FieldName = #23436#25104
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn9: TcxGridDBColumn
          DataBinding.FieldName = #25552#20132
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DBColumn10: TcxGridDBColumn
          DataBinding.FieldName = #31614#23457#29366#24577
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
  inherited AutoPanel1: TAutoPanel
    inherited AutoPanel2: TAutoPanel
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
  object PicPnl: TPgtPanel [5]
    Left = 769
    Top = 258
    Width = 305
    Height = 225
    Performance = kspNoBuffer
    Transparent = False
    Visible = False
    AnimateRoll = False
    BevelWidth = 1
    BorderWidth = 3
    ButtonCursor = crDefault
    ButtonKind = pbkHide
    Caption = #22270#29255#65288#21452#20987#22270#29255#25918#22823#65289
    Rolled = False
    ParentRoll = False
    ShowBevel = True
    ShowButton = True
    ShowCaption = True
    Button1Enabled = True
    Button2Enabled = True
    Button1Show = False
    Button2Show = False
    CaptionColor = clBtnFace
    TabOrder = 4
    NormalHeight = {00000000}
    object ImgBox: TcxDBImage
      Left = 4
      Top = 24
      Align = alClient
      DataBinding.DataField = #20135#21697#22270#29255
      DataBinding.DataSource = dsPic
      Properties.Caption = '<'#20135#21697#22270#29255'>'
      Properties.GraphicClassName = 'TJPEGImage'
      Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
      Properties.ReadOnly = True
      Properties.Stretch = True
      TabOrder = 0
      OnDblClick = ImgBoxDblClick
      ExplicitLeft = 7
      ExplicitTop = 27
      Height = 197
      Width = 297
    end
  end
  inherited ClassTimer1: TTimer
    Left = 559
    Top = 254
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      'SELECT * FROM '#20379#24212#21830#25253#20215#34920
      'WHERE ID=0')
    Top = 222
  end
  inherited dsBllLst: TDataSource
    Left = 559
    Top = 222
  end
  inherited siLangLinked1: TsiLangLinked
    Left = 527
    Top = 254
  end
  inherited OpenTimer: TTimer
    Left = 591
    Top = 254
  end
  inherited cxGridPopupMenu1: TcxGridPopupMenu
    Left = 527
    Top = 222
  end
  inherited GridSaveMenu: TPopupMenu
    Left = 591
    Top = 222
  end
  inherited DataPopupMenu1: TPopupMenu
    Left = 463
    Top = 254
  end
  inherited TreePopupMenu: TPopupMenu
    Left = 495
    Top = 254
  end
  object cdsPic: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = BllLstAfterOpen
    Parameters = <>
    SQL.Strings = (
      'SELECT '#20135#21697#22270#29255' FROM '#20379#24212#21830#25253#20215#34920#26126#32454
      'WHERE ID=0')
    Left = 495
    Top = 222
  end
  object dsPic: TDataSource
    DataSet = cdsPic
    Left = 543
    Top = 366
  end
end
