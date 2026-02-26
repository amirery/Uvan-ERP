object FrmLikeList: TFrmLikeList
  Left = 262
  Top = 224
  Width = 422
  Height = 284
  BorderIcons = [biSystemMenu]
  Caption = '名称相似度比较'
  Color = clInactiveCaptionText
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = '宋体'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Bevel1: TBevel
    Left = 0
    Top = 0
    Width = 414
    Height = 51
    Align = alTop
    Shape = bsBottomLine
  end
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 42
    Height = 12
    Caption = '新名称:'
  end
  object Label2: TLabel
    Left = 8
    Top = 32
    Width = 222
    Height = 12
    Caption = '与新名称相似的单位列表如下:   相似度:'
  end
  object Label3: TLabel
    Left = 232
    Top = 32
    Width = 57
    Height = 13
    AutoSize = False
    Caption = '0%'
    Color = 10930928
    ParentColor = False
  end
  object Label4: TLabel
    Left = 8
    Top = 56
    Width = 228
    Height = 12
    Caption = '名称相似度至少在80%以上的单位名称列表:'
  end
  object Edit1: TEdit
    Left = 52
    Top = 4
    Width = 343
    Height = 20
    Color = clYellow
    ReadOnly = True
    TabOrder = 0
  end
  object ListBox1: TListBox
    Left = 0
    Top = 72
    Width = 409
    Height = 148
    ItemHeight = 12
    TabOrder = 1
    OnClick = ListBox1Click
  end
  object BitBtn1: TBitBtn
    Left = 24
    Top = 227
    Width = 156
    Height = 25
    Cursor = crHandPoint
    Caption = '我确认该单位是新单位'
    TabOrder = 2
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 224
    Top = 228
    Width = 156
    Height = 25
    Cursor = crHandPoint
    Caption = '该单位不是新单位'
    TabOrder = 3
    Kind = bkCancel
  end
end
