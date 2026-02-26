object FrmOneHt: TFrmOneHt
  Left = 41
  Top = 99
  Caption = #21512#21516#35814#32454#25191#34892#24773#20917
  ClientHeight = 428
  ClientWidth = 742
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Pnl1: TAutoPanel
    Left = 0
    Top = 0
    Width = 742
    Height = 34
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 10
      Width = 36
      Height = 12
      Caption = #21512#21516#21495
    end
    object Label2: TLabel
      Left = 168
      Top = 10
      Width = 48
      Height = 12
      Caption = #23458#25143#31616#31216
    end
    object Label3: TLabel
      Left = 341
      Top = 10
      Width = 48
      Height = 12
      Caption = #19994#21153#21592#21517
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 46
      Top = 7
      DataBinding.DataField = #21512#21516#21495
      DataBinding.DataSource = HtMs
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 115
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 222
      Top = 7
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = HtMs
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 3
      Width = 115
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 395
      Top = 7
      DataBinding.DataField = #19994#21153#21592#21517#31216
      DataBinding.DataSource = HtMs
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 4
      Width = 115
    end
    object BitBtn1: TBitBtn
      Left = 545
      Top = 5
      Width = 80
      Height = 25
      Caption = #26597#30475#21512#21516'(&V)'
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 640
      Top = 5
      Width = 80
      Height = 25
      Caption = #20851#38381'(&X)'
      TabOrder = 1
      OnClick = BitBtn2Click
    end
  end
  object Pnl2: TAutoPanel
    Left = 0
    Top = 34
    Width = 742
    Height = 230
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitHeight = 238
    object AutoPanel3: TAutoPanel
      Left = 2
      Top = 2
      Width = 31
      Height = 234
      Align = alLeft
      BevelInner = bvLowered
      TabOrder = 0
      object Label4: TLabel
        Left = 9
        Top = 7
        Width = 12
        Height = 96
        Caption = #22806#13#10#38144#13#10#21512#13#10#21516#13#10#20135#13#10#21697#13#10#26126#13#10#32454
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
      end
    end
    object cxGrid1: TcxGrid
      Left = 33
      Top = 2
      Width = 707
      Height = 234
      Align = alClient
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object View1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.Insert.Visible = False
        NavigatorButtons.Delete.Visible = False
        NavigatorButtons.Edit.Visible = False
        NavigatorButtons.Post.Visible = False
        NavigatorButtons.Cancel.Visible = False
        NavigatorButtons.Refresh.Visible = False
        DataController.DataSource = OneHtYes
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465
            Kind = skCount
            FieldName = #20135#21697#32534#21495
            Column = View1CPBH
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #20986#21475#25968#37327
            Column = View1CKSL
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #35746#21333#25968#37327
            Column = View1DDSL
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #20313#39069
            Column = View1YE
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.NavigatorHints = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Navigator = True
        OptionsView.NavigatorOffset = 10
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object View1HTH: TcxGridDBColumn
          DataBinding.FieldName = #21512#21516#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 90
        end
        object View1CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 113
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 122
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 90
        end
        object View1DDSL: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#25968#37327
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 96
        end
        object View1CKSL: TcxGridDBColumn
          DataBinding.FieldName = #20986#21475#25968#37327
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 90
        end
        object View1YE: TcxGridDBColumn
          DataBinding.FieldName = #20313#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 96
        end
        object View1XH: TcxGridDBColumn
          DataBinding.FieldName = #24207#21495
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 90
        end
      end
      object Level1: TcxGridLevel
        GridView = View1
      end
    end
  end
  object Pnl3: TAutoPanel
    Left = 0
    Top = 272
    Width = 742
    Height = 156
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    ExplicitTop = 280
    object AutoPanel5: TAutoPanel
      Left = 2
      Top = 2
      Width = 31
      Height = 152
      Align = alLeft
      BevelInner = bvLowered
      TabOrder = 0
      object Label5: TLabel
        Left = 9
        Top = 54
        Width = 12
        Height = 60
        Caption = #30456#13#10#20851#13#10#21457#13#10#31080#13#10#21495
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
      end
      object CheckBox1: TCheckBox
        Left = 8
        Top = 8
        Width = 15
        Height = 17
        Hint = #26174#31034#19982#21512#21516#26377#20851#30340#25152#26377#21457#31080#25968#25454
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = CheckBox1Click
      end
    end
    object cxGrid2: TcxGrid
      Left = 33
      Top = 2
      Width = 707
      Height = 152
      Align = alClient
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object View2: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.Insert.Visible = False
        NavigatorButtons.Delete.Visible = False
        NavigatorButtons.Edit.Visible = False
        NavigatorButtons.Post.Visible = False
        NavigatorButtons.Cancel.Visible = False
        NavigatorButtons.Refresh.Visible = False
        DataController.DataSource = FpMxs
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465
            Kind = skCount
            FieldName = #21457#31080#21495
            Column = View2FPH
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #25968#37327
            Column = View2SL
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #37329#39069
            Column = View2JE
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.NavigatorHints = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Navigator = True
        OptionsView.NavigatorOffset = 10
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        object View2FPH: TcxGridDBColumn
          DataBinding.FieldName = #21457#31080#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 101
        end
        object View2CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 113
        end
        object View2CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 137
        end
        object View2CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 136
        end
        object View2SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 91
        end
        object View2JE: TcxGridDBColumn
          DataBinding.FieldName = #37329#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0.00'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 114
        end
        object View2HTH: TcxGridDBColumn
          DataBinding.FieldName = #21512#21516#21495
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
      object Level2: TcxGridLevel
        GridView = View2
      end
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 0
    Top = 264
    Width = 742
    Height = 8
    HotZoneClassName = 'TcxSimpleStyle'
    AlignSplitter = salBottom
    Control = Pnl3
    ExplicitTop = 272
    ExplicitWidth = 8
  end
  object HtM: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#21512#21516#21495','#23458#25143#31616#31216','#19994#21153#21592#21517#31216' from '#22806#38144#21512#21516' where '#21512#21516#21495'='#39#39)
    Left = 72
    Top = 56
  end
  object HtMs: TDataSource
    DataSet = HtM
    Left = 104
    Top = 56
  end
  object OneHtYe: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = OneHtYeAfterOpen
    BeforeClose = OneHtYeBeforeClose
    Parameters = <>
    SQL.Strings = (
      #21333#19968#35746#21333#20313#39069' '#39#39)
    Left = 160
    Top = 56
  end
  object OneHtYes: TDataSource
    DataSet = OneHtYe
    Left = 200
    Top = 56
  end
  object FpMx: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select '#21457#31080#21495','#21512#21516#21495','#20135#21697#32534#21495','#20135#21697#21517#31216','#20135#21697#35268#26684','#25968#37327','#37329#39069' from '#26126#32454#25968#25454#19968' where '#21457#31080#21495'='#39#39)
    Left = 152
    Top = 296
  end
  object FpMxs: TDataSource
    DataSet = FpMx
    Left = 192
    Top = 296
  end
end
