object FrmSetCLient: TFrmSetCLient
  Left = 92
  Top = 135
  BorderStyle = bsSingle
  Caption = #35774#32622#23458#25143#26435#38480
  ClientHeight = 348
  ClientWidth = 604
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Vst1: TVirtualStringTree
    Left = 0
    Top = 0
    Width = 235
    Height = 348
    Align = alLeft
    Header.AutoSizeIndex = 0
    Header.DefaultHeight = 17
    Header.Font.Charset = ANSI_CHARSET
    Header.Font.Color = clWindowText
    Header.Font.Height = -12
    Header.Font.Name = #23435#20307
    Header.Font.Style = []
    Header.Options = [hoColumnResize, hoDrag, hoVisible, hoAutoSpring]
    Header.Style = hsXPStyle
    PopupMenu = PopupMenu1
    TabOrder = 0
    TreeOptions.MiscOptions = [toAcceptOLEDrop, toCheckSupport, toFullRepaintOnResize, toInitOnSave, toToggleOnDblClick, toWheelPanning]
    OnChecked = Vst1Checked
    OnGetText = Vst1GetText
    Columns = <
      item
        Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
        Position = 0
        Width = 224
        WideText = #23458#25143#21517#31216
      end>
  end
  object cxSplitter1: TcxSplitter
    Left = 235
    Top = 0
    Width = 8
    Height = 348
    HotZoneClassName = 'TcxMediaPlayer9Style'
    Control = Vst1
  end
  object AutoPanel1: TAutoPanel
    Left = 243
    Top = 0
    Width = 361
    Height = 348
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 2
    ExplicitWidth = 352
    object AutoPanel2: TAutoPanel
      Left = 2
      Top = 2
      Width = 357
      Height = 34
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 0
      ExplicitWidth = 348
      object SaveBtn: TSpeedButton
        Left = 205
        Top = 6
        Width = 65
        Height = 22
        Cursor = crHandPoint
        Caption = #20445#23384
        Enabled = False
        Flat = True
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
          888888000000000000088033000000AA03088033000000AA03088033000000AA
          03088033000000000308803333333333330880330000000033088030BBBBBBBB
          03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
          00088030BBBBBBBB080880000000000000088888888888888888}
        OnClick = SaveBtnClick
      end
      object ExitBtn: TSpeedButton
        Left = 277
        Top = 6
        Width = 65
        Height = 22
        Cursor = crHandPoint
        Caption = #20851#38381
        Flat = True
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
        OnClick = ExitBtnClick
      end
      object Rb1: TRadioButton
        Tag = 1
        Left = 8
        Top = 8
        Width = 57
        Height = 17
        Cursor = crHandPoint
        Caption = #25353#37096#38376
        TabOrder = 0
        OnClick = Rb1Click
      end
      object Rb2: TRadioButton
        Tag = 2
        Left = 66
        Top = 8
        Width = 57
        Height = 17
        Cursor = crHandPoint
        Caption = #25353#29992#25143
        Checked = True
        TabOrder = 1
        TabStop = True
        OnClick = Rb1Click
      end
      object Rb3: TRadioButton
        Tag = 3
        Left = 128
        Top = 8
        Width = 68
        Height = 17
        Caption = #20165#27880#20876#20154
        TabOrder = 2
        OnClick = Rb3Click
      end
    end
    object Vst2: TVirtualStringTree
      Left = 2
      Top = 36
      Width = 357
      Height = 310
      Align = alClient
      Header.AutoSizeIndex = 0
      Header.DefaultHeight = 17
      Header.Font.Charset = ANSI_CHARSET
      Header.Font.Color = clWindowText
      Header.Font.Height = -12
      Header.Font.Name = #23435#20307
      Header.Font.Style = []
      Header.Options = [hoColumnResize, hoDrag, hoVisible, hoAutoSpring]
      Header.Style = hsXPStyle
      PopupMenu = PopupMenu2
      TabOrder = 1
      TreeOptions.MiscOptions = [toAcceptOLEDrop, toCheckSupport, toFullRepaintOnResize, toInitOnSave, toToggleOnDblClick, toWheelPanning]
      OnChecked = Vst2Checked
      OnGetText = Vst2GetText
      ExplicitWidth = 348
      Columns = <
        item
          Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
          Position = 0
          Width = 346
          WideText = #29992#25143#21015#34920
        end>
    end
  end
  object MsgPnl: TAutoPanel
    Left = 184
    Top = 136
    Width = 185
    Height = 41
    BevelInner = bvLowered
    Caption = #27491#22312#21047#26032#29992#25143#26435#38480
    TabOrder = 3
    Visible = False
  end
  object PopupMenu1: TPopupMenu
    Left = 56
    Top = 88
    object SelAllMnu: TMenuItem
      Caption = #20840#36873' '
      ShortCut = 16449
      OnClick = SelAllMnuClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object ClearMnu: TMenuItem
      Caption = #28165#38500#36873#25321
      OnClick = ClearMnuClick
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 408
    Top = 120
    object MenuItem1: TMenuItem
      Caption = #20840#36873' '
      ShortCut = 16449
      OnClick = MenuItem1Click
    end
    object MenuItem2: TMenuItem
      Caption = '-'
    end
    object MenuItem3: TMenuItem
      Caption = #28165#38500#36873#25321
      OnClick = MenuItem3Click
    end
  end
end
