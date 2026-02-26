object FrmZProgress: TFrmZProgress
  Left = 115
  Top = 123
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = #27491#22312#22788#29702'...'
  ClientHeight = 64
  ClientWidth = 345
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnDblClick = FormDblClick
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object lblState: TLabel
    Left = 8
    Top = 14
    Width = 30
    Height = 12
    Caption = #36827#24230':'
  end
  object lblProgress: TLabel
    Left = 40
    Top = 13
    Width = 18
    Height = 12
    Caption = '   '
    Transparent = True
  end
  object ProgressBar: TProgressBar
    Left = 8
    Top = 29
    Width = 251
    Height = 16
    Step = 1
    TabOrder = 0
  end
  object BtnCancel: TButton
    Left = 264
    Top = 28
    Width = 72
    Height = 22
    Caption = #21462#28040
    TabOrder = 1
    OnClick = BtnCancelClick
  end
  object Timer: TTimer
    Enabled = False
    Interval = 20
    OnTimer = TimerTimer
    Left = 248
    Top = 65528
  end
end
