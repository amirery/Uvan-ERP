object FrmHdgs: TFrmHdgs
  Left = 134
  Top = 149
  Caption = #36135#20195#20844#21496
  ClientHeight = 294
  ClientWidth = 475
  Color = clBtnFace
  Font.Charset = GB2312_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 475
    Height = 137
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 8
      Width = 24
      Height = 12
      Caption = #32534#30721
      FocusControl = DBEdit1
    end
    object Label2: TLabel
      Left = 161
      Top = 8
      Width = 24
      Height = 12
      Caption = #31616#31216
      FocusControl = DBEdit2
    end
    object Label3: TLabel
      Left = 312
      Top = 8
      Width = 36
      Height = 12
      Caption = #32852#31995#20154
      FocusControl = DBEdit3
    end
    object Label4: TLabel
      Left = 8
      Top = 32
      Width = 24
      Height = 12
      Caption = #21517#31216
      FocusControl = DBEdit4
    end
    object Label5: TLabel
      Left = 8
      Top = 53
      Width = 24
      Height = 12
      Caption = #22320#22336
      FocusControl = DBMemo1
    end
    object Label6: TLabel
      Left = 8
      Top = 83
      Width = 24
      Height = 12
      Caption = #30005#35805
      FocusControl = DBEdit5
    end
    object Label7: TLabel
      Left = 161
      Top = 83
      Width = 24
      Height = 12
      Caption = #20256#30495
      FocusControl = DBEdit6
    end
    object Label8: TLabel
      Left = 312
      Top = 83
      Width = 24
      Height = 12
      Caption = #37038#32534
      FocusControl = DBEdit7
    end
    object Label9: TLabel
      Left = 8
      Top = 105
      Width = 24
      Height = 12
      Caption = #22791#27880
      FocusControl = DBMemo2
    end
    object DBEdit1: TDBEdit
      Left = 40
      Top = 5
      Width = 119
      Height = 20
      DataField = #32534#30721
      DataSource = Hdgss
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 187
      Top = 5
      Width = 119
      Height = 20
      DataField = #31616#31216
      DataSource = Hdgss
      TabOrder = 1
    end
    object DBEdit3: TDBEdit
      Left = 352
      Top = 5
      Width = 119
      Height = 20
      DataField = #32852#31995#20154
      DataSource = Hdgss
      TabOrder = 2
    end
    object DBEdit4: TDBEdit
      Left = 40
      Top = 28
      Width = 431
      Height = 20
      DataField = #36135#20195#21517#31216
      DataSource = Hdgss
      TabOrder = 3
    end
    object DBMemo1: TDBMemo
      Left = 40
      Top = 50
      Width = 431
      Height = 29
      DataField = #22320#22336
      DataSource = Hdgss
      TabOrder = 4
    end
    object DBEdit5: TDBEdit
      Left = 40
      Top = 80
      Width = 119
      Height = 20
      DataField = #30005#35805
      DataSource = Hdgss
      TabOrder = 5
    end
    object DBEdit6: TDBEdit
      Left = 187
      Top = 80
      Width = 119
      Height = 20
      DataField = #20256#30495
      DataSource = Hdgss
      TabOrder = 6
    end
    object DBEdit7: TDBEdit
      Left = 352
      Top = 80
      Width = 119
      Height = 20
      DataField = #37038#32534
      DataSource = Hdgss
      TabOrder = 7
    end
    object DBMemo2: TDBMemo
      Left = 40
      Top = 103
      Width = 431
      Height = 29
      DataField = #22791#27880
      DataSource = Hdgss
      TabOrder = 8
    end
  end
  object AutoPanel2: TAutoPanel
    Left = 0
    Top = 137
    Width = 475
    Height = 33
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 52
      Top = 5
      Width = 89
      Height = 25
      Caption = #26032#24314'(&N)'
      TabOrder = 1
      OnClick = BitBtn1Click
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
    object BitBtn2: TBitBtn
      Left = 196
      Top = 5
      Width = 89
      Height = 25
      Action = DataSetPost1
      Caption = #20445#23384'(&S)'
      TabOrder = 2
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
    object BitBtn3: TBitBtn
      Left = 340
      Top = 4
      Width = 89
      Height = 25
      Caption = #36864#20986'(&X)'
      TabOrder = 0
      OnClick = BitBtn3Click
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
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 170
    Width = 475
    Height = 124
    FixGridlinecolor = clGray
    Gridlinecolor = clGray
    FooterDisplayStyle = False
    ShowBmp = False
    UseMenu = True
    RowTwoColor = clCream
    CurDeciNumber = 2
    CurShowNegativeFont = True
    CurShowNegativeColor = False
    CurShowNegativeSign = False
    CurDeciSeparatColor = clRed
    CurrencySymBol = #65509
    CurrencySymBolAlained = False
    CurGridLineColor = clSilver
    CurGridLineWidth = 1
    CurKilobitColor = clGreen
    CurrencyFont.Charset = DEFAULT_CHARSET
    CurrencyFont.Color = clWindowText
    CurrencyFont.Height = -11
    CurrencyFont.Name = 'MS Sans Serif'
    CurrencyFont.Style = []
    CurNegativeFont.Charset = DEFAULT_CHARSET
    CurNegativeFont.Color = clRed
    CurNegativeFont.Height = -11
    CurNegativeFont.Name = 'MS Sans Serif'
    CurNegativeFont.Style = []
    CurNegativeColor = clRed
    CurTextLayout = tlCenter
    CurZeroEmpty = True
    Align = alClient
    DataSource = Hdgss
    FooterColor = clWindow
    FooterFont.Charset = GB2312_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -12
    FooterFont.Name = #23435#20307
    FooterFont.Style = []
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection]
    TabOrder = 2
    TitleFont.Charset = GB2312_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #23435#20307
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = #32534#30721
        Footers = <>
        Title.Alignment = taCenter
        Width = 80
        DisplayNullIfZero = False
        IsCurrency = False
      end
      item
        EditButtons = <>
        FieldName = #36135#20195#21517#31216
        Footers = <>
        Title.Alignment = taCenter
        Width = 80
        DisplayNullIfZero = False
        IsCurrency = False
      end
      item
        EditButtons = <>
        FieldName = #31616#31216
        Footers = <>
        Title.Alignment = taCenter
        Width = 80
        DisplayNullIfZero = False
        IsCurrency = False
      end
      item
        EditButtons = <>
        FieldName = #22320#22336
        Footers = <>
        Title.Alignment = taCenter
        Width = 80
        DisplayNullIfZero = False
        IsCurrency = False
      end
      item
        EditButtons = <>
        FieldName = #32852#31995#20154
        Footers = <>
        Title.Alignment = taCenter
        Width = 80
        DisplayNullIfZero = False
        IsCurrency = False
      end
      item
        EditButtons = <>
        FieldName = #30005#35805
        Footers = <>
        Title.Alignment = taCenter
        Width = 80
        DisplayNullIfZero = False
        IsCurrency = False
      end
      item
        EditButtons = <>
        FieldName = #20256#30495
        Footers = <>
        Title.Alignment = taCenter
        Width = 80
        DisplayNullIfZero = False
        IsCurrency = False
      end
      item
        EditButtons = <>
        FieldName = #37038#32534
        Footers = <>
        Title.Alignment = taCenter
        Width = 80
        DisplayNullIfZero = False
        IsCurrency = False
      end
      item
        EditButtons = <>
        FieldName = #22791#27880
        Footers = <>
        Title.Alignment = taCenter
        Width = 80
        DisplayNullIfZero = False
        IsCurrency = False
      end>
  end
  object Hdgs: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    BeforePost = HdgsBeforePost
    Parameters = <>
    SQL.Strings = (
      'select * from F_'#36151#20195#20844#21496' Order By '#36135#20195#21517#31216)
    Left = 96
    Top = 48
  end
  object Hdgss: TDataSource
    DataSet = Hdgs
    Left = 128
    Top = 48
  end
  object ActionList1: TActionList
    Left = 176
    Top = 112
    object DataSetPost1: TDataSetPost
      Category = 'Dataset'
      Caption = #20445#23384'(&S)'
      DataSource = Hdgss
    end
  end
end
