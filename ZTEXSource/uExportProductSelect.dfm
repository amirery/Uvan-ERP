object FrmExportProductSelect: TFrmExportProductSelect
  Left = 151
  Top = 171
  Caption = #36873#25321#20986#21333#20135#21697
  ClientHeight = 314
  ClientWidth = 497
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 1
    Height = 314
    Align = alLeft
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitHeight = 322
    object Splitter2: TSplitter
      Left = 0
      Top = 193
      Width = 1
      Height = 3
      Cursor = crVSplit
      Align = alTop
    end
    object cxGridMaster: TcxGrid
      Left = 0
      Top = 0
      Width = 1
      Height = 193
      Align = alTop
      TabOrder = 0
      object TVMaster: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsMaster
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        object TVMasterRKDH: TcxGridDBColumn
          DataBinding.FieldName = #20837#24211#21333#21495
          Width = 100
        end
        object TVMasterRKRQ: TcxGridDBColumn
          DataBinding.FieldName = #20837#24211#26085#26399
          Width = 100
        end
        object TVMasterFPH: TcxGridDBColumn
          DataBinding.FieldName = #21457#31080#21495
          Width = 100
        end
        object TVMasterNXHTH: TcxGridDBColumn
          DataBinding.FieldName = #20869#38144#21512#21516#21495
          Width = 100
        end
      end
      object cxGridLevel1: TcxGridLevel
        GridView = TVMaster
      end
    end
    object cxGridDetail: TcxGrid
      Left = 0
      Top = 196
      Width = 1
      Height = 126
      Align = alClient
      TabOrder = 1
      object TVDetail: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsDetail
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.GroupByBox = False
        object TVDetailCPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          Width = 100
        end
        object TVDetailCPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          Width = 100
        end
        object TVDetailSL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          Width = 100
        end
        object TVDetailJS: TcxGridDBColumn
          DataBinding.FieldName = #20214#25968
          Width = 100
        end
        object TVDetailBZ: TcxGridDBColumn
          DataBinding.FieldName = #21253#35013
          Width = 100
        end
        object TVDetailDJMZ: TcxGridDBColumn
          DataBinding.FieldName = #21333#20214#27611#37325
          Width = 100
        end
        object TVDetailMZ: TcxGridDBColumn
          DataBinding.FieldName = #27611#37325
          Width = 100
        end
        object TVDetailDJJZ: TcxGridDBColumn
          DataBinding.FieldName = #21333#20214#20928#37325
          Width = 100
        end
        object TVDetailJZ: TcxGridDBColumn
          DataBinding.FieldName = #20928#37325
          Width = 100
        end
        object TVDetailNXHTH: TcxGridDBColumn
          DataBinding.FieldName = #20869#38144#21512#21516#21495
          Width = 100
        end
      end
      object cxGridDetailLevel3: TcxGridLevel
        GridView = TVDetail
      end
    end
  end
  object Panel2: TPanel
    Left = 440
    Top = 0
    Width = 57
    Height = 314
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 1
    ExplicitHeight = 322
    object btnAppend: TButton
      Left = 5
      Top = 38
      Width = 49
      Height = 23
      Caption = #22686#21152
      TabOrder = 0
      OnClick = btnAppendClick
    end
    object btnMoveRightAll: TButton
      Left = 61
      Top = 115
      Width = 33
      Height = 23
      Caption = '>>'
      TabOrder = 1
      Visible = False
      OnClick = btnMoveRightAllClick
    end
    object btnMoveLeft: TButton
      Left = 5
      Top = 72
      Width = 49
      Height = 23
      Caption = #21024#38500
      TabOrder = 2
      OnClick = btnMoveLeftClick
    end
    object btnMoveLeftAll: TButton
      Left = 61
      Top = 142
      Width = 33
      Height = 23
      Caption = '<<'
      TabOrder = 3
      Visible = False
      OnClick = btnMoveLeftAllClick
    end
    object BtnOk: TBitBtn
      Left = 5
      Top = 213
      Width = 49
      Height = 25
      Caption = #30830#23450
      Default = True
      ModalResult = 1
      TabOrder = 4
      NumGlyphs = 2
    end
    object BtnCancel: TBitBtn
      Left = 5
      Top = 253
      Width = 49
      Height = 25
      Cancel = True
      Caption = #21462#28040
      ModalResult = 2
      TabOrder = 5
      NumGlyphs = 2
    end
  end
  object cxGridProduct: TcxGrid
    Left = 1
    Top = 0
    Width = 439
    Height = 314
    Align = alClient
    TabOrder = 2
    ExplicitHeight = 322
    object TVSelectProduct: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsExProduct
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849#35745#36873#25321#20135#21697#25968': 0 '
          Kind = skCount
          FieldName = #20135#21697#32534#21495
          Column = TVSelectProductCPBH
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnMoving = False
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object TVSelectProductCPBH: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#32534#21495
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = False
        Properties.OnButtonClick = TVSelectProductCPBHPropertiesButtonClick
        Width = 128
      end
      object TVSelectProductCPMC: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#21517#31216
        Width = 126
      end
      object TVSelectProductSL: TcxGridDBColumn
        DataBinding.FieldName = #25968#37327
        Width = 98
      end
    end
    object cxGridLevel2: TcxGridLevel
      GridView = TVSelectProduct
    end
  end
  object TcxGridPopupMenu
    Grid = cxGridMaster
    PopupMenus = <>
  end
  object TcxGridPopupMenu
    Grid = cxGridDetail
    PopupMenus = <>
  end
  object TcxGridPopupMenu
    Grid = cxGridProduct
    PopupMenus = <>
  end
  object TcxGridPopupMenu
    Grid = cxGridMaster
    PopupMenus = <>
  end
  object TcxGridPopupMenu
    Grid = cxGridDetail
    PopupMenus = <>
  end
  object TcxGridPopupMenu
    Grid = cxGridProduct
    PopupMenus = <>
  end
  object adqMaster: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterScroll = adqMasterAfterScroll
    Parameters = <>
    SQL.Strings = (
      'select top 0 '#20837#24211#21333#21495','#20837#24211#26085#26399','#21457#31080#21495','#20869#38144#21512#21516#21495' from '#20837#24211#21333' '
      'order by '#20837#24211#21333#21495'  ')
    Left = 128
    Top = 88
  end
  object adqDetail: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'RKD'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 20
        Value = Null
      end>
    SQL.Strings = (
      'select '#20135#21697#32534#21495','#20135#21697#21517#31216','#25968#37327','#20214#25968','#21253#35013','#21333#20214#27611#37325','#27611#37325','#21333#20214#20928#37325','
      #20928#37325','#20869#38144#21512#21516#21495'  from '#20837#24211#21333#26126#32454' Where '#20837#24211#21333#21495'=:RKD')
    Left = 128
    Top = 232
  end
  object adqExProduct: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select top 0 '#20135#21697#32534#21495','#20135#21697#21517#31216','#25968#37327' from '#20986#24211#20135#21697)
    Left = 264
    Top = 128
  end
  object dsMaster: TDataSource
    DataSet = adqMaster
    Left = 184
    Top = 112
  end
  object dsDetail: TDataSource
    DataSet = adqDetail
    Left = 200
    Top = 248
  end
  object dsExProduct: TDataSource
    DataSet = adqExProduct
    Left = 320
    Top = 112
  end
end
