object FrmScanMain: TFrmScanMain
  Tag = 10
  Left = 0
  Top = 0
  Caption = #25195#30721#24037#20316#31449
  ClientHeight = 651
  ClientWidth = 1150
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  Menu = TntMainMenu1
  OldCreateOrder = False
  WindowState = wsMaximized
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object MsgPnl: TAutoPanel
    Left = 240
    Top = 78
    Width = 689
    Height = 350
    Caption = '33'
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -373
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
  object sBar: TStatusBar
    Left = 0
    Top = 632
    Width = 1150
    Height = 19
    Panels = <
      item
        Alignment = taCenter
        Bevel = pbRaised
        Text = #25968#25454#24211
        Width = 50
      end
      item
        Alignment = taCenter
        Text = '000.000.000.000:00000000'
        Width = 220
      end
      item
        Alignment = taCenter
        Text = #26368#26032#25195#30721#26538#21495
        Width = 80
      end
      item
        Alignment = taCenter
        Text = '---'
        Width = 50
      end
      item
        Alignment = taCenter
        Text = #25195#30721#26102#38388
        Width = 55
      end
      item
        Alignment = taCenter
        Text = '--:--:--'
        Width = 60
      end
      item
        Alignment = taCenter
        Text = #21592#24037#30721
        Width = 110
      end
      item
        Alignment = taCenter
        Text = #21592#24037#22995#21517
        Width = 110
      end
      item
        Alignment = taCenter
        Text = #24037#24207
        Width = 90
      end
      item
        Alignment = taCenter
        Text = #21542
        Width = 30
      end
      item
        Alignment = taCenter
        Text = #29256#26412#21495':000'
        Width = 150
      end
      item
        Width = 50
      end>
  end
  object GrpHistory: TTntGroupBox
    Left = 0
    Top = 0
    Width = 497
    Height = 632
    Align = alLeft
    Caption = #20170#26085#25195#30721' 0 '#27425
    TabOrder = 0
    object Bevel1: TBevel
      Left = 2
      Top = 15
      Width = 11
      Height = 551
      Align = alLeft
      Shape = bsFrame
      ExplicitTop = 19
      ExplicitHeight = 495
    end
    object PnlDYRB: TTntPanel
      Left = 2
      Top = 566
      Width = 493
      Height = 64
      Cursor = crHandPoint
      Align = alBottom
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Caption = #25171#21360#26085#25253
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -16
      Font.Name = 'Khmer UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = PnlDYRBClick
    end
    object ValueList1: TValueListEditor
      Left = 13
      Top = 15
      Width = 482
      Height = 551
      Align = alClient
      Enabled = False
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goColSizing, goRowSelect, goThumbTracking]
      Strings.Strings = (
        'A=1')
      TabOrder = 0
      TitleCaptions.Strings = (
        'No'
        'QRcode')
      ExplicitLeft = 12
      ExplicitTop = 9
      ColWidths = (
        43
        433)
    end
  end
  object PnlQR: TAutoPanel
    Left = 497
    Top = 0
    Width = 653
    Height = 632
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    object PnlEMPinfo: TAutoPanel
      Left = 6
      Top = 4
      Width = 638
      Height = 68
      BevelInner = bvRaised
      TabOrder = 0
      object cxLbEmpMC: TTntPanel
        Left = 4
        Top = 11
        Width = 114
        Height = 45
        Caption = #24403#21069#21592#24037':'
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
      end
      object cxEmpMC: TTntPanel
        Left = 124
        Top = 11
        Width = 194
        Height = 45
        Caption = #39038#24179#23077','#20940#28023#33452
        Color = 10930928
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 1
      end
      object cxLbEmpGX: TTntPanel
        Left = 340
        Top = 11
        Width = 114
        Height = 45
        Caption = #24403#21069#24037#24207':'
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 2
      end
      object cxEmpGX: TTntPanel
        Left = 460
        Top = 11
        Width = 170
        Height = 45
        Caption = #26816#39564
        Color = 10930928
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 3
      end
    end
    object PnlSCMinfo: TAutoPanel
      Left = 6
      Top = 121
      Width = 638
      Height = 307
      BevelInner = bvRaised
      TabOrder = 2
      object cxLbSCM1: TTntPanel
        Left = 4
        Top = 6
        Width = 114
        Height = 45
        Caption = #29983#20135#30721':'
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
      end
      object cxSCM: TTntPanel
        Left = 124
        Top = 6
        Width = 194
        Height = 45
        Caption = '6925111589579 - 2'
        Color = clMoneyGreen
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 1
      end
      object cxLbSCM2: TTntPanel
        Left = 340
        Top = 6
        Width = 114
        Height = 45
        Caption = #35746#21333#21495':'
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 2
      end
      object cxDDH: TTntPanel
        Left = 460
        Top = 6
        Width = 170
        Height = 45
        Caption = '16580'
        Color = clMoneyGreen
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 3
      end
      object cxLbSCM3: TTntPanel
        Left = 4
        Top = 68
        Width = 114
        Height = 45
        Caption = #21697'  '#21517':'
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 4
      end
      object cxPM: TTntPanel
        Left = 124
        Top = 68
        Width = 506
        Height = 45
        Caption = #21452#23618#24179#32455#27874#32441#40657#33394'PP'#29615'71*74-S6621-101-71*74'
        Color = clMoneyGreen
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 5
      end
      object cxLbSCM4: TTntPanel
        Left = 4
        Top = 130
        Width = 114
        Height = 45
        Caption = #35268'  '#26684':'
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 6
      end
      object cxGG: TTntPanel
        Left = 124
        Top = 130
        Width = 194
        Height = 45
        Caption = '70*54'
        Color = clMoneyGreen
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 7
      end
      object cxLbSCM5: TTntPanel
        Left = 340
        Top = 130
        Width = 114
        Height = 45
        Caption = #35746#21333#25968#37327':'
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 8
      end
      object cxDDSL: TTntPanel
        Left = 460
        Top = 130
        Width = 170
        Height = 45
        Caption = '150'
        Color = clMoneyGreen
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 9
      end
      object cxLbSCM6: TTntPanel
        Left = 4
        Top = 191
        Width = 114
        Height = 45
        Caption = #26412#21253#25968#37327':'
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 10
      end
      object cxBBSL: TTntPanel
        Left = 124
        Top = 191
        Width = 194
        Height = 45
        Caption = '30'
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 11
      end
      object cxBtnEdt: TTntPanel
        Left = 340
        Top = 191
        Width = 290
        Height = 45
        Cursor = crHandPoint
        Caption = '<- '#28857#27492#20462#25913#25968#37327
        Font.Charset = ANSI_CHARSET
        Font.Color = clMaroon
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 12
      end
      object TntPanel1: TTntPanel
        Left = 4
        Top = 253
        Width = 114
        Height = 45
        Caption = #24050#25195#24037#24207':'
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 13
      end
      object cxYSGX: TTntPanel
        Left = 124
        Top = 253
        Width = 506
        Height = 45
        BevelInner = bvLowered
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Khmer UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 14
      end
    end
    object PnlBarcode: TAutoPanel
      Left = 6
      Top = 498
      Width = 638
      Height = 71
      BevelInner = bvRaised
      TabOrder = 4
      OnDblClick = PnlBarcodeDblClick
      object ImgBarHead: TImage
        Left = 9
        Top = 21
        Width = 34
        Height = 21
        AutoSize = True
        Picture.Data = {
          0A544A504547496D61676551020000FFD8FFE000104A46494600010100000100
          010000FFDB004300080606070605080707070909080A0C140D0C0B0B0C191213
          0F141D1A1F1E1D1A1C1C20242E2720222C231C1C2837292C30313434341F2739
          3D38323C2E333432FFDB0043010909090C0B0C180D0D1832211C213232323232
          3232323232323232323232323232323232323232323232323232323232323232
          32323232323232323232323232FFC00011080015002203012200021101031101
          FFC4001800010101010100000000000000000000000006070502FFC400321000
          010303030105040B000000000000000102030400051106122113071431324171
          74B2B31534353742435173759193FFC400140101000000000000000000000000
          00000000FFC40014110100000000000000000000000000000000FFDA000C0301
          0002110311003F00D66FD3252AE4FC644F930A2C38066BCA8A94175DE5402415
          A4800042BD32491C800E6457ABE236E6C37AD4F9DCC278EEBF9A5613F83D3A67
          3ED154D7EFB52FDFC01F89DAC824FD68FEE5B7E29141716AD5F0EEC1E2CDEB53
          A3A4D970EFEEBC8DA55E88FD0575A05E1F76D62F506F17579B66432DB91A7A58
          29712B71283E4402080AC820F88E722B30D15E4B87BA2BE4AEAE34E7DDFCAF7B
          8BF39141AB5294A085ED06E834BB7F4E2A326633219EE122229451BD24920858
          CEDC6540F07391E18A836BB6882CB28691A3638421294A73281384F9792DE4E3
          9FEE94A0F68EDB61B59E9E8E8C8C8C1DB240C8FF003AE9E9CD70D6B8BBA6C71E
          CCDDADB7DD6E43EE25EEA6E0D10ADA06D484E76819F6F19A528360A52941FFD9}
        Stretch = True
        OnClick = ImgBarHeadClick
      end
      object ImgBackDel: TImage
        Left = 588
        Top = 21
        Width = 43
        Height = 21
        Cursor = crHandPoint
        AutoSize = True
        Picture.Data = {
          0A544A504547496D616765FE020000FFD8FFE000104A46494600010100000100
          010000FFDB004300080606070605080707070909080A0C140D0C0B0B0C191213
          0F141D1A1F1E1D1A1C1C20242E2720222C231C1C2837292C30313434341F2739
          3D38323C2E333432FFDB0043010909090C0B0C180D0D1832211C213232323232
          3232323232323232323232323232323232323232323232323232323232323232
          32323232323232323232323232FFC00011080015002B03012200021101031101
          FFC4001A000003010003000000000000000000000000040503010607FFC40039
          1000010302030502090D00000000000000010203040511000621121322314114
          5107152332366173C1D41624344255567176929395B3B4FFC400150101010000
          0000000000000000000000000001FFC400161101010100000000000000000000
          000000000131FFDA000C03010002110311003F00F6AADD68525A65B659ED5509
          4BDDC58A17B25C573249B1D94246AA558D877920147C619BBEC3A27F2EEFC361
          4800C3CE950455B8A7CB178120F98A8C9B5DA40FAAA49D5439AAE15CB44A99AA
          9F5A99556D597B7D1652639126517361B75AB9B349B83E52F72176E0BEB7DAB1
          0A68AED763D5A9912A748A734C4F7D51C3B1AA2B75485065C76FB2A65008F264
          73EB89556ABE629D06730ED32145444B2A4BB1EBC5A5B0000BE2506B846CD8EB
          D0E1952196DCC928622BD15A4CF504B0F0E36FE6527456A6E7BCDCDF9DCE2655
          7E89E13FD88FF123160CE98CE6485566D4DC65CA7D2D6F447919996EA54855D2
          14525AD4771EFC5D8D5ECD536337262E5EA5BCC382E871BAC5D2A1EA3BAC674B
          F4E99FCBECFF006AB0DF83DF4068DEC3DE70A8AD57A447ACC2ECD214E36A4AC3
          8D3CD101C65C1C968241B11F810412082091899F266A3F7C6BBFB50BE1F060C4
          572C6567535383365E61AACFEC4EA9E6999098C946D96D6DDCEED94A8F0B8AEB
          8EB6F4964E6ACE947931D4EB1392C6F0A5CD8212A8E1040D0F44DEFEBC183161
          544D5624194BAAB70165F6A188C017F4DDA49501E6F3BF5C50C808D8C8343D6F
          B5110BFD5AFBF060C2E247FFD9}
        Stretch = True
        OnClick = ImgBackDelClick
      end
      object BoxBarcode: TTntEdit
        Left = 49
        Top = 7
        Width = 533
        Height = 54
        AutoSize = False
        Font.Charset = GB2312_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial Narrow'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnKeyDown = BoxBarcodeKeyDown
        OnKeyPress = BoxBarcodeKeyPress
      end
    end
    object PnlInfo: TTntPanel
      Left = 6
      Top = 434
      Width = 638
      Height = 54
      Caption = #29366#24577':'#31561#24453#25195#30721#20013'...'
      Font.Charset = ANSI_CHARSET
      Font.Color = clGreen
      Font.Height = -19
      Font.Name = 'Khmer UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object PnlResult: TTntPanel
      Left = 6
      Top = 570
      Width = 638
      Height = 56
      Font.Charset = ANSI_CHARSET
      Font.Color = clGreen
      Font.Height = -19
      Font.Name = 'Khmer UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object cxSMTJ: TTntPanel
      Left = 6
      Top = 78
      Width = 638
      Height = 42
      Caption = #39038#24179#23077','#20940#28023#33452', '#20170#26085#25195#30721#25968':  0'#26465'/0'#21253
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -24
      Font.Name = 'Khmer UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 64
    Top = 160
  end
  object RMReport1: TRMReport
    SaveReportOptions.UseRegistry = True
    SaveReportOptions.RegistryPath = 'ReportMachine\ReportSettings\'
    InitialZoom = pzDefault
    ModifyPrepared = False
    PreviewButtons = [pbZoom, pbLoad, pbSave, pbPrint, pbFind, pbPageSetup, pbExit, pbSaveToXLS, pbMailTo]
    Left = 40
    Top = 208
    ReportForm = {2B000000}
  end
  object RMDesigner1: TRMDesigner
    HelpFile = 'rmuser.hlp'
    DesignerRestrictions = []
    Left = 80
    Top = 208
  end
  object RMDBDataSet1: TRMDBDataSet
    Left = 120
    Top = 208
  end
  object RMDADOComponents1: TRMDADOComponents
    Left = 160
    Top = 208
  end
  object TntMainMenu1: TTntMainMenu
    Left = 136
    Top = 32
  end
  object FocusTimer1: TTimer
    Interval = 400
    OnTimer = FocusTimer1Timer
    Left = 72
    Top = 272
  end
end
