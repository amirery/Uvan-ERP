object FrmQsTxt: TFrmQsTxt
  Left = 143
  Top = 146
  ActiveControl = cxMemo1
  BorderStyle = bsDialog
  Caption = #21333#25454
  ClientHeight = 404
  ClientWidth = 612
  Color = clBtnFace
  Font.Charset = GB2312_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #24494#36719#38597#40657
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 17
  object pnlBottom2: TAutoPanel
    Left = 0
    Top = 315
    Width = 612
    Height = 33
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 4
    object Label1: TLabel
      Left = 31
      Top = 8
      Width = 27
      Height = 17
      Caption = #31614#21517':'
    end
    object Label2: TLabel
      Left = 424
      Top = 8
      Width = 27
      Height = 17
      Caption = #26085#26399':'
    end
    object cxBoxQM: TcxTextEdit
      Left = 63
      Top = 4
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 0
      Width = 121
    end
    object cxBoxRQ: TcxDateEdit
      Left = 464
      Top = 4
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      Width = 121
    end
  end
  object PnlBottom: TAutoPanel
    Left = 0
    Top = 348
    Width = 612
    Height = 56
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 5
    object OkBtn: TBitBtn
      Left = 63
      Top = 6
      Width = 101
      Height = 37
      Caption = #30830#35748
      Font.Charset = GB2312_CHARSET
      Font.Color = clBlue
      Font.Height = -16
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = OkBtnClick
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
      Left = 414
      Top = 10
      Width = 101
      Height = 37
      Caption = #20851#38381
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object PnlTop: TAutoPanel
    Left = 0
    Top = 41
    Width = 612
    Height = 57
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = GB2312_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object Label3: TLabel
      Left = 16
      Top = 15
      Width = 100
      Height = 27
      Caption = #31614#23457#32467#35770#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object cxRbPass: TcxRadioButton
      Left = 122
      Top = 15
      Width = 105
      Height = 28
      Cursor = crHandPoint
      Caption = #21516#24847
      Checked = True
      Font.Charset = GB2312_CHARSET
      Font.Color = clBlue
      Font.Height = -20
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TabStop = True
    end
    object cxRbunPass: TcxRadioButton
      Left = 277
      Top = 15
      Width = 105
      Height = 28
      Cursor = crHandPoint
      Caption = #19981#21516#24847
      Font.Charset = GB2312_CHARSET
      Font.Color = clMaroon
      Font.Height = -20
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object cxRbStop: TcxRadioButton
      Left = 432
      Top = 15
      Width = 105
      Height = 28
      Cursor = crHandPoint
      Caption = #20013#27490#23457#25209
      Font.Charset = GB2312_CHARSET
      Font.Color = clRed
      Font.Height = -20
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
  end
  object AutoGrpBox1: TAutoGrpBox
    Left = 0
    Top = 98
    Width = 612
    Height = 217
    Align = alClient
    Caption = #31614#23457#24847#35265'/'#24314#35758
    Font.Charset = GB2312_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object cxMemo1: TcxMemo
      Left = 2
      Top = 19
      Align = alClient
      Properties.ScrollBars = ssVertical
      TabOrder = 0
      Height = 196
      Width = 608
    end
  end
  object pnlInfo: TAutoPanel
    Left = 0
    Top = 0
    Width = 612
    Height = 41
    Caption = 'pnlInfo'
    Align = alTop
    Alignment = taLeftJustify
    BevelInner = bvLowered
    TabOrder = 0
  end
  object MsgPnl: TAutoPanel
    Left = 57
    Top = 87
    Width = 497
    Height = 229
    Caption = #27491#22312#31614#23457'%s'#30340'%s,'#35831#31245#20505#12290#12290#12290
    BevelInner = bvLowered
    Color = clLime
    Font.Charset = GB2312_CHARSET
    Font.Color = clBlue
    Font.Height = -19
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Visible = False
  end
end
