inherited FrmSCRKSM: TFrmSCRKSM
  Caption = #29983#20135#20837#24211#25195#30721
  ClientHeight = 501
  ClientWidth = 878
  OnActivate = FormActivate
  OnDestroy = FormDestroy
  OnResize = FormResize
  OnShow = FormShow
  ExplicitWidth = 894
  ExplicitHeight = 540
  PixelsPerInch = 96
  TextHeight = 12
  object PnlMain: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 878
    Height = 501
    Align = alClient
    BevelInner = bvLowered
    PopupMenu = PopupMenu1
    TabOrder = 0
    object LblWarn: TLabel
      Left = 481
      Top = 19
      Width = 385
      Height = 126
      AutoSize = False
      Caption = 
        #25805#20316#26041#27861':  '#20809#26631#32622#20837#31532#19968#20010#26041#26694#13#10#30452#25195':1.'#26080#32447#26538'->1.'#24320#22987#25195#25551'->'#36830#32493#25195#30721#13#10#30424#28857':2.'#30424#28857'->1.'#36827#20837#30424#28857'->'#25195#30721'->'#36755 +
        #20837#31665#25968#13#10#25195#21592#24037#30721',('#30424#28857#36755#20837'0),'#25353'OK'#25110'SCAN'#13#10'('#25110#20808#25353'1'#27425#25968#23383#38190'1,'#28608#27963#25968#23383#36755#20837#28982#21518#36755#20837#13#10#25176#30424#21495#21518#25353'OK'#38190'),'#31995#32479#33258 +
        #21160#25171#21360','#28982#21518#32487#32493'.'#13#10#13#10
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object GrpInput: TAutoGrpBox
      Left = 8
      Top = 8
      Width = 454
      Height = 187
      Caption = #26465#30721#36755#20837#26694','#35831#23558#20809#26631#32622#20110#26694#20869
      TabOrder = 0
      object BoxTM: TcxMemo
        Left = 2
        Top = 14
        Align = alClient
        TabOrder = 0
        OnEnter = BoxTMEnter
        Height = 171
        Width = 450
      end
    end
    object GrpWait: TAutoGrpBox
      Left = 8
      Top = 204
      Width = 454
      Height = 266
      Caption = #24453#22788#29702#26465#30721
      Enabled = False
      TabOrder = 4
      object BoxTM2: TcxMemo
        Left = 2
        Top = 14
        TabStop = False
        Align = alClient
        Properties.ReadOnly = True
        Properties.ScrollBars = ssVertical
        Style.Color = clBtnFace
        TabOrder = 0
        Height = 250
        Width = 450
      end
    end
    object LblPrn: TcxLabel
      Left = 481
      Top = 196
      Cursor = crHandPoint
      AutoSize = False
      Caption = #31435#21363#22788#29702#25195#30721
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Style.BorderStyle = ebs3D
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
      Top = 248
      Width = 385
      Height = 219
      Caption = #24050#22788#29702#26465#30721
      Enabled = False
      TabOrder = 5
      object BoxTM3: TcxMemo
        Left = 2
        Top = 14
        TabStop = False
        Align = alClient
        Properties.ReadOnly = True
        Properties.ScrollBars = ssVertical
        Style.Color = clBtnFace
        TabOrder = 0
        Height = 203
        Width = 381
      end
    end
    object LblHint: TcxLabel
      Left = 2
      Top = 473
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
    object LblSee: TcxLabel
      Left = 682
      Top = 196
      Cursor = crHandPoint
      AutoSize = False
      Caption = #25171#24320#26597#35810#31383#21475
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Style.BorderStyle = ebs3D
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -20
      Style.Font.Name = #23435#20307
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      OnClick = LblSeeClick
      Height = 43
      Width = 184
    end
    object LblAutoPrint: TcxLabel
      Tag = 1
      Left = 483
      Top = 147
      Cursor = crHandPoint
      AutoSize = False
      Caption = #8730'    '#20837#24211#21518#33258#21160#25171#21360#25176#30424#30721#21333
      ParentFont = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.Alignment.Vert = taVCenter
      Style.BorderStyle = ebs3D
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -20
      Style.Font.Name = #23435#20307
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      OnClick = LblAutoPrintClick
      Height = 43
      Width = 383
    end
  end
  object SCMTimer: TTimer
    Enabled = False
    Interval = 300
    OnTimer = SCMTimerTimer
    Left = 192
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
    object MnuDesign: TMenuItem
      Caption = #35774#35745#25171#21360#27169#26495'(&D)'
      OnClick = MnuDesignClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object mnuAuto: TMenuItem
      Caption = #26412#26426#30331#24405#21518#33258#21160#25171#24320#26412#27169#22359
      OnClick = mnuAutoClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object mnuSetisCn: TMenuItem
      Caption = #35774#32622#20837#24211#27169#24335#20026'-'#20013#22269
      Hint = #20013#22269
      OnClick = mnuSetisCnClick
    end
    object mnuSetisKm: TMenuItem
      Caption = #35774#32622#20837#24211#27169#24335#20026'-'#26604#22484#23528
      Hint = #26604#22484#23528
      OnClick = mnuSetisKmClick
    end
  end
end
