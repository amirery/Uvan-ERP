object FrmProductPrice: TFrmProductPrice
  Left = 296
  Top = 125
  ActiveControl = DBDateEdit1
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #20135#21697#20215#26684#32534#36753
  ClientHeight = 288
  ClientWidth = 403
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 12
  object Label1: TLabel
    Left = 17
    Top = 16
    Width = 48
    Height = 12
    Caption = #20135#21697#32534#21495
    FocusControl = DBEdit1
  end
  object Label2: TLabel
    Left = 17
    Top = 40
    Width = 48
    Height = 12
    Caption = #20013#25991#21517#31216
    FocusControl = DBEdit2
  end
  object Label3: TLabel
    Left = 17
    Top = 64
    Width = 48
    Height = 12
    Caption = #21378#23478#32534#21495
    FocusControl = DBEdit3
  end
  object Label4: TLabel
    Left = 17
    Top = 87
    Width = 48
    Height = 12
    Caption = #21378#23478#21517#31216
    FocusControl = DBEdit4
  end
  object Label5: TLabel
    Left = 17
    Top = 111
    Width = 48
    Height = 12
    Caption = #20215#26684#26085#26399
  end
  object Label6: TLabel
    Left = 17
    Top = 135
    Width = 48
    Height = 12
    Caption = #21378#23478#20215#26684
    FocusControl = DBEdit6
  end
  object Label7: TLabel
    Left = 17
    Top = 183
    Width = 48
    Height = 12
    Caption = #22791'    '#27880
    FocusControl = DBMemo1
  end
  object Label8: TLabel
    Left = 17
    Top = 159
    Width = 48
    Height = 12
    Caption = #32654#20803#20215#26684
    FocusControl = DBEdit5
  end
  object DBEdit1: TDBEdit
    Left = 73
    Top = 13
    Width = 227
    Height = 20
    TabStop = False
    Color = clBtnFace
    DataField = #20135#21697#32534#21495
    DataSource = dsPriceEdit
    ReadOnly = True
    TabOrder = 0
  end
  object DBEdit2: TDBEdit
    Left = 73
    Top = 37
    Width = 227
    Height = 20
    TabStop = False
    Color = clBtnFace
    DataField = #20013#25991#21517#31216
    DataSource = dsPriceEdit
    ReadOnly = True
    TabOrder = 2
  end
  object DBEdit3: TDBEdit
    Left = 73
    Top = 61
    Width = 227
    Height = 20
    TabStop = False
    DataField = #21378#23478#32534#21495
    DataSource = dsPriceEdit
    TabOrder = 4
    Visible = False
  end
  object DBEdit4: TDBEdit
    Left = 73
    Top = 85
    Width = 227
    Height = 20
    DataField = #21378#23478#21517#31216
    DataSource = dsPriceEdit
    TabOrder = 7
  end
  object DBEdit6: TDBEdit
    Left = 73
    Top = 134
    Width = 227
    Height = 20
    DataField = #21378#23478#20215#26684
    DataSource = dsPriceEdit
    TabOrder = 9
  end
  object DBMemo1: TDBMemo
    Left = 73
    Top = 182
    Width = 226
    Height = 77
    DataField = #22791#27880
    DataSource = dsPriceEdit
    ScrollBars = ssVertical
    TabOrder = 11
  end
  object DBDateEdit1: TDBDateEdit
    Left = 73
    Top = 109
    Width = 227
    Height = 21
    DataField = #20215#26684#26085#26399
    DataSource = dsPriceEdit
    NumGlyphs = 2
    TabOrder = 8
  end
  object BtnOk: TBitBtn
    Left = 311
    Top = 13
    Width = 75
    Height = 25
    Caption = #30830#23450
    ModalResult = 1
    TabOrder = 1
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
    Top = 53
    Width = 75
    Height = 25
    Caption = #21462#28040
    TabOrder = 3
    Kind = bkCancel
  end
  object DBCBoxFID: TDBComboBox
    Left = 74
    Top = 61
    Width = 207
    Height = 20
    DataField = #21378#23478#32534#21495
    DataSource = dsPriceEdit
    ItemHeight = 12
    TabOrder = 5
    OnChange = DBCBoxFIDChange
  end
  object BtnSelectFactory: TBitBtn
    Left = 279
    Top = 61
    Width = 19
    Height = 19
    TabOrder = 6
    OnClick = BtnSelectFactoryClick
    Glyph.Data = {
      96000000424D960000000000000076000000280000000F000000040000000100
      040000000000200000000000000000000000100000000000000000000000FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000111111111111
      1110100111001110011010011100111001101111111111111110}
  end
  object DBEdit5: TDBEdit
    Left = 73
    Top = 158
    Width = 227
    Height = 20
    DataField = #32654#20803#20215#26684
    DataSource = dsPriceEdit
    TabOrder = 10
  end
  object adsPrice_Temp: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    CommandText = 'select * from '#21378#23478#20215#26684
    CommandTimeout = 0
    Parameters = <>
    Left = 137
    Top = 173
  end
  object dsPriceEdit: TDataSource
    DataSet = adsPrice_Temp
    Left = 177
    Top = 173
  end
end
