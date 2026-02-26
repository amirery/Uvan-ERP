inherited FrmSCCLDtl: TFrmSCCLDtl
  Caption = #20135#37327#25253#24037#27969#27700
  ClientHeight = 481
  ClientWidth = 798
  ExplicitWidth = 814
  ExplicitHeight = 519
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 798
    Height = 89
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 14
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
      FocusControl = DBEdit1
    end
    object Label2: TLabel
      Left = 215
      Top = 14
      Width = 48
      Height = 12
      Caption = #20256#36882#21333#21495
      FocusControl = DBEdit2
    end
    object Label3: TLabel
      Left = 413
      Top = 14
      Width = 48
      Height = 12
      Caption = #20135#21697#32534#21495
      FocusControl = DBEdit3
    end
    object Label4: TLabel
      Left = 612
      Top = 14
      Width = 48
      Height = 12
      Caption = #20135#21697#21517#31216
      FocusControl = DBEdit4
    end
    object Label5: TLabel
      Left = 16
      Top = 40
      Width = 48
      Height = 12
      Caption = #20135#21697#35268#26684
      FocusControl = DBEdit5
    end
    object Label6: TLabel
      Left = 215
      Top = 40
      Width = 48
      Height = 12
      Caption = #33457#22411#21517#31216
      FocusControl = DBEdit6
    end
    object Label7: TLabel
      Left = 612
      Top = 40
      Width = 48
      Height = 12
      Caption = #32047#35745#20135#37327
      FocusControl = DBEdit7
    end
    object Label8: TLabel
      Left = 413
      Top = 40
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#25968
      FocusControl = DBEdit8
    end
    object Label9: TLabel
      Left = 16
      Top = 66
      Width = 54
      Height = 12
      Caption = #20135#21697'MD5'#30721
      FocusControl = DBEdit9
    end
    object Label10: TLabel
      Left = 413
      Top = 66
      Width = 48
      Height = 12
      Caption = #20135#21697'UUID'
      FocusControl = DBEdit10
    end
    object DBEdit1: TDBEdit
      Left = 70
      Top = 11
      Width = 120
      Height = 20
      Color = clBtnFace
      DataField = #35746#21333#21495
      DataSource = cdsHdr
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 269
      Top = 11
      Width = 120
      Height = 20
      Color = clBtnFace
      DataField = #29983#20135#20256#36882#21333#21495
      DataSource = cdsHdr
      ReadOnly = True
      TabOrder = 1
    end
    object DBEdit3: TDBEdit
      Left = 467
      Top = 11
      Width = 120
      Height = 20
      Color = clBtnFace
      DataField = #20135#21697#32534#21495
      DataSource = cdsHdr
      ReadOnly = True
      TabOrder = 2
    end
    object DBEdit4: TDBEdit
      Left = 666
      Top = 11
      Width = 120
      Height = 20
      Color = clBtnFace
      DataField = #20135#21697#21517#31216
      DataSource = cdsHdr
      ReadOnly = True
      TabOrder = 3
    end
    object DBEdit5: TDBEdit
      Left = 70
      Top = 37
      Width = 120
      Height = 20
      Color = clBtnFace
      DataField = #20135#21697#35268#26684
      DataSource = cdsHdr
      ReadOnly = True
      TabOrder = 4
    end
    object DBEdit6: TDBEdit
      Left = 269
      Top = 37
      Width = 120
      Height = 20
      Color = clBtnFace
      DataField = #33457#22411#20013#25991#21517#31216
      DataSource = cdsHdr
      ReadOnly = True
      TabOrder = 5
    end
    object DBEdit7: TDBEdit
      Left = 666
      Top = 37
      Width = 120
      Height = 20
      Color = clBtnFace
      DataField = #32047#35745#20135#37327
      DataSource = cdsHdr
      ReadOnly = True
      TabOrder = 6
    end
    object DBEdit8: TDBEdit
      Left = 467
      Top = 37
      Width = 120
      Height = 20
      Color = clBtnFace
      DataField = #35746#21333#25968
      DataSource = cdsHdr
      ReadOnly = True
      TabOrder = 7
    end
    object DBEdit9: TDBEdit
      Left = 70
      Top = 63
      Width = 319
      Height = 20
      Color = clBtnFace
      DataField = 'MD5'
      DataSource = cdsHdr
      ReadOnly = True
      TabOrder = 8
    end
    object DBEdit10: TDBEdit
      Left = 467
      Top = 63
      Width = 319
      Height = 20
      Color = clBtnFace
      DataField = 'UUID'
      DataSource = cdsHdr
      ReadOnly = True
      TabOrder = 9
    end
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 89
    Width = 798
    Height = 392
    Align = alClient
    TabOrder = 1
    ExplicitTop = 63
    ExplicitHeight = 416
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      NavigatorButtons.Insert.Visible = False
      NavigatorButtons.Delete.Visible = False
      NavigatorButtons.Edit.Visible = False
      NavigatorButtons.Post.Visible = False
      NavigatorButtons.Cancel.Visible = False
      NavigatorButtons.Refresh.Visible = False
      DataController.DataSource = dsCL
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849'0'#34892
          Kind = skCount
          Column = View1DDH
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #20135#37327
          Column = View1CL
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
      OptionsSelection.MultiSelect = True
      OptionsView.NavigatorOffset = 10
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object View1DDH: TcxGridDBColumn
        DataBinding.FieldName = #35746#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1BGDH: TcxGridDBColumn
        DataBinding.FieldName = #25253#24037#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1RQ: TcxGridDBColumn
        DataBinding.FieldName = #26085#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1XM: TcxGridDBColumn
        DataBinding.FieldName = #21592#24037#22995#21517
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1GX: TcxGridDBColumn
        DataBinding.FieldName = #24037#24207
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1GXDESP: TcxGridDBColumn
        DataBinding.FieldName = #24037#24207#22791#27880
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1CL: TcxGridDBColumn
        DataBinding.FieldName = #20135#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1CPMC: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#21517#31216
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1CPGG: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#35268#26684
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1HXZWMC: TcxGridDBColumn
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1MD5: TcxGridDBColumn
        DataBinding.FieldName = 'MD5'
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1UUID: TcxGridDBColumn
        DataBinding.FieldName = 'UUID'
        Visible = False
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object cdsHdr: TDataSource
    Left = 272
    Top = 248
  end
  object cdsCL: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'DBO.'#29983#20135#25253#24037#21333#20135#37327#26126#32454#25968#25454' '#39'005AB0C1FAE14B168DCEF2F17BA34739'#39)
    Left = 176
    Top = 192
  end
  object dsCL: TDataSource
    DataSet = cdsCL
    Left = 176
    Top = 240
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 200
    Top = 144
  end
end
