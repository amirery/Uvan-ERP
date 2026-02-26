object FrmBjCost: TFrmBjCost
  Left = 37
  Top = 113
  Caption = #25253#20215#25104#26412#32454#20998
  ClientHeight = 397
  ClientWidth = 732
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 732
    Height = 35
    Align = alTop
    BevelInner = bvLowered
    Caption = #20869#37096#20986#21475#25253#20215#32454#20998#20869#23481
    Font.Charset = ANSI_CHARSET
    Font.Color = clMaroon
    Font.Height = -16
    Font.Name = #23435#20307
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object AutoPanel2: TAutoPanel
    Left = 0
    Top = 35
    Width = 732
    Height = 31
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label1: TLabel
      Left = 8
      Top = 8
      Width = 48
      Height = 12
      Caption = #29289#26009#32534#30721
    end
    object Label2: TLabel
      Left = 240
      Top = 9
      Width = 48
      Height = 12
      Caption = #20135#21697#32534#30721
    end
    object Label3: TLabel
      Left = 424
      Top = 9
      Width = 48
      Height = 12
      Caption = #20135#21697#21517#31216
    end
    object WLBMBox: TcxDBButtonEdit
      Left = 56
      Top = 5
      DataBinding.DataField = #29289#26009#32534#30721
      DataBinding.DataSource = BjCbMains
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = WLBMBoxPropertiesButtonClick
      TabOrder = 0
      Width = 177
    end
    object CPBMBox: TcxDBTextEdit
      Left = 290
      Top = 5
      DataBinding.DataField = #20135#21697#32534#30721
      DataBinding.DataSource = BjCbMains
      TabOrder = 1
      Width = 121
    end
    object CpmcBox: TcxDBTextEdit
      Left = 474
      Top = 5
      DataBinding.DataField = #20135#21697#21517#31216
      DataBinding.DataSource = BjCbMains
      TabOrder = 2
      Width = 255
    end
  end
  object cxPage: TcxPageControl
    Left = 0
    Top = 66
    Width = 732
    Height = 297
    ActivePage = cxTabSheet1
    Align = alClient
    TabOrder = 2
    ClientRectBottom = 293
    ClientRectLeft = 4
    ClientRectRight = 728
    ClientRectTop = 24
    object cxTabSheet1: TcxTabSheet
      Caption = #24037#33402#25104#26412
      ImageIndex = 0
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 724
        Height = 269
        Align = alClient
        TabOrder = 0
        object View1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = BjCbMx1s
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skSum
              FieldName = #25968#37327
              Column = View1SL
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #24635#37329#39069
              Column = View1ZJE
            end>
          DataController.Summary.SummaryGroups = <>
          DataController.Summary.OnAfterSummary = View1DataControllerSummaryAfterSummary
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View1DL: TcxGridDBColumn
            DataBinding.FieldName = #22823#31867
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Options.Focusing = False
            Options.CellMerging = True
            Options.Grouping = False
            Options.Moving = False
            Options.Sorting = False
            Width = 52
          end
          object View1XL: TcxGridDBColumn
            DataBinding.FieldName = #32454#31867
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Options.Focusing = False
            Options.CellMerging = True
            Options.Grouping = False
            Options.Moving = False
            Options.Sorting = False
            Width = 78
          end
          object View1XM: TcxGridDBColumn
            DataBinding.FieldName = #39033#30446
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Options.Focusing = False
            Options.Grouping = False
            Options.Moving = False
            Options.Sorting = False
            Width = 110
          end
          object View1JTMC: TcxGridDBColumn
            DataBinding.FieldName = #20855#20307#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 205
          end
          object View1XH: TcxGridDBColumn
            DataBinding.FieldName = #34892#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            MinWidth = 35
            Options.Editing = False
            Options.Filtering = False
            Options.Focusing = False
            Options.IncSearch = False
            Options.Grouping = False
            Options.HorzSizing = False
            Options.Moving = False
            Options.Sorting = False
            Width = 35
          end
          object View1JLDW: TcxGridDBColumn
            DataBinding.FieldName = #35745#37327#21333#20301
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 52
          end
          object View1SL: TcxGridDBColumn
            DataBinding.FieldName = #25968#37327
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View1SLPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
          object View1DJ: TcxGridDBColumn
            DataBinding.FieldName = #21333#20215
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View1DJPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 86
          end
          object View1ZJE: TcxGridDBColumn
            DataBinding.FieldName = #24635#37329#39069
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = View1ZJEPropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 98
          end
        end
        object Level1: TcxGridLevel
          GridView = View1
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = #38388#25509#36153#29992
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 732
        Height = 282
        Align = alClient
        TabOrder = 0
        object View2: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = BjCbMx2s
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skSum
              FieldName = #25968#37327
              Column = cxGridDBColumn7
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #24635#37329#39069
              Column = cxGridDBColumn9
            end>
          DataController.Summary.SummaryGroups = <>
          DataController.Summary.OnAfterSummary = View2DataControllerSummaryAfterSummary
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn1: TcxGridDBColumn
            DataBinding.FieldName = #22823#31867
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Options.Focusing = False
            Options.CellMerging = True
            Options.Grouping = False
            Options.Moving = False
            Options.Sorting = False
            Width = 52
          end
          object cxGridDBColumn2: TcxGridDBColumn
            DataBinding.FieldName = #32454#31867
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Options.Focusing = False
            Options.CellMerging = True
            Options.Grouping = False
            Options.Moving = False
            Options.Sorting = False
            Width = 78
          end
          object cxGridDBColumn3: TcxGridDBColumn
            DataBinding.FieldName = #39033#30446
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Options.Focusing = False
            Options.Grouping = False
            Options.Moving = False
            Options.Sorting = False
            Width = 110
          end
          object cxGridDBColumn4: TcxGridDBColumn
            DataBinding.FieldName = #20855#20307#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 205
          end
          object cxGridDBColumn5: TcxGridDBColumn
            DataBinding.FieldName = #34892#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            MinWidth = 35
            Options.Editing = False
            Options.Filtering = False
            Options.FilteringMRUItemsList = False
            Options.Focusing = False
            Options.IncSearch = False
            Options.Grouping = False
            Options.HorzSizing = False
            Options.Moving = False
            Options.Sorting = False
            Width = 35
          end
          object cxGridDBColumn6: TcxGridDBColumn
            DataBinding.FieldName = #35745#37327#21333#20301
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 52
          end
          object cxGridDBColumn7: TcxGridDBColumn
            DataBinding.FieldName = #25968#37327
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = cxGridDBColumn7PropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
          object cxGridDBColumn8: TcxGridDBColumn
            DataBinding.FieldName = #21333#20215
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = cxGridDBColumn8PropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 86
          end
          object cxGridDBColumn9: TcxGridDBColumn
            DataBinding.FieldName = #24635#37329#39069
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = cxGridDBColumn9PropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 98
          end
        end
        object Level2: TcxGridLevel
          GridView = View2
        end
      end
    end
    object cxTabSheet3: TcxTabSheet
      Caption = #29289#27969#36153#29992
      ImageIndex = 2
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object cxGrid3: TcxGrid
        Left = 0
        Top = 0
        Width = 732
        Height = 282
        Align = alClient
        TabOrder = 0
        object View3: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = BjCbMx3s
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Kind = skSum
              FieldName = #25968#37327
              Column = cxGridDBColumn16
            end
            item
              Format = '0.00'
              Kind = skSum
              FieldName = #24635#37329#39069
              Column = cxGridDBColumn18
            end>
          DataController.Summary.SummaryGroups = <>
          DataController.Summary.OnAfterSummary = View3DataControllerSummaryAfterSummary
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn10: TcxGridDBColumn
            DataBinding.FieldName = #22823#31867
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Options.Focusing = False
            Options.CellMerging = True
            Options.Grouping = False
            Options.Moving = False
            Options.Sorting = False
            Width = 52
          end
          object cxGridDBColumn11: TcxGridDBColumn
            DataBinding.FieldName = #32454#31867
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Options.Focusing = False
            Options.CellMerging = True
            Options.Grouping = False
            Options.Moving = False
            Options.Sorting = False
            Width = 78
          end
          object cxGridDBColumn12: TcxGridDBColumn
            DataBinding.FieldName = #39033#30446
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Options.Focusing = False
            Options.Grouping = False
            Options.Moving = False
            Options.Sorting = False
            Width = 110
          end
          object cxGridDBColumn13: TcxGridDBColumn
            DataBinding.FieldName = #20855#20307#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 205
          end
          object cxGridDBColumn14: TcxGridDBColumn
            DataBinding.FieldName = #34892#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            MinWidth = 35
            Options.Editing = False
            Options.Filtering = False
            Options.FilteringMRUItemsList = False
            Options.Focusing = False
            Options.IncSearch = False
            Options.Grouping = False
            Options.HorzSizing = False
            Options.Moving = False
            Options.Sorting = False
            Width = 35
          end
          object cxGridDBColumn15: TcxGridDBColumn
            DataBinding.FieldName = #35745#37327#21333#20301
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 52
          end
          object cxGridDBColumn16: TcxGridDBColumn
            DataBinding.FieldName = #25968#37327
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = cxGridDBColumn16PropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
          object cxGridDBColumn17: TcxGridDBColumn
            DataBinding.FieldName = #21333#20215
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = cxGridDBColumn17PropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 86
          end
          object cxGridDBColumn18: TcxGridDBColumn
            DataBinding.FieldName = #24635#37329#39069
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.OnValidate = cxGridDBColumn18PropertiesValidate
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 98
          end
        end
        object Level3: TcxGridLevel
          GridView = View3
        end
      end
    end
    object cxTabSheet4: TcxTabSheet
      Caption = #21033#28070#29575#21450#25253#20215
      ImageIndex = 3
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Bevel1: TBevel
        Left = 16
        Top = 65
        Width = 382
        Height = 4
        Shape = bsBottomLine
      end
      object Label4: TLabel
        Left = 19
        Top = 8
        Width = 54
        Height = 12
        Caption = #24037#33402#25104#26412':'
      end
      object Label5: TLabel
        Left = 19
        Top = 29
        Width = 54
        Height = 12
        Caption = #38388#25509#36153#29992':'
      end
      object Label6: TLabel
        Left = 19
        Top = 50
        Width = 54
        Height = 12
        Caption = #38144#21806#36153#29992':'
      end
      object Label7: TLabel
        Left = 19
        Top = 74
        Width = 54
        Height = 12
        Caption = #25104#26412#21512#35745':'
      end
      object Bevel2: TBevel
        Left = 205
        Top = 3
        Width = 2
        Height = 88
        Shape = bsRightLine
      end
      object Label8: TLabel
        Left = 216
        Top = 8
        Width = 54
        Height = 12
        Caption = #20184' '#20323' '#29575':'
      end
      object Label9: TLabel
        Left = 216
        Top = 29
        Width = 54
        Height = 12
        Caption = #21033' '#28070' '#29575':'
      end
      object Label10: TLabel
        Left = 216
        Top = 73
        Width = 54
        Height = 12
        Caption = #20986#21475#25253#20215':'
      end
      object cxDBCurrencyEdit1: TcxDBCurrencyEdit
        Left = 73
        Top = 4
        DataBinding.DataField = #26009#24037#37329#39069
        DataBinding.DataSource = BjCbMains
        Properties.DisplayFormat = '0.00'
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 0
        Width = 121
      end
      object cxDBCurrencyEdit2: TcxDBCurrencyEdit
        Left = 73
        Top = 25
        DataBinding.DataField = #38388#25509#36153#29992
        DataBinding.DataSource = BjCbMains
        Properties.DisplayFormat = '0.00'
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 2
        Width = 121
      end
      object cxDBCurrencyEdit3: TcxDBCurrencyEdit
        Left = 73
        Top = 46
        DataBinding.DataField = #38144#21806#36153#29992
        DataBinding.DataSource = BjCbMains
        Properties.DisplayFormat = '0.00'
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 4
        Width = 121
      end
      object cxDBCurrencyEdit4: TcxDBCurrencyEdit
        Left = 73
        Top = 70
        DataBinding.DataField = #21512#35745#25104#26412
        DataBinding.DataSource = BjCbMains
        Properties.DisplayFormat = '0.00'
        Properties.ReadOnly = True
        Style.Color = clBtnFace
        TabOrder = 5
        Width = 121
      end
      object cxDBCurrencyEdit5: TcxDBCurrencyEdit
        Left = 272
        Top = 4
        DataBinding.DataField = #20184#20323#29575
        DataBinding.DataSource = BjCbMains
        Properties.DisplayFormat = '0%'
        Properties.EditFormat = '0%'
        Properties.UseDisplayFormatWhenEditing = True
        Properties.OnValidate = cxDBCurrencyEdit5PropertiesValidate
        TabOrder = 1
        Width = 121
      end
      object cxDBCurrencyEdit6: TcxDBCurrencyEdit
        Left = 272
        Top = 26
        DataBinding.DataField = #21033#28070#29575
        DataBinding.DataSource = BjCbMains
        Properties.DisplayFormat = '0%'
        Properties.EditFormat = '0%'
        Properties.UseDisplayFormatWhenEditing = True
        Properties.OnValidate = cxDBCurrencyEdit6PropertiesValidate
        TabOrder = 3
        Width = 121
      end
      object cxDBCurrencyEdit7: TcxDBCurrencyEdit
        Left = 272
        Top = 70
        DataBinding.DataField = #20986#21475#25253#20215
        DataBinding.DataSource = BjCbMains
        Properties.DisplayFormat = '0.00'
        TabOrder = 6
        Width = 121
      end
    end
    object cxTabSheet5: TcxTabSheet
      Caption = #26080#26435#26597#30475
      Color = clWhite
      ImageIndex = 4
      ParentColor = False
      TabVisible = False
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object fcLabel1: TfcLabel
        Left = 192
        Top = 64
        Width = 326
        Height = 24
        Caption = #24744#26080#26597#30475#25253#20215#25104#26412#30340#20219#20309#36164#26009
        Font.Charset = GB2312_CHARSET
        Font.Color = clRed
        Font.Height = -24
        Font.Name = #24188#22278
        Font.Style = [fsBold, fsItalic]
        ParentFont = False
        TextOptions.Alignment = taLeftJustify
        TextOptions.VAlignment = vaTop
      end
      object fcLabel2: TfcLabel
        Left = 232
        Top = 120
        Width = 241
        Height = 119
        Caption = 
          #35201#24819#26597#30475#36164#26009','#35831#32852#31995#31649#29702#21592'!'#35831#31649#29702#21592#20026#24744#22312#13#10#29992#25143#31649#29702#20013#35774#32622#24744#30340#26435#38480'.'#13#10#13#10#21487#35774#26435#38480#26377':'#13#10'  1.'#20801#35768#26597#30475#25110#32534#36753#25253#20215#24037#33402#25104#26412 +
          #13#10'  2.'#20801#35768#26597#30475#25110#32534#36753#25253#20215#38388#25509#36153#29992#13#10'  3.'#20801#35768#26597#30475#25110#32534#36753#25253#20215#29289#27969#36153#29992#13#10'  4.'#20801#35768#26597#30475#25110#32534#36753#25253#20215#21033#28070
        Font.Charset = ANSI_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TextOptions.Alignment = taLeftJustify
        TextOptions.VAlignment = vaTop
      end
    end
  end
  object AutoPanel3: TAutoPanel
    Left = 0
    Top = 363
    Width = 732
    Height = 34
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    object NewBtn: TBitBtn
      Tag = 99
      Left = 12
      Top = 5
      Width = 91
      Height = 25
      Cursor = crHandPoint
      Caption = #26032#24314'(&N)'
      TabOrder = 0
      OnClick = NewBtnClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C007C00001F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C007C007C007C0000000000000000000000000000
        00001F7C1F7C1F7C1F7C1F7C007C007C007CE07FE07FE07FE07FE07FE07FE07F
        00001F7C1F7C1F7C1F7C007C007C007C007C007CE07FE07FE07FE07FE07FE07F
        00001F7C1F7C1F7C007C007C007C007C007C007C1F001F001F001F001F00E07F
        00001F7C1F7CE01C007C007C0000E07F007C007C007CE07FE07FE07FE07FE07F
        00001F7C1F7C007C00001F7C0000E07F1F00007C007C1F001F001F001F00E07F
        00001F7C1F7C1F7C1F7C1F7C0000E07FE07F007C007C007CE07FE07FE07FE07F
        00001F7C1F7C1F7C1F7C1F7C0000E07F1F001F00007C007C1F001F001F00E07F
        00001F7C1F7C007C1F7C1F7C0000E07F007CE07FE07F007C007CE07FE07FE07F
        00001F7C1F7C1F7C007C007C0000E07F007C1F001F001F00E01C007C00000000
        00001F7C1F7C1F7C1F7C007C007C007C007CE07FE07FE07FE07FE01C007C0000
        1F7C1F7C1F7C1F7C1F7C007C007C007C007CE07FE07FE07FE07F00000000007C
        007C1F7C1F7C007C007C007C007C007C007C007C007C0000000000001F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C007C007C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C}
    end
    object SaveBtn: TBitBtn
      Left = 136
      Top = 5
      Width = 91
      Height = 25
      Cursor = crHandPoint
      Caption = #20445#23384'(&S)'
      Enabled = False
      TabOrder = 1
      OnClick = SaveBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        888888000000000000088033000000AA03088033000000AA03088033000000AA
        03088033000000000308803333333333330880330000000033088030BBBBBBBB
        03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
        00088030BBBBBBBB080880000000000000088888888888888888}
    end
    object SaveAsBtn: TBitBtn
      Left = 260
      Top = 5
      Width = 91
      Height = 25
      Cursor = crHandPoint
      Caption = #21478#23384#20026'(&A)'
      Enabled = False
      TabOrder = 2
      OnClick = SaveAsBtnClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
        0000000000000000000000000000000000000000000000FFFFFFFFFFFF003730
        00777000484F000000000000000000000000000000202020B0B0B09F9F9F0008
        0F006F6F000000FFFFFFFFFFFF00383F008080004F4F00000000000000000000
        000000000020272000FF00A0A7A0000F0F007770000000FFFFFFFFFFFF00383F
        008080004F4F00000000000000000000000000000020272000FF00A0A7A0000F
        0F007770000000FFFFFFFFFFFF00383F008080004F4F00000000000000000000
        00000000000007001F1F1F1F181F000F0F007770000000FFFFFFFFFFFF00383F
        0080800077700067600067600067600067600067600067600067600067600068
        6F007770000000FFFFFFFFFFFF00383F00808000585F001F1F001F1F001F1F00
        1F1F001F1F001F1F001F1F00282F008080007770000000FFFFFFFFFFFF00383F
        005750FF0000DEDEDEDEDEDEDEDEDEFF0000DEDEDEFF0000FF0000FF0000FF00
        00007770000000FFFFFFFFFFFF00383F00484FFF0000FF0000FF0000FF0000FF
        0000DEDEDEDEDEDEDEDEDEDEDEDEFF0000007770000000FFFFFFFFFFFF00383F
        00484FFF0000DEDEDEDEDEDEDEDEDEFF0000DEDEDEDEDEDEFF0000FF0000DEDE
        DE007770000000FFFFFFFFFFFF00383F00484FFF0000DEDEDEDEDEDEDEDEDEFF
        0000DEDEDEFF0000DEDEDEDEDEDEDEDEDE007770000000FFFFFFFFFFFF00383F
        00484FDEDEDEFF0000DEDEDEFF0000DEDEDEDEDEDEFF0000DEDEDEDEDEDEFF00
        00002F2F000000FFFFFFFFFFFF00383F00484FDEDEDEDEDEDEFF0000DEDEDEDE
        DEDEDEDEDEFF0000FF0000FF0000DEDEDE606760000000FFFFFFFFFFFF00181F
        0020202020205057505057505057505057505057505057505057504F484F0F08
        0F505050000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object DelBtn: TBitBtn
      Left = 385
      Top = 5
      Width = 91
      Height = 25
      Cursor = crHandPoint
      Caption = #21024#38500'(&D)'
      Enabled = False
      TabOrder = 3
      OnClick = DelBtnClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBF3F3FBF3F3F7FFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBF7F7FBFFFFFFFFFFFFF7F7FBF
        0000DF0000DF3F3F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBF
        BF7F7F9FFFFFFFFFFFFFFFFFFF7F7FBF0000FF0000FF0000DF7F7F9FFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFBFBFBF3F3F5F7F7FBFFFFFFFFFFFFFFFFFFFFFFFFF
        3F3FDF0000FF0000FF3F3F7FBFBFBFFFFFFFFFFFFFFFFFFFBFBFBF3F3F5F3F3F
        7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3FDF0000FF0000DF3F3F5FBF
        BFBFFFFFFFBFBFBF3F3F5F0000DF7F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF3F3FDF0000FF0000DF3F3F5F7F7F7F3F3F5F0000DF3F3FDFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3FDF0000FF00
        00DF00007F0000DF3F3FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF7F7F7F0000DF0000FF0000FF0000DF7F7F9FFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBF3F3F5F0000DF00
        00FF0000FF0000DF3F3F5FBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF7F7F7F3F3F5F0000DF0000FF3F3FDFFFFFFF3F3FDF0000DF3F3F5FBFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3F7F00003F0000DF0000FF3F3FDFFF
        FFFFFFFFFFFFFFFF3F3FDF0000BF3F3F5FBFBFBFFFFFFFFFFFFFFFFFFF7F7F7F
        0000DF0000FF0000FF3F3FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3FDF0000
        BF3F3F5FBFBFBFFFFFFFFFFFFF7F7FBF0000FF0000FF3F3FDFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBF3F3F9F7F7F9FFFFFFFFFFFFFBFBFBF
        7F7FBF7F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object PrintBtn: TBitBtn
      Tag = 100
      Left = 509
      Top = 5
      Width = 91
      Height = 25
      Cursor = crHandPoint
      Caption = #25171#21360'(&P)'
      TabOrder = 4
      OnClick = PrintBtnClick
      Glyph.Data = {
        EE030000424DEE03000000000000360000002800000012000000110000000100
        180000000000B803000000000000000000000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF4902BFBFBFBFBFBFBFBFBF0000000000
        00000000000000000000000000000000000000000000000000000000BFBFBFBF
        BFBFBFBFBFBFBFBFFE00BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFBFBFBFBFBFBF
        2F02BFBFBF000000000000000000000000000000000000000000000000000000
        000000000000000000000000BFBFBF000000BFBFBFBFBFBFA602BFBFBF000000
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00FF0000FF0000FF00BFBFBFBFBF
        BF000000000000000000BFBFBFBFBFBFE201BFBFBF000000BFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBF00FF0000FF0000FF00BFBFBFBFBFBF000000BFBFBF00
        0000BFBFBFBFBFBF0600BFBFBF00000000000000000000000000000000000000
        0000000000000000000000000000000000000000BFBFBFBFBFBF000000BFBFBF
        7301BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBF000000BFBFBF000000BFBFBF000000BFBFBF1902BFBFBFBFBFBF
        000000000000000000000000000000000000000000000000000000000000BFBF
        BF000000BFBFBF000000000000BFBFBFAC01BFBFBFBFBFBFBFBFBF000000FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF000000BF
        BFBF000000BFBFBF8002BFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFF00000000
        0000000000000000000000FFFFFF000000000000000000000000BFBFBFBFBFBF
        D301BFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBF000000FFFFFF000000000000000000000000000000FFFF
        FF000000BFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFA602BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        0000000000000000000000000000000000000000000000BFBFBFBFBFBFBFBFBF
        A602BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF9101}
    end
    object ExitBtn: TBitBtn
      Tag = 99
      Left = 630
      Top = 5
      Width = 91
      Height = 25
      Cursor = crHandPoint
      Caption = #20851#38381'(&X)'
      TabOrder = 5
      OnClick = ExitBtnClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C2104210421042104210421041F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C210421046003EF3BEE37EE37EE37E70221042104
        1F7C1F7C1F7C1F7C1F7C21046003F143F13FF03FEF3BEF3BEF3BEE37ED33E702
        21041F7C1F7C1F7C21046003F347F24760032104210421042104E002EE37EE37
        E70221041F7C1F7C2104F54FF44BC01121041F7C1F7C1F7C1F7C2104C011EF3B
        EE3721041F7C21046003F54F600321041F7C1F7C210421041F7C1F7C2104E002
        EF3BE70221042104F753F65321041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F03FEF3B21042104F857F75721041F7C1F7C2104F17FF17F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F243F13F210421046003F857E00221041F7C1F7C210421041F7C1F7C21044002
        F347600321041F7C2104F857F757E00221041F7C1F7C1F7C1F7C2104C011F44B
        F34721041F7C1F7C21046003F857F757E00221041F7C1F7C21044002F54FF54F
        600321041F7C1F7C1F7C21046003F857F85721041F7C1F7C2104F653F6536003
        21041F7C1F7C1F7C1F7C1F7C21042104F85721041F7C1F7C2104F75721042104
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C210421041F7C1F7C210421041F7C1F7C
        1F7C1F7C1F7C}
    end
  end
  object BjCbMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = BjCbMainAfterOpen
    AfterEdit = BjCbMainAfterEdit
    OnNewRecord = BjCbMainNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#25253#20215#25104#26412' Where '#29289#26009#32534#30721'='#39#39)
    Left = 152
    Top = 161
  end
  object BjCbMains: TDataSource
    DataSet = BjCbMain
    Left = 184
    Top = 161
  end
  object BjCbMx1: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = BjCbMx1AfterOpen
    AfterEdit = BjCbMainAfterEdit
    OnNewRecord = BjCbMx1NewRecord
    Parameters = <>
    SQL.Strings = (
      
        'Select * From '#25253#20215#25104#26412#26126#32454' Where '#29289#26009#32534#30721'='#39#39' And ('#22823#31867'='#39#26009#39' Or '#22823#31867'='#39#24037#39') Order ' +
        'By '#34892#21495)
    Left = 232
    Top = 161
  end
  object BjCbMx1s: TDataSource
    DataSet = BjCbMx1
    Left = 264
    Top = 161
  end
  object BjCbMx2: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    AfterOpen = BjCbMx2AfterOpen
    AfterEdit = BjCbMainAfterEdit
    OnNewRecord = BjCbMx1NewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#25253#20215#25104#26412#26126#32454' Where '#29289#26009#32534#30721'='#39#39' And ('#22823#31867'='#39#38388#25509#36153#29992#39') Order By '#34892#21495)
    Left = 320
    Top = 161
  end
  object BjCbMx2s: TDataSource
    DataSet = BjCbMx2
    Left = 352
    Top = 161
  end
  object BjCbMx3: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    AfterOpen = BjCbMx3AfterOpen
    AfterEdit = BjCbMainAfterEdit
    OnNewRecord = BjCbMx1NewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#25253#20215#25104#26412#26126#32454' Where '#29289#26009#32534#30721'='#39#39' And ('#22823#31867'='#39#38144#21806#36153#29992#39') Order By '#34892#21495)
    Left = 408
    Top = 161
  end
  object BjCbMx3s: TDataSource
    DataSet = BjCbMx3
    Left = 440
    Top = 161
  end
end
