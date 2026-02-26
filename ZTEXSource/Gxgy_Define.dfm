object FrmGxgyDefine: TFrmGxgyDefine
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #29983#20135#24037#24207#24037#33402#23450#20041#19982#35843#25972
  ClientHeight = 642
  ClientWidth = 557
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #24494#36719#38597#40657
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poMainFormCenter
  OnKeyDown = FormKeyDown
  OnKeyUp = FormKeyUp
  PixelsPerInch = 96
  TextHeight = 17
  object MsgPnl: TAutoPanel
    Left = 70
    Top = 296
    Width = 267
    Height = 81
    Caption = #27491#22312#21047#26032#25968#25454'....'
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -16
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
  object AutoGrpBox1: TAutoGrpBox
    Left = 0
    Top = 0
    Width = 557
    Height = 158
    Align = alTop
    Caption = #24403#21069#35746#21333#19982#20135#21697#20449#24687
    Font.Charset = ANSI_CHARSET
    Font.Color = clMaroon
    Font.Height = -12
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 20
      Width = 44
      Height = 17
      Caption = #35746' '#21333' '#21495
    end
    object Label2: TLabel
      Left = 304
      Top = 20
      Width = 48
      Height = 17
      Caption = #20135#21697#32534#21495
    end
    object Label3: TLabel
      Left = 16
      Top = 47
      Width = 48
      Height = 17
      Caption = #20135#21697#26465#30721
    end
    object Label4: TLabel
      Left = 16
      Top = 75
      Width = 48
      Height = 17
      Caption = #20013#25991#21517#31216
    end
    object Label5: TLabel
      Left = 16
      Top = 102
      Width = 44
      Height = 17
      Caption = #39068'     '#33394
    end
    object Label6: TLabel
      Left = 304
      Top = 47
      Width = 48
      Height = 17
      Caption = #20135#21697#35268#26684
    end
    object Label7: TLabel
      Left = 16
      Top = 131
      Width = 48
      Height = 17
      Caption = #35746#21333#25968#37327
    end
    object Label8: TLabel
      Left = 304
      Top = 131
      Width = 48
      Height = 17
      Caption = #29983#20135#25968#37327
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 70
      Top = 17
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 0
      Width = 188
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 358
      Top = 17
      DataBinding.DataField = #20135#21697#32534#21495
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      Width = 188
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 70
      Top = 44
      DataBinding.DataField = #20135#21697#26465#30721
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 188
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 70
      Top = 71
      DataBinding.DataField = #20013#25991#21517#31216
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 4
      Width = 476
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 70
      Top = 98
      DataBinding.DataField = #39068#33394
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 5
      Width = 476
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 358
      Top = 44
      DataBinding.DataField = #20135#21697#35268#26684
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 3
      Width = 188
    end
    object cxDBTextEdit7: TcxDBTextEdit
      Left = 70
      Top = 125
      DataBinding.DataField = #25968#37327
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 6
      Width = 188
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 358
      Top = 125
      DataBinding.DataField = #29983#20135#25968#37327
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 7
      Width = 188
    end
  end
  object PnlBottom: TAutoPanel
    Left = 0
    Top = 593
    Width = 557
    Height = 49
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    object Label9: TLabel
      Left = 8
      Top = 8
      Width = 104
      Height = 34
      Caption = #27880':'#25353#19979'CTRL'#38190#25302#21160#21487#20197#22686#21152#24182#34892#24037#24207
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object BtnOK: TBitBtn
      Left = 345
      Top = 10
      Width = 89
      Height = 29
      Cursor = crHandPoint
      Caption = #30830#35748'(&O)'
      TabOrder = 1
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
      Left = 457
      Top = 10
      Width = 89
      Height = 29
      Cursor = crHandPoint
      Caption = #21462#28040'(&X)'
      ModalResult = 2
      TabOrder = 2
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BtnAll: TBitBtn
      Left = 145
      Top = 10
      Width = 125
      Height = 29
      Cursor = crHandPoint
      Caption = #20840#35746#21333#24212#29992'(&A)'
      TabOrder = 0
      OnClick = BtnAllClick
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
  end
  object PnlMain: TAutoPanel
    Left = 0
    Top = 158
    Width = 557
    Height = 435
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    object GxGrp: TAutoGrpBox
      Left = 299
      Top = 2
      Width = 256
      Height = 431
      Align = alRight
      Caption = #24403#21069#36873#25321#24037#24207
      TabOrder = 2
      object GxListBox2: TListBox
        Left = 2
        Top = 19
        Width = 252
        Height = 410
        Align = alClient
        DragMode = dmAutomatic
        ItemHeight = 17
        PopupMenu = PopupMenu1
        TabOrder = 0
        OnClick = GxListBox2Click
        OnDblClick = GxListBox2DblClick
        OnDragDrop = GxListBox2DragDrop
        OnDragOver = GxListBox2DragOver
      end
    end
    object AutoGrpBox2: TAutoGrpBox
      Left = 2
      Top = 2
      Width = 256
      Height = 431
      Align = alClient
      Caption = #24403#21069#35746#21333#35201#20351#29992#30340#29983#20135#24037#24207
      TabOrder = 0
      object GxListBox1: TListBox
        Left = 2
        Top = 19
        Width = 252
        Height = 410
        Hint = #36755#20837#25340#38899#39318#23383#27597#30452#25509#25628#32034'.'#13#10#31354#26684#38190' '#25628#32034#19968#19979#20010#13#10'ESC'#38190#21462#28040
        Align = alClient
        DragMode = dmAutomatic
        ItemHeight = 17
        ParentShowHint = False
        PopupMenu = PopupMenu1
        ShowHint = True
        TabOrder = 0
        OnClick = GxListBox1Click
        OnDblClick = BtntoR1Click
        OnDragDrop = GxListBox1DragDrop
        OnDragOver = GxListBox1DragOver
      end
    end
    object PnlTool: TAutoPanel
      Left = 258
      Top = 2
      Width = 41
      Height = 431
      Align = alRight
      BevelInner = bvLowered
      TabOrder = 1
      OnClick = PnlToolClick
      object BtntoR1: TSpeedButton
        Left = 6
        Top = 40
        Width = 30
        Height = 30
        Cursor = crHandPoint
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -19
        Font.Name = #24494#36719#38597#40657
        Font.Style = []
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
          8888888888800888888888888880008888888888888000888888888888800608
          8888880000000660888888006666666600888800666666666608880066666666
          6608880066666666008888000000066088888888888006088888888888800088
          8888888888800088888888888880088888888888888888888888}
        ParentFont = False
        OnClick = BtntoR1Click
      end
      object BtntoR2: TSpeedButton
        Left = 6
        Top = 113
        Width = 30
        Height = 30
        Cursor = crHandPoint
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -19
        Font.Name = #24494#36719#38597#40657
        Font.Style = []
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
          8888888880888088888888888008800888888888800880088888888880600060
          8888000000666066008806666666660666080666666666606660066666666660
          6660066666666606660800000066606600888888806000608888888880088008
          8888888880088008888888888088808888888888888888888888}
        ParentFont = False
        OnClick = BtntoR2Click
      end
      object BtntoL1: TSpeedButton
        Left = 6
        Top = 220
        Width = 30
        Height = 30
        Cursor = crHandPoint
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clRed
        Font.Height = -19
        Font.Name = #24494#36719#38597#40657
        Font.Style = []
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
          8888888888800888888888888800088888888888880008888888888880600888
          8888888806600000008888006666666600888066666666660088806666666666
          0088880066666666008888880660000000888888806008888888888888000888
          8888888888000888888888888880088888888888888888888888}
        ParentFont = False
        OnClick = BtntoL1Click
      end
      object BtntoL2: TSpeedButton
        Left = 6
        Top = 260
        Width = 30
        Height = 30
        Cursor = crHandPoint
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clRed
        Font.Height = -19
        Font.Name = #24494#36719#38597#40657
        Font.Style = []
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
          8888888888088808888888888008800888888888800880088888888806000608
          8888880066066600000080666066666666600666066666666660066606666666
          6660806660666666666088006606660000008888060006088888888880088008
          8888888880088008888888888808880888888888888888888888}
        ParentFont = False
        OnClick = BtntoL2Click
      end
      object LblHi: TLabel
        Left = 11
        Top = 312
        Width = 19
        Height = 93
        AutoSize = False
        Caption = #25903#13#10#25345#13#10#25302#13#10#26355
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -16
        Font.Name = #24494#36719#38597#40657
        Font.Style = []
        ParentFont = False
      end
      object BtntoRA: TSpeedButton
        Left = 6
        Top = 77
        Width = 30
        Height = 30
        Cursor = crHandPoint
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -19
        Font.Name = #24494#36719#38597#40657
        Font.Style = []
        Glyph.Data = {
          36030000424D3603000000000000360000002800000010000000100000000100
          1800000000000003000000000000000000000000000000000000FF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FF000000000000000000000000FF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000000000000000
          FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FF00000000FFFF00000000FFFF00FFFF000000FF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000FFFF00000000
          FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          00000000000000000000000000000000FFFF00FFFF0000000000000000000000
          00000000FF00FFFF00FFFF00FFFF00FF00000000FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF000000FF00FFFF00FF000000000000
          00000000FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF000000FF00FFFF00FF00000000FFFF00000000000000000000000000000000
          FFFF00FFFF000000000000000000000000000000FF00FFFF00FF00000000FFFF
          00FFFF00FFFF00FFFF00FFFF00000000FFFF00FFFF00000000FFFF00FFFF0000
          00FF00FFFF00FFFF00FF00000000000000000000000000000000FFFF00000000
          FFFF00FFFF000000000000000000000000FF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FF00000000FFFF00000000FFFF00FFFF000000FF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000FFFF00000000
          0000000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
          FF00FFFF00FF00000000FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000000000000000
          0000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
        ParentFont = False
        OnClick = BtntoRAClick
      end
    end
  end
  object dsSCSL: TDataSource
    Left = 224
    Top = 72
  end
  object OpenTimer: TTimer
    Interval = 200
    OnTimer = OpenTimerTimer
    Left = 88
    Top = 264
  end
  object PopupMenu1: TPopupMenu
    Left = 88
    Top = 352
    object MnuRefresh: TMenuItem
      Caption = #37325#26032#21047#26032'(&R)'
      OnClick = MnuRefreshClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object MnuDefa: TMenuItem
      Caption = #35774#20026#40664#35748#24037#33402'(&D)'
      OnClick = MnuDefaClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object MnuSaveGX: TMenuItem
      Caption = #20445#23384#24037#24207#25490#24207'(&S)'
      Enabled = False
      OnClick = MnuSaveGXClick
    end
  end
end
