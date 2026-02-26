object frmWarnkptzdh: TfrmWarnkptzdh
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #30830#35748#24320#31080#36890#30693#21333#26377#26080
  ClientHeight = 155
  ClientWidth = 357
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 12
  object grp1: TGroupBox
    Left = 8
    Top = 5
    Width = 341
    Height = 105
    Caption = #30830#35748#24320#31080#36890#30693#21333#21495
    TabOrder = 0
    object lbl1: TLabel
      Left = 8
      Top = 19
      Width = 318
      Height = 84
      Caption = 
        '    '#24744#27809#26377#36755#20837#24320#31080#36890#30693#21333#21495','#35831#30830#35748#24403#21069#21333#25454#26159#21542#26377#24320#31080#36890#13#10#30693#21333#21495','#22914#26524#26377','#35831#22312#23545#24212#26694#20013#36755#20837','#22914#26524#27809#26377','#35831#36873#25321'<'#26080#24320#31080#13#10#36890#30693 +
        '>'#36873#39033','#31995#32479#23558#19981#20877#35201#27714#24405#20837#24320#31080#36890#30693#21333#21495#12290#13#10#35831#36873#25321':'#13#10'    1.'#26377#24320#31080#36890#30693#21333#21495'('#24536#35760#24405#20837#20102')'#13#10'    2.'#26080#24320#31080#36890#30693#21333#21495'(' +
        #22914#25903#20184#36816#36153')'#13#10
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
  end
  object btn1: TBitBtn
    Left = 16
    Top = 122
    Width = 89
    Height = 25
    Caption = '&1.'#26377#36890#30693#21333#21495
    Default = True
    ModalResult = 6
    TabOrder = 1
  end
  object btn2: TBitBtn
    Left = 131
    Top = 122
    Width = 89
    Height = 25
    Caption = '&2.'#26080#36890#30693#21333#21495
    ModalResult = 7
    TabOrder = 2
  end
  object btn3: TBitBtn
    Left = 245
    Top = 122
    Width = 89
    Height = 25
    Cancel = True
    Caption = '&3.'#21462#28040#24405#20837
    ModalResult = 2
    TabOrder = 3
  end
end
