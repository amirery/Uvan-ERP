object FrmMailList: TFrmMailList
  Left = 99
  Top = 125
  BorderStyle = bsSingle
  Caption = #37038#20214#21015#34920
  ClientHeight = 348
  ClientWidth = 536
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoGrpBox1: TAutoGrpBox
    Left = 0
    Top = 0
    Width = 536
    Height = 60
    Align = alTop
    Caption = #23458#25143#20449#24687
    TabOrder = 0
    object Label1: TLabel
      Left = 12
      Top = 19
      Width = 30
      Height = 12
      Caption = #31616#31216':'
    end
    object Label2: TLabel
      Left = 228
      Top = 19
      Width = 66
      Height = 12
      Caption = #20027#37038#20214#22320#22336':'
    end
    object Label3: TLabel
      Left = 12
      Top = 39
      Width = 30
      Height = 12
      Caption = #21517#31216':'
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 42
      Top = 16
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = KhInfos
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      Width = 183
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 295
      Top = 15
      DataBinding.DataField = #30005#23376#37038#20214
      DataBinding.DataSource = KhInfos
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 0
      Width = 234
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 42
      Top = 36
      DataBinding.DataField = #23458#25143#21517#31216
      DataBinding.DataSource = KhInfos
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 487
    end
  end
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 60
    Width = 536
    Height = 26
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Color = clWhite
    TabOrder = 1
    object cxTab1: TcxTabControl
      Tag = 99
      Left = 3
      Top = 4
      Width = 152
      Height = 17
      TabIndex = 1
      TabOrder = 0
      Tabs.Strings = (
        #25910#21040#30340#37038#20214
        #21457#20986#30340#37038#20214)
      OnChange = cxTab1Change
      ClientRectBottom = 20
      ClientRectLeft = 4
      ClientRectRight = 148
      ClientRectTop = 20
    end
  end
  object cxPage: TcxPageControl
    Left = 0
    Top = 86
    Width = 536
    Height = 254
    ActivePage = cxTabSheet1
    Align = alClient
    Options = [pcoTopToBottomText]
    TabOrder = 2
    TabPosition = tpRight
    ExplicitHeight = 173
    ClientRectBottom = 250
    ClientRectLeft = 4
    ClientRectRight = 512
    ClientRectTop = 4
    object cxTabSheet1: TcxTabSheet
      Caption = #25910#21040#30340#37038#20214
      ImageIndex = 0
      ExplicitHeight = 165
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 508
        Height = 246
        Align = alClient
        TabOrder = 0
        ExplicitHeight = 165
        object View1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = MailIns
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#23553#37038#20214
              Kind = skCount
              FieldName = #25910#20214#20154#22320#22336
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View1YJID: TcxGridDBColumn
            DataBinding.FieldName = #37038#20214'ID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 100
          end
          object View1ZT: TcxGridDBColumn
            DataBinding.FieldName = #20027#39064
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 196
          end
          object View1JJR: TcxGridDBColumn
            DataBinding.FieldName = #23492#20214#20154
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 157
          end
          object View1SJR: TcxGridDBColumn
            DataBinding.FieldName = #25910#20214#20154
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 153
          end
          object View1RQ: TcxGridDBColumn
            DataBinding.FieldName = #26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 119
          end
        end
        object Level1: TcxGridLevel
          GridView = View1
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = #21457#20986#30340#37038#20214
      ImageIndex = 1
      ExplicitHeight = 165
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 508
        Height = 246
        Align = alClient
        TabOrder = 0
        ExplicitHeight = 165
        object View2: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = MailOuts
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#23553#37038#20214
              Kind = skCount
              FieldName = #21457#20214#20154#22320#22336
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View2YJID: TcxGridDBColumn
            DataBinding.FieldName = #37038#20214'ID'
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
          end
          object View2ZT: TcxGridDBColumn
            DataBinding.FieldName = #20027#39064
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 138
          end
          object View2JJR: TcxGridDBColumn
            DataBinding.FieldName = #23492#20214#20154
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 161
          end
          object View2SJR: TcxGridDBColumn
            DataBinding.FieldName = #25910#20214#20154
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 159
          end
          object View2RQ: TcxGridDBColumn
            DataBinding.FieldName = #26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 124
          end
        end
        object Level2: TcxGridLevel
          GridView = View2
        end
      end
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 0
    Top = 340
    Width = 536
    Height = 8
    HotZoneClassName = 'TcxMediaPlayer9Style'
    AlignSplitter = salBottom
    ExplicitTop = 259
  end
  object MailIn: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#37038#20214'ID,'#20027#39064',FROM'#22320#22336' As '#23492#20214#20154',TO'#22320#22336' as '#25910#20214#20154','#25509#25910#26102#38388' As '#26085#26399' From '#37038#20214#25910#20214#31665)
    Left = 160
    Top = 137
  end
  object MailIns: TDataSource
    DataSet = MailIn
    Left = 200
    Top = 137
  end
  object MailOut: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#37038#20214'ID,'#20027#39064',FROM'#22320#22336' As '#23492#20214#20154',TO'#22320#22336' as '#25910#20214#20154','#21457#36865#26102#38388' As '#26085#26399' From '#37038#20214#21457#20214#31665)
    Left = 248
    Top = 137
  end
  object MailOuts: TDataSource
    DataSet = MailOut
    Left = 288
    Top = 137
  end
  object KhInfo: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#23458#25143#31616#31216','#23458#25143#21517#31216','#30005#23376#37038#20214' From '#23458#25143#34920' Where '#23458#25143#31616#31216'='#39#39)
    Left = 72
    Top = 137
  end
  object KhInfos: TDataSource
    DataSet = KhInfo
    Left = 112
    Top = 137
  end
end
