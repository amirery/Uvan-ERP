inherited FrmProductNetEdt: TFrmProductNetEdt
  Caption = #32593#36141#20135#21697#32534#36753
  ClientHeight = 625
  ClientWidth = 893
  OnResize = FormResize
  ExplicitWidth = 909
  ExplicitHeight = 664
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 893
    Height = 329
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 14
      Width = 72
      Height = 12
      Caption = #32593#36141#20135#21697#32534#21495
    end
    object Label2: TLabel
      Left = 16
      Top = 63
      Width = 48
      Height = 12
      Caption = #20135#21697#25551#36848
    end
    object Label4: TLabel
      Left = 627
      Top = 14
      Width = 48
      Height = 12
      Caption = #20135#21697#31867#21035
    end
    object Label5: TLabel
      Left = 319
      Top = 14
      Width = 72
      Height = 12
      Caption = #32465#23450#20135#21697#32534#21495
    end
    object Label3: TLabel
      Left = 16
      Top = 88
      Width = 48
      Height = 12
      Caption = #20135#21697#35268#26684
    end
    object Label6: TLabel
      Left = 332
      Top = 88
      Width = 48
      Height = 12
      Caption = #20135#21697#39068#33394
    end
    object Label7: TLabel
      Left = 16
      Top = 207
      Width = 48
      Height = 12
      Caption = #20135#21697#22270#29255
    end
    object Label8: TLabel
      Left = 16
      Top = 231
      Width = 78
      Height = 12
      Caption = #20135#21697#32454#33410#22270#29255'1'
    end
    object Label9: TLabel
      Left = 16
      Top = 255
      Width = 78
      Height = 12
      Caption = #20135#21697#32454#33410#22270#29255'2'
    end
    object Label10: TLabel
      Left = 16
      Top = 280
      Width = 78
      Height = 12
      Caption = #20135#21697#32454#33410#22270#29255'3'
    end
    object Label11: TLabel
      Left = 16
      Top = 304
      Width = 78
      Height = 12
      Caption = #20135#21697#32454#33410#22270#29255'4'
    end
    object Label12: TLabel
      Left = 618
      Top = 88
      Width = 48
      Height = 12
      Caption = #24211#23384#25968#37327
    end
    object Label13: TLabel
      Left = 16
      Top = 39
      Width = 72
      Height = 12
      Caption = #33457#22411#20013#25991#21517#31216
    end
    object Label14: TLabel
      Left = 603
      Top = 39
      Width = 72
      Height = 12
      Caption = #20135#21697#23646#24615#20998#31867
    end
    object Label15: TLabel
      Left = 16
      Top = 112
      Width = 48
      Height = 12
      Caption = #29616#24067#38376#24133
    end
    object Label16: TLabel
      Left = 332
      Top = 112
      Width = 48
      Height = 12
      Caption = #33457#22411#26397#21521
    end
    object Label17: TLabel
      Left = 618
      Top = 112
      Width = 48
      Height = 12
      Caption = #29616#24067#31859#25968
    end
    object Label18: TLabel
      Left = 16
      Top = 136
      Width = 52
      Height = 12
      Caption = #24314#35758#21806#20215
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label19: TLabel
      Left = 332
      Top = 136
      Width = 48
      Height = 12
      Caption = #21333#20214#37325#37327
    end
    object Label20: TLabel
      Left = 16
      Top = 160
      Width = 53
      Height = 12
      Caption = #25104' '#26412' '#20215
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label21: TLabel
      Left = 332
      Top = 160
      Width = 53
      Height = 12
      Caption = #22825' '#29483' '#20215
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label22: TLabel
      Left = 618
      Top = 160
      Width = 53
      Height = 12
      Caption = #20140' '#19996' '#20215
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label23: TLabel
      Left = 618
      Top = 183
      Width = 53
      Height = 12
      Caption = #28120' '#23453' '#20215
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label24: TLabel
      Left = 332
      Top = 183
      Width = 53
      Height = 12
      Caption = #20998' '#38144' '#20215
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label25: TLabel
      Left = 16
      Top = 183
      Width = 55
      Height = 12
      Caption = '1688  '#20215
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BoxNetBH: TcxDBTextEdit
      Left = 104
      Top = 10
      DataBinding.DataField = #32593#36141#20135#21697#32534#21495
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 209
    end
    object BoxCPDesp: TcxDBTextEdit
      Left = 104
      Top = 59
      DataBinding.DataField = #20135#21697#25551#36848
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 784
    end
    object BoxHxPicLx: TcxDBComboBox
      Left = 679
      Top = 7
      DataBinding.DataField = #20135#21697#31867#21035
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 209
    end
    object BoxCPBH: TcxDBButtonEdit
      Left = 391
      Top = 10
      DataBinding.DataField = #32465#23450#20135#21697#32534#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxCPBHPropertiesButtonClick
      TabOrder = 3
      Width = 209
    end
    object BoxCPGG: TcxDBTextEdit
      Left = 104
      Top = 84
      DataBinding.DataField = #20135#21697#35268#26684
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 209
    end
    object BoxColor: TcxDBTextEdit
      Left = 391
      Top = 84
      DataBinding.DataField = #20135#21697#39068#33394
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 209
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 104
      Top = 203
      DataBinding.DataField = #20135#21697#22270#29255
      DataBinding.DataSource = dsMain
      Properties.OnEditValueChanged = cxDBTextEdit1PropertiesEditValueChanged
      Properties.OnValidate = cxDBTextEdit1PropertiesValidate
      TabOrder = 6
      OnKeyDown = cxDBTextEdit1KeyDown
      Width = 784
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 104
      Top = 228
      DataBinding.DataField = #20135#21697#32454#33410#22270#29255'1'
      DataBinding.DataSource = dsMain
      Properties.OnValidate = cxDBTextEdit1PropertiesValidate
      TabOrder = 7
      Width = 784
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 104
      Top = 252
      DataBinding.DataField = #20135#21697#32454#33410#22270#29255'2'
      DataBinding.DataSource = dsMain
      TabOrder = 8
      Width = 784
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 104
      Top = 277
      DataBinding.DataField = #20135#21697#32454#33410#22270#29255'3'
      DataBinding.DataSource = dsMain
      TabOrder = 9
      Width = 784
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 104
      Top = 301
      DataBinding.DataField = #20135#21697#32454#33410#22270#29255'4'
      DataBinding.DataSource = dsMain
      TabOrder = 10
      Width = 784
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 679
      Top = 84
      DataBinding.DataField = #24211#23384#25968#37327
      DataBinding.DataSource = dsMain
      Properties.ReadOnly = True
      Style.Color = clMoneyGreen
      TabOrder = 11
      Width = 209
    end
    object cxDBTextEdit7: TcxDBTextEdit
      Left = 104
      Top = 35
      DataBinding.DataField = #33457#22411#20013#25991#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 12
      Width = 493
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 679
      Top = 32
      DataBinding.DataField = #20135#21697#23646#24615#20998#31867
      DataBinding.DataSource = dsMain
      TabOrder = 13
      Width = 209
    end
    object cxDBTextEdit9: TcxDBTextEdit
      Left = 104
      Top = 108
      DataBinding.DataField = #29616#24067#38376#24133
      DataBinding.DataSource = dsMain
      TabOrder = 14
      Width = 209
    end
    object cxDBTextEdit10: TcxDBTextEdit
      Left = 391
      Top = 108
      DataBinding.DataField = #33457#22411#26397#21521
      DataBinding.DataSource = dsMain
      TabOrder = 15
      Width = 209
    end
    object cxDBTextEdit11: TcxDBTextEdit
      Left = 676
      Top = 108
      DataBinding.DataField = #29616#24067#31859#25968
      DataBinding.DataSource = dsMain
      TabOrder = 16
      Width = 209
    end
    object cxDBTextEdit12: TcxDBTextEdit
      Left = 104
      Top = 132
      DataBinding.DataField = #24314#35758#21806#20215
      DataBinding.DataSource = dsMain
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 17
      Width = 209
    end
    object cxDBTextEdit13: TcxDBTextEdit
      Left = 391
      Top = 132
      DataBinding.DataField = #21333#20214#37325#37327
      DataBinding.DataSource = dsMain
      TabOrder = 18
      Width = 209
    end
    object cxDBTextEdit14: TcxDBTextEdit
      Left = 104
      Top = 156
      DataBinding.DataField = #25104#26412#20215
      DataBinding.DataSource = dsMain
      TabOrder = 19
      Width = 209
    end
    object cxDBTextEdit15: TcxDBTextEdit
      Left = 391
      Top = 156
      DataBinding.DataField = #22825#29483#20215
      DataBinding.DataSource = dsMain
      TabOrder = 20
      Width = 209
    end
    object cxDBTextEdit16: TcxDBTextEdit
      Left = 676
      Top = 156
      DataBinding.DataField = #20140#19996#20215
      DataBinding.DataSource = dsMain
      TabOrder = 21
      Width = 209
    end
    object cxDBTextEdit17: TcxDBTextEdit
      Left = 104
      Top = 179
      DataBinding.DataField = 'A1688'#20215
      DataBinding.DataSource = dsMain
      TabOrder = 22
      Width = 209
    end
    object cxDBTextEdit18: TcxDBTextEdit
      Left = 676
      Top = 179
      DataBinding.DataField = #28120#23453#20215
      DataBinding.DataSource = dsMain
      TabOrder = 23
      Width = 209
    end
    object cxDBTextEdit19: TcxDBTextEdit
      Left = 391
      Top = 179
      DataBinding.DataField = #20998#38144#20215
      DataBinding.DataSource = dsMain
      TabOrder = 24
      Width = 209
    end
  end
  object PnlBtm: TAutoPanel [1]
    Left = 0
    Top = 587
    Width = 893
    Height = 38
    Align = alBottom
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 2
    object SaveBtn: TBitBtn
      Left = 281
      Top = 6
      Width = 91
      Height = 25
      Cursor = crHandPoint
      Caption = #20445#23384'(&S)'
      Enabled = False
      TabOrder = 0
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
      Tag = 99
      Left = 510
      Top = 6
      Width = 91
      Height = 25
      Cursor = crHandPoint
      Caption = #20851#38381'(&X)'
      TabOrder = 1
      OnClick = ExitBtnClick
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
  end
  object cxPage1: TcxPageControl [2]
    Left = 0
    Top = 329
    Width = 893
    Height = 258
    ActivePage = cxTabSheet1
    Align = alClient
    Style = 9
    TabOrder = 1
    OnChange = cxPage1Change
    ExplicitTop = 281
    ExplicitHeight = 306
    ClientRectBottom = 258
    ClientRectRight = 893
    ClientRectTop = 19
    object cxTabSheet1: TcxTabSheet
      Caption = #20135#21697#22270#29255
      ImageIndex = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 287
      object cxImage0: TcxImage
        Left = 0
        Top = 0
        Align = alClient
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        TabOrder = 0
        Height = 239
        Width = 893
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = #20135#21697#32454#33410#22270#29255'1'
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 287
      object cxImage1: TcxImage
        Left = 0
        Top = 0
        Align = alClient
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        TabOrder = 0
        Height = 239
        Width = 893
      end
    end
    object cxTabSheet3: TcxTabSheet
      Caption = #20135#21697#32454#33410#22270#29255'2'
      ImageIndex = 2
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 287
      object cxImage2: TcxImage
        Left = 0
        Top = 0
        Align = alClient
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        TabOrder = 0
        Height = 239
        Width = 893
      end
    end
    object cxTabSheet4: TcxTabSheet
      Caption = #20135#21697#32454#33410#22270#29255'3'
      ImageIndex = 3
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 287
      object cxImage3: TcxImage
        Left = 0
        Top = 0
        Align = alClient
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        TabOrder = 0
        Height = 239
        Width = 893
      end
    end
    object cxTabSheet5: TcxTabSheet
      Caption = #20135#21697#32454#33410#22270#29255'4'
      ImageIndex = 4
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 287
      object cxImage4: TcxImage
        Left = 0
        Top = 0
        Align = alClient
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        TabOrder = 0
        Height = 239
        Width = 893
      end
    end
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsMainAfterOpen
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    Parameters = <>
    SQL.Strings = (
      'Select * From '#20135#21697#34920#32593#36141#34920' Where ID=0')
    Left = 560
    Top = 120
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 616
    Top = 120
  end
  object OpenTimer: TTimer
    Interval = 200
    OnTimer = OpenTimerTimer
    Left = 440
    Top = 128
  end
end
