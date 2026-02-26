object FrmDbMemo: TFrmDbMemo
  Left = 126
  Top = 142
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = #32534#36753#22791#27880
  ClientHeight = 340
  ClientWidth = 536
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
  object EditMemo: TcxDBMemo
    Left = 0
    Top = 0
    Align = alClient
    Properties.ScrollBars = ssBoth
    TabOrder = 0
    Height = 306
    Width = 536
  end
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 306
    Width = 536
    Height = 34
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitTop = 314
    object BitBtn1: TBitBtn
      Left = 223
      Top = 5
      Width = 91
      Height = 25
      Caption = #30830#35748'(&O)'
      TabOrder = 0
      Kind = bkOK
    end
  end
end
