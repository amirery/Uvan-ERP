inherited FrmDzddEdt: TFrmDzddEdt
  Caption = #23450#21046#35746#21333
  ClientWidth = 817
  OnShow = FormShow
  ExplicitWidth = 833
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 817
    ExplicitWidth = 817
    inherited Label1: TLabel
      Left = 564
      Caption = #23450#21046#21333#21495':'
      ExplicitLeft = 564
    end
    inherited TtlLbl: TcxLabel
      Caption = #23450#21046#35746#21333
      Style.IsFontAssigned = True
    end
  end
  inherited AutoPanel2: TAutoPanel
    Width = 817
    ExplicitWidth = 817
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited PnlHdr: TAutoPanel
    Width = 817
    Height = 102
    ExplicitWidth = 817
    ExplicitHeight = 102
    object StaticText15: TLabel
      Left = 22
      Top = 30
      Width = 60
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #23458#25143#35746#21333#21495
      ParentBiDiMode = False
    end
    object StaticText16: TLabel
      Left = 449
      Top = 32
      Width = 36
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #19979#21333#20154
      ParentBiDiMode = False
    end
    object StaticText17: TLabel
      Left = 34
      Top = 53
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #20135#21697#21517#31216
      ParentBiDiMode = False
    end
    object StaticText18: TLabel
      Left = 437
      Top = 53
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #20135#21697#23610#23544
      ParentBiDiMode = False
    end
    object StaticText19: TLabel
      Left = 34
      Top = 75
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #19979#21333#26085#26399
      ParentBiDiMode = False
    end
    object StaticText20: TLabel
      Left = 437
      Top = 75
      Width = 48
      Height = 12
      Alignment = taRightJustify
      BiDiMode = bdLeftToRight
      Caption = #21457#36135#26085#26399
      ParentBiDiMode = False
    end
    object Label2: TLabel
      Left = 34
      Top = 9
      Width = 48
      Height = 12
      Caption = #21046#21333#26085#26399
    end
    object Label3: TLabel
      Left = 437
      Top = 9
      Width = 48
      Height = 12
      Caption = #21333#25454#25260#22836
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 86
      Top = 29
      DataBinding.DataField = #23458#25143#35746#21333#21495
      DataBinding.DataSource = dsMain
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 309
    end
    object XDRBox: TcxDBComboBox
      Left = 494
      Top = 29
      DataBinding.DataField = #19979#21333#20154
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 309
    end
    object cxDBTextEdit9: TcxDBTextEdit
      Left = 86
      Top = 51
      DataBinding.DataField = #20135#21697#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 309
    end
    object cxDBTextEdit10: TcxDBTextEdit
      Left = 494
      Top = 51
      DataBinding.DataField = #20135#21697#23610#23544
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 309
    end
    object cxDBDateEdit3: TcxDBDateEdit
      Left = 86
      Top = 73
      DataBinding.DataField = #19979#21333#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 309
    end
    object cxDBDateEdit4: TcxDBDateEdit
      Left = 494
      Top = 73
      DataBinding.DataField = #21457#36135#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 309
    end
    object GSTTBox: TcxDBComboBox
      Left = 494
      Top = 6
      DataBinding.DataField = #20844#21496#25260#22836
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 309
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 86
      Top = 6
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 309
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 137
    Width = 817
    Height = 406
    ExplicitTop = 137
    ExplicitWidth = 817
    ExplicitHeight = 406
    inherited PnlTool: TAutoPanel
      Left = 734
      Height = 402
      ExplicitLeft = 734
      ExplicitHeight = 402
      object cxDBImage1: TcxDBImage
        Left = 2
        Top = 300
        Align = alBottom
        DataBinding.DataField = #33457#22411#22270#29255
        Properties.Caption = '<'#33457#22411#22270#29255'>'
        Properties.GraphicClassName = 'TJPEGImage'
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        Properties.Stretch = True
        TabOrder = 0
        Height = 100
        Width = 77
      end
    end
    inherited cxGrid1: TcxGrid
      Width = 732
      Height = 402
      ExplicitWidth = 732
      ExplicitHeight = 402
      inherited View1: TcxGridDBTableView
        OptionsView.DataRowHeight = 60
        object View1HX: TcxGridDBColumn
          Caption = #33457#22411
          DataBinding.FieldName = #33457#22411#22270#29255
          PropertiesClassName = 'TcxImageProperties'
          Properties.Caption = '<'#33457#22411#22270#29255'>'
          Properties.GraphicClassName = 'TJPEGImage'
          Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
          Properties.Stretch = True
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 111
        end
        object View1KHDDH: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 91
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1CPMCPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 128
        end
        object View1CJCC: TcxGridDBColumn
          Caption = #38754#26009#35201#27714
          DataBinding.FieldName = #35009#21098#23610#23544
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 113
        end
        object View1CPCC: TcxGridDBColumn
          DataBinding.FieldName = #25104#21697#23610#23544
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 98
        end
        object View1QTY: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1UNIT: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 58
        end
        object View1ZGYQ: TcxGridDBColumn
          DataBinding.FieldName = #20570#24037#35201#27714
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 160
        end
        object View1BZYQ: TcxGridDBColumn
          DataBinding.FieldName = #21253#35013#35201#27714
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 160
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 160
        end
      end
    end
  end
  inherited MsgPnl: TAutoPanel
    Left = 127
    Top = 306
    ExplicitLeft = 127
    ExplicitTop = 306
  end
  inherited PnlQs: TAutoPanel
    Width = 817
    ExplicitWidth = 817
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited attGrpBox: TAutoGrpBox
    inherited cxListView1: TcxListView
      Style.IsFontAssigned = True
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#23450#21046#35746#21333
      'Where '#23450#21046#35746#21333#21495'='#39#39)
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#23450#21046#35746#21333#26126#32454
      'Where '#23450#21046#35746#21333#21495'='#39#39
      'Order By '#23450#21046#35746#21333#21495','#24207#21495)
  end
end
