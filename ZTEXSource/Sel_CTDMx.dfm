inherited FrmSelCTDMx: TFrmSelCTDMx
  BorderStyle = bsDialog
  Caption = #36873#25321#33457#22411#21517#31216#19982#35268#26684
  ClientHeight = 361
  ClientWidth = 650
  OnShow = FormShow
  ExplicitWidth = 656
  ExplicitHeight = 389
  PixelsPerInch = 96
  TextHeight = 12
  object pnlBottom: TAutoPanel [0]
    Left = 0
    Top = 320
    Width = 650
    Height = 41
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 0
    ExplicitLeft = 16
    ExplicitTop = 312
    ExplicitWidth = 185
    object btnOK: TBitBtn
      Left = 351
      Top = 8
      Width = 91
      Height = 25
      Caption = #30830#35748'(&O)'
      Default = True
      TabOrder = 0
      OnClick = btnOKClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object btnCancel: TBitBtn
      Left = 495
      Top = 8
      Width = 91
      Height = 25
      Cancel = True
      Caption = #21462#28040'(&X)'
      TabOrder = 1
      OnClick = btnCancelClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 0
    Width = 650
    Height = 320
    Align = alClient
    TabOrder = 1
    ExplicitLeft = -16
    ExplicitTop = -99
    ExplicitWidth = 656
    ExplicitHeight = 450
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = View1CellDblClick
      DataController.DataSource = dsSel
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.NavigatorHints = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnSorting = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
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
        Options.Editing = False
        Width = 80
      end
      object View1CPBH: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#32534#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 70
      end
      object View1KHCPBH: TcxGridDBColumn
        DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 95
      end
      object View1CPMC: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#21517#31216
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1COLOR: TcxGridDBColumn
        DataBinding.FieldName = #39068#33394
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1HXZWMC: TcxGridDBColumn
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 127
      end
      object View1CPGG: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#35268#26684
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 91
      end
      object View1MF: TcxGridDBColumn
        DataBinding.FieldName = #38376#24133
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1KZ: TcxGridDBColumn
        DataBinding.FieldName = #20811#37325
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 60
      end
      object View1SL: TcxGridDBColumn
        DataBinding.FieldName = #25968#37327
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 60
      end
      object View1CPZSL: TcxGridDBColumn
        Caption = #25240#31639#29575
        DataBinding.FieldName = #25104#21697#25240#31639#29575
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle11
        Width = 70
      end
      object View1CPSL: TcxGridDBColumn
        DataBinding.FieldName = #25104#21697#25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle6
        Width = 70
      end
      object View1MLCKSL: TcxGridDBColumn
        DataBinding.FieldName = #38754#26009#20986#24211#25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Styles.Content = SvData.cxStyle1
        Width = 80
      end
      object View1CPHJ: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#24037#20215
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Options.Editing = False
        Width = 80
      end
      object View1CJCC: TcxGridDBColumn
        DataBinding.FieldName = #35009#21098#23610#23544
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 80
      end
      object View1SJYL: TcxGridDBColumn
        DataBinding.FieldName = #23454#38469#29992#26009
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 80
      end
      object View1DBColumn7: TcxGridDBColumn
        DataBinding.FieldName = #36864#24211#25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 80
      end
      object View1SHS: TcxGridDBColumn
        DataBinding.FieldName = #25439#32791#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 80
      end
      object View1SHL: TcxGridDBColumn
        DataBinding.FieldName = #25439#32791#29575
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaBottom
        Width = 80
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object dsSel: TDataSource
    Left = 264
    Top = 184
  end
end
