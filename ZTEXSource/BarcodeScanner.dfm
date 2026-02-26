inherited FrmBcScanner: TFrmBcScanner
  BorderStyle = bsSizeToolWin
  Caption = #26465#30721#25195#25551#21488'  '#65288#25552#31034':'#25195#30721#21069#35831#23558#20809#26631#32622#20110#25991#26412#26694#20869#65289
  ClientHeight = 530
  ClientWidth = 627
  OnDestroy = FormDestroy
  ExplicitWidth = 643
  ExplicitHeight = 569
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 627
    Height = 72
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object lbl1: TLabel
      Left = 2
      Top = 2
      Width = 28
      Height = 28
      Align = alLeft
      Alignment = taCenter
      Caption = #20135#21697#13#10#26465#30721
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -14
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object imgTMBar: TImage
      Left = 373
      Top = 2
      Width = 252
      Height = 68
      Cursor = crHandPoint
      Align = alRight
      AutoSize = True
      Stretch = True
      ExplicitLeft = 375
      ExplicitTop = -2
    end
    object btnSee: TBitBtn
      Left = 273
      Top = 2
      Width = 64
      Height = 68
      Align = alLeft
      Caption = #26597#35810
      Default = True
      TabOrder = 1
      TabStop = False
      OnClick = btnSeeClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        04000000000080000000000000000000000010000000100000000E0F0C00C29B
        5C00AD9B9200EAD7A3009F593800745B5000FCFDF900FCFE0400F8F3AD00B832
        1700F9DC6000D8B961009A762E00B07B68003B322400DDB99200666666666666
        666666666666666665566255C55C555659466F6663333FE597D661FCF8A31C59
        7D6664C8A422D497D6666C8A4668634D56666AABF66333F5466666B16888BF84
        25666661833833841C666666D3F3363BC1666666DF8866DAC166666660D550B0
        A466666662C2C2C24E6666666606060606666666666666666666}
    end
    object BoxTM: TcxMemo
      Left = 30
      Top = 2
      Align = alLeft
      ParentFont = False
      Properties.ScrollBars = ssVertical
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Height = 68
      Width = 243
    end
  end
  object PnlOpr: TAutoPanel [1]
    Left = 0
    Top = 479
    Width = 627
    Height = 51
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 2
    object lblinfo: TLabel
      Left = 16
      Top = 18
      Width = 36
      Height = 12
      Caption = #20449#24687#65306
    end
    object btnOK: TBitBtn
      Left = 387
      Top = 9
      Width = 102
      Height = 33
      Caption = #30830#35748'(&O)'
      TabOrder = 0
      TabStop = False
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
      Left = 515
      Top = 9
      Width = 102
      Height = 33
      Cancel = True
      Caption = #21462#28040'(&X)'
      TabOrder = 1
      TabStop = False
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
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 72
    Width = 627
    Height = 407
    Align = alClient
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    TabStop = False
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = dsHis
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849'0'#34892
          Kind = skCount
          FieldName = #20135#21697#26465#30721
          Column = View1TM
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #20214#25968
          Column = View1JS
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnSorting = False
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object View1PCH: TcxGridDBColumn
        DataBinding.FieldName = #25209#27425#21495
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 200
      end
      object View1TM: TcxGridDBColumn
        DataBinding.FieldName = #27969#36716#30721
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 200
      end
      object View1JS: TcxGridDBColumn
        DataBinding.FieldName = #20214#25968
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1XG: TcxGridDBColumn
        Caption = #35013#31665#25968#37327
        DataBinding.FieldName = #31665#35268
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 88
      end
      object View1MC: TcxGridDBColumn
        DataBinding.FieldName = #24211#20301#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 200
      end
      object View1ID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 200
      end
    end
    object Lv1: TcxGridLevel
      GridView = View1
    end
  end
  object cdsHis: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT TOP 0 * FROM S_'#25195#30721#35760#24405)
    Left = 320
    Top = 176
  end
  object dsHis: TDataSource
    DataSet = cdsHis
    Left = 360
    Top = 176
  end
  object tmrOpen: TTimer
    Interval = 300
    OnTimer = tmrOpenTimer
    Left = 176
    Top = 160
  end
  object tmrSee: TTimer
    Enabled = False
    Interval = 300
    OnTimer = tmrSeeTimer
    Left = 232
    Top = 168
  end
  object tmrOK: TTimer
    Enabled = False
    Interval = 300
    OnTimer = tmrOKTimer
    Left = 232
    Top = 224
  end
end
