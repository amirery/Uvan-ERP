inherited FrmWgdEdt: TFrmWgdEdt
  Caption = #23436#24037#21333#32534#36753
  ClientWidth = 807
  ExplicitWidth = 823
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 807
    ExplicitWidth = 807
    inherited Label1: TLabel
      Caption = #23436#24037#21333#21495':'
    end
    inherited TtlLbl: TcxLabel
      Caption = #23436#24037#21333
      Style.IsFontAssigned = True
      ExplicitWidth = 70
    end
  end
  inherited AutoPanel2: TAutoPanel
    Width = 807
    ExplicitWidth = 807
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited PnlHdr: TAutoPanel
    Width = 807
    Height = 34
    ExplicitWidth = 807
    ExplicitHeight = 34
    object Label2: TLabel
      Left = 16
      Top = 10
      Width = 48
      Height = 12
      Caption = #21046#21333#26085#26399
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 72
      Top = 8
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 121
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 69
    Width = 807
    Height = 474
    ExplicitTop = 69
    ExplicitWidth = 807
    ExplicitHeight = 474
    inherited PnlTool: TAutoPanel
      Left = 724
      Height = 470
      ExplicitLeft = 724
      ExplicitHeight = 470
      inherited AppRecBtn: TSpeedButton
        Hint = #22686#21152#19968#34892#31354#35760#24405
      end
      inherited DelRecBtn: TSpeedButton
        Top = 82
        ExplicitTop = 82
      end
      inherited UpRecBtn: TSpeedButton
        Top = 106
        ExplicitTop = 106
      end
      inherited DnRecBtn: TSpeedButton
        Left = 6
        Top = 130
        ExplicitLeft = 6
        ExplicitTop = 130
      end
      inherited InportRecBtn: TSpeedButton
        Hint = #20174#24037#20215#34920#23548#20837#25968#25454
      end
      inherited CopyRecBtn: TSpeedButton
        Top = 157
        ExplicitTop = 157
      end
      inherited CutRecBtn: TSpeedButton
        Top = 177
        ExplicitTop = 177
      end
      inherited PasteRecBtn: TSpeedButton
        Top = 197
        ExplicitTop = 197
      end
      inherited InsertRecBtn: TSpeedButton
        Top = 217
        ExplicitTop = 217
      end
      object CopyAddBtn: TSpeedButton
        Left = 6
        Top = 58
        Width = 72
        Height = 19
        Cursor = crHandPoint
        Hint = #23558#24403#21069#26465#30340#25968#25454#22797#21046#24182#21152#20837#21040#26032#35760#24405#39
        Caption = #22797#21046
        Flat = True
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          1800000000000003000000000000000000000000000000000000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FF000000000000000000000000FF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000000000000000
          FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FF00000000FFFF00000000FFFF00FFFF000000FF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000FFFF00000000
          FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          00000000000000000000000000000000FFFF00FFFF0000000000000000000000
          00000000FF00FFFF00FFFF00FFFF00FF00000000FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF000000FF00FFFF00FF000000000000
          00000000FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF000000FF00FFFF00FF00000000FFFF00000000000000000000000000000000
          FFFF00FFFF000000000000000000000000000000FF00FFFF00FF00000000FFFF
          00FFFF00FFFF00FFFF00FFFF00000000FFFF00FFFF00000000FFFF00FFFF0000
          00FF00FFFF00FFFF00FF00000000000000000000000000000000FFFF00000000
          FFFF00FFFF000000000000000000000000FF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FF00000000FFFF00000000FFFF00FFFF000000FF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000FFFF00000000
          0000000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FF00000000FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000000000000000
          0000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
        ParentShowHint = False
        ShowHint = True
        OnClick = CopyAddBtnClick
      end
    end
    inherited cxGrid1: TcxGrid
      Width = 722
      Height = 470
      ExplicitWidth = 722
      ExplicitHeight = 470
      inherited View1: TcxGridDBTableView
        OnKeyDown = View1KeyDown
        OnFocusedRecordChanged = View1FocusedRecordChanged
        OptionsCustomize.ColumnFiltering = True
        OptionsSelection.CellMultiSelect = True
        object View1DDH: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1DDHPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1GX: TcxGridDBColumn
          DataBinding.FieldName = #24037#24207
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.ReadOnly = True
          Properties.OnCloseUp = View1GXPropertiesCloseUp
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
        object View1KHCPBH: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.OnCloseUp = View1KHCPBHPropertiesCloseUp
          Properties.OnPopup = View1KHCPBHPropertiesPopup
          Properties.OnValidate = View1KHCPBHPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 107
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          PropertiesClassName = 'TcxMRUEditProperties'
          Properties.ReadOnly = True
          Properties.OnButtonClick = View1CPMCPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 113
        end
        object View1TJPM: TcxGridDBColumn
          DataBinding.FieldName = #32479#35745#21697#21517
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.Editing = False
          Width = 80
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1HXZWMC: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.OnCloseUp = View1HXZWMCPropertiesCloseUp
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1WGBM: TcxGridDBColumn
          DataBinding.FieldName = #23436#24037#37096#38376
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.OnCloseUp = View1WGBMPropertiesCloseUp
          Properties.OnValidate = View1WGBMPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1WGRY: TcxGridDBColumn
          DataBinding.FieldName = #23436#24037#20154#21592
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1WGSL: TcxGridDBColumn
          DataBinding.FieldName = #23436#24037#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1SLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1GJ: TcxGridDBColumn
          DataBinding.FieldName = #24037#20215
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.Editing = False
          Width = 70
        end
        object View1SLDW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
    end
  end
  inherited PnlQs: TAutoPanel
    Width = 807
    ExplicitWidth = 807
    inherited unQSBtn: TBitBtn
      TabOrder = 2
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
    inherited BitBtn2: TBitBtn
      TabOrder = 3
    end
  end
  inherited attGrpBox: TAutoGrpBox
    inherited cxListView1: TcxListView
      Style.IsFontAssigned = True
    end
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    AfterOpen = cdsDtlAfterOpen
    AfterScroll = cdsDtlAfterScroll
    SQL.Strings = (
      'Select * From '#23436#24037#21333#26126#32454' Where ID=0')
  end
  object SaveTimer: TTimer
    Enabled = False
    Interval = 180000
    OnTimer = SaveTimerTimer
    Left = 136
    Top = 248
  end
end
