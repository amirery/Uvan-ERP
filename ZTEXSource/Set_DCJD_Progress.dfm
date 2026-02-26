object FrmSetDCJDProgress: TFrmSetDCJDProgress
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = #35774#32622#35746#20179#36827#24230
  ClientHeight = 259
  ClientWidth = 468
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = #24494#36719#38597#40657
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 20
  object lbl1: TLabel
    Left = 32
    Top = 16
    Width = 49
    Height = 20
    Caption = #35746#21333#21495':'
  end
  object lblWCRQ: TLabel
    Left = 32
    Top = 159
    Width = 94
    Height = 20
    Caption = #39044#35745#21457#36135#26085#26399':'
  end
  object BoxDDHS: TcxTextEdit
    Left = 87
    Top = 13
    Properties.ReadOnly = True
    Style.Color = clBtnFace
    TabOrder = 0
    Text = 'BoxDDHS'
    Width = 346
  end
  object Grp1: TcxRadioGroup
    Left = 32
    Top = 64
    Caption = #35774#32622#35746#21333#8220'%s'#8221#30340#36827#24230#20026
    ParentFont = False
    Properties.Columns = 3
    Properties.Items = <
      item
        Caption = #24050#35746#20179
      end
      item
        Caption = #36827#34892#20013
      end
      item
        Caption = #36827#24230#24322#24120
      end>
    Style.Font.Charset = ANSI_CHARSET
    Style.Font.Color = clBlue
    Style.Font.Height = -15
    Style.Font.Name = #24494#36719#38597#40657
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 1
    OnClick = Grp1Click
    Height = 89
    Width = 401
  end
  object Btn1: TBitBtn
    Left = 64
    Top = 208
    Width = 105
    Height = 30
    Cursor = crHandPoint
    Caption = #30830#35748
    Default = True
    TabOrder = 3
    OnClick = Btn1Click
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
  object Btn2: TBitBtn
    Left = 288
    Top = 208
    Width = 105
    Height = 30
    Cursor = crHandPoint
    Caption = #21462#28040
    TabOrder = 4
    Kind = bkCancel
  end
  object cxDateEdit1: TcxDateEdit
    Left = 132
    Top = 158
    TabOrder = 2
    Width = 235
  end
end
