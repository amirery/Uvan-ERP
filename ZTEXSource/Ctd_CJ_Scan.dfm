inherited FrmCJScan: TFrmCJScan
  ActiveControl = BoxTM
  BorderStyle = bsDialog
  Caption = #35009#21098#25171#21360#29983#20135#30721
  ClientHeight = 344
  ClientWidth = 500
  Font.Height = -16
  ExplicitWidth = 506
  ExplicitHeight = 373
  PixelsPerInch = 96
  TextHeight = 16
  object Label1: TLabel [0]
    Left = 371
    Top = 202
    Width = 121
    Height = 121
    AutoSize = False
    Caption = #27880#24847':'#25195#30721#21069#35831#23558#26465#30721#25171#21360#26426#35774#32622#20026#40664#35748#25171#21360#26426'.'#13#10#24050#25171#21360#36807#30340#29983#20135#30721#23558#36339#36807','#19981#20250#25171#21360'!'
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -16
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    WordWrap = True
  end
  object AutoGrpBox1: TAutoGrpBox [1]
    Left = 8
    Top = 8
    Width = 329
    Height = 145
    Caption = #26465#30721#36755#20837#26694','#35831#23558#20809#26631#32622#20110#26694#20869
    TabOrder = 0
    object BoxTM: TcxMemo
      Left = 2
      Top = 18
      Align = alClient
      TabOrder = 0
      ExplicitLeft = 3
      Height = 125
      Width = 325
    end
  end
  object LblPrn: TcxLabel [2]
    Left = 371
    Top = 38
    Cursor = crHandPoint
    AutoSize = False
    Caption = #25171#21360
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
    Height = 97
    Width = 121
  end
  object AutoGrpBox2: TAutoGrpBox [3]
    Left = 8
    Top = 181
    Width = 329
    Height = 145
    Caption = #24050#25171#21360#26465#30721#35760#24405
    Enabled = False
    TabOrder = 4
    object BoxTM2: TcxMemo
      Left = 2
      Top = 18
      TabStop = False
      Align = alClient
      Enabled = False
      Style.Color = clBtnFace
      TabOrder = 0
      Height = 125
      Width = 325
    end
  end
  object LblInfo: TcxLabel [4]
    Left = 10
    Top = 155
    AutoSize = False
    Caption = #27491#22312#25171#21360'....'
    ParentFont = False
    Style.BorderStyle = ebsOffice11
    Style.Font.Charset = ANSI_CHARSET
    Style.Font.Color = clMaroon
    Style.Font.Height = -16
    Style.Font.Name = #23435#20307
    Style.Font.Style = []
    Style.IsFontAssigned = True
    Height = 23
    Width = 325
  end
  object ChkPrn: TcxCheckBox [5]
    Left = 341
    Top = 157
    Caption = #25171#21360#21069#36873#25321#25171#21360#26426
    ParentFont = False
    State = cbsChecked
    Style.Font.Charset = ANSI_CHARSET
    Style.Font.Color = clBlue
    Style.Font.Height = -16
    Style.Font.Name = #23435#20307
    Style.Font.Style = [fsUnderline]
    Style.IsFontAssigned = True
    TabOrder = 3
    Width = 151
  end
  inherited ClassTimer: TTimer
    Left = 360
    Top = 248
  end
  object RMReport1: TRMReport
    SaveReportOptions.UseRegistry = True
    SaveReportOptions.RegistryPath = 'ReportMachine\ReportSettings\'
    InitialZoom = pzDefault
    ModifyPrepared = False
    PreviewButtons = [pbZoom, pbLoad, pbSave, pbPrint, pbFind, pbPageSetup, pbExit, pbSaveToXLS, pbMailTo]
    Left = 64
    Top = 224
    ReportForm = {2B000000}
  end
  object RMBarCodeObject1: TRMBarCodeObject
    Left = 100
    Top = 220
  end
  object RMDADOComponents1: TRMDADOComponents
    Left = 140
    Top = 220
  end
  object RMDialogControls1: TRMDialogControls
    Left = 180
    Top = 220
  end
  object RMXLSExport1: TRMXLSExport
    ShowDialog = False
    ShowExcel = False
    ShowAfterExport = False
    MultiSheet = False
    Left = 68
    Top = 260
  end
  object RMRTFExport1: TRMRTFExport
    ShowDialog = False
    ExportImageFormat = ifJPG
    Left = 108
    Top = 260
  end
  object RMPDFExport1: TRMPDFExport
    ShowDialog = False
    PixelFormat = pf8bit
    ExportImageFormat = ifJPG
    Left = 140
    Top = 260
  end
end
