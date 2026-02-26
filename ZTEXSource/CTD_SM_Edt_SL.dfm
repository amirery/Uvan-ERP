inherited FrmSMedtSL: TFrmSMedtSL
  Caption = #29983#20135#24037#24207#25195#30721
  ClientHeight = 507
  ClientWidth = 1065
  FormStyle = fsStayOnTop
  PopupMenu = PopupMenu1
  Position = poDefault
  OnResize = FormResize
  OnShow = FormShow
  ExplicitWidth = 1081
  ExplicitHeight = 546
  PixelsPerInch = 96
  TextHeight = 12
  object MsgPnl: TAutoPanel [0]
    Left = 200
    Top = 176
    Width = 700
    Height = 145
    Caption = #25195#30721#38382#39064#20449#24687#23637#31034
    BevelInner = bvLowered
    Color = clRed
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
  object PnlMain: TAutoPanel [1]
    Left = 0
    Top = 0
    Width = 1065
    Height = 507
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    object LblWarn: TLabel
      Left = 7
      Top = 83
      Width = 1054
      Height = 42
      AutoSize = False
      Caption = 
        #25805#20316#26041#27861':  '#20809#26631#32622#20837#31532#19968#20010#26041#26694#20869'    ('#35831#21247#24517#23558#36755#20837#27861#20999#25442#33267#33521#25991#29366#24577'  '#25353#21491' SHIFT '#38190')'#13#10#25195#30721#26538':2.'#30424#28857'->1.'#36827 +
        #20837#30424#28857'; '#20808#25195#21592#24037#30721','#36755#20837'0,'#25353'OK'#25110'SCAN; '#25195#29983#20135#30721','#36741#20837#26032#25968#37327','#25353'OK'#25110'SCAN'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object GrpInput: TAutoGrpBox
      Left = 9
      Top = 4
      Width = 1054
      Height = 73
      Caption = #26465#30721#36755#20837#26694','#35831#23558#20809#26631#32622#20110#26694#20869
      TabOrder = 0
      object BoxTM: TcxMemo
        Left = 1
        Top = 15
        TabOrder = 0
        OnEnter = BoxTMEnter
        OnKeyUp = BoxTMKeyUp
        Height = 53
        Width = 1048
      end
    end
    object GrpWait: TAutoGrpBox
      Left = 8
      Top = 176
      Width = 1054
      Height = 65
      Caption = #24453#22788#29702#26465#30721
      Enabled = False
      TabOrder = 4
      object BoxTM2: TcxMemo
        Left = 2
        Top = 14
        TabStop = False
        Align = alClient
        Enabled = False
        Style.Color = clBtnFace
        TabOrder = 0
        Height = 49
        Width = 1050
      end
    end
    object LblPrn: TcxLabel
      Left = 11
      Top = 127
      Cursor = crHandPoint
      AutoSize = False
      Caption = #31435#21363#22788#29702#25195#30721
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Style.BorderStyle = ebs3D
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -20
      Style.Font.Name = #23435#20307
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      OnClick = LblPrnClick
      Height = 43
      Width = 1054
    end
    object GrpDeal: TAutoGrpBox
      Left = 979
      Top = 247
      Width = 82
      Height = 228
      Caption = #24050#22788#29702#26465#30721
      TabOrder = 6
      object BoxTM3: TcxMemo
        Left = 2
        Top = 44
        TabStop = False
        Align = alClient
        Enabled = False
        Style.Color = clBtnFace
        TabOrder = 1
        Height = 182
        Width = 78
      end
      object cxPrn: TcxLabel
        Left = 2
        Top = 14
        Cursor = crHandPoint
        Align = alTop
        AutoSize = False
        Caption = #25171#21360
        ParentFont = False
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Style.BorderStyle = ebs3D
        Style.Font.Charset = ANSI_CHARSET
        Style.Font.Color = clBlue
        Style.Font.Height = -20
        Style.Font.Name = #23435#20307
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        OnClick = cxPrnClick
        Height = 30
        Width = 78
      end
    end
    object LblHint: TcxLabel
      Left = 2
      Top = 479
      Cursor = crHandPoint
      Align = alBottom
      AutoSize = False
      Caption = #25552#37266#20449#24687':'
      ParentFont = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.Alignment.Vert = taVCenter
      Style.BorderStyle = ebs3D
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Height = 26
      Width = 1061
    end
    object TestAA: TcxLabel
      Left = 922
      Top = 131
      Cursor = crHandPoint
      AutoSize = False
      Caption = #20851
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Style.BorderStyle = ebs3D
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -20
      Style.Font.Name = #23435#20307
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Visible = False
      OnClick = TestAAClick
      Height = 30
      Width = 55
    end
    object TestBB: TcxLabel
      Left = 983
      Top = 131
      Cursor = crHandPoint
      AutoSize = False
      Caption = #24320
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Style.BorderStyle = ebs3D
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -20
      Style.Font.Name = #23435#20307
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      Visible = False
      OnClick = TestBBClick
      Height = 30
      Width = 55
    end
    object GrpResult: TAutoGrpBox
      Left = 9
      Top = 245
      Width = 964
      Height = 228
      Caption = #25195#30721#32467#26524'  ('#21452#20987#21487#20197#20462#25913#25195#30721#25968#37327')'
      TabOrder = 5
      object cxGrid1: TcxGrid
        Left = 2
        Top = 14
        Width = 960
        Height = 212
        Align = alClient
        TabOrder = 0
        object View1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          OnCellDblClick = View1CellDblClick
          OnCustomDrawCell = View1CustomDrawCell
          OnFocusedRecordChanged = View1FocusedRecordChanged
          DataController.DataSource = dsSM
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.MultiSelect = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View1LDID: TcxGridDBColumn
            DataBinding.FieldName = 'LDID'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1SCM: TcxGridDBColumn
            DataBinding.FieldName = #29983#20135#30721
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 111
          end
          object View1GX: TcxGridDBColumn
            DataBinding.FieldName = #24037#24207#21517#31216
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 53
          end
          object View1SMR: TcxGridDBColumn
            DataBinding.FieldName = #25195#30721#20154
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 55
          end
          object View1ZXSJ: TcxGridDBColumn
            DataBinding.FieldName = #26368#26032#25195#30721#26085#26399
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 142
          end
          object View1DDSL: TcxGridDBColumn
            DataBinding.FieldName = #35746#21333#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 54
          end
          object View1BBSL: TcxGridDBColumn
            DataBinding.FieldName = #26412#21253#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 56
          end
          object View1BGSL: TcxGridDBColumn
            DataBinding.FieldName = #25253#24037#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Options.Editing = False
            Width = 56
          end
          object View1YSSL: TcxGridDBColumn
            DataBinding.FieldName = #24050#25195#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 53
          end
          object View1WSSL: TcxGridDBColumn
            DataBinding.FieldName = #26410#25195#25968#37327
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 58
          end
          object View1KS: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#27454#24335
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1DDH: TcxGridDBColumn
            DataBinding.FieldName = #35746#21333#21495
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1SKU: TcxGridDBColumn
            Caption = 'SKU'
            DataBinding.FieldName = #20135#21697#32534#21495
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1MC: TcxGridDBColumn
            Caption = #33457#22411#21517#31216
            DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1GG: TcxGridDBColumn
            DataBinding.FieldName = #20135#21697#35268#26684
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1YS: TcxGridDBColumn
            DataBinding.FieldName = #39068#33394
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 80
          end
          object View1ID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            HeaderGlyphAlignmentHorz = taCenter
            Width = 60
          end
        end
        object Lv1: TcxGridLevel
          GridView = View1
        end
      end
    end
  end
  object PnlEdit: TPgtPanel [2]
    Left = 592
    Top = 43
    Width = 257
    Height = 160
    Performance = kspNoBuffer
    Transparent = False
    Visible = False
    AnimateRoll = False
    BevelWidth = 1
    BorderWidth = 3
    ButtonCursor = crDefault
    ButtonKind = pbkHide
    Caption = #20462#25913#25195#30721#25968#37327
    Rolled = False
    ParentRoll = False
    ShowBevel = True
    ShowButton = True
    ShowCaption = True
    OnButtonClick = PnlEditButtonClick
    OnDoShow = PnlEditDoShow
    Button1Enabled = True
    Button2Enabled = True
    Button1Show = False
    Button2Show = False
    CaptionColor = clBtnFace
    TabOrder = 1
    NormalHeight = {00000000}
    object Label1: TLabel
      Left = 24
      Top = 40
      Width = 66
      Height = 12
      Caption = #26087#25195#30721#25968#37327':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 24
      Top = 79
      Width = 66
      Height = 12
      Caption = #20462#25913#21518#25968#37327':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Boxold: TcxTextEdit
      Left = 96
      Top = 36
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Width = 121
    end
    object BoxNew: TcxTextEdit
      Left = 96
      Top = 75
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 1
      Width = 121
    end
    object BtnDel: TBitBtn
      Left = 24
      Top = 120
      Width = 54
      Height = 25
      Caption = #21024#38500
      TabOrder = 2
      OnClick = BtnDelClick
    end
    object BtnEdt: TBitBtn
      Left = 104
      Top = 120
      Width = 54
      Height = 25
      Caption = #20462#25913
      TabOrder = 3
      OnClick = BtnEdtClick
    end
    object BtnClose: TBitBtn
      Left = 184
      Top = 120
      Width = 54
      Height = 25
      Caption = #21462#28040
      TabOrder = 4
      OnClick = BtnCloseClick
    end
  end
  inherited ClassTimer: TTimer
    Interval = 400
    Left = 96
    Top = 232
  end
  object SCMTimer: TTimer
    Enabled = False
    Interval = 400
    OnTimer = SCMTimerTimer
    Left = 256
    Top = 232
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 816
    Top = 216
    object MnuAuto: TMenuItem
      Caption = #26412#26426#30331#24405#21518#33258#21160#25171#24320#26412#27169#22359
      OnClick = MnuAutoClick
    end
  end
  object cdsSM: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'DBO.'#20170#26085#29983#20135#25195#30721#26597#35810' ')
    Left = 136
    Top = 344
  end
  object dsSM: TDataSource
    DataSet = cdsSM
    Left = 176
    Top = 344
  end
end
