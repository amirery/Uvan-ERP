object FrmHDxgzl: TFrmHDxgzl
  Left = 25
  Top = 107
  Caption = #36135#20195#30456#20851#36164#26009
  ClientHeight = 420
  ClientWidth = 747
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
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 747
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 16
      Width = 54
      Height = 12
      Caption = #36135#20195#21517#31216':'
    end
    object HdmcLbl: TLabel
      Left = 67
      Top = 16
      Width = 39
      Height = 12
      Cursor = crHandPoint
      Caption = #36135#20195#21517
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold, fsUnderline]
      ParentFont = False
    end
    object SeeBtn: TSpeedButton
      Left = 656
      Top = 11
      Width = 86
      Height = 22
      Cursor = crHandPoint
      Caption = #21047#26032'(&R)'
      Glyph.Data = {
        DE000000424DDE0000000000000076000000280000000D0000000D0000000100
        0400000000006800000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7000777777777777700077777707777770007777706077777000777706660777
        7000777066666077700077066666660770007000066600007000777706660777
        7000777706660777700077770666077770007777000007777000777777777777
        7000}
      OnClick = SeeBtnClick
    end
    object Chk1: TCheckBox
      Left = 321
      Top = 14
      Width = 59
      Height = 17
      Alignment = taLeftJustify
      Caption = #26085#26399' '#20174
      Checked = True
      State = cbChecked
      TabOrder = 0
      OnClick = Chk1Click
    end
    object cxDateEdit1: TcxDateEdit
      Left = 382
      Top = 12
      Properties.OnCloseUp = cxDateEdit1PropertiesEditValueChanged
      Properties.OnEditValueChanged = cxDateEdit1PropertiesEditValueChanged
      Properties.OnValidate = cxDateEdit1PropertiesValidate
      TabOrder = 1
      Width = 103
    end
    object Chk2: TCheckBox
      Left = 488
      Top = 14
      Width = 61
      Height = 17
      Caption = #33267#26085#26399':'
      Checked = True
      State = cbChecked
      TabOrder = 2
      OnClick = Chk2Click
    end
    object cxDateEdit2: TcxDateEdit
      Left = 547
      Top = 12
      Properties.OnCloseUp = cxDateEdit1PropertiesEditValueChanged
      Properties.OnEditValueChanged = cxDateEdit1PropertiesEditValueChanged
      Properties.OnValidate = cxDateEdit1PropertiesValidate
      TabOrder = 3
      Width = 103
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 41
    Width = 747
    Height = 379
    Align = alClient
    TabOrder = 1
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = HDinfos
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849'0'#26465
          Kind = skCount
          FieldName = #21457#31080#21495
          Column = View1FPH
        end
        item
          Format = '$0.00'
          Kind = skSum
          FieldName = #21457#31080#37329#39069
          Column = View1FPJE
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #21457#31080#25968#37327
          Column = View1FPSL
        end
        item
          Format = #65509'0.00'
          Kind = skSum
          FieldName = #20154#27665#24065#36816#36153
          Column = View1RMBYF
        end
        item
          Format = '$0.00'
          Kind = skSum
          FieldName = #36816#36153#37329#39069
          Column = View1YFJE
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsBehavior.PullFocusing = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      OptionsView.IndicatorWidth = 40
      OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
      object View1FPH: TcxGridDBColumn
        DataBinding.FieldName = #21457#31080#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1FPRQ: TcxGridDBColumn
        DataBinding.FieldName = #21457#31080#26085#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1HTH: TcxGridDBColumn
        DataBinding.FieldName = #21512#21516#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 108
      end
      object View1HDMC: TcxGridDBColumn
        DataBinding.FieldName = #36135#20195#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 113
      end
      object View1KHJC: TcxGridDBColumn
        DataBinding.FieldName = #23458#25143#31616#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1KHMC: TcxGridDBColumn
        DataBinding.FieldName = #23458#25143#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 106
      end
      object View1ZYQ: TcxGridDBColumn
        DataBinding.FieldName = #35013#36816#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 89
      end
      object View1YSFS: TcxGridDBColumn
        DataBinding.FieldName = #36816#36755#26041#24335
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1QYG: TcxGridDBColumn
        DataBinding.FieldName = #36215#36816#28207
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1MDG: TcxGridDBColumn
        DataBinding.FieldName = #30446#30340#28207
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1FPSL: TcxGridDBColumn
        DataBinding.FieldName = #21457#31080#25968#37327
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1FPJE: TcxGridDBColumn
        DataBinding.FieldName = #21457#31080#37329#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1YFJE: TcxGridDBColumn
        DataBinding.FieldName = #36816#36153#37329#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '$0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1RMBYF: TcxGridDBColumn
        DataBinding.FieldName = #20154#27665#24065#36816#36153
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = #65509'0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1YFWBZFRQ: TcxGridDBColumn
        DataBinding.FieldName = #36816#36153#22806#24065#25903#20184#26085#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 115
      end
      object View1YFBBZFRQ: TcxGridDBColumn
        DataBinding.FieldName = #36816#36153#26412#24065#25903#20184#26085#26399
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 100
      end
      object View1YFTK: TcxGridDBColumn
        DataBinding.FieldName = #36816#36153#26465#27454
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object HDInfo: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select a.'#21457#31080#21495',a.'#21457#31080#26085#26399',a.'#21512#21516#21495',a.'#36135#20195#21517#31216',a.'#23458#25143#31616#31216',a.'#23458#25143#21517#31216','
      '   b.'#35013#36816#26399',b.'#36816#36755#26041#24335',b.'#36215#36816#28207',b.'#30446#30340#28207','
      '   c.'#24635#25968#37327' as '#21457#31080#25968#37327',c.'#24635#37329#39069' as '#21457#31080#37329#39069',c.'#36816#36153#37329#39069',c.'#20154#27665#24065#36816#36153','
      '   c.'#36816#36153#22806#24065#25903#20184#26085#26399',c.'#36816#36153#26412#24065#25903#20184#26085#26399',c.'#36816#36153#26465#27454' '
      '  '
      '  From '#20449#29992#35777#26465#27454' a,'#36135#36816#28207#21475#20449#24687' b,'#32479#35745#36164#26009' c'
      '  '
      '  Where a.'#21457#31080#21495'=b.'#21457#31080#21495' and a.'#21457#31080#21495'=c.'#21457#31080#21495' and b.'#21457#31080#21495'=c.'#21457#31080#21495
      '  and a.'#21457#31080#21495'='#39#39)
    Left = 216
    Top = 128
  end
  object HDinfos: TDataSource
    DataSet = HDInfo
    Left = 280
    Top = 128
  end
  object Timer1: TTimer
    Interval = 200
    OnTimer = Timer1Timer
    Left = 344
    Top = 128
  end
end
