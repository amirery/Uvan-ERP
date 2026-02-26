object FrmWxCgYe: TFrmWxCgYe
  Left = 115
  Top = 136
  Caption = #22806#38144#21512#21516#37319#36141#20313#39069
  ClientHeight = 351
  ClientWidth = 564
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
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 564
    Height = 36
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object WxhthLbl: TLabel
      Left = 8
      Top = 11
      Width = 60
      Height = 12
      Cursor = crHandPoint
      Caption = #22806#38144#21512#21516#21495
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = WxhthLblClick
    end
    object Label1: TLabel
      Left = 184
      Top = 13
      Width = 90
      Height = 12
      Caption = #37319#36141#21512#21516#21015#34920'(0)'
    end
    object WxhthBox: TcxTextEdit
      Left = 72
      Top = 8
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      OnDblClick = WxhthLblClick
      Width = 106
    end
    object NxhthBox: TcxComboBox
      Left = 280
      Top = 8
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      OnDblClick = NxhthBoxDblClick
      Width = 153
    end
    object BitBtn1: TBitBtn
      Left = 448
      Top = 7
      Width = 105
      Height = 24
      Cancel = True
      Caption = #36864#20986'(&X)'
      TabOrder = 0
      OnClick = BitBtn1Click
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
  object cxGrid1: TcxGrid
    Left = 0
    Top = 36
    Width = 564
    Height = 315
    Align = alClient
    TabOrder = 1
    ExplicitHeight = 323
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      OnCustomDrawCell = View1CustomDrawCell
      DataController.DataSource = WxhtYes
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849'0'#26465
          Kind = skCount
          Column = View1HTH
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #37319#36141#25968#37327
          Column = View1CGSL
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #37319#36141#20313#39069
          Column = View1CGYE
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #35746#21333#25968#37327
          Column = View1DDSL
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsSelection.CellMultiSelect = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object View1HTH: TcxGridDBColumn
        DataBinding.FieldName = #21512#21516#21495
        Width = 98
      end
      object View1CPBH: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#32534#21495
        Width = 144
      end
      object View1DDSL: TcxGridDBColumn
        DataBinding.FieldName = #35746#21333#25968#37327
        Width = 90
      end
      object View1CGSL: TcxGridDBColumn
        DataBinding.FieldName = #37319#36141#25968#37327
        Width = 90
      end
      object View1CGYE: TcxGridDBColumn
        DataBinding.FieldName = #37319#36141#20313#39069
        Width = 90
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object WxhtYe: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select * From '#22806#38144#37319#36141#20313#39069' Where '#21512#21516#21495'='#39'P0404HWH02'#39' Order By '#37319#36141#20313#39069' DESC')
    Left = 208
    Top = 72
  end
  object WxhtYes: TDataSource
    DataSet = WxhtYe
    Left = 272
    Top = 72
  end
end
