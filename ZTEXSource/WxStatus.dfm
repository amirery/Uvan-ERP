object FrmWxStatus: TFrmWxStatus
  Left = 13
  Top = 112
  Caption = #22806#38144#21512#21516#25191#34892#24773#20917#19968#35272#34920
  ClientHeight = 417
  ClientWidth = 775
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 775
    Height = 39
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 6
      Top = 14
      Width = 24
      Height = 12
      Caption = #31867#22411
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 104
      Top = 14
      Width = 12
      Height = 12
      Caption = #25353
    end
    object Label3: TLabel
      Left = 188
      Top = 14
      Width = 48
      Height = 12
      Caption = #21512#21516#21495#30721
    end
    object Box1: TcxComboBox
      Left = 117
      Top = 10
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        #21512#21516
        #20135#21697
        #23458#25143)
      TabOrder = 4
      Width = 68
    end
    object Box2: TcxButtonEdit
      Left = 238
      Top = 10
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = Box2PropertiesButtonClick
      TabOrder = 5
      Width = 235
    end
    object BitBtn1: TBitBtn
      Left = 480
      Top = 7
      Width = 84
      Height = 25
      Cursor = crHandPoint
      Caption = #26597#35810'(&S)'
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 580
      Top = 7
      Width = 84
      Height = 25
      Cursor = crHandPoint
      Caption = #25171#21360'(&P)'
      TabOrder = 1
    end
    object BitBtn3: TBitBtn
      Left = 680
      Top = 7
      Width = 84
      Height = 25
      Cursor = crHandPoint
      Caption = #36864#20986'(&X)'
      TabOrder = 2
      OnClick = BitBtn3Click
    end
    object Box0: TcxComboBox
      Left = 31
      Top = 10
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        #37319#36141
        #20986#21475)
      TabOrder = 3
      Width = 68
    end
  end
  object PgtPanel1: TPgtPanel
    Left = 0
    Top = 47
    Width = 775
    Height = 186
    Performance = kspNoBuffer
    Transparent = False
    Align = alClient
    AnimateRoll = False
    BevelWidth = 1
    BorderWidth = 3
    ButtonCursor = crDefault
    ButtonKind = pbkRoll
    Color = clBtnFace
    Caption = #35746#21333#25191#34892#24773#20917#35814#32454#36164#26009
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
    TabOrder = 2
    ExplicitHeight = 194
    NormalHeight = {00000000}
    object cxGrid1: TcxGrid
      Left = 4
      Top = 24
      Width = 767
      Height = 158
      Align = alClient
      TabOrder = 0
      object View1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.Insert.Visible = False
        NavigatorButtons.Delete.Visible = False
        NavigatorButtons.Edit.Visible = False
        NavigatorButtons.Post.Visible = False
        NavigatorButtons.Cancel.Visible = False
        NavigatorButtons.Refresh.Visible = False
        OnCustomDrawCell = View1CustomDrawCell
        DataController.DataSource = MyQrys
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465
            Kind = skCount
            Column = View1CPBH
          end
          item
            Kind = skSum
            FieldName = #35746#21333#25968#37327
            Column = View1DDSL
          end
          item
            Kind = skSum
            FieldName = #37319#36141#25968#37327
            Column = View1CGSL
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #35746#21333#37329#39069
            Column = View1DDJE
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #37329#39069#20313#39069
            Column = View1JEYE
          end
          item
            Kind = skSum
            FieldName = #25968#37327#20313#39069
            Column = View1SLYE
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
        object View1WXHTH: TcxGridDBColumn
          DataBinding.FieldName = #22806#38144#21512#21516#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.CellMerging = True
          Width = 101
        end
        object View1CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 118
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 137
        end
        object View1DDSL: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1WXDJ: TcxGridDBColumn
          DataBinding.FieldName = #22806#38144#21333#20215
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DDJE: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#37329#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0.00'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CGSL: TcxGridDBColumn
          DataBinding.FieldName = #37319#36141#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SLYE: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#20313#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JEYE: TcxGridDBColumn
          DataBinding.FieldName = #37329#39069#20313#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0.00'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
      object Level1: TcxGridLevel
        GridView = View1
      end
    end
  end
  object PgtPanel2: TPgtPanel
    Left = 0
    Top = 233
    Width = 775
    Height = 184
    Performance = kspNoBuffer
    Transparent = False
    Align = alBottom
    AnimateRoll = False
    BevelWidth = 1
    BorderWidth = 3
    ButtonCursor = crDefault
    ButtonKind = pbkRoll
    Color = clBtnFace
    Caption = #20313#39069#26126#32454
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
    TabOrder = 3
    ExplicitTop = 241
    NormalHeight = {00000000}
    object cxGrid2: TcxGrid
      Left = 4
      Top = 24
      Width = 767
      Height = 156
      Align = alClient
      TabOrder = 0
      object View2: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.Insert.Visible = False
        NavigatorButtons.Delete.Visible = False
        NavigatorButtons.Edit.Visible = False
        NavigatorButtons.Post.Visible = False
        NavigatorButtons.Cancel.Visible = False
        NavigatorButtons.Refresh.Visible = False
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465
            Kind = skCount
          end
          item
            Kind = skSum
            FieldName = #21512#35745#25968#37327
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #21512#35745#37329#39069
          end
          item
            Format = '$0.00'
            Kind = skSum
            FieldName = #25910#27454#37329#39069
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #38144#21806#27611#21033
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
      end
      object Level2: TcxGridLevel
        GridView = View2
      end
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 0
    Top = 39
    Width = 775
    Height = 8
    HotZoneClassName = 'TcxSimpleStyle'
    AlignSplitter = salTop
    Control = PgtPanel2
  end
  object MyQry: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      #22806#38144#21512#21516#37319#36141#20313#39069#26597#35810' '#39#39',0')
    Left = 104
    Top = 136
  end
  object MyQrys: TDataSource
    DataSet = MyQry
    Left = 144
    Top = 136
  end
end
