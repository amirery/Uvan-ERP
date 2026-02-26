object FrmBjdInport: TFrmBjdInport
  Left = 74
  Top = 127
  Caption = #24341#20837#25253#20215#21333
  ClientHeight = 337
  ClientWidth = 636
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object cxSplitter1: TcxSplitter
    Left = 217
    Top = 0
    Width = 8
    Height = 337
    HotZoneClassName = 'TcxMediaPlayer9Style'
    Control = PgtPanel1
  end
  object PgtPanel1: TPgtPanel
    Left = 0
    Top = 0
    Width = 217
    Height = 337
    Performance = kspNoBuffer
    Transparent = False
    Align = alLeft
    AnimateRoll = False
    BevelWidth = 1
    BorderWidth = 3
    ButtonCursor = crDefault
    ButtonKind = pbkRoll
    Color = clBtnFace
    Caption = '['#23458#25143#21517#31216']'
    Rolled = False
    ParentRoll = False
    ShowBevel = True
    ShowButton = False
    ShowCaption = True
    Button1Hint = #25351#23450#23458#25143
    Button1Enabled = True
    Button2Enabled = True
    Button1Show = True
    Button1Glyph.Data = {
      E6000000424DE60000000000000076000000280000000E0000000E0000000100
      0400000000007000000000000000000000001000000010000000000000000000
      BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3300333333333333330033333333333333003300033300033300307F70307F70
      330030F7F030F7F0330030FF7030FF7033003800070700033300330333333303
      3300330303333303030033303333333033003333333333333300333333333333
      33003333333333333300}
    Button2Show = False
    CaptionColor = clBtnFace
    TabOrder = 1
    ExplicitHeight = 348
    NormalHeight = {00000000}
    object Vst: TVirtualStringTree
      Left = 4
      Top = 24
      Width = 209
      Height = 185
      Align = alTop
      Header.AutoSizeIndex = 0
      Header.DefaultHeight = 17
      Header.Font.Charset = DEFAULT_CHARSET
      Header.Font.Color = clWindowText
      Header.Font.Height = -11
      Header.Font.Name = 'MS Sans Serif'
      Header.Font.Style = []
      Header.Options = [hoColumnResize, hoDrag]
      TabOrder = 0
      Columns = <
        item
          Position = 0
          WideText = #25253#20215#21333#21495
        end
        item
          Position = 1
          WideText = #25253#20215#26085#26399
        end
        item
          Position = 2
          WideText = #23458#25143#21517#31216
        end>
    end
  end
end
