object FrmModiExpSort: TFrmModiExpSort
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #35745#31639#20844#24335#25490#24207'-'#12304#12305
  ClientHeight = 378
  ClientWidth = 629
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object PnlLeft: TAutoPanel
    Left = 0
    Top = 0
    Width = 185
    Height = 378
    Align = alLeft
    BevelInner = bvLowered
    TabOrder = 0
    ExplicitLeft = 32
    ExplicitTop = 32
    ExplicitHeight = 41
    object AutoPanel1: TAutoPanel
      Left = 2
      Top = 2
      Width = 181
      Height = 31
      Align = alTop
      Alignment = taLeftJustify
      BevelInner = bvLowered
      Caption = #34920#36798#24335#21015#34920
      TabOrder = 0
    end
    object cxListBox1: TcxListBox
      Left = 2
      Top = 33
      Width = 181
      Height = 343
      Align = alClient
      ItemHeight = 13
      TabOrder = 1
      OnClick = cxListBox1Click
    end
  end
  object PnlTool: TAutoPanel
    Left = 185
    Top = 0
    Width = 40
    Height = 378
    Align = alLeft
    BevelInner = bvLowered
    TabOrder = 1
    object BtnUp: TSpeedButton
      Left = 9
      Top = 72
      Width = 23
      Height = 22
      Cursor = crHandPoint
      Hint = #21521#19978#31227#21160
      Glyph.Data = {
        DE000000424DDE0000000000000076000000280000000D0000000D0000000100
        0400000000006800000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7000777777777777700077770000077770007777066607777000777706660777
        7000777706660777700070000666000070007706666666077000777066666077
        7000777706660777700077777060777770007777770777777000777777777777
        7000}
      ParentShowHint = False
      ShowHint = True
      OnClick = BtnUpClick
    end
    object BtnDn: TSpeedButton
      Left = 9
      Top = 112
      Width = 23
      Height = 22
      Cursor = crHandPoint
      Hint = #21521#19979#31227#21160
      Glyph.Data = {
        DE000000424DDE0000000000000076000000280000000D0000000D0000000100
        0400000000006800000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7000777777777777700077777707777770007777706077777000777706660777
        7000777066666077700077066666660770007000066600007000777706660777
        7000777706660777700077770666077770007777000007777000777777777777
        7000}
      ParentShowHint = False
      ShowHint = True
      OnClick = BtnDnClick
    end
    object AutoPanel2: TAutoPanel
      Left = 2
      Top = 2
      Width = 36
      Height = 31
      Align = alTop
      BevelInner = bvLowered
      Caption = #25805#20316
      TabOrder = 0
      ExplicitWidth = 181
    end
  end
  object PnlRight: TAutoPanel
    Left = 225
    Top = 0
    Width = 404
    Height = 378
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 2
    ExplicitLeft = 441
    ExplicitTop = 8
    ExplicitWidth = 185
    object AutoPanel3: TAutoPanel
      Left = 2
      Top = 2
      Width = 400
      Height = 31
      Align = alTop
      BevelInner = bvLowered
      Caption = #34920#36798#24335#30340#20844#24335
      TabOrder = 0
      ExplicitWidth = 181
    end
    object cxMemo1: TcxMemo
      Left = 2
      Top = 33
      Align = alClient
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      ExplicitLeft = 48
      ExplicitTop = 64
      Height = 295
      Width = 400
    end
    object AutoPanel4: TAutoPanel
      Left = 2
      Top = 328
      Width = 400
      Height = 48
      Align = alBottom
      BevelInner = bvLowered
      TabOrder = 2
      object BitBtn1: TBitBtn
        Left = 72
        Top = 12
        Width = 75
        Height = 25
        Cursor = crHandPoint
        Caption = #30830#35748
        Default = True
        TabOrder = 1
        OnClick = BitBtn1Click
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333333333330000333333333333333333333333F33333333333
          00003333344333333333333333388F3333333333000033334224333333333333
          338338F3333333330000333422224333333333333833338F3333333300003342
          222224333333333383333338F3333333000034222A22224333333338F338F333
          8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
          33333338F83338F338F33333000033A33333A222433333338333338F338F3333
          0000333333333A222433333333333338F338F33300003333333333A222433333
          333333338F338F33000033333333333A222433333333333338F338F300003333
          33333333A222433333333333338F338F00003333333333333A22433333333333
          3338F38F000033333333333333A223333333333333338F830000333333333333
          333A333333333333333338330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
      end
      object BitBtn2: TBitBtn
        Left = 248
        Top = 11
        Width = 75
        Height = 25
        Cursor = crHandPoint
        Caption = #21462#28040
        TabOrder = 0
        Kind = bkCancel
      end
    end
  end
end
