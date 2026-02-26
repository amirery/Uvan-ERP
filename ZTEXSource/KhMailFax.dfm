object FrmKhMailFax: TFrmKhMailFax
  Left = 144
  Top = 173
  Caption = #23458#25143#37038#20214#21644#20256#30495#21015#34920
  ClientHeight = 288
  ClientWidth = 533
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoGrpBox1: TAutoGrpBox
    Left = 0
    Top = 0
    Width = 533
    Height = 62
    Align = alTop
    Caption = #23458#25143#20449#24687
    TabOrder = 0
    object Label1: TLabel
      Left = 12
      Top = 19
      Width = 30
      Height = 12
      Caption = #32534#21495':'
    end
    object Label2: TLabel
      Left = 260
      Top = 19
      Width = 30
      Height = 12
      Caption = #31616#31216':'
    end
    object Label3: TLabel
      Left = 12
      Top = 39
      Width = 30
      Height = 12
      Caption = #21517#31216':'
    end
    object cxTextEdit1: TcxTextEdit
      Left = 42
      Top = 15
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 0
      Width = 180
    end
    object cxTextEdit2: TcxTextEdit
      Left = 294
      Top = 15
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      Width = 233
    end
    object cxTextEdit3: TcxTextEdit
      Left = 42
      Top = 36
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 485
    end
  end
  object cxGrid1: TcxGrid
    Left = 0
    Top = 62
    Width = 533
    Height = 190
    Align = alClient
    TabOrder = 1
    ExplicitHeight = 198
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = Mailss
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.NavigatorHints = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnFiltering = False
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object View1YJDZ: TcxGridDBColumn
        DataBinding.FieldName = #37038#20214#22320#22336
        PropertiesClassName = 'TcxMRUEditProperties'
        Properties.ShowEllipsis = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 230
      end
      object View1YZRM: TcxGridDBColumn
        Caption = #32852#31995#20154
        DataBinding.FieldName = #37038#22336#20154#21517
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 125
      end
      object View1YJLY: TcxGridDBColumn
        DataBinding.FieldName = #37038#20214#26469#28304
        PropertiesClassName = 'TcxComboBoxProperties'
        Properties.Items.Strings = (
          #38463#37324#24052#24052#32593#31449
          #29615#29699#36164#28304#32593#31449
          #37096#38376#32463#29702#25552#20379
          #20854#20182#26469#28304)
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 145
      end
      object View1GB: TcxGridDBColumn
        DataBinding.FieldName = #22269#21035
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object View1ZFJL: TcxGridDBColumn
        DataBinding.FieldName = #36716#21457#32463#29702
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object View1BMMC: TcxGridDBColumn
        DataBinding.FieldName = #37096#38376#21517#31216
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object View1ZFYWY: TcxGridDBColumn
        DataBinding.FieldName = #36716#21457#19994#21153#21592
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object View1SFZD: TcxGridDBColumn
        DataBinding.FieldName = #26159#21542#33258#21160
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object View1KHBH: TcxGridDBColumn
        DataBinding.FieldName = #23458#25143#32534#21495
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object View1KHJC: TcxGridDBColumn
        DataBinding.FieldName = #23458#25143#31616#31216
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object View1KHMC: TcxGridDBColumn
        DataBinding.FieldName = #23458#25143#21517#31216
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object View1GLYSFCL: TcxGridDBColumn
        DataBinding.FieldName = #31649#29702#21592#26159#21542#22788#29702
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object View1GLYCLSJ: TcxGridDBColumn
        DataBinding.FieldName = #31649#29702#21592#22788#29702#26102#38388
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object View1BMJLSFZF: TcxGridDBColumn
        DataBinding.FieldName = #37096#38376#32463#29702#26159#21542#36716#21457
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
      object View1BMJLZFSJ: TcxGridDBColumn
        DataBinding.FieldName = #37096#38376#32463#29702#36716#21457#26102#38388
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 120
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 252
    Width = 533
    Height = 36
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 2
    ExplicitTop = 260
    object NewBtn: TBitBtn
      Left = 27
      Top = 6
      Width = 76
      Height = 25
      Caption = #22686#21152
      TabOrder = 0
      OnClick = NewBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000003000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
        DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
        B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
        DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
    end
    object DelBtn: TBitBtn
      Left = 163
      Top = 6
      Width = 76
      Height = 25
      Caption = #21024#38500
      TabOrder = 1
      Glyph.Data = {
        42010000424D4201000000000000760000002800000011000000110000000100
        040000000000CC00000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777700000007777777777177777700000007777777771177777100000007777
        7777711177717000000077777777771177117000000070000000000011577000
        0000707777777775117770000000707007007071511770000000707777777711
        771150000000704444445144447510000000774FFFFF15FFF47770000000774F
        00F00F00F47770000000774FFFFFFFFFF4777000000077444444444444777000
        0000774744744744747770000000774444444444447770000000777777777777
        777770000000}
    end
    object SaveBtn: TBitBtn
      Left = 298
      Top = 6
      Width = 76
      Height = 25
      Caption = #20445#23384'(&S)'
      Enabled = False
      TabOrder = 2
      OnClick = SaveBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        888888000000000000088033000000AA03088033000000AA03088033000000AA
        03088033000000000308803333333333330880330000000033088030BBBBBBBB
        03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
        00088030BBBBBBBB080880000000000000088888888888888888}
    end
    object ExitBtn: TBitBtn
      Left = 434
      Top = 6
      Width = 76
      Height = 25
      Cancel = True
      Caption = #36864#20986
      TabOrder = 3
      OnClick = ExitBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
    end
  end
  object Mails: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterClose = MailsAfterClose
    AfterInsert = MailsAfterEdit
    AfterEdit = MailsAfterEdit
    AfterDelete = MailsAfterEdit
    OnNewRecord = MailsNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#37038#20214#22320#22336#31649#29702' ')
    Left = 152
    Top = 137
  end
  object Mailss: TDataSource
    DataSet = Mails
    Left = 192
    Top = 137
  end
end
