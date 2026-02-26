inherited FrmPassAuthon: TFrmPassAuthon
  ActiveControl = BoxPass
  BorderStyle = bsDialog
  Caption = #36523#20221#35748#35777
  ClientHeight = 209
  ClientWidth = 408
  ExplicitWidth = 414
  ExplicitHeight = 238
  PixelsPerInch = 96
  TextHeight = 12
  object MsgMemo: TcxMemo [0]
    Left = 0
    Top = 0
    Align = alTop
    Lines.Strings = (
      #25552#31034#20449#24687'1'
      #25552#31034#20449#24687'2')
    ParentFont = False
    Properties.Alignment = taCenter
    Properties.ReadOnly = True
    Style.Color = clBtnFace
    Style.Font.Charset = ANSI_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -21
    Style.Font.Name = #23435#20307
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 0
    Height = 49
    Width = 408
  end
  object AutoGrpBox1: TAutoGrpBox [1]
    Left = 0
    Top = 49
    Width = 408
    Height = 105
    Align = alTop
    Caption = #20027#31649#36523#20221#35748#35777
    TabOrder = 1
    ExplicitLeft = 8
    ExplicitTop = 56
    ExplicitWidth = 185
    object Label1: TLabel
      Left = 24
      Top = 32
      Width = 80
      Height = 16
      Caption = #20027#31649#21517#31216#65306
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 24
      Top = 72
      Width = 80
      Height = 16
      Caption = #20027#31649#23494#30721#65306
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object BoxName: TcxTextEdit
      Left = 105
      Top = 29
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.ReadOnly = False
      Style.Color = clBtnFace
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -16
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Text = 'BoxName'
      OnDblClick = BoxNameDblClick
      Width = 145
    end
    object LblDbl: TcxLabel
      Left = 256
      Top = 34
      Cursor = crHandPoint
      Caption = #27880#65306#21452#20987#21487#20999#25442#20027#31649#22995#21517
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = [fsUnderline]
      Style.IsFontAssigned = True
      Visible = False
      OnClick = LblDblClick
    end
    object BoxPass: TcxTextEdit
      Left = 105
      Top = 72
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.EchoMode = eemPassword
      Properties.PasswordChar = '*'
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -16
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 2
      Width = 145
    end
    object cxLabel2: TcxLabel
      Left = 256
      Top = 74
      Caption = #27880#65306#22238#36710#38190#30452#25509#30830#35748#12290
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
    end
  end
  object btn1: TBitBtn [2]
    Left = 39
    Top = 168
    Width = 97
    Height = 33
    Caption = #20027#31649#30830#35748'(&O)'
    Default = True
    TabOrder = 2
    OnClick = btn1Click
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
  object btn2: TBitBtn [3]
    Left = 271
    Top = 168
    Width = 97
    Height = 33
    Caption = #37325#26032#36755#20837'(&X)'
    TabOrder = 3
    Kind = bkCancel
  end
  inherited ClassTimer: TTimer
    Enabled = False
    Left = 65512
    Top = 248
  end
end
