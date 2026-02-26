inherited FrmCKRCKSM: TFrmCKRCKSM
  Caption = #20179#24211#20837#20986#24211#25195#30721
  ClientHeight = 506
  ClientWidth = 878
  OnDestroy = FormDestroy
  OnResize = FormResize
  OnShow = FormShow
  ExplicitWidth = 894
  ExplicitHeight = 545
  PixelsPerInch = 96
  TextHeight = 12
  object PnlMain: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 878
    Height = 506
    Align = alClient
    BevelInner = bvLowered
    PopupMenu = PopupMenu1
    TabOrder = 0
    object LblWarn: TLabel
      Left = 481
      Top = 19
      Width = 385
      Height = 130
      AutoSize = False
      Caption = 
        #25805#20316#26041#27861':  '#20809#26631#32622#20837#31532#19968#20010#26041#26694#13#10#30452#25195':1.'#26080#32447#26538'->1.'#24320#22987#25195#25551'->'#36830#32493#25195#30721#13#10#30424#28857':2.'#30424#28857'->1.'#36827#20837#30424#28857'->'#25195#30721'->'#36755 +
        #20837#31665#25968#13#10#25195#21592#24037#30721',('#30424#28857#36755#20837'0),'#25353'OK'#25110'SCAN'#13#10'('#25110#25353'5'#27425#25968#23383#38190'1,'#28982#21518#25353'OK'#38190')'#13#10#25195#19979#19968#29256#13#10#13#10
      Color = clBtnFace
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #23435#20307
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object GrpInput: TAutoGrpBox
      Left = 8
      Top = 8
      Width = 454
      Height = 193
      Caption = #26465#30721#36755#20837#26694','#35831#23558#20809#26631#32622#20110#26694#20869
      TabOrder = 0
      object BoxTM: TcxMemo
        Left = 2
        Top = 14
        Align = alClient
        TabOrder = 0
        OnEnter = BoxTMEnter
        Height = 177
        Width = 450
      end
    end
    object GrpWait: TAutoGrpBox
      Left = 8
      Top = 207
      Width = 454
      Height = 266
      Caption = #24453#22788#29702#26465#30721
      Enabled = False
      TabOrder = 4
      object BoxTM2: TcxMemo
        Left = 2
        Top = 14
        TabStop = False
        Align = alTop
        Properties.ReadOnly = True
        Properties.ScrollBars = ssVertical
        Style.Color = clBtnFace
        TabOrder = 0
        Height = 99
        Width = 450
      end
      object GrpBill: TAutoGrpBox
        Left = 2
        Top = 113
        Width = 450
        Height = 151
        Align = alClient
        Caption = #24050#29983#25104#30340#20837#20986#24211#21333#25454#21495
        Enabled = False
        TabOrder = 1
        object BoxBill: TcxListBox
          Left = 2
          Top = 14
          Width = 446
          Height = 135
          TabStop = False
          Align = alClient
          ItemHeight = 12
          ReadOnly = True
          Style.Color = clBtnFace
          TabOrder = 0
          OnClick = BoxBillClick
        end
      end
    end
    object LblPrn: TcxLabel
      Left = 483
      Top = 155
      Cursor = crHandPoint
      AutoSize = False
      Caption = #31435#21363#22788#29702#25195#30721
      ParentColor = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Style.BorderStyle = ebs3D
      Style.Color = clBtnFace
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -20
      Style.Font.Name = #23435#20307
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      OnClick = LblPrnClick
      Height = 43
      Width = 184
    end
    object GrpDeal: TAutoGrpBox
      Left = 481
      Top = 206
      Width = 385
      Height = 266
      Caption = #24050#22788#29702#26465#30721
      Enabled = False
      TabOrder = 3
      object BoxTM3: TcxMemo
        Left = 2
        Top = 14
        TabStop = False
        Align = alClient
        ParentFont = False
        Properties.ReadOnly = True
        Properties.ScrollBars = ssVertical
        Style.Color = clBtnFace
        Style.Font.Charset = ANSI_CHARSET
        Style.Font.Color = clBlue
        Style.Font.Height = -19
        Style.Font.Name = #23435#20307
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Height = 250
        Width = 381
      end
    end
    object LblHint: TcxLabel
      Left = 2
      Top = 478
      Cursor = crHandPoint
      Align = alBottom
      AutoSize = False
      Caption = #25552#37266#20449#24687':'
      ParentFont = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.Alignment.Vert = taVCenter
      Style.BorderStyle = ebs3D
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Height = 26
      Width = 874
    end
    object LblType: TcxLabel
      Left = 682
      Top = 155
      Cursor = crHandPoint
      Hint = #28857#20987#27492#22788#20999#25442#25195#30721#27169#24335
      AutoSize = False
      Caption = #20837#24211#25195#30721'('#20999#25442')'
      ParentFont = False
      ParentShowHint = False
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      ShowHint = True
      Style.BorderStyle = ebs3D
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -20
      Style.Font.Name = #23435#20307
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      OnClick = LblTypeClick
      Height = 43
      Width = 184
    end
  end
  object MsgPnl: TAutoPanel [1]
    Left = 528
    Top = 376
    Width = 297
    Height = 58
    Caption = #27491#22312#29983#25104#20837#24211#21333#20013','#35831#31245#20505'...'
    BevelInner = bvLowered
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -12
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Visible = False
  end
  object SCMTimer: TTimer
    Enabled = False
    Interval = 300
    OnTimer = SCMTimerTimer
    Left = 216
    Top = 160
  end
  object RMReport1: TRMReport
    SaveReportOptions.UseRegistry = True
    SaveReportOptions.RegistryPath = 'ReportMachine\ReportSettings\'
    InitialZoom = pzDefault
    ModifyPrepared = False
    PreviewButtons = [pbZoom, pbLoad, pbSave, pbPrint, pbFind, pbPageSetup, pbExit, pbSaveToXLS, pbMailTo]
    Left = 464
    Top = 312
    ReportForm = {2B000000}
  end
  object RMBarCodeObject1: TRMBarCodeObject
    Left = 500
    Top = 308
  end
  object RMDADOComponents1: TRMDADOComponents
    Left = 540
    Top = 308
  end
  object RMDialogControls1: TRMDialogControls
    Left = 580
    Top = 308
  end
  object RMXLSExport1: TRMXLSExport
    ShowDialog = False
    ShowExcel = False
    ShowAfterExport = False
    MultiSheet = False
    Left = 468
    Top = 348
  end
  object RMRTFExport1: TRMRTFExport
    ShowDialog = False
    ExportImageFormat = ifJPG
    Left = 508
    Top = 348
  end
  object RMPDFExport1: TRMPDFExport
    ShowDialog = False
    PixelFormat = pf8bit
    ExportImageFormat = ifJPG
    Left = 540
    Top = 348
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 256
    Top = 264
    object MnuOpenFirst: TMenuItem
      Caption = #25171#24320#31532#19968#20010#21333#25454
      OnClick = MnuOpenFirstClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object mnuOpenLast: TMenuItem
      Caption = #25171#24320#26368#21518#19968#20010#21333#25454
      OnClick = mnuOpenLastClick
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object mnuSeeSmrec: TMenuItem
      Caption = #26597#35810#21382#21490#25195#30721#35760#24405
      OnClick = mnuSeeSmrecClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object MnuAuto: TMenuItem
      Caption = #26412#26426#30331#24405#21518#33258#21160#25171#24320#26412#27169#22359
      OnClick = MnuAutoClick
    end
  end
end
