object FrmBillInput: TFrmBillInput
  Left = 0
  Top = 60
  Caption = #21333#35777#25968#25454#24405#20837
  ClientHeight = 622
  ClientWidth = 1025
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poScreenCenter
  Scaled = False
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object MsgPnl: TPanel
    Left = 304
    Top = 168
    Width = 273
    Height = 89
    Color = clYellow
    TabOrder = 2
    Visible = False
    object Label50: TLabel
      Left = 48
      Top = 24
      Width = 162
      Height = 12
      Caption = #27491#22312#23548#20837#21830#21697#25968#25454','#35831#31561#24453'....'
    end
    object SpeedButton1: TSpeedButton
      Left = 104
      Top = 56
      Width = 81
      Height = 22
      Caption = #38544#34255'(&H)'
      OnClick = SpeedButton1Click
    end
    object PBar: TProgressBar
      Left = 8
      Top = 40
      Width = 260
      Height = 9
      TabOrder = 0
    end
  end
  object Panel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 1025
    Height = 38
    Align = alTop
    BevelInner = bvLowered
    PopupMenu = PopupMenu1
    TabOrder = 0
    object Label6: TLabel
      Left = 815
      Top = 13
      Width = 48
      Height = 12
      Caption = #19994' '#21153' '#21592
    end
    object Label7: TLabel
      Left = 212
      Top = 13
      Width = 48
      Height = 12
      Caption = #21457#31080#26085#26399
    end
    object Label8: TLabel
      Left = 8
      Top = 13
      Width = 48
      Height = 12
      Caption = #21457' '#31080' '#21495
    end
    object Label59: TLabel
      Left = 404
      Top = 13
      Width = 60
      Height = 12
      Hint = #23458#25143#35746#21333#21495
      Caption = #23458#25143#35746#21333#21495
      ParentShowHint = False
      ShowHint = True
    end
    object KHDDHBox: TcxDBTextEdit
      Left = 470
      Top = 9
      Hint = #23458#25143#35746#21333#21495
      DataBinding.DataField = #23458#25143#35746#21333#21495
      DataBinding.DataSource = dsBill
      ParentShowHint = False
      ShowHint = True
      Style.BorderStyle = ebs3D
      TabOrder = 2
      Width = 147
    end
    object DBEditInvoice: TcxButtonEdit
      Left = 70
      Top = 9
      Properties.Buttons = <
        item
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DBEditInvoicePropertiesButtonClick
      Properties.OnValidate = DBEditInvoicePropertiesValidate
      Style.BorderStyle = ebs3D
      TabOrder = 0
      Width = 132
    end
    object FPRQBox: TcxDBDateEdit
      Left = 270
      Top = 9
      DataBinding.DataField = #21457#31080#26085#26399
      DataBinding.DataSource = dsBill
      TabOrder = 1
      Width = 125
    end
    object DBCBoxYWY: TcxDBComboBox
      Left = 876
      Top = 9
      DataBinding.DataField = #19994#21153#21592#21517#31216
      DataBinding.DataSource = dsBill
      TabOrder = 3
      Width = 133
    end
  end
  object Panel2: TAutoPanel
    Left = 0
    Top = 585
    Width = 1025
    Height = 37
    Align = alBottom
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 3
    object FPBtn: TBitBtn
      Left = 939
      Top = 6
      Width = 77
      Height = 28
      Hint = #37325#26032#20998#37197#35746#21333#21495
      Caption = #20998#37197
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
      Visible = False
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C0000000000000000000000000000000000000000
        00001F7C1F7C1F7C1F7C1F7C0000EF7FEF7FEF7FEF7FEF7FEF7FEF7FEF7FEF7F
        00001F7C1F7C1F7C1F7C1F7C0000EF7FEF7FEF7FEF7FEF7FEF7FEF7FEF7FEF7F
        00001F7C1F7C1F7C1F7C1F7C0000EF7F1F001F001F001F001F001F001F00EF7F
        00001F7C1F7C1F7C1F7C1F7C0000EF7FEF7FEF7FEF7FEF7FEF7FEF7FEF7FEF7F
        00001F7C1F7C1F7C1F7C1F7C0000EF7F1F001F001F001F001F001F001F00EF7F
        00001F7C1F7C1F7C1F7C1F7C0000EF7FEF7FEF7FEF7FEF7FEF7FEF7FEF7FEF7F
        00001F7C1F7C1F7C1F7C1F7C0000EF7F1F001F001F001F001F001F001F00EF7F
        00001F7C1F7C1F7C1F7C1F7C0000EF7FEF7FEF7FEF7FEF7FEF7FEF7FEF7FEF7F
        00001F7C1F7C1F7C1F7C1F7C0000EF7F1F001F001F001F001F00000000000000
        00001F7C1F7C1F7C1F7C1F7C0000EF7FEF7FEF7FEF7FEF7FEF7F0000EF7F0000
        1F7C1F7C1F7C1F7C1F7C1F7C0000EF7FEF7FEF7FEF7FEF7FEF7F000000001F7C
        1F7C1F7C1F7C1F7C1F7C1F7C000000000000000000000000000000001F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C}
    end
    object BtnNew: TBitBtn
      Left = 371
      Top = 5
      Width = 77
      Height = 28
      Caption = #26032#24314
      TabOrder = 1
      OnClick = BtnNewClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFF0000000
        0000FFFFF0FFFFFFFFF0FFFF0007777777F0FFF022227CCCC7F0FFF0AA227777
        77F0F000AA2222CCC7F00AAAAA22222777F007AAAAAAA22CC7F002777AA77227
        77F0F0007A2222CCC7F0FFF07A22777777F0FFF027227CCCC7F0FFFF00277777
        77F0FFFFF0FFFFFFFFF0FFFFF00000000000FFFFFFFFFFFFFFFF}
    end
    object BtnDelete: TBitBtn
      Left = 484
      Top = 5
      Width = 77
      Height = 28
      Caption = #21024#38500
      Enabled = False
      TabOrder = 2
      OnClick = BtnDeleteClick
      Glyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        0800000000000001000000000000000000000001000000010000000000004000
        000080000000FF000000002000004020000080200000FF200000004000004040
        000080400000FF400000006000004060000080600000FF600000008000004080
        000080800000FF80000000A0000040A0000080A00000FFA0000000C0000040C0
        000080C00000FFC0000000FF000040FF000080FF0000FFFF0000000020004000
        200080002000FF002000002020004020200080202000FF202000004020004040
        200080402000FF402000006020004060200080602000FF602000008020004080
        200080802000FF80200000A0200040A0200080A02000FFA0200000C0200040C0
        200080C02000FFC0200000FF200040FF200080FF2000FFFF2000000040004000
        400080004000FF004000002040004020400080204000FF204000004040004040
        400080404000FF404000006040004060400080604000FF604000008040004080
        400080804000FF80400000A0400040A0400080A04000FFA0400000C0400040C0
        400080C04000FFC0400000FF400040FF400080FF4000FFFF4000000060004000
        600080006000FF006000002060004020600080206000FF206000004060004040
        600080406000FF406000006060004060600080606000FF606000008060004080
        600080806000FF80600000A0600040A0600080A06000FFA0600000C0600040C0
        600080C06000FFC0600000FF600040FF600080FF6000FFFF6000000080004000
        800080008000FF008000002080004020800080208000FF208000004080004040
        800080408000FF408000006080004060800080608000FF608000008080004080
        800080808000FF80800000A0800040A0800080A08000FFA0800000C0800040C0
        800080C08000FFC0800000FF800040FF800080FF8000FFFF80000000A0004000
        A0008000A000FF00A0000020A0004020A0008020A000FF20A0000040A0004040
        A0008040A000FF40A0000060A0004060A0008060A000FF60A0000080A0004080
        A0008080A000FF80A00000A0A00040A0A00080A0A000FFA0A00000C0A00040C0
        A00080C0A000FFC0A00000FFA00040FFA00080FFA000FFFFA0000000C0004000
        C0008000C000FF00C0000020C0004020C0008020C000FF20C0000040C0004040
        C0008040C000FF40C0000060C0004060C0008060C000FF60C0000080C0004080
        C0008080C000FF80C00000A0C00040A0C00080A0C000FFA0C00000C0C00040C0
        C00080C0C000FFC0C00000FFC00040FFC00080FFC000FFFFC0000000FF004000
        FF008000FF00FF00FF000020FF004020FF008020FF00FF20FF000040FF004040
        FF008040FF00FF40FF000060FF004060FF008060FF00FF60FF000080FF004080
        FF008080FF00FF80FF0000A0FF0040A0FF0080A0FF00FFA0FF0000C0FF0040C0
        FF0080C0FF00FFC0FF0000FFFF0040FFFF0080FFFF00FFFFFF00E3E3E3E3E324
        24242424242424242424E3E3E3E3E324FFFFFFFFFFFFFFFFFF24E3E3E3E3E324
        FFFEFEFEFEFEFEFEFF24E30000E3E3244040000000000000FF2400808000E300
        A06040FEFEFEFEFEFF2400E4C0A000C0C0C0400000000000FF2400F2EDE0C0E0
        E0A040FEFEFEFEFEFF24E300E8E4E0E0E040FE0000000000FF24E300C0E4EDE9
        C040FEFEFEFEFEFEFF2400E0EDF2E9EDE0A0400000000000FF2400EDF2ED00ED
        EDE440FEFEFEFEFEFF2400F6ED00E300E8ED400000000000FF24E30000E3E324
        4040FEFEFEFEFEFEFF24E3E3E3E3E324FFFFFFFFFFFFFFFFFF24E3E3E3E3E324
        00242424242424242424E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3}
    end
    object BtnClose: TBitBtn
      Tag = 99
      Left = 825
      Top = 6
      Width = 77
      Height = 28
      Caption = #20851#38381
      TabOrder = 5
      OnClick = BtnCloseClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C2104210421042104210421041F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C210421046003EF3BEE37EE37EE37E70221042104
        1F7C1F7C1F7C1F7C1F7C21046003F143F13FF03FEF3BEF3BEF3BEE37ED33E702
        21041F7C1F7C1F7C21046003F347F24760032104210421042104E002EE37EE37
        E70221041F7C1F7C2104F54FF44BC01121041F7C1F7C1F7C1F7C2104C011EF3B
        EE3721041F7C21046003F54F600321041F7C1F7C210421041F7C1F7C2104E002
        EF3BE70221042104F753F65321041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F03FEF3B21042104F857F75721041F7C1F7C2104F17FF17F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F243F13F210421046003F857E00221041F7C1F7C210421041F7C1F7C21044002
        F347600321041F7C2104F857F757E00221041F7C1F7C1F7C1F7C2104C011F44B
        F34721041F7C1F7C21046003F857F757E00221041F7C1F7C21044002F54FF54F
        600321041F7C1F7C1F7C21046003F857F85721041F7C1F7C2104F653F6536003
        21041F7C1F7C1F7C1F7C1F7C21042104F85721041F7C1F7C2104F75721042104
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C210421041F7C1F7C210421041F7C1F7C
        1F7C1F7C1F7C}
    end
    object BtnOpen: TBitBtn
      Tag = 99
      Left = 257
      Top = 5
      Width = 77
      Height = 28
      Caption = #25171#24320
      TabOrder = 0
      OnClick = BtnOpenClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000000000000000
        0000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000
        007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FFFF
        FFFFFFFFFFFFFFFFFFFF00000000FFFF000000007F7F007F7F007F7F007F7F00
        7F7F007F7F007F7F007F7F007F7F000000FFFFFFFFFFFFFFFFFF000000FFFFFF
        00FFFF000000007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F
        7F000000FFFFFFFFFFFF00000000FFFFFFFFFF00FFFF000000007F7F007F7F00
        7F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FFFFFF000000FFFFFF
        00FFFFFFFFFF00FFFF0000000000000000000000000000000000000000000000
        0000000000000000000000000000FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00
        FFFFFFFFFF00FFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF
        00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF000000FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFF00000000FFFFFFFFFF00FFFF00000000000000000000
        0000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000
        000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
        00000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000FFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFF0000
        00FFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFF000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object TabSet1: TTabSet
      Left = 0
      Top = 0
      Width = 177
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      SoftTop = True
      Tabs.Strings = (
        #22522#26412#20449#24687
        #21830#21697#36164#26009
        #38468#21152)
      TabIndex = 0
      OnChange = TabSet1Change
    end
    object BtnSave: TBitBtn
      Left = 598
      Top = 5
      Width = 77
      Height = 28
      Caption = #20445#23384
      Enabled = False
      TabOrder = 3
      OnClick = BtnSaveClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000000000000000000000000000
        0000000000000000000000000000000000000000000000BFBFBFBFBFBF000000
        30D0F830D0F8000000000000000000000000000000000000C0C7C0C0C7C00000
        0030D0F8000000BFBFBFBFBFBF00000030D0F830D0F800000000000000000000
        0000000000000000C0C7C0C0C7C000000030D0F8000000BFBFBFBFBFBF000000
        30D0F830D0F8000000000000000000000000000000000000C0C7C0C0C7C00000
        0030D0F8000000BFBFBFBFBFBF00000030D0F830D0F800000000000000000000
        000000000000000000000000000000000030D0F8000000BFBFBFBFBFBF000000
        30D0F830D0F830D0F830D0F830D0F830D0F830D0F830D0F830D0F830D0F830D0
        F830D0F8000000BFBFBFBFBFBF00000030D0F830D0F800000000000000000000
        000000000000000000000000000030D0F830D0F8000000BFBFBFBFBFBF000000
        30D0F8000000C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C00000
        0030D0F8000000BFBFBFBFBFBF00000030D0F8000000C0C7C0C0C7C0C0C7C0C0
        C7C0C0C7C0C0C7C0C0C7C0C0C7C000000030D0F8000000BFBFBFBFBFBF000000
        30D0F8000000C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C00000
        0030D0F8000000BFBFBFBFBFBF00000030D0F8000000C0C7C0C0C7C0C0C7C0C0
        C7C0C0C7C0C0C7C0C0C7C0C0C7C000000030D0F8000000BFBFBFBFBFBF000000
        30D0F8000000C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C00000
        00000000000000BFBFBFBFBFBF00000030D0F8000000C0C7C0C0C7C0C0C7C0C0
        C7C0C0C7C0C0C7C0C0C7C0C0C7C0000000C0C7C0000000BFBFBFBFBFBF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF}
    end
    object PrintBtn: TBitBtn
      Tag = 99
      Left = 711
      Top = 5
      Width = 77
      Height = 28
      Cursor = crHandPoint
      Caption = #25171#21360'(&P)'
      TabOrder = 4
      OnClick = PrintBtnClick
      Glyph.Data = {
        EE030000424DEE03000000000000360000002800000012000000110000000100
        180000000000B803000000000000000000000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF4902BFBFBFBFBFBFBFBFBF0000000000
        00000000000000000000000000000000000000000000000000000000BFBFBFBF
        BFBFBFBFBFBFBFBFFE00BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFBFBFBFBFBFBF
        2F02BFBFBF000000000000000000000000000000000000000000000000000000
        000000000000000000000000BFBFBF000000BFBFBFBFBFBFA602BFBFBF000000
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00FF0000FF0000FF00BFBFBFBFBF
        BF000000000000000000BFBFBFBFBFBFE201BFBFBF000000BFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBF00FF0000FF0000FF00BFBFBFBFBFBF000000BFBFBF00
        0000BFBFBFBFBFBF0600BFBFBF00000000000000000000000000000000000000
        0000000000000000000000000000000000000000BFBFBFBFBFBF000000BFBFBF
        7301BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBF000000BFBFBF000000BFBFBF000000BFBFBF1902BFBFBFBFBFBF
        000000000000000000000000000000000000000000000000000000000000BFBF
        BF000000BFBFBF000000000000BFBFBFAC01BFBFBFBFBFBFBFBFBF000000FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF000000BF
        BFBF000000BFBFBF8002BFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFF00000000
        0000000000000000000000FFFFFF000000000000000000000000BFBFBFBFBFBF
        D301BFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBF000000FFFFFF000000000000000000000000000000FFFF
        FF000000BFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFA602BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        0000000000000000000000000000000000000000000000BFBFBFBFBFBFBFBFBF
        A602BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF9101}
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 38
    Width = 1025
    Height = 547
    ActivePage = TabSheet2
    Align = alClient
    TabOrder = 1
    TabPosition = tpBottom
    object TabSheet1: TTabSheet
      Caption = #22522#26412#20449#24687
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel4: TAutoPanel
        Left = 0
        Top = 0
        Width = 1017
        Height = 521
        Align = alClient
        BevelInner = bvLowered
        BevelOuter = bvNone
        PopupMenu = PopupMenu1
        TabOrder = 0
        object Label10: TLabel
          Left = 557
          Top = 86
          Width = 48
          Height = 12
          Caption = #36152#26131#22269#21035
        end
        object Label19: TLabel
          Left = 556
          Top = 243
          Width = 48
          Height = 12
          Caption = #25552' '#21333' '#21495
        end
        object LBLFHR: TLabel
          Left = 10
          Top = 124
          Width = 54
          Height = 12
          Caption = #21457' '#36135' '#20154' '
        end
        object LblZMT: TLabel
          Left = 10
          Top = 247
          Width = 48
          Height = 12
          Caption = #24635' '#21787' '#22836
        end
        object LBLTZR: TLabel
          Left = 10
          Top = 206
          Width = 48
          Height = 12
          Caption = #36890' '#30693' '#20154
        end
        object LblJGTK: TLabel
          Left = 787
          Top = 137
          Width = 48
          Height = 12
          Caption = #20215#26684#26465#27454
        end
        object Label32: TLabel
          Left = 558
          Top = 137
          Width = 48
          Height = 12
          Caption = #36152#26131#26041#24335
        end
        object Label33: TLabel
          Left = 787
          Top = 188
          Width = 48
          Height = 12
          Caption = #32467#27719#26041#24335
        end
        object Label57: TLabel
          Left = 558
          Top = 112
          Width = 48
          Height = 12
          Caption = #36816#36755#26041#24335
        end
        object Label61: TLabel
          Left = 558
          Top = 188
          Width = 48
          Height = 12
          Caption = #33337#21517#33322#27425
        end
        object LBLHDMC: TLabel
          Left = 10
          Top = 333
          Width = 48
          Height = 12
          Caption = #36135#20195#21517#31216
        end
        object Label66: TLabel
          Left = 558
          Top = 163
          Width = 48
          Height = 12
          Caption = #36215' '#36816' '#28207
        end
        object Label68: TLabel
          Left = 787
          Top = 163
          Width = 48
          Height = 12
          Caption = #30446' '#30340' '#28207
        end
        object Label2: TLabel
          Left = 206
          Top = 58
          Width = 48
          Height = 12
          Caption = #23458#25143#21517#31216
        end
        object LBLSHR: TLabel
          Left = 10
          Top = 165
          Width = 48
          Height = 12
          Caption = #25910' '#36135' '#20154
        end
        object Label54: TLabel
          Left = 787
          Top = 112
          Width = 48
          Height = 12
          Caption = #36135' '#28304' '#22320
        end
        object Label55: TLabel
          Left = 787
          Top = 293
          Width = 48
          Height = 12
          Caption = #31665' '#23553' '#21495
        end
        object Label56: TLabel
          Left = 558
          Top = 269
          Width = 48
          Height = 12
          Caption = #26588#22411#23610#23544
        end
        object LblKCRQ: TLabel
          Left = 558
          Top = 288
          Width = 48
          Height = 24
          Alignment = taCenter
          Caption = #39044#35745#24320#33337#26085#26399
          WordWrap = True
        end
        object Labeljcbh: TLabel
          Left = 785
          Top = 243
          Width = 48
          Height = 12
          Caption = #36827#20179#32534#21495
        end
        object LblKhjc: TLabel
          Left = 10
          Top = 58
          Width = 48
          Height = 12
          Caption = #23458#25143#31616#31216
        end
        object LBLBGR: TLabel
          Left = 10
          Top = 86
          Width = 48
          Height = 12
          Caption = #25253' '#20851' '#20154
        end
        object LBLSPMX: TLabel
          Left = 10
          Top = 288
          Width = 48
          Height = 12
          Caption = #21830#21697#25551#36848
        end
        object LblDTRQ: TLabel
          Left = 787
          Top = 269
          Width = 48
          Height = 12
          Caption = #25552#21333#26085#26399
        end
        object Label1: TLabel
          Left = 787
          Top = 86
          Width = 48
          Height = 12
          Caption = #22806#24065#24065#21035
        end
        object LblDZTT: TLabel
          Left = 10
          Top = 9
          Width = 48
          Height = 12
          Caption = #21333#35777#25260#22836
        end
        object LBLTTDZ: TLabel
          Left = 557
          Top = 8
          Width = 48
          Height = 12
          Caption = #25260#22836#22320#22336
        end
        object lblBGTT: TLabel
          Left = 10
          Top = 33
          Width = 48
          Height = 12
          Caption = #25253#20851#25260#22836
        end
        object Label3: TLabel
          Left = 787
          Top = 217
          Width = 48
          Height = 12
          Caption = #36816#36153#37329#39069
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 558
          Top = 217
          Width = 48
          Height = 12
          Caption = #20445#36153#37329#39069
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object Label9: TLabel
          Left = 558
          Top = 320
          Width = 48
          Height = 12
          Caption = #22791' '#26696' '#21495
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object LblFHRQ: TLabel
          Left = 557
          Top = 58
          Width = 48
          Height = 12
          Caption = #21457#36135#26085#26399
        end
        object Label11: TLabel
          Left = 787
          Top = 56
          Width = 52
          Height = 24
          Caption = #39044#35745#25910#27454#13#10#26085#26399
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsBold]
          ParentFont = False
        end
        object TDHBox: TcxDBTextEdit
          Left = 609
          Top = 240
          DataBinding.DataField = #25552#21333#21495
          DataBinding.DataSource = dsFreightPort
          TabOrder = 23
          Width = 157
        end
        object YSFSBox: TcxDBComboBox
          Left = 611
          Top = 110
          DataBinding.DataField = #36816#36755#26041#24335
          DataBinding.DataSource = dsFreightPort
          Properties.OnValidate = DBComboBox5PropertiesValidate
          Style.BorderStyle = ebs3D
          TabOrder = 10
          Width = 157
        end
        object HDMCBox: TcxDBMRUEdit
          Left = 64
          Top = 331
          DataBinding.DataField = #36135#20195#21517#31216
          DataBinding.DataSource = dsBill
          Properties.OnButtonClick = cxEdit1PropertiesButtonClick
          Properties.OnValidate = cxEdit1PropertiesValidate
          Style.BorderStyle = ebs3D
          TabOrder = 32
          Width = 477
        end
        object CMHCBox: TcxDBTextEdit
          Left = 611
          Top = 188
          DataBinding.DataField = #19968#31243#33337#21517
          DataBinding.DataSource = dsFreightPort
          Style.BorderStyle = ebs3D
          TabOrder = 18
          Width = 157
        end
        object HYDBox: TcxDBTextEdit
          Left = 848
          Top = 110
          DataBinding.DataField = #22659#20869#36135#28304#22320
          DataBinding.DataSource = dsBill
          Style.BorderStyle = ebs3D
          TabOrder = 11
          Width = 157
        end
        object XFHBox: TcxDBTextEdit
          Left = 848
          Top = 291
          DataBinding.DataField = #23553#26465#21495
          DataBinding.DataSource = dsFreightPort
          Style.BorderStyle = ebs3D
          TabOrder = 30
          Width = 157
        end
        object GXCCBox: TcxDBTextEdit
          Left = 611
          Top = 266
          DataBinding.DataField = #26588#22411#23610#23544
          DataBinding.DataSource = dsFreightPort
          Style.BorderStyle = ebs3D
          TabOrder = 26
          Width = 157
        end
        object KCRQBox: TcxDBDateEdit
          Left = 611
          Top = 291
          DataBinding.DataField = #24320#33337#26085#26399
          DataBinding.DataSource = dsFreightPort
          Style.BorderStyle = ebs3D
          TabOrder = 29
          Width = 157
        end
        object JCBHBox: TcxDBTextEdit
          Left = 846
          Top = 240
          DataBinding.DataField = #36827#20179#32534#21495
          DataBinding.DataSource = dsBill
          TabOrder = 24
          Width = 157
        end
        object EditCID: TcxDBButtonEdit
          Left = 64
          Top = 55
          DataBinding.DataField = #23458#25143#31616#31216
          DataBinding.DataSource = dsBill
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = EditCIDPropertiesButtonClick
          Properties.OnValidate = cxDBButtonEdit1PropertiesValidate
          TabOrder = 3
          Width = 132
        end
        object cxDBTextEdit7: TcxDBTextEdit
          Left = 264
          Top = 55
          DataBinding.DataField = #23458#25143#21517#31216
          DataBinding.DataSource = dsBill
          TabOrder = 4
          Width = 277
        end
        object MYGBBox: TcxDBComboBox
          Left = 611
          Top = 83
          DataBinding.DataField = #36152#26131#22269#21035
          DataBinding.DataSource = dsBill
          TabOrder = 8
          Width = 157
        end
        object BGRBox: TcxDBMemo
          Left = 64
          Top = 83
          DataBinding.DataField = #25253#20851#20154
          DataBinding.DataSource = dsBill
          Properties.ScrollBars = ssVertical
          TabOrder = 7
          Height = 37
          Width = 477
        end
        object FHRBox: TcxDBMemo
          Left = 64
          Top = 123
          DataBinding.DataField = #21457#36135#20154
          DataBinding.DataSource = dsBill
          Properties.ScrollBars = ssVertical
          TabOrder = 12
          Height = 37
          Width = 477
        end
        object SHRBox: TcxDBMemo
          Left = 64
          Top = 165
          DataBinding.DataField = #25910#36135#20154
          DataBinding.DataSource = dsBill
          Properties.ScrollBars = ssVertical
          TabOrder = 17
          Height = 37
          Width = 477
        end
        object TZRBox: TcxDBMemo
          Left = 64
          Top = 206
          DataBinding.DataField = #36890#30693#20154
          DataBinding.DataSource = dsBill
          Properties.ScrollBars = ssVertical
          TabOrder = 20
          Height = 37
          Width = 477
        end
        object ZMTBox: TcxDBMemo
          Left = 64
          Top = 247
          DataBinding.DataField = #24635#21787#22836
          DataBinding.DataSource = dsBill
          Properties.ScrollBars = ssVertical
          TabOrder = 25
          Height = 37
          Width = 477
        end
        object SPMXBox: TcxDBMemo
          Left = 64
          Top = 288
          DataBinding.DataField = #21697#21517#31616#36848
          DataBinding.DataSource = dsBill
          Properties.ScrollBars = ssVertical
          TabOrder = 28
          Height = 37
          Width = 477
        end
        object QYGBox: TcxDBComboBox
          Left = 611
          Top = 163
          DataBinding.DataField = #36215#36816#28207
          DataBinding.DataSource = dsFreightPort
          TabOrder = 15
          Width = 157
        end
        object MDGBox: TcxDBComboBox
          Left = 848
          Top = 163
          DataBinding.DataField = #30446#30340#28207
          DataBinding.DataSource = dsFreightPort
          TabOrder = 16
          Width = 157
        end
        object TDRQBox: TcxDBDateEdit
          Left = 848
          Top = 266
          DataBinding.DataField = #25552#21333#26085#26399
          DataBinding.DataSource = dsFreightPort
          Style.BorderStyle = ebs3D
          TabOrder = 27
          Width = 157
        end
        object JGTKBox: TcxDBComboBox
          Left = 848
          Top = 137
          DataBinding.DataField = #25104#20132#26465#20214
          DataBinding.DataSource = dsBill
          TabOrder = 14
          Width = 157
        end
        object JHFSBox: TcxDBComboBox
          Left = 848
          Top = 188
          DataBinding.DataField = #32467#27719#26041#24335
          DataBinding.DataSource = dsBill
          TabOrder = 19
          Width = 157
        end
        object MYFSBox: TcxDBComboBox
          Left = 611
          Top = 137
          DataBinding.DataField = #36152#26131#24615#36136
          DataBinding.DataSource = dsBill
          TabOrder = 13
          Width = 157
        end
        object DBCBoxRate: TcxDBComboBox
          Left = 848
          Top = 83
          DataBinding.DataField = #24065#21046
          DataBinding.DataSource = dsBill
          TabOrder = 9
          Width = 157
        end
        object DZTTBox: TcxDBComboBox
          Left = 64
          Top = 6
          DataBinding.DataField = #21333#35777#25260#22836
          DataBinding.DataSource = dsBill
          Properties.OnCloseUp = DZTTBoxPropertiesCloseUp
          Properties.OnValidate = DZTTBoxPropertiesValidate
          TabOrder = 0
          Width = 477
        end
        object TTDZBox: TcxDBMemo
          Left = 611
          Top = 6
          DataBinding.DataField = #25260#22836#22320#22336
          DataBinding.DataSource = dsBill
          Properties.ScrollBars = ssVertical
          TabOrder = 1
          Height = 44
          Width = 394
        end
        object cxGroupBox1: TcxGroupBox
          Left = 64
          Top = 360
          Caption = #20986#21475#36135#29289#22996#25176#20070#22791#27880
          TabOrder = 34
          Height = 100
          Width = 477
          object cxDBMemo2: TcxDBMemo
            Left = 2
            Top = 17
            Align = alClient
            DataBinding.DataField = #20986#21475#36135#29289#22996#25176#20070#22791#27880
            DataBinding.DataSource = dsBill
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 81
            Width = 473
          end
        end
        object cxGroupBox2: TcxGroupBox
          Left = 557
          Top = 358
          Caption = #20986#21475#36135#29289#26126#32454#21333#22791#27880
          TabOrder = 33
          Height = 100
          Width = 448
          object cxDBMemo3: TcxDBMemo
            Left = 2
            Top = 17
            Align = alClient
            DataBinding.DataField = #20986#21475#36135#29289#26126#32454#21333#22791#27880
            DataBinding.DataSource = dsBill
            Properties.ScrollBars = ssVertical
            TabOrder = 0
            Height = 81
            Width = 444
          end
        end
        object BGTTBox: TcxDBComboBox
          Left = 64
          Top = 29
          DataBinding.DataField = #25253#20851#25260#22836
          DataBinding.DataSource = dsBill
          Properties.OnCloseUp = BGTTBoxPropertiesCloseUp
          Properties.OnValidate = BGTTBoxPropertiesValidate
          TabOrder = 2
          Width = 477
        end
        object BFJEBox: TcxDBTextEdit
          Left = 612
          Top = 214
          DataBinding.DataField = #20445#36153
          DataBinding.DataSource = dsFreight
          Style.BorderStyle = ebs3D
          TabOrder = 21
          Width = 157
        end
        object YFJEBox: TcxDBTextEdit
          Left = 848
          Top = 214
          DataBinding.DataField = #36816#36153#37329#39069
          DataBinding.DataSource = dsFreight
          Style.BorderStyle = ebs3D
          TabOrder = 22
          Width = 157
        end
        object HxdhBox: TcxDBTextEdit
          Left = 612
          Top = 317
          DataBinding.DataField = #26680#38144#21333#21495
          DataBinding.DataSource = dsBill
          Style.BorderStyle = ebs3D
          TabOrder = 31
          Width = 394
        end
        object cxDBDateEdit1: TcxDBDateEdit
          Left = 611
          Top = 55
          DataBinding.DataField = #21457#36135#26085#26399
          DataBinding.DataSource = dsBill
          TabOrder = 5
          Width = 157
        end
        object cxDBDateEdit2: TcxDBDateEdit
          Left = 848
          Top = 55
          DataBinding.DataField = #39044#35745#25910#27454#26085#26399
          DataBinding.DataSource = dsBill
          TabOrder = 6
          Width = 157
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = #21830#21697#36164#26009
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel3: TAutoPanel
        Left = 0
        Top = 0
        Width = 1017
        Height = 521
        Align = alClient
        BevelInner = bvLowered
        BevelOuter = bvNone
        TabOrder = 0
        object Panel6: TAutoPanel
          Left = 961
          Top = 1
          Width = 55
          Height = 519
          Align = alRight
          BevelInner = bvLowered
          TabOrder = 1
          object Bevel2: TBevel
            Tag = 99
            Left = 2
            Top = 109
            Width = 51
            Height = 408
            Align = alClient
            Style = bsRaised
            ExplicitTop = 122
            ExplicitHeight = 231
          end
          object InsRecBtn: TSpeedButton
            Tag = 102
            Left = 3
            Top = 160
            Width = 48
            Height = 19
            Cursor = crHandPoint
            Caption = #25554#20837
            Enabled = False
            Flat = True
            Glyph.Data = {
              42010000424D4201000000000000760000002800000012000000110000000100
              040000000000CC00000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
              DDDDDD000000DDDDDDD0DDDDDDDDDD000000DDDDDDDDDDDDDDDDDD000000DD00
              00D00DDDDDDDDD000000DDDDDDDDDDDDDDDDDD000000DD0000D0000000000D00
              0000DDDDDDDDDDDDDDDDDD000000DD4DDDD000000DDDDD000000DD44DDD00000
              0DDDDD00000044444DDDDDDDDDDDDD000000DD44DDD000000000DD000000DD4D
              DDD000000000DD000000DDDDDDDDDDDDDDDDDD000000DD0000D000000000DD00
              0000DDDDDDDDDDDDDDDDDD000000DDDDDDD0DDDDDDDDDD000000DDDDDDDDDDDD
              DDDDDD000000}
            OnClick = InsRecBtnClick
          end
          object DelRecBtn: TSpeedButton
            Tag = 102
            Left = 3
            Top = 202
            Width = 48
            Height = 19
            Cursor = crHandPoint
            Caption = #21024#38500
            Enabled = False
            Flat = True
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000003000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
              DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
              DDDDDDDDDDDDDDDDDDDDDD000000000000DDDD0CCCCCCCCCC0DDDD0CCCCCCCCC
              C0DDDD000000000000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
              DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
            OnClick = DelRecBtnClick
          end
          object CopyRecBtn: TSpeedButton
            Tag = 102
            Left = 3
            Top = 139
            Width = 48
            Height = 19
            Cursor = crHandPoint
            Hint = #20174#35758#20184#25968#25454#38598#22797#21046#25968#25454
            Caption = #25335#36125
            Enabled = False
            Flat = True
            Glyph.Data = {
              36040000424D3604000000000000360000002800000010000000100000000100
              2000000000000004000000000000000000000000000000000000FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00808080008080
              800080808000808080008080800080808000FFFFFF0000000000FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000FFFF00FFFFFF0000FF
              FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000000000FFFFFF000000
              00000000000000000000000000000000000000000000FFFFFF00808080008080
              800080808000808080008080800080808000FFFFFF0000000000FFFFFF000000
              000000FF000000FF000000FF000000FF00000000000000FFFF00FFFFFF0000FF
              FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000000000FFFFFF000000
              000000FF000000FF000000FF000000FF000000000000FFFFFF00808080008080
              800080808000808080008080800080808000FFFFFF0000000000FFFFFF000000
              000000FF0000C0C0C000C0C0C000C0C0C0000000000000FFFF00FFFFFF0000FF
              FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000000000FFFFFF000000
              000000FF000000FF000000FF000000FF000000000000FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000FFFFFF000000
              000000FF0000C0C0C000C0C0C000C0C0C0000000000000FFFF00FFFFFF0000FF
              FF00FFFFFF0000FFFF00FFFFFF000000000000000000FFFFFF00FFFFFF000000
              000000FF000000FF000000FF000000FF00000000000000000000000000000000
              000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF000000
              000000FF0000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C00000FF
              000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
              000000FF000000FF000000FF000000FF000000FF000000FF0000000000000000
              000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
              000000FF000000FF000000FF000000FF000000FF000000FF0000000000000000
              0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
              000000000000000000000000000000000000000000000000000000000000FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
            ParentShowHint = False
            ShowHint = True
            OnClick = CopyRecBtnClick
          end
          object AppRecBtn: TSpeedButton
            Tag = 102
            Left = 3
            Top = 181
            Width = 48
            Height = 19
            Cursor = crHandPoint
            Hint = #25253#20851#25968#25454#22797#21046#21040#20854#23427#25968#25454
            Caption = #36861#21152
            Enabled = False
            Flat = True
            Glyph.Data = {
              82020000424DB602000000000000B60000002800000010000000100000000100
              1000030000000002000000000000000000001000000000000000007C0000E003
              00001F0000000000000000008000008000000080800080000000800080008080
              0000C0C0C000808080000000FF0000FF000000FFFF00FF000000FF00FF00FFFF
              0000FFFFFF001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
              1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
              1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C00000000000000001F7C1F7C1F7C
              1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
              1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
              1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
              1F7C1F7C1F7C1F7C1F7C00000000000000000000E07FE07F0000000000000000
              00001F7C1F7C1F7C1F7C0000E07FE07FE07FE07FE07FE07FE07FE07FE07FE07F
              00001F7C1F7C1F7C1F7C0000E07FE07FE07FE07FE07FE07FE07FE07FE07FE07F
              00001F7C1F7C1F7C1F7C00000000000000000000E07FE07F0000000000000000
              00001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
              1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
              1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C0000E07FE07F00001F7C1F7C1F7C
              1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C00000000000000001F7C1F7C1F7C
              1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
              1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
              1F7C1F7C1F7C}
            ParentShowHint = False
            ShowHint = True
            OnClick = AppRecBtnClick
          end
          object BtnCust: TSpeedButton
            Tag = 102
            Left = 3
            Top = 307
            Width = 48
            Height = 19
            Cursor = crHandPoint
            Hint = #20801#35768#33258#21160#35745#31639#21512#35745#27611#37325#12289#21512#35745#20928#37325
            AllowAllUp = True
            GroupIndex = 10
            Caption = #33258#21160
            Flat = True
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000000000000000000000000
              8000008000000080800080000000800080008080000080808000C0C0C0000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFF00000000000000F66444444444444406F6666666666
              66406E60F0F0F0FF80406F666666666666406E60F0F0F0F0F0406F6666666666
              66406E088888886666406F0FFFFFF86666406E000000006666406FEFEFEFEFEF
              EF60F66666666666666FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            ParentShowHint = False
            ShowHint = True
            Visible = False
          end
          object sbtnSelectFactory: TSpeedButton
            Tag = 102
            Left = 3
            Top = 286
            Width = 48
            Height = 19
            Cursor = crHandPoint
            Hint = #36873#25321#25152#26377#20135#21697#30340#21378#23478
            Caption = #24037#21378
            Enabled = False
            Flat = True
            Glyph.Data = {
              36040000424D3604000000000000360000002800000010000000100000000100
              2000000000000004000000000000000000000000000000000000FF00FF00FF00
              FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF0010101000000000000000
              000030303000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF00FF00FF00FF00FF00FF00FF00FF00FF00202020000088F8000078E0000070
              E000000000004040400050505000FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF002020200010101000C84878006028400000B8FF002090F8000080F0000080
              E8008848D00000000000484850006060600078787800FF00FF00FF00FF00FF00
              FF00C848780070385000C84878006838480018C0FF0040A0F8000090F8000090
              F8008848D0002828D8004848480058586000FF00FF00FF00FF00FF00FF00FF00
              FF00C848780070405000C84878007040500030C8FF0058A8F8000098FF000098
              FF009048D8004040E800FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF00D060880078485800D05880007848580048C8FF0060B0F80038C8FF000050
              E0009048E8005050F000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF00D870980078486000D86890006060600060D0FF0058D0FF0050D0FF000098
              FF00303030006060FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF005858
              5800E088A800E080A800D878A0007070700078D8FF0070D8FF0060D0FF0030A0
              FF00404040002828F80020202000FF00FF00FF00FF00FF00FF00FF00FF006060
              6000E898B800E898B000E088A8007878780090E0FF0080D8FF0068D0FF0068B8
              FF00484848004040F80028282800FF00FF00FF00FF00FF00FF00FF00FF007070
              7000F0B0C800E8A8C000E898B0008888880090E0FF00FFFFFF0068D0FF0068D0
              FF00585858007070F80030303000FF00FF00FF00FF00FF00FF00FF00FF007878
              7800F0C0D800F0B0C800FFFFFF008888900068D0FF0000000000000000006868
              680068686800A0A0F80038383800FF00FF00FF00FF00FF00FF00FF00FF008080
              8800FFFFFF00C888B000B8609000A018600010101000A8A0A000585858000000
              00009878D0007810A00038383800FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF00D0D0D00058585800484848000000000010101000FFFFFF00A8A0A0000000
              000058585800FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF0020202000E0E0E000C0C0C00048484800FF00FF00E0E0E00048484800E0E0
              E0009898980000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF0020202000FFFFFF00E0E0E00048484800FF00FF00FF00FF00E0E0E000FFFF
              FF00A8A0A00000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
              FF00FF00FF001010100000000000FF00FF00FF00FF00FF00FF00FF00FF000000
              000048484800FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
            ParentShowHint = False
            ShowHint = True
            OnClick = sbtnSelectFactoryClick
          end
          object SortRecBtn: TSpeedButton
            Tag = 102
            Left = 3
            Top = 223
            Width = 48
            Height = 19
            Cursor = crHandPoint
            Hint = #23545#24403#21069#34920#30340#24207#21495#37325#26032#32452#21512
            Caption = #25490#24207
            Enabled = False
            Flat = True
            Glyph.Data = {
              42010000424D4201000000000000760000002800000011000000110000000100
              040000000000CC00000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7777700000007070000077777777700000007870555077777777700000007070
              5507777777777000000078705507747777777000000070705077444444777000
              0000787050777477777770000000707007777777777770000000787007777777
              7777700000007070777777777777700000007877777777777777700000007070
              0000777777777000000078703330774777777000000070703330744444777000
              0000787033307747777770000000707000007777777770000000777777777777
              777770000000}
            ParentShowHint = False
            ShowHint = True
            OnClick = SortRecBtnClick
          end
          object UpRecBtn: TSpeedButton
            Tag = 102
            Left = 3
            Top = 244
            Width = 48
            Height = 19
            Cursor = crHandPoint
            Hint = #23558#24403#21069#35760#24405#19978#31227
            Caption = #19978#31227
            Enabled = False
            Flat = True
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000010000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              777777777777777777777777777777777777774CCCC777CCCCC7774CCCC777CC
              CCC77748000C7C00006777740000C00006777777460000086777777774600006
              7777777777460067777777777774667777777777777747777777777777774777
              7777777777777777777777777777777777777777777777777777}
            ParentShowHint = False
            ShowHint = True
            OnClick = UpRecBtnClick
          end
          object DnRecBtn: TSpeedButton
            Tag = 102
            Left = 3
            Top = 265
            Width = 48
            Height = 19
            Cursor = crHandPoint
            Hint = #23558#24403#21069#35760#24405#19979#31227
            Caption = #19979#31227
            Enabled = False
            Flat = True
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              04000000000080000000C40E0000C40E00001000000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7777777777777777777777777777777777777777777477777777777777747777
              7777777777664777777777777600647777777777600006477777777680000064
              77777760000C00004777760000C7C00084777CCCCC777CCCC4777CCCCC777CCC
              C477777777777777777777777777777777777777777777777777}
            ParentShowHint = False
            ShowHint = True
            OnClick = DnRecBtnClick
          end
          object inportBtn: TSpeedButton
            Tag = 1
            Left = 3
            Top = 115
            Width = 48
            Height = 19
            Cursor = crHandPoint
            Hint = #20174#35758#20184#25968#25454#38598#22797#21046#25968#25454
            Caption = #23548#20837
            Enabled = False
            Flat = True
            Glyph.Data = {
              36040000424D3604000000000000360000002800000010000000100000000100
              2000000000000004000000000000000000000000000000000000FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00808080008080
              800080808000808080008080800080808000FFFFFF0000000000FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000FFFF00FFFFFF0000FF
              FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000000000FFFFFF000000
              00000000000000000000000000000000000000000000FFFFFF00808080008080
              800080808000808080008080800080808000FFFFFF0000000000FFFFFF000000
              000000FF000000FF000000FF000000FF00000000000000FFFF00FFFFFF0000FF
              FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000000000FFFFFF000000
              000000FF000000FF000000FF000000FF000000000000FFFFFF00808080008080
              800080808000808080008080800080808000FFFFFF0000000000FFFFFF000000
              000000FF0000C0C0C000C0C0C000C0C0C0000000000000FFFF00FFFFFF0000FF
              FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000000000FFFFFF000000
              000000FF000000FF000000FF000000FF000000000000FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000FFFFFF000000
              000000FF0000C0C0C000C0C0C000C0C0C0000000000000FFFF00FFFFFF0000FF
              FF00FFFFFF0000FFFF00FFFFFF000000000000000000FFFFFF00FFFFFF000000
              000000FF000000FF000000FF000000FF00000000000000000000000000000000
              000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF000000
              000000FF0000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C00000FF
              000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
              000000FF000000FF000000FF000000FF000000FF000000FF0000000000000000
              000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
              000000FF000000FF000000FF000000FF000000FF000000FF0000000000000000
              0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
              000000000000000000000000000000000000000000000000000000000000FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
            ParentShowHint = False
            ShowHint = True
            OnClick = inportBtnClick
          end
          object XlsInport: TSpeedButton
            Tag = 1
            Left = 4
            Top = 328
            Width = 48
            Height = 19
            Cursor = crHandPoint
            Hint = #20174'EXCEL'#23548#20837
            Caption = #23548#20837
            Flat = True
            Glyph.Data = {
              42020000424D4202000000000000420000002800000010000000100000000100
              1000030000000002000000000000000000000000000000000000007C0000E003
              00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
              1F7C1F7C1F7C1F7C104210421042104210421042104210421042104210421042
              1F7C1F7C1F7C0000000000000000000000000000000000000000000000001042
              10421F7C1F7C0000F07FF07FF07FF07FF07FF07FF07FF07FF07FF07F00001042
              104210421F7C0000F07FF07FF07FF07FF07FF07FF07FF07FF07FF07F00000000
              0000104210420000F07F10421042F07F10421042104210421042F07F0000E003
              0000104210420000F07FF07FF07FF07FF07FF07FF07FF07FF07FF07F0000E003
              0000000000000000F07F1042104210421042F07F104210421042F07F0000E003
              0000087E00000000F07FF07FF07FF07FF07FF07FF07FF07FF07FF07F0000E003
              0000087E0000000000000000000000000000000000000000000000000000E003
              0000087E00001F7C1F7C0000E003E003E003E003E003E003E003E003E003E003
              0000087E00001F7C1F7C00000000000000000000000000000000000000000000
              0000087E00001F7C1F7C1F7C1F7C0000087E087E087E087E087E087E087E087E
              087E087E00001F7C1F7C1F7C1F7C000000000000000000000000000000000000
              0000000000001F7C1F7C1F7C1F7C1F7C1F7C0000FF03FF03FF03FF03FF03FF03
              FF03FF03FF031F7C1F7C1F7C1F7C1F7C1F7C0000000000000000000000000000
              000000000000}
            ParentShowHint = False
            ShowHint = True
            OnClick = XlsInportClick
          end
          object Panel7: TAutoPanel
            Left = 2
            Top = 2
            Width = 51
            Height = 107
            Align = alTop
            BevelInner = bvLowered
            TabOrder = 0
            object YfBtn: TSpeedButton
              Left = 0
              Top = 0
              Width = 49
              Height = 21
              Cursor = crHandPoint
              Hint = #26174#31034#35758#20184#25968#25454
              GroupIndex = 22
              Down = True
              Caption = #35758#20184#25968#25454
              ParentShowHint = False
              ShowHint = True
              OnClick = YfBtnClick
            end
            object BgBtn: TSpeedButton
              Tag = 1
              Left = 0
              Top = 21
              Width = 49
              Height = 21
              Cursor = crHandPoint
              Hint = #26174#31034#25253#20851#25968#25454
              GroupIndex = 22
              Caption = #25253#20851#25968#25454
              ParentShowHint = False
              ShowHint = True
              OnClick = YfBtnClick
            end
            object QtBtn: TSpeedButton
              Tag = 2
              Left = 0
              Top = 42
              Width = 49
              Height = 21
              Cursor = crHandPoint
              Hint = #26174#31034#20854#23427#25968#25454
              GroupIndex = 22
              Caption = #20854#20182#25968#25454
              ParentShowHint = False
              ShowHint = True
              OnClick = YfBtnClick
            end
            object YfZxBtn: TSpeedButton
              Tag = 3
              Left = 0
              Top = 63
              Width = 49
              Height = 21
              Cursor = crHandPoint
              Hint = #26174#31034#35758#20184#35013#31665#25968#25454
              GroupIndex = 22
              Caption = #35758#20184#35013#31665
              ParentShowHint = False
              ShowHint = True
              OnClick = YfBtnClick
            end
            object BgZxBtn: TSpeedButton
              Tag = 4
              Left = 0
              Top = 84
              Width = 49
              Height = 21
              Cursor = crHandPoint
              Hint = #26174#31034#25253#20851#35013#31665#25968#25454
              GroupIndex = 22
              Caption = #25253#20851#35013#31665
              ParentShowHint = False
              ShowHint = True
              OnClick = YfBtnClick
            end
          end
        end
        object GridPnl: TAutoPanel
          Left = 1
          Top = 1
          Width = 960
          Height = 519
          Align = alClient
          BevelInner = bvLowered
          TabOrder = 0
          object SbysGrpBox: TGroupBox
            Left = 2
            Top = 412
            Width = 956
            Height = 105
            Align = alBottom
            Caption = #30003#25253#35201#32032
            TabOrder = 1
            Visible = False
            object SBysBox: TcxDBMemo
              Left = 2
              Top = 14
              Align = alClient
              DataBinding.DataField = #30003#25253#35201#32032
              DataBinding.DataSource = dsBillDetail2
              TabOrder = 0
              Height = 89
              Width = 952
            end
          end
          object cxGrid: TcxGrid
            Left = 2
            Top = 2
            Width = 956
            Height = 410
            Align = alClient
            TabOrder = 0
            object View1: TcxGridDBTableView
              OnKeyDown = View2KeyDown
              NavigatorButtons.ConfirmDelete = False
              NavigatorButtons.Insert.Visible = False
              NavigatorButtons.Delete.Visible = False
              NavigatorButtons.Edit.Visible = False
              NavigatorButtons.Post.Visible = False
              NavigatorButtons.Cancel.Visible = False
              NavigatorButtons.Refresh.Visible = False
              NavigatorButtons.Filter.Visible = False
              DataController.DataSource = dsBillDetail1
              DataController.Summary.DefaultGroupSummaryItems = <>
              DataController.Summary.FooterSummaryItems = <
                item
                  Format = #21512#35745': '#20849'0'#26465#35760#24405'  '
                  Kind = skCount
                  FieldName = #20135#21697#32534#21495
                end
                item
                  Format = ',0'
                  Kind = skSum
                  FieldName = #25968#37327
                  Column = View1SL
                end
                item
                  Format = ',0'
                  Kind = skSum
                  FieldName = #20214#25968
                  Column = View1JS
                end
                item
                  Format = '$,0.000'
                  Kind = skSum
                  FieldName = #37329#39069
                  Column = View1JE
                end
                item
                  Kind = skSum
                  FieldName = #20307#31215
                  Column = View1TJ
                end
                item
                  Kind = skSum
                  FieldName = #21512#35745#27611#37325
                  Column = View1HJMZ
                end
                item
                  Kind = skSum
                  FieldName = #21512#35745#20928#37325
                  Column = View1HJJZ
                end
                item
                  Format = '0.00'
                  Kind = skSum
                  FieldName = #36864#31246#37329#39069
                  Column = View1TSJE
                end
                item
                  Format = '0.00'
                  Kind = skSum
                  FieldName = #25253#20851#37329#39069
                  Column = View1BGJE
                end>
              DataController.Summary.SummaryGroups = <>
              DataController.Summary.OnAfterSummary = GridTVDataControllerSummaryAfterSummary
              OptionsBehavior.FocusCellOnTab = True
              OptionsBehavior.FocusFirstCellOnNewRecord = True
              OptionsBehavior.GoToNextCellOnEnter = True
              OptionsBehavior.NavigatorHints = True
              OptionsBehavior.FocusCellOnCycle = True
              OptionsCustomize.ColumnFiltering = False
              OptionsCustomize.ColumnHidingOnGrouping = False
              OptionsCustomize.ColumnSorting = False
              OptionsCustomize.ColumnsQuickCustomization = True
              OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
              OptionsSelection.MultiSelect = True
              OptionsView.Navigator = True
              OptionsView.NavigatorOffset = 10
              OptionsView.Footer = True
              OptionsView.GroupByBox = False
              OptionsView.Indicator = True
              object View1XH: TcxGridDBColumn
                DataBinding.FieldName = #24207#21495
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                MinWidth = 50
                Options.Editing = False
                Options.Filtering = False
                Options.Focusing = False
                Options.IncSearch = False
                Options.Grouping = False
                Options.HorzSizing = False
                Options.Moving = False
                Options.Sorting = False
                Width = 50
              end
              object View1DDH: TcxGridDBColumn
                Caption = #23458#25143#35746#21333#21495
                DataBinding.FieldName = #35746#21333#21495
                Visible = False
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 92
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1CPBH: TcxGridDBColumn
                DataBinding.FieldName = #20135#21697#32534#21495
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.OnButtonClick = GridTVDBColumn7PropertiesButtonClick
                Properties.OnValidate = GridTVCPBHPropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Options.ShowEditButtons = isebAlways
                Width = 100
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1CPMC: TcxGridDBColumn
                DataBinding.FieldName = #20135#21697#21517#31216
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 117
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1ZWMC: TcxGridDBColumn
                DataBinding.FieldName = #20013#25991#21517#31216
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 152
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1CPGG: TcxGridDBColumn
                DataBinding.FieldName = #20135#21697#35268#26684
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 106
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1Color: TcxGridDBColumn
                DataBinding.FieldName = #39068#33394
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 122
              end
              object View1KHCPBH: TcxGridDBColumn
                DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.OnButtonClick = GridTVDBColumn7PropertiesButtonClick
                Visible = False
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 80
              end
              object View1HGBM: TcxGridDBColumn
                DataBinding.FieldName = #28023#20851#32534#30721
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 100
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1HH: TcxGridDBColumn
                DataBinding.FieldName = #36135#21495
                Visible = False
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 100
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1SL: TcxGridDBColumn
                DataBinding.FieldName = #25968#37327
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVSLPropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 100
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1SLDW: TcxGridDBColumn
                DataBinding.FieldName = #25968#37327#21333#20301
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 80
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1BZFS: TcxGridDBColumn
                DataBinding.FieldName = #21253#35013#26041#24335
                PropertiesClassName = 'TcxComboBoxProperties'
                Visible = False
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 100
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1DXS: TcxGridDBColumn
                DataBinding.FieldName = #21333#31665#25968
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVDXSPropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 80
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1JS: TcxGridDBColumn
                DataBinding.FieldName = #20214#25968
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVJSPropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 100
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1JSDW: TcxGridDBColumn
                DataBinding.FieldName = #20214#25968#21333#20301
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 53
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1XHAO: TcxGridDBColumn
                DataBinding.FieldName = #31665#21495
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 77
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1DJ: TcxGridDBColumn
                DataBinding.FieldName = #21333#20215
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVDBColumn17PropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 81
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1JE: TcxGridDBColumn
                DataBinding.FieldName = #37329#39069
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.DisplayFormat = '$,0.00;-$,0.00'
                Properties.OnValidate = GridTVDBColumn20PropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 80
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1LEN: TcxGridDBColumn
                Caption = #38271'(CM)'
                DataBinding.FieldName = #38271
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVDBColumn25PropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 42
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1WID: TcxGridDBColumn
                Caption = #23485'(CM)'
                DataBinding.FieldName = #23485
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVDBColumn26PropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 44
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1HIGH: TcxGridDBColumn
                Caption = #39640'(CM)'
                DataBinding.FieldName = #39640
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVDBColumn27PropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 37
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1DJTJ: TcxGridDBColumn
                DataBinding.FieldName = #21333#20214#20307#31215
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVDBColumn28PropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 80
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1TJ: TcxGridDBColumn
                DataBinding.FieldName = #20307#31215
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVDBColumn29PropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 82
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1DJMZ: TcxGridDBColumn
                DataBinding.FieldName = #21333#20214#27611#37325
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVDBColumn30PropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 72
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1HJMZ: TcxGridDBColumn
                DataBinding.FieldName = #21512#35745#27611#37325
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVDBColumn31PropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 90
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1DJJZ: TcxGridDBColumn
                DataBinding.FieldName = #21333#20214#20928#37325
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVDBColumn32PropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 66
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1HJJZ: TcxGridDBColumn
                DataBinding.FieldName = #21512#35745#20928#37325
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTVDBColumn33PropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 100
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1GC: TcxGridDBColumn
                Caption = #24037#21378
                DataBinding.FieldName = #21378#23478#21517#31216
                PropertiesClassName = 'TcxButtonEditProperties'
                Properties.Buttons = <
                  item
                    Default = True
                    Kind = bkEllipsis
                  end>
                Properties.OnButtonClick = GridTVGCPropertiesButtonClick
                Properties.OnValidate = GridTVGCPropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 120
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1SPMX: TcxGridDBColumn
                DataBinding.FieldName = #21830#21697#25551#36848
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 100
              end
              object View1CZ: TcxGridDBColumn
                DataBinding.FieldName = #26448#36136
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 100
              end
              object View1Cate: TcxGridDBColumn
                DataBinding.FieldName = #31181#31867
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 100
              end
              object View1PP: TcxGridDBColumn
                DataBinding.FieldName = #21697#29260
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 100
              end
              object View1TSL: TcxGridDBColumn
                DataBinding.FieldName = #36864#31246#29575
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.DisplayFormat = '0%'
                Properties.OnValidate = GridTVTSLPropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 70
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1TSJE: TcxGridDBColumn
                DataBinding.FieldName = #36864#31246#37329#39069
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.DisplayFormat = #65509'0.00;'#65509'-0.00'
                Visible = False
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 70
                OnHeaderClick = View1SLDWHeaderClick
              end
              object GridTBGHH: TcxGridDBColumn
                DataBinding.FieldName = #25253#20851#25442#27719
                PropertiesClassName = 'TcxTextEditProperties'
                Properties.OnValidate = GridTBGHHPropertiesValidate
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 80
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1BGJE: TcxGridDBColumn
                DataBinding.FieldName = #25253#20851#37329#39069
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.DisplayFormat = '$,0.00;$-,0.00'
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 80
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1Memo: TcxGridDBColumn
                DataBinding.FieldName = #22791#27880
                PropertiesClassName = 'TcxBlobEditProperties'
                Properties.BlobEditKind = bekMemo
                Properties.BlobPaintStyle = bpsText
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 120
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1YF: TcxGridDBColumn
                DataBinding.FieldName = #36816#36153
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.DisplayFormat = '0.00;-0.00'
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 80
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1BF: TcxGridDBColumn
                DataBinding.FieldName = #20445#36153
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.DisplayFormat = '0.00;-0.00'
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Width = 80
                OnHeaderClick = View1SLDWHeaderClick
              end
              object View1SLCE: TcxGridDBColumn
                DataBinding.FieldName = #25968#37327#24046#39069
                PropertiesClassName = 'TcxCurrencyEditProperties'
                Properties.DisplayFormat = ',0'
                HeaderAlignmentHorz = taCenter
                HeaderAlignmentVert = vaCenter
                HeaderGlyphAlignmentHorz = taCenter
                Options.Editing = False
                Width = 80
              end
            end
            object Level1: TcxGridLevel
              GridView = View1
            end
          end
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = #38468#21152#20449#24687
      ImageIndex = 2
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object PnlAdd: TAutoPanel
        Left = 0
        Top = 0
        Width = 1017
        Height = 521
        Align = alClient
        BevelInner = bvLowered
        BevelOuter = bvNone
        TabOrder = 0
        object Label5: TLabel
          Left = 8
          Top = 8
          Width = 42
          Height = 12
          Caption = #24635#25968#37327':'
        end
        object Label37: TLabel
          Left = 265
          Top = 8
          Width = 42
          Height = 12
          Caption = #24635#37329#39069':'
        end
        object Label38: TLabel
          Left = 531
          Top = 8
          Width = 42
          Height = 12
          Caption = #24635#20214#25968':'
        end
        object Label39: TLabel
          Left = 8
          Top = 36
          Width = 42
          Height = 12
          Caption = #24635#27611#37325':'
        end
        object Label40: TLabel
          Left = 265
          Top = 36
          Width = 42
          Height = 12
          Caption = #24635#20928#37325':'
        end
        object Label41: TLabel
          Left = 531
          Top = 36
          Width = 42
          Height = 12
          Caption = #24635#20307#31215':'
        end
        object Label42: TLabel
          Left = 758
          Top = 8
          Width = 72
          Height = 12
          Caption = #20013#25991#21253#35013#21333#20301
        end
        object Label43: TLabel
          Left = 758
          Top = 36
          Width = 72
          Height = 12
          Caption = #33521#25991#21253#35013#21333#20301
        end
        object Label51: TLabel
          Left = 16
          Top = 60
          Width = 24
          Height = 12
          Caption = #22791#27880
        end
        object cxDBMemo1: TcxDBMemo
          Left = 55
          Top = 60
          DataBinding.DataField = #22791#27880
          DataBinding.DataSource = dsBill
          Properties.ScrollBars = ssBoth
          TabOrder = 8
          OnDblClick = cxDBMemo1DblClick
          Height = 397
          Width = 949
        end
        object ZSLBox: TcxDBTextEdit
          Tag = 99
          Left = 55
          Top = 4
          DataBinding.DataField = #24635#25968#37327
          DataBinding.DataSource = dsFreight
          Properties.ReadOnly = True
          Style.Color = clBtnFace
          TabOrder = 0
          Width = 169
        end
        object ZJEBox: TcxDBTextEdit
          Tag = 99
          Left = 315
          Top = 4
          DataBinding.DataField = #24635#37329#39069
          DataBinding.DataSource = dsFreight
          Properties.ReadOnly = True
          Style.Color = clBtnFace
          TabOrder = 1
          Width = 169
        end
        object ZJSBox: TcxDBTextEdit
          Tag = 99
          Left = 575
          Top = 4
          DataBinding.DataField = #24635#20214#25968
          DataBinding.DataSource = dsFreight
          Properties.ReadOnly = True
          Style.Color = clBtnFace
          TabOrder = 2
          Width = 169
        end
        object ZMZBox: TcxDBTextEdit
          Tag = 99
          Left = 55
          Top = 34
          DataBinding.DataField = #24635#27611#37325
          DataBinding.DataSource = dsFreight
          Properties.ReadOnly = False
          Style.Color = clWhite
          TabOrder = 4
          Width = 169
        end
        object ZJZBox: TcxDBTextEdit
          Tag = 99
          Left = 315
          Top = 34
          DataBinding.DataField = #24635#20928#37325
          DataBinding.DataSource = dsFreight
          Properties.ReadOnly = False
          Style.Color = clWhite
          TabOrder = 5
          Width = 169
        end
        object ZTJBox: TcxDBTextEdit
          Tag = 99
          Left = 575
          Top = 34
          DataBinding.DataField = #24635#20307#31215
          DataBinding.DataSource = dsFreight
          Properties.ReadOnly = False
          Style.Color = clWhite
          TabOrder = 6
          Width = 169
        end
        object CBoxPackCn: TcxDBComboBox
          Left = 835
          Top = 4
          DataBinding.DataField = #20013#25991#21253#35013#21333#20301
          DataBinding.DataSource = dsBill
          TabOrder = 3
          Width = 169
        end
        object CBoxPackEn: TcxDBComboBox
          Left = 835
          Top = 34
          DataBinding.DataField = #33521#25991#21253#35013#21333#20301
          DataBinding.DataSource = dsBill
          TabOrder = 7
          Width = 169
        end
      end
    end
  end
  object adsBill: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = adsBillAfterOpen
    AfterEdit = adsBillAfterEdit
    OnNewRecord = adsBillNewRecord
    CommandText = 'select * from '#20449#29992#35777#26465#27454
    CommandTimeout = 0
    Parameters = <>
    Left = 208
    Top = 514
  end
  object adsBillDetail1: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = adsBillDetail1AfterOpen
    AfterClose = adsBillDetail1AfterClose
    AfterEdit = adsBillAfterEdit
    BeforePost = adsBillDetail1BeforePost
    AfterDelete = adsBillDetail1AfterDelete
    OnNewRecord = adsBillDetail1NewRecord
    CommandText = 'select top 1 * from '#26126#32454#25968#25454#19968
    CommandTimeout = 0
    Parameters = <>
    Left = 176
    Top = 514
  end
  object adsBillDetail2: TADODataSet
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    AfterEdit = adsBillAfterEdit
    BeforePost = adsBillDetail2BeforePost
    AfterDelete = adsBillDetail1AfterDelete
    OnNewRecord = adsBillDetail1NewRecord
    CommandTimeout = 0
    Parameters = <>
    Left = 272
    Top = 514
  end
  object adsBillDetail3: TADODataSet
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    AfterEdit = adsBillAfterEdit
    BeforePost = adsBillDetail1BeforePost
    AfterDelete = adsBillDetail1AfterDelete
    OnNewRecord = adsBillDetail1NewRecord
    CommandTimeout = 0
    Parameters = <>
    Left = 240
    Top = 514
  end
  object dsBill: TDataSource
    DataSet = adsBill
    Left = 240
    Top = 546
  end
  object dsBillDetail1: TDataSource
    DataSet = adsBillDetail1
    Left = 208
    Top = 546
  end
  object dsBillDetail2: TDataSource
    DataSet = adsBillDetail2
    Left = 304
    Top = 546
  end
  object dsBillDetail3: TDataSource
    DataSet = adsBillDetail3
    Left = 80
    Top = 578
  end
  object adsFreightPort: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = adsBillAfterEdit
    BeforePost = adsFreightPortBeforePost
    OnNewRecord = adsFreightPortNewRecord
    CommandText = 'select * from '#36135#36816#28207#21475#20449#24687
    CommandTimeout = 0
    Parameters = <>
    Left = 144
    Top = 514
  end
  object dsFreightPort: TDataSource
    DataSet = adsFreightPort
    Left = 112
    Top = 578
  end
  object adsFreight: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = adsBillAfterEdit
    BeforePost = adsFreightPortBeforePost
    OnNewRecord = adsFreightPortNewRecord
    CommandText = 'select * from '#32479#35745#36164#26009
    CommandTimeout = 0
    Parameters = <>
    Left = 112
    Top = 514
  end
  object dsFreight: TDataSource
    DataSet = adsFreight
    Left = 16
    Top = 578
  end
  object adqTemp: TADOQuery
    Connection = SvData.ADOC
    Parameters = <>
    Left = 80
    Top = 546
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 144
    Top = 546
  end
  object DataSource1: TDataSource
    DataSet = adqExproduct
    Left = 48
    Top = 578
  end
  object adqExproduct: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    CommandTimeout = 0
    Parameters = <>
    SQL.Strings = (
      'select top 0 '#20135#21697#32534#21495','#20135#21697#21517#31216','#25968#37327' from '#20986#24211#20135#21697)
    Left = 304
    Top = 514
  end
  object adqBGTEMP: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 48
    Top = 546
  end
  object AdqSelect: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    CommandTimeout = 0
    Parameters = <
      item
        Name = 'cpbh'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 20
        Value = Null
      end>
    SQL.Strings = (
      'Select '#20013#25991#21517#31216','#38271','#23485','#39640' from productTable where '#20135#21697#32534#21495'=:cpbh')
    Left = 16
    Top = 546
  end
  object cxPopupMenu: TcxGridPopupMenu
    PopupMenus = <>
    Left = 112
    Top = 546
  end
  object adsBillDetail4: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = adsBillAfterEdit
    AfterDelete = adsBillDetail1AfterDelete
    OnNewRecord = adsBillDetail1NewRecord
    CommandText = 'select * from '#26126#32454#25968#25454#22235
    CommandTimeout = 0
    Parameters = <>
    Left = 80
    Top = 514
  end
  object dsBillDetail4: TDataSource
    DataSet = adsBillDetail4
    Left = 176
    Top = 546
  end
  object adsBillDetail5: TADODataSet
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    AfterEdit = adsBillAfterEdit
    AfterDelete = adsBillDetail1AfterDelete
    OnNewRecord = adsBillDetail1NewRecord
    CommandTimeout = 0
    Parameters = <>
    Left = 48
    Top = 514
  end
  object dsBillDetail5: TDataSource
    DataSet = adsBillDetail5
    Left = 272
    Top = 546
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 144
    Top = 578
    object inportHtMnu: TMenuItem
      Tag = 1
      Caption = #23548#20837#21512#21516#25968#25454'(&I)'
      OnClick = inportHtMnuClick
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object Cut1: TMenuItem
      Action = EditCut1
    end
    object Cut2: TMenuItem
      Action = EditCopy1
    end
    object Paste1: TMenuItem
      Action = EditPaste1
    end
    object Delete1: TMenuItem
      Action = EditDelete1
    end
    object Copy1: TMenuItem
      Caption = '-'
      Hint = 'Copy|Copies the selection and puts it on the Clipboard'
      ImageIndex = 1
      ShortCut = 16451
    end
    object MnuA1: TMenuItem
      Caption = #35774#32622#24517#22635#25968#25454
      object MnuB1: TMenuItem
        Caption = #35774#32622#20449#29992#35777#26465#27454#24517#22635#25968#25454
        OnClick = MnuB1Click
      end
      object MnuB2: TMenuItem
        Caption = #35774#32622#36135#36816#28207#21475#20449#24687#24517#22635#25968#25454
        OnClick = MnuB2Click
      end
      object N2: TMenuItem
        Caption = #26126#32454#25968#25454#24517#22635#23383#27573
        OnClick = N2Click
      end
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object StopBatchMnu: TMenuItem
      Caption = #31105#27490#25209#37327#22797#21046'(&P)'
      OnClick = StopBatchMnuClick
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object saveGridMnu: TMenuItem
      Caption = #20445#23384#24403#21069#34920#26684#26684#24335'(&S)'
      OnClick = saveGridMnuClick
    end
    object LoadGridMnu: TMenuItem
      Caption = #24674#22797#24403#21069#34920#26684#26684#24335'(&L)'
      OnClick = LoadGridMnuClick
    end
    object SetGridMnu: TMenuItem
      Caption = #35774#32622#34920#26684#26684#24335'(&S)'
      OnClick = SetGridMnuClick
    end
  end
  object ActionList1: TActionList
    Left = 16
    Top = 514
    object EditCut1: TEditCut
      Category = 'Edit'
      Caption = #21098#20999'(&X)'
      Hint = 'Cut|Cuts the selection and puts it on the Clipboard'
      ImageIndex = 0
      ShortCut = 16472
    end
    object EditCopy1: TEditCopy
      Category = 'Edit'
      Caption = #22797#21046'(&C)'
      Hint = 'Copy|Copies the selection and puts it on the Clipboard'
      ImageIndex = 1
      ShortCut = 16451
    end
    object EditPaste1: TEditPaste
      Category = 'Edit'
      Caption = #31896#36148'(&P)'
      Hint = 'Paste|Inserts Clipboard contents'
      ImageIndex = 2
      ShortCut = 16470
    end
    object EditSelectAll1: TEditSelectAll
      Category = 'Edit'
      Caption = #20840#36873'(&A)'
      Hint = 'Select All|Selects the entire document'
      ShortCut = 16449
    end
    object EditUndo1: TEditUndo
      Category = 'Edit'
      Caption = #25764#28040'(&U)'
      Hint = 'Undo|Reverts the last action'
      ImageIndex = 3
      ShortCut = 16474
    end
    object EditDelete1: TEditDelete
      Category = 'Edit'
      Caption = #21024#38500'(&D)'
      Hint = 'Delete|Erases the selection'
      ImageIndex = 5
      ShortCut = 46
    end
  end
  object siLangLinked1: TsiLangLinked
    Version = '6.1.0.1'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    UseDefaultLanguage = True
    NumOfLanguages = 2
    LangDispatcher = SvData.siDisp1
    LangDelim = 1
    LangNames.Strings = (
      'CHINESE'
      'ENGLISH')
    Language = 'CHINESE'
    CommonContainer = SvData.siLang1
    ExcludedProperties.Strings = (
      'Category'
      'SecondaryShortCuts'
      'HelpKeyword'
      'InitialDir'
      'HelpKeyword'
      'ActivePage'
      'ImeName'
      'DefaultExt'
      'FileName'
      'FieldName'
      'PickList'
      'DisplayFormat'
      'EditMask'
      'KeyList'
      'LookupDisplayFields'
      'DropDownSpecRow'
      'TableName'
      'DatabaseName'
      'IndexName'
      'MasterFields')
    Left = 176
    Top = 578
    TranslationData = {
      737443617074696F6E730D0A5446726D4D61696E01D2B5CEF1B9DCC0EDCFB5CD
      B3202849434F4DC8EDBCFE2901010D0A546F6F6C6261723101CFB5CDB3B9A4BE
      DFCCF501010D0A426A644C7242746E0101010D0A426A64437842746E0101010D
      0A4E657742696C6C42746E0101010D0A4F70656E42696C6C42746E0101010D0A
      5072696E7442696C6C42746E0101010D0A496E4465706F7442746E0101010D0A
      4E4D485442746E0101010D0A4E4D6A6C515342746E0101010D0A4465706F7453
      656172636842746E0101010D0A546F6F6C626172427574746F6E393731010101
      0D0A5175697442746E01CDCBB3F601010D0A57785A474A4C515342746E010101
      0D0A51445758485442746E0101010D0A546F6F6C626172427574746F6E393733
      0101010D0A546F6F6C626172427574746F6E3937320101010D0A546F6F6C6261
      72427574746F6E3937340101010D0A546F6F6C626172427574746F6E39373501
      01010D0A546F6F6C626172427574746F6E3937360101010D0A57696E646F7754
      696C65486F72697A6F6E74616C3101CBAEC6BDC5C5C1D001010D0A57696E646F
      7754696C65566572746963616C3101B4B9D6B1C5C5C1D001010D0A57696E646F
      774D696E696D697A65416C6C3101D7EED0A1BBAFCBF9D3D001010D0A57696E64
      6F77417272616E67653101C5C5C1D0B4B0CCE501010D0A57696E646F77436C6F
      73653101B9D8B1D5B4B0BFDA2826432901010D0A57696E646F77436173636164
      653101B2E3B5FEC5C5C1D001010D0A426A476C4D6E7501B1A8BCDBB9DCC0ED28
      26462901010D0A4B48584A444D6E7501BFCDBBA7D1AFBCDBB5A528264B290101
      0D0A4743586A644D6E7501B9A4B3A7D1AFBCDBB5A52826462901010D0A476358
      6A51524D6E7501B9A4B3A7D1AFBCDBC8B7C8CF2826512901010D0A473101B9A4
      B3A7D1AFBCDBB2E9D1AF2826472901010D0A426A644C724D6E7501B1A8BCDBB5
      A5C2BCC8EB2826522901010D0A426A6443784D6E7501B1A8BCDBB5A5B2E9D1AF
      2826532901010D0A4347426A4D6E7501B4FDB1A8BCDBC7E5B5A528264A290101
      0D0A53706B476C4D6E7501C9CCC6B7BFE2B9DCC0ED2826432901010D0A47774B
      684D6E7501B9FACDE2BFCDBBA7B9DCC0ED28264C2901010D0A476E4B684D6E75
      01B9FAC4DABFCDBBA7B9DCC0ED28472901010D0A48647A6C4D6E7501BBF5B4FA
      D7CAC1CFB9DCC0ED2826482901010D0A52654C6F67696E4D6E7501D6D8D0C2B5
      C7C2BC2826442901010D0A457869744D6E7501CDCBB3F6CFB5CDB32826582901
      010D0A4874476C4D6E7501BACFCDACB9DCC0ED2826482901010D0A577868744C
      724D6E7501CDE2CFFABACFCDACC2BCC8EB2826522901010D0A5778687451734D
      6E7501CDE2CFFABEADC0EDC9F3C5FA2826512901010D0A5778487444794D6E75
      01CDE2CFFAD7DCBEADC0EDC9F3C5FA2826502901010D0A4E7848744C724D6E75
      01CAD5B9BABACFCDACC2BCC8EB28264E2901010D0A4E78487451734D6E7501CA
      D5B9BABEADC0EDC7A9C9F32826582901010D0A4E7848744A6C53504D6E7501CA
      D5B9BAD7DCBEADC0EDC9F3C5FA2826542901010D0A4D6A68744D6E7501C6E4CB
      FBBACFCDAC28264F2901010D0A503101B6A9B5A5B9DCC0ED2826502901010D0A
      577868744E7868744D6E7501B6A9B5A5D6B4D0D0C7E9BFF62826512901010D0A
      4E333801B4DFBBF5C8D5D6BE2826592901010D0A4348444D6E7501B4DFBBF5B5
      A528CEB4BDBBBBF5C3F7CFB82901010D0A636B6A63747A4D6E7501B2D6BFE2BD
      F8B2D6CDA8D6AA28264A2901010D0A526B644D6E7501B2D6BFE2C8EBBFE2B5A5
      2826522901010D0A467971646D6E7501B1B8CDD7BBF5CDA8D6AAB5A528264629
      01010D0A585A6D6E7501B7A2D4CBBCC6BBAE2826582901010D0A443101CAB5BC
      CAB7A2D4CBC7E5B5A52826442901010D0A593101D1E9BBF5B1A8B8E628265929
      01010D0A423101CDCBBBBBBBF5B5A52826422901010D0A4C6F636B44447A786D
      6E7501CBF8B6A82FBDE2CBF8CAFDBEDD28264C2901010D0A447A476C4D6E7501
      B5A5D6A4B9DCC0ED01010D0A4E6577447A4D6E7501D0C2BDA8B5A5D6A428264E
      2901010D0A4F70656E447A4D6E7501B4F2BFAAB5A5D6A428264F2901010D0A44
      7A4C6F636B4D6E7501B5A5D6A4CBF8B6A828264C2901010D0A4479447A4D6E75
      01B4F2D3A1B5A5D6A42826502901010D0A6267747343654D6E7501B1A8B9D82D
      CDCBCBB0B2EEB6EEB1ED2826452901010D0A4E323101B3F6D4CBCAFDBEDDB9DC
      C0ED28264D2901010D0A546443794D6E7501CCE1B5A5B3F6D4CB282654290101
      0D0A4661784D6E7501B4ABD5E6BCC7C2BC2826462901010D0A596C64446A4D6E
      7501D4A4C2BCB5A5B5C7BCC72826442901010D0A596C6443784D6E7501D4A4C2
      BCB5A5B2E9D1AF2826532901010D0A59704B6A4D6E7501D1F9C6B7BFECBCFE01
      010D0A59704A784C724D6E7501D1F9C6B7CAD5BCC4C2BCC8EB28264C2901010D
      0A59704A7843784D6E7501D1F9C6B7CAD5BCC4B2E9D1AF2826412901010D0A4E
      333001D1F9C6B7CAD5BCC4C7A9C9F32826512901010D0A4B6A4C724D6E7501BF
      ECBCFEC2BCC8EB2826522901010D0A4B6A43784D6E7501BFECBCFEB2E9D1AF28
      26532901010D0A487864476C4D6E7501BACBCFFAB5A501010D0A4A6C4878644D
      6E7501BCC7C2BCB9BAC8EBBACBCFFAB5A52826522901010D0A446A4878644D6E
      7501BACBCFFAB5A5B9DCC0ED28264D2901010D0A43784878644D6E7501B2E9D1
      AFBACBCFFAB5A528264B2901010D0A4E3401D5CACEF1B9DCC0ED01010D0A4B50
      547A3101BFAAC6B1CDA8D6AA28264B2901010D0A4E333201B8B6BFEEC9EAC7EB
      B5A52826422901010D0A597A4A784D6E7501D3AFBFF7BDE1CBE3282659290101
      0D0A66797973626D6E7501B7D1D3C3D4A4CBE3B1ED01010D0A536B4D6E7501CA
      D5BFEEBCC7C2BC2826492901010D0A466B4D6E7501B8B6BFEEBCC7C2BC28264F
      2901010D0A59735A6B43784D6E7501D3A6CAD5D5CABFEEB2E9D1AF2826532901
      010D0A4E333901D3A6B8B6D5CABFEEB2E9D1AF2826462901010D0A596651636D
      6E7501D3A6B8B6D5CABFEED3E0B6EEB3F5CABCBBAF2826492901010D0A587443
      784D6E7501CFB5CDB3B2E9D1AF01010D0A5A6A6C43784D6E7501D7DCBEADC0ED
      B2E9D1AF28264D2901010D0A426D4A6C43784D6E7501B2BFC3C5BEADC0EDB2E9
      D1AF28264A2901010D0A59777943784D6E7501D2B5CEF1D4B1B2E9D1AF282659
      2901010D0A677A6C746A4D6E7501B9A4D7F7C1BFCDB3BCC62826562901010D0A
      44785A784D6E7501B6A9B5A5CAFDC1BFD6B4B2E9D1AFA3A826442901010D0A54
      7872774D6E7501CCE1D0D1C8CECEF1B2E9D1AF2826542901010D0A5379734D6E
      7501CFB5CDB3B9DCC0ED01010D0A477874744D6E7501B9ABCBBECCA7CDB7B1E0
      BCAD2826472901010D0A59687951784D6E7501D3C3BBA7D3EBC8A8CFDEB9DCC0
      ED2826552901010D0A58674D6D4D6E7501D0DEB8C4D3C3BBA7C3DCC2EB282650
      2901010D0A446D6B476C4D6E7501BBF9B4A1B4FAC2EBBFE2B9DCC0ED28264A29
      01010D0A4461696C794D6E7501CFB5CDB3B2D9D7F7C8D5D6BE2826442901010D
      0A4461746152744D6E7501B7D6C5E4CAFDBEDDCAB9D3C3C8CBD4B12826462901
      010D0A48747A664D6E7501BACFCDACD7F7B7CFB9DCC0ED28264D2901010D0A57
      696E4D656E7501B4B0BFDA01010D0A486C704D6E7501B0EFD6FA01010D0A486C
      70436F6E4D6E7501B0EFD6FAD6F7CCE22826482901010D0A5A78576A4D6E7501
      D7D4CAF6CEC4BCFE2826522901010D0A4C6F61644E65774D6E7501C9CFB4ABD0
      C2B0E6B1BE2826552901010D0A5570645270744D6E7501B8FCD0C2D7EED0C2B1
      A8B1ED01010D0A7365744C696E6B547970654D6E7501C9E8D6C3C1ACBDD3C4A3
      CABD28264C2901010D0A4162744D6E7501B9D8D3DA2826412901010D0A526567
      4D6E7501CFB5CDB3D7A2B2E101010D0A4C697374426A4D6E7501CFD4CABEB5C8
      B1A8BCDBC7E5B5A528264C2901010D0A4E333701CBA2D0C2D0C5CFA228265229
      01010D0A51784D6E7501C8A1CFFBCCE1CABED0C5CFA228264D2901010D0A4D79
      496E666F4D6E7501CED2B2BBD0E8D2AAB1A8BCDBCCE1D0D128264E2901010D0A
      517569744D6E7501CDCBB3F62826582901010D0A737448696E74730D0A544672
      6D4D61696E01010D0A496D616765310101010D0A496D616765320101010D0A4E
      6574496D6701C1ACBDD3D6C12049434F4D20B9ABCBBECDF8C2E7BBE1D2E9B7FE
      CEF1C6F701010D0A5374617475734261720101010D0A446F636B393731010101
      0D0A546F6F6C626172310101010D0A426A644C7242746E01B1A8BCDBB5A5C2BC
      C8EB01010D0A426A64437842746E01B1A8BCDBB5A5B2E9D1AF01010D0A4E6577
      42696C6C42746E01D0C2BDA8B5A5D6A4CAFDBEDD01010D0A4F70656E42696C6C
      42746E01B4F2BFAAC0FACAB7B5A5D6A401010D0A546F6F6C6261725365703937
      310101010D0A546F6F6C6261725365703937320101010D0A5072696E7442696C
      6C42746E01B4F2D3A1B5A5D6A401010D0A496E4465706F7442746E01B6A9B5A5
      D6B4D0D0C7E9BFF601010D0A546F6F6C6261725365703937330101010D0A4E4D
      485442746E01B9FAC4DAC3B3D2D7BACFCDAC01010D0A4E4D6A6C515342746E01
      C4DAC3B3BACFCDACD7DCBEADC0EDC7A9C9F301010D0A4465706F745365617263
      6842746E01D7DCBEADC0EDB2E9D1AF01010D0A546F6F6C626172427574746F6E
      39373101D6D8D0C2B5C7C2BCCFB5CDB301010D0A546F6F6C6261725365703937
      360101010D0A546F6F6C6261725365703937370101010D0A5175697442746E01
      B9D8B1D501010D0A57785A474A4C515342746E01CDE2CFFABACFCDACD7DCBEAD
      C0EDC7A9C9F301010D0A51445758485442746E01CDE2CFFABACFCDACC2BCC8EB
      01010D0A546F6F6C626172427574746F6E39373301B3B7CFFBC9CFD2BBB2BDB2
      D9D7F701010D0A546F6F6C6261725365703937340101010D0A546F6F6C626172
      427574746F6E39373201D5B3CCF9D6C1BCF4C7D0B0E501010D0A546F6F6C6261
      72427574746F6E39373401B8B4D6C6D6C1BCF4C7D0B0E501010D0A546F6F6C62
      6172427574746F6E39373501BCF4C7D0D6C1BCF4C7D0B0E501010D0A546F6F6C
      6261725365703937350101010D0A546F6F6C626172427574746F6E3937360101
      010D0A57696E646F7754696C65486F72697A6F6E74616C3101BDABB4B0BFDAB0
      B4CBAEC6BDB7BDCFF2C5C5C1D001010D0A57696E646F7754696C655665727469
      63616C3101BDABB4B0BFDAB0B4B4B9D6B1B7BDCFF2C5C5C1D001010D0A57696E
      646F774D696E696D697A65416C6C3101D7EED0A1BBAFCBF9D3D0B4B0BFDA0101
      0D0A57696E646F77417272616E67653101C6BDC6CCB4B0CCE501010D0A57696E
      646F77436C6F73653101B9D8B1D5B4B0BFDA01010D0A57696E646F7743617363
      6164653101B2E3B5FEC5C5C1D001010D0A426A476C4D6E750101010D0A4B4858
      4A444D6E750101010D0A4743586A644D6E750101010D0A4763586A51524D6E75
      0101010D0A47310101010D0A4E34340101010D0A426A644C724D6E750101010D
      0A426A6443784D6E750101010D0A4E33330101010D0A4347426A4D6E7501B2C9
      B9BAC8CBD4B1B6D4B1A8BCDBB5A5B2FAC6B7B1A8B2C9B9BABCDBBCDB01010D0A
      4E330101010D0A53706B476C4D6E750101010D0A4E350101010D0A47774B684D
      6E750101010D0A476E4B684D6E750101010D0A48647A6C4D6E750101010D0A4E
      31340101010D0A52654C6F67696E4D6E750101010D0A4E370101010D0A457869
      744D6E750101010D0A4874476C4D6E750101010D0A577868744C724D6E750101
      010D0A5778687451734D6E750101010D0A5778487444794D6E750101010D0A4E
      390101010D0A4E7848744C724D6E750101010D0A4E78487451734D6E75010101
      0D0A4E7848744A6C53504D6E750101010D0A4E31350101010D0A4D6A68744D6E
      750101010D0A4E310101010D0A50310101010D0A577868744E7868744D6E7501
      01010D0A4E33380101010D0A4348444D6E750101010D0A4E380101010D0A636B
      6A63747A4D6E750101010D0A526B644D6E750101010D0A467971646D6E750101
      010D0A585A6D6E750101010D0A44310101010D0A59310101010D0A4231010101
      0D0A4E34330101010D0A4C6F636B44447A786D6E750101010D0A447A476C4D6E
      750101010D0A4E6577447A4D6E750101010D0A4F70656E447A4D6E750101010D
      0A447A4C6F636B4D6E750101010D0A4E31370101010D0A4479447A4D6E750101
      010D0A4E31380101010D0A6267747343654D6E750101010D0A4E32310101010D
      0A4E31360101010D0A546443794D6E750101010D0A4E32320101010D0A466178
      4D6E750101010D0A596C64446A4D6E750101010D0A596C6443784D6E75010101
      0D0A59704B6A4D6E750101010D0A59704A784C724D6E750101010D0A59704A78
      43784D6E750101010D0A4E32390101010D0A4E33300101010D0A4E3131010101
      0D0A4B6A4C724D6E750101010D0A4B6A43784D6E750101010D0A487864476C4D
      6E750101010D0A4A6C4878644D6E750101010D0A446A4878644D6E750101010D
      0A43784878644D6E750101010D0A4E340101010D0A4B50547A310101010D0A4E
      34360101010D0A4E33320101010D0A4E33310101010D0A597A4A784D6E750101
      010D0A4E32300101010D0A66797973626D6E750101010D0A4E31390101010D0A
      536B4D6E750101010D0A466B4D6E750101010D0A4E320101010D0A59735A6B43
      784D6E750101010D0A4E33390101010D0A4E34300101010D0A596651636D6E75
      0101010D0A587443784D6E750101010D0A5A6A6C43784D6E750101010D0A426D
      4A6C43784D6E750101010D0A59777943784D6E750101010D0A4E34350101010D
      0A677A6C746A4D6E750101010D0A4E32330101010D0A44785A784D6E75010101
      0D0A4E32340101010D0A547872774D6E750101010D0A5379734D6E750101010D
      0A477874744D6E750101010D0A4E32350101010D0A59687951784D6E75010101
      0D0A58674D6D4D6E750101010D0A4E32360101010D0A446D6B476C4D6E750101
      010D0A4E31320101010D0A4461696C794D6E750101010D0A4E31330101010D0A
      4461746152744D6E7501BDABB1A8BCDBB5A5A1A2CDE2CFFABACFCDACA1A2C4DA
      CFFABACFCDACB5C4CAB9D3C3C8A8CFDEB8B3D3E8C6E4CBFBC8CBD4B101010D0A
      4E34310101010D0A48747A664D6E750101010D0A57696E4D656E750101010D0A
      486C704D6E750101010D0A486C70436F6E4D6E750101010D0A5A78576A4D6E75
      0101010D0A4E32370101010D0A4C6F61644E65774D6E750101010D0A4E323801
      01010D0A5570645270744D6E750101010D0A4E34320101010D0A7365744C696E
      6B547970654D6E750101010D0A4E31300101010D0A4162744D6E750101010D0A
      5265674D6E750101010D0A4C697374426A4D6E750101010D0A4E33360101010D
      0A4E33370101010D0A51784D6E750101010D0A4E33340101010D0A4D79496E66
      6F4D6E750101010D0A4E33350101010D0A517569744D6E750101010D0A434963
      6F6E310101010D0A7374446973706C61794C6162656C730D0A7374466F6E7473
      0D0A5446726D4D61696E01CBCECCE501010D0A53746174757342617201CEA2C8
      EDD1C5BADA01010D0A73744D756C74694C696E65730D0A7374537472696E6773
      0D0A73744F74686572537472696E67730D0A7374436F6C6C656374696F6E730D
      0A5374617475734261722E50616E656C735B305D2E5465787401CCE1CABED0C5
      CFA2A3BA01010D0A5374617475734261722E50616E656C735B315D2E54657874
      01B2BFC3C5C3FBB3C601010D0A5374617475734261722E50616E656C735B325D
      2E5465787401D2B5CEF1D4B1C3FBB3C601010D0A5374617475734261722E5061
      6E656C735B335D2E5465787401CFB5CDB3C8D5C6DA01010D0A53746174757342
      61722E50616E656C735B345D2E5465787401B0E6C8A8B1EAD6BE01010D0A7374
      43686172536574730D0A5446726D4D61696E014742323331325F434841525345
      5401010D0A5374617475734261720144454641554C545F434841525345540101
      0D0A}
  end
end
