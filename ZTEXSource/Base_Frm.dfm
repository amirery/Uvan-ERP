object FrmBase: TFrmBase
  Left = 0
  Top = 0
  Caption = #22522#30784#31383#21475
  ClientHeight = 351
  ClientWidth = 640
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyUp = FormKeyUp
  PixelsPerInch = 96
  TextHeight = 12
  object ClassTimer: TTimer
    Interval = 200
    OnTimer = ClassTimerTimer
    Left = 120
    Top = 160
  end
end
