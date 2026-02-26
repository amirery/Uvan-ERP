inherited FrmPmcFLWeekJH: TFrmPmcFLWeekJH
  Caption = 'PMC '#36741#26009'('#31532'10'#21608')'#35745#21010
  PixelsPerInch = 96
  TextHeight = 12
  inherited PnlTitle: TAutoPanel
    Caption = 'PMC '#36741#26009'('#31532'10'#21608')'#35745#21010
    object Label3: TLabel
      Left = 117
      Top = 8
      Width = 19
      Height = 25
      Caption = #31532
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 219
      Top = 8
      Width = 19
      Height = 25
      Caption = #21608
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object BtnPWeek: TSpeedButton
      Left = 40
      Top = 7
      Width = 73
      Height = 27
      Cursor = crHandPoint
      Caption = '<'#19978#19968#21608
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -16
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      OnClick = BtnPWeekClick
    end
    object BtnNWeek: TSpeedButton
      Left = 244
      Top = 8
      Width = 73
      Height = 27
      Cursor = crHandPoint
      Caption = '>'#19979#19968#21608
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -16
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      OnClick = BtnNWeekClick
    end
    object cxWeek: TcxComboBox
      Left = 143
      Top = 6
      TabStop = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnCloseUp = cxWeekPropertiesCloseUp
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -16
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Text = '10'
      Width = 69
    end
  end
  inherited PnlTool: TAutoPanel
    inherited lblDDH: TLabel
      Left = 540
      ExplicitLeft = 540
    end
    object Label5: TLabel [3]
      Left = 353
      Top = 15
      Width = 54
      Height = 12
      Caption = #36741#26009#22823#31867':'
    end
    inherited cxDateEdit1: TcxDateEdit
      TabOrder = 4
    end
    inherited cxDateEdit2: TcxDateEdit
      TabOrder = 5
    end
    inherited SeeBtn: TBitBtn
      Left = 723
      ExplicitLeft = 723
    end
    inherited BtnExport: TBitBtn
      Left = 867
      Top = 5
      ExplicitLeft = 867
      ExplicitTop = 5
    end
    inherited BtnExit: TBitBtn
      Left = 1067
      Top = 5
      ExplicitLeft = 1067
      ExplicitTop = 5
    end
    inherited BoxDDH: TcxButtonEdit
      Left = 588
      TabOrder = 6
      ExplicitLeft = 588
    end
    object BoxLX: TcxComboBox
      Left = 408
      Top = 10
      Properties.Items.Strings = (
        #32541#32427#36741#26009
        #21253#35013#36741#26009)
      TabOrder = 3
      Width = 121
    end
  end
  inherited cxGrid1: TcxGrid
    inherited View1: TcxGridDBBandedTableView
      OnCellDblClick = View1CellDblClick
      inherited View1JQ: TcxGridDBBandedColumn
        Visible = False
      end
      object View1GX: TcxGridDBBandedColumn [6]
        Tag = 99
        DataBinding.FieldName = #36741#26009#22823#31867
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1JZJQ: TcxGridDBBandedColumn [7]
        Tag = 99
        DataBinding.FieldName = #22522#20934#20132#26399
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      inherited ViewDay01: TcxGridDBBandedColumn
        Properties.OnValidate = nil
      end
    end
  end
  inherited cdsMain: TADOQuery
    SQL.Strings = (
      'DBO.PMC'#38754#26009#24037#24207#21608#35745#21010' '#39'20241001'#39','#39'20241006'#39','#39#30333#22383#39','#39#39)
  end
end
