object FrmGCxjHis: TFrmGCxjHis
  Left = 13
  Top = 107
  Caption = #24037#21378#35810#20215#21382#21490#35760#24405
  ClientHeight = 390
  ClientWidth = 770
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 770
    Height = 31
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 301
      Top = 6
      Width = 168
      Height = 20
      Caption = #24037#21378#35810#20215#21382#21490#35760#24405
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -20
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object AutoPanel2: TAutoPanel
    Left = 0
    Top = 31
    Width = 770
    Height = 32
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object SeeBtn: TSpeedButton
      Left = 672
      Top = 6
      Width = 93
      Height = 22
      Caption = #31435#21363#21047#26032'(&R)'
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      Glyph.Data = {
        4E010000424D4E01000000000000760000002800000012000000120000000100
        040000000000D800000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDD000000DDDDDDDDDDDDDDDDDD000000DDDDDDDDDDDDDDDDDD000000DD00
        0DDDD000DDDDDD000000D07E70DD07E70DDDDD000000D0E7E0DD0E7E0DDDDD00
        0000D0FE70DD0FE70DDDDD000000D0EFE0DD0EFE0DDDDD000000D8000D00D000
        8DDDDD000000DD0DDDDDDDDD0DDD0D000000DDD0DDD0DDDDD0DD0D000000DDDD
        0DD0DDDDDD0D0D000000DDDDD0D0DDDDDDD0DD000000DDDDDD0DDDDDDDDDDD00
        0000DDDDDDDDDDDDDDDDDD000000DDDDDDDDDDDDDDDDDD000000DDDDDDDDDDDD
        DDDDDD000000DDDDDDDDDDDDDDDDDD000000}
      ParentFont = False
      OnClick = SeeBtnClick
    end
    object KHJCChk: TCheckBox
      Left = 5
      Top = 8
      Width = 74
      Height = 17
      Cursor = crHandPoint
      Caption = #24037#21378#31616#31216':'
      Checked = True
      State = cbChecked
      TabOrder = 3
      OnClick = KHJCChkClick
    end
    object KhJcBox: TcxButtonEdit
      Left = 78
      Top = 6
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = KhJcBoxPropertiesButtonClick
      Properties.OnValidate = KhJcBoxPropertiesValidate
      TabOrder = 0
      Width = 91
    end
    object CpbhChk: TCheckBox
      Left = 173
      Top = 8
      Width = 74
      Height = 17
      Cursor = crHandPoint
      Caption = #20135#21697#32534#21495':'
      Checked = True
      State = cbChecked
      TabOrder = 4
      OnClick = CpbhChkClick
    end
    object CpBhBox: TcxButtonEdit
      Left = 245
      Top = 6
      Enabled = False
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = CpBhBoxPropertiesButtonClick
      Properties.OnValidate = CpBhBoxPropertiesValidate
      TabOrder = 1
      Width = 121
    end
    object CpMcChk: TCheckBox
      Left = 381
      Top = 8
      Width = 74
      Height = 17
      Cursor = crHandPoint
      Caption = #20135#21697#21517#31216':'
      TabOrder = 5
      OnClick = CpMcChkClick
    end
    object CpMcBox: TcxButtonEdit
      Left = 453
      Top = 6
      Enabled = False
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = CpMcBoxPropertiesButtonClick
      Properties.OnValidate = CpMcBoxPropertiesValidate
      TabOrder = 2
      Width = 212
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 63
    Width = 770
    Height = 327
    Align = alClient
    TabOrder = 2
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = KhHisS
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellMultiSelect = True
      OptionsView.Indicator = True
      OptionsView.IndicatorWidth = 40
      OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
      object View1ZJDH: TcxGridDBColumn
        DataBinding.FieldName = #35810#20215#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Options.CellMerging = True
        Width = 80
      end
      object View1KHJC: TcxGridDBColumn
        Caption = #24037#21378#31616#31216
        DataBinding.FieldName = #23458#25143#31616#31216
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Options.CellMerging = True
        Width = 80
      end
      object View1ZJRQ: TcxGridDBColumn
        DataBinding.FieldName = #35810#20215#26085#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Options.CellMerging = True
        Width = 80
      end
      object View1CPBH: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#32534#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 80
      end
      object View1CPMC: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 80
      end
      object View1CPGG: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#35268#26684
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 80
      end
      object View1CPSL: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 80
      end
      object View1MXBB: TcxGridDBColumn
        Caption = #24065#21035
        DataBinding.FieldName = #26126#32454#24065#21035
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 57
      end
      object View1GCZJ: TcxGridDBColumn
        DataBinding.FieldName = #24037#21378#35810#20215
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 85
      end
      object View1CPDJ: TcxGridDBColumn
        Caption = #19994#21153#35810#20215
        DataBinding.FieldName = #20135#21697#21333#20215
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 80
      end
      object View1YWYMC: TcxGridDBColumn
        Caption = #19994#21153#21592
        DataBinding.FieldName = #19994#21153#21592#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Options.CellMerging = True
        Width = 73
      end
      object View1ID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 80
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object KHHis: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterScroll = KHHisAfterScroll
    Parameters = <>
    SQL.Strings = (
      
        'Select a.'#35810#20215#21333#21495',a.'#23458#25143#31616#31216',a.'#35810#20215#26085#26399',b.'#20135#21697#32534#21495',b.'#20135#21697#21517#31216',b.'#20135#21697#35268#26684',b.'#20135#21697#25968#37327',b.'#26126#32454#24065#21035',b' +
        '.'#20135#21697#21333#20215',b.'#24037#21378#35810#20215',b.ID,a.'#19994#21153#21592#21517#31216
      '  From '#24037#21378#35810#20215#21333' a,'#24037#21378#35810#20215#21333#26126#32454' b'
      '  Where a.'#35810#20215#21333#21495'=b.'#35810#20215#21333#21495)
    Left = 200
    Top = 160
  end
  object KhHisS: TDataSource
    DataSet = KHHis
    Left = 248
    Top = 160
  end
end
