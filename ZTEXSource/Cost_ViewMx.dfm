inherited FrmCostViewMx: TFrmCostViewMx
  Caption = #26597#30475#21457#36135#26126#32454'-'#38144#21806#37329#39069
  ClientHeight = 494
  ClientWidth = 887
  ExplicitWidth = 903
  ExplicitHeight = 533
  PixelsPerInch = 96
  TextHeight = 12
  object PnlCond: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 887
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    ExplicitTop = -6
    object Label1: TLabel
      Left = 16
      Top = 15
      Width = 42
      Height = 12
      Caption = #35746#21333#21495':'
    end
    object Label2: TLabel
      Left = 192
      Top = 15
      Width = 42
      Height = 12
      Caption = #35745#21010#21495':'
    end
    object BoxDDH: TcxButtonEdit
      Left = 58
      Top = 11
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      TabOrder = 3
      Width = 103
    end
    object BoxJHH: TcxButtonEdit
      Left = 234
      Top = 11
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      TabOrder = 4
      Width = 103
    end
    object BtnSee: TBitBtn
      Left = 360
      Top = 8
      Width = 75
      Height = 25
      Caption = #26597#35810
      TabOrder = 0
      OnClick = BtnSeeClick
    end
    object BtnExport: TBitBtn
      Left = 472
      Top = 8
      Width = 75
      Height = 25
      Caption = #23548#20986
      TabOrder = 1
      OnClick = BtnExportClick
    end
    object BitBtn1: TBitBtn
      Left = 584
      Top = 10
      Width = 75
      Height = 25
      Caption = #20851#38381
      TabOrder = 2
      OnClick = BitBtn1Click
    end
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 887
    Height = 453
    Align = alClient
    TabOrder = 1
    ExplicitTop = 39
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsMx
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
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object View1DDH: TcxGridDBColumn
        DataBinding.FieldName = #35746#21333#21495
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1JHH: TcxGridDBColumn
        DataBinding.FieldName = #35745#21010#21495
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1RQ: TcxGridDBColumn
        DataBinding.FieldName = #21457#36135#26085#26399
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1KH: TcxGridDBColumn
        DataBinding.FieldName = #20080#26041#31616#31216
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1BH: TcxGridDBColumn
        DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1MC: TcxGridDBColumn
        DataBinding.FieldName = #20013#25991#21517#31216
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1GG: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#35268#26684
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1MF: TcxGridDBColumn
        DataBinding.FieldName = #38376#24133
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1YS: TcxGridDBColumn
        DataBinding.FieldName = #39068#33394
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1SL: TcxGridDBColumn
        DataBinding.FieldName = #25968#37327
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1BB: TcxGridDBColumn
        DataBinding.FieldName = #24065#21035
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 60
      end
      object View1DJ: TcxGridDBColumn
        DataBinding.FieldName = #21333#20215
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1JE: TcxGridDBColumn
        DataBinding.FieldName = #37329#39069
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 80
      end
      object View1JGF: TcxGridDBColumn
        DataBinding.FieldName = #24037#21378#21152#24037#36153
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1JGFPropertiesValidate
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
      end
      object View1JGFJE: TcxGridDBColumn
        DataBinding.FieldName = #24037#21378#21152#24037#36153#37329#39069
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = '0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 110
      end
    end
    object Lv1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [2]
    Left = 346
    Top = 232
    Width = 399
    Height = 113
    Caption = #27491#22312#26597#35810#25968#25454#20013','#35831#31245#20505'......'
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
  inherited ClassTimer: TTimer
    Left = 56
    Top = 80
  end
  object cdsMx: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT Mx.'#35746#21333#21495',Mx.'#35745#21010#21495',Mx.'#21457#36135#26085#26399',Mx.'#20080#26041#31616#31216',Mx.'#20135#21697#32534#21495',Mx.'#23458#25143#20135#21697#32534#21495',Mx.'#20013#25991#21517#31216',M' +
        'x.'#20135#21697#35268#26684',Mx.'#38376#24133',Mx.'#39068#33394',Mx.'#25968#37327','
      
        '       Mx.'#24065#21035',Mx.'#21333#20215',Mx.'#37329#39069',CP.'#24037#21378#21152#24037#36153',mx.'#25968#37327'*CP.'#24037#21378#21152#24037#36153' AS '#24037#21378#21152#24037#36153#37329#39069',Mx.I' +
        'D'
      'FROM '#21457#36135#35745#21010#26126#32454'View Mx'
      'LEFT JOIN '#20135#21697#34920' CP ON CP.'#20135#21697#32534#21495'=MX.'#20135#21697#32534#21495
      'WHERE (1=1)'
      '  AND Mx.'#35746#21333#21495'='#39'16321'#39
      '  AND Mx.'#35745#21010#21495'='#39'F25090001'#39' '
      'ORDER BY '#35746#21333#21495','#24207#21495)
    Left = 144
    Top = 168
  end
  object dsMx: TDataSource
    DataSet = cdsMx
    Left = 184
    Top = 168
  end
end
