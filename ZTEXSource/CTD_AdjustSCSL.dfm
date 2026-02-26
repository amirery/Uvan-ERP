inherited FrmCTDAdjustSCSL: TFrmCTDAdjustSCSL
  Caption = #35843#25972#20256#36882#21333#29983#20135#25968#37327
  ClientHeight = 350
  ClientWidth = 782
  OnShow = FormShow
  ExplicitWidth = 798
  ExplicitHeight = 389
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 782
    Height = 41
    Caption = #35843#25972#20256#36882#21333#29983#20135#25968#37327
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object PnlMain: TAutoPanel [1]
    Left = 0
    Top = 41
    Width = 782
    Height = 259
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 16
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label2: TLabel
      Left = 208
      Top = 16
      Width = 48
      Height = 12
      Caption = #20135#21697#32534#21495
    end
    object Label3: TLabel
      Left = 400
      Top = 16
      Width = 48
      Height = 12
      Caption = #20135#21697#26465#30721
    end
    object Label4: TLabel
      Left = 16
      Top = 48
      Width = 48
      Height = 12
      Caption = #20013#25991#21517#31216
    end
    object Label5: TLabel
      Left = 400
      Top = 48
      Width = 48
      Height = 12
      Caption = #39068'    '#33394
    end
    object Label6: TLabel
      Left = 592
      Top = 16
      Width = 48
      Height = 12
      Caption = #20135#21697#35268#26684
    end
    object Label7: TLabel
      Left = 16
      Top = 80
      Width = 48
      Height = 12
      Caption = #35746#21333#25968#37327
    end
    object Label8: TLabel
      Left = 208
      Top = 80
      Width = 48
      Height = 12
      Caption = #29983#20135#25968#37327
    end
    object Label9: TLabel
      Left = 400
      Top = 80
      Width = 48
      Height = 12
      Caption = #27599#21253#25968#37327
    end
    object Label10: TLabel
      Left = 592
      Top = 80
      Width = 48
      Height = 12
      Caption = #29983#20135#21253#25968
    end
    object Label11: TLabel
      Left = 182
      Top = 124
      Width = 145
      Height = 27
      Caption = #35843#25972#29983#20135#25968#37327#20026':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -20
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 16
      Top = 184
      Width = 85
      Height = 27
      Caption = #35843#25972#21407#22240':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -20
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 70
      Top = 13
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 0
      Width = 121
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 262
      Top = 13
      DataBinding.DataField = #20135#21697#32534#21495
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      Width = 121
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 454
      Top = 13
      DataBinding.DataField = #20135#21697#26465#30721
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 2
      Width = 121
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 70
      Top = 45
      DataBinding.DataField = #20013#25991#21517#31216
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 4
      Width = 313
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 454
      Top = 45
      DataBinding.DataField = #39068#33394
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 5
      Width = 313
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 646
      Top = 13
      DataBinding.DataField = #20135#21697#35268#26684
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 3
      Width = 121
    end
    object cxDBTextEdit7: TcxDBTextEdit
      Left = 70
      Top = 77
      DataBinding.DataField = #25968#37327
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 6
      Width = 121
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 262
      Top = 77
      DataBinding.DataField = #29983#20135#25968#37327
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 7
      Width = 121
    end
    object cxDBTextEdit9: TcxDBTextEdit
      Left = 454
      Top = 77
      DataBinding.DataField = #27599#21253#25968#37327
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 8
      Width = 121
    end
    object cxDBTextEdit10: TcxDBTextEdit
      Left = 646
      Top = 77
      DataBinding.DataField = #21253#25968
      DataBinding.DataSource = dsSCSL
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 9
      Width = 121
    end
    object BoxSCSL: TcxTextEdit
      Left = 342
      Top = 121
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -20
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 10
      Width = 257
    end
    object BoxYY: TcxTextEdit
      Left = 107
      Top = 181
      ParentFont = False
      Properties.OnValidate = BoxYYPropertiesValidate
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -20
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 11
      Width = 660
    end
    object cxChk1: TcxCheckBox
      Left = 107
      Top = 222
      Cursor = crHandPoint
      Caption = #22810#35009
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -16
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 12
      OnClick = cxChk1Click
      Width = 96
    end
    object cxChk2: TcxCheckBox
      Left = 213
      Top = 222
      Cursor = crHandPoint
      Caption = #34917#27425#21697
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -16
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 13
      OnClick = cxChk1Click
      Width = 96
    end
    object cxChk3: TcxCheckBox
      Left = 319
      Top = 222
      Cursor = crHandPoint
      Caption = #35746#21333#20462#25913
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -16
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 14
      OnClick = cxChk1Click
      Width = 149
    end
  end
  object PnlBottom: TAutoPanel [2]
    Left = 0
    Top = 300
    Width = 782
    Height = 50
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 2
    object BtnOK: TBitBtn
      Left = 123
      Top = 6
      Width = 133
      Height = 36
      Cursor = crHandPoint
      Caption = #30830#35748#35843#25972'(&O)'
      Default = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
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
      Left = 531
      Top = 7
      Width = 133
      Height = 36
      Cursor = crHandPoint
      Caption = #21462#28040'(&x)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      Kind = bkCancel
    end
  end
  inherited ClassTimer: TTimer
    Enabled = False
    Left = 16
    Top = 296
  end
  object dsSCSL: TDataSource
    Left = 48
    Top = 296
  end
end
