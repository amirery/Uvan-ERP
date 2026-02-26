inherited FrmSetFldVis: TFrmSetFldVis
  BorderStyle = bsDialog
  Caption = #35774#32622#21487#35265#23383#27573
  ClientHeight = 378
  ClientWidth = 473
  ExplicitWidth = 479
  ExplicitHeight = 407
  PixelsPerInch = 96
  TextHeight = 12
  object Label2: TLabel [0]
    Left = 8
    Top = 304
    Width = 30
    Height = 12
    Caption = #25628#32034':'
  end
  object BtnGo1: TSpeedButton [1]
    Left = 169
    Top = 300
    Width = 23
    Height = 22
    Cursor = crHandPoint
    Caption = 'GO'
    Flat = True
    OnClick = BtnGo1Click
  end
  object Label3: TLabel [2]
    Left = 272
    Top = 304
    Width = 30
    Height = 12
    Caption = #25628#32034':'
  end
  object BtnGo2: TSpeedButton [3]
    Left = 433
    Top = 300
    Width = 23
    Height = 22
    Cursor = crHandPoint
    Caption = 'GO'
    Flat = True
    OnClick = BtnGo2Click
  end
  object PnlTop: TAutoPanel [4]
    Left = 0
    Top = 0
    Width = 473
    Height = 34
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    ExplicitWidth = 604
    object Label1: TLabel
      Left = 8
      Top = 11
      Width = 54
      Height = 12
      Caption = #35774#32622#23545#35937':'
    end
    object LblObj: TLabel
      Left = 64
      Top = 7
      Width = 48
      Height = 21
      Caption = #20135#21697#34920
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -16
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
  end
  object AutoGrpBox1: TAutoGrpBox [5]
    Left = 8
    Top = 48
    Width = 193
    Height = 249
    Caption = #21487#35265#23383#27573
    TabOrder = 1
    object ListBox1: TListBox
      Left = 2
      Top = 14
      Width = 189
      Height = 233
      Align = alClient
      DragMode = dmAutomatic
      ItemHeight = 12
      MultiSelect = True
      TabOrder = 0
      OnDblClick = ListBox1DblClick
      OnDragDrop = ListBox1DragDrop
      OnDragOver = ListBox1DragOver
    end
  end
  object AutoGrpBox2: TAutoGrpBox [6]
    Left = 266
    Top = 48
    Width = 193
    Height = 249
    Caption = #19981#21487#35265#23383#27573
    TabOrder = 2
    object ListBox2: TListBox
      Left = 2
      Top = 14
      Width = 189
      Height = 233
      Align = alClient
      DragMode = dmAutomatic
      ItemHeight = 12
      MultiSelect = True
      TabOrder = 0
      OnDblClick = ListBox2DblClick
    end
  end
  object PnlTool: TAutoPanel [7]
    Left = 209
    Top = 60
    Width = 49
    Height = 235
    BevelInner = bvLowered
    TabOrder = 3
    object BtnToR1: TSpeedButton
      Left = 13
      Top = 16
      Width = 23
      Height = 22
      Cursor = crHandPoint
      Caption = '>'
      Flat = True
      OnClick = BtnToR1Click
    end
    object BtnToR2: TSpeedButton
      Left = 13
      Top = 44
      Width = 23
      Height = 22
      Cursor = crHandPoint
      Caption = '>>'
      Flat = True
      OnClick = BtnToR2Click
    end
    object BtnToL1: TSpeedButton
      Left = 13
      Top = 72
      Width = 23
      Height = 22
      Cursor = crHandPoint
      Caption = '<'
      Flat = True
      OnClick = BtnToL1Click
    end
    object BtnToL2: TSpeedButton
      Left = 13
      Top = 100
      Width = 23
      Height = 22
      Cursor = crHandPoint
      Caption = '<<'
      Flat = True
      OnClick = BtnToL2Click
    end
    object BtnUp1: TSpeedButton
      Left = 13
      Top = 136
      Width = 23
      Height = 22
      Cursor = crHandPoint
      Flat = True
      Glyph.Data = {
        DE000000424DDE0000000000000076000000280000000D0000000D0000000100
        0400000000006800000000000000000000001000000000000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777700000777
        7000777706660777700077770666077770007777066607777000700006660000
        7000770666666607700077706666607770007000066600007000770660606607
        7000777066066077700077770666077770007777706077777000777777077777
        7000}
      OnClick = BtnUp1Click
    end
    object BtnDn1: TSpeedButton
      Left = 13
      Top = 164
      Width = 23
      Height = 22
      Cursor = crHandPoint
      Flat = True
      Glyph.Data = {
        DE000000424DDE0000000000000076000000280000000D0000000D0000000100
        0400000000006800000000000000000000001000000000000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777077777
        7000777770607777700077770666077770007770660660777000770660606607
        7000700006660000700077706666607770007706666666077000700006660000
        7000777706660777700077770666077770007777066607777000777700000777
        7000}
      OnClick = BtnDn1Click
    end
  end
  object PnlButtom: TAutoPanel [8]
    Left = 0
    Top = 329
    Width = 473
    Height = 49
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 6
    ExplicitTop = 312
    object BtnOK: TBitBtn
      Left = 56
      Top = 10
      Width = 97
      Height = 29
      Cursor = crHandPoint
      Caption = #30830#35748'(&O)'
      Default = True
      TabOrder = 0
      OnClick = BtnOKClick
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
    object BtnCancel: TBitBtn
      Left = 312
      Top = 10
      Width = 97
      Height = 29
      Cursor = crHandPoint
      Caption = #21462#28040'(&X)'
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object BoxTxt1: TcxTextEdit [9]
    Left = 39
    Top = 301
    Properties.CharCase = ecUpperCase
    TabOrder = 4
    Width = 121
  end
  object BoxTxt2: TcxTextEdit [10]
    Left = 303
    Top = 301
    Properties.CharCase = ecUpperCase
    TabOrder = 5
    Width = 121
  end
  inherited ClassTimer: TTimer
    Left = 216
    Top = 35
  end
end
