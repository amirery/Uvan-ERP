object FrmEditFClient: TFrmEditFClient
  Left = 100
  Top = 128
  Width = 545
  Height = 419
  Caption = #22269#22806#23458#25143#36164#26009#32534#36753
  Color = clBtnFace
  Font.Charset = GB2312_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 537
    Height = 355
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    inline FmFClientEdit1: TFmFClientEdit
      Left = 2
      Top = 2
      Width = 533
      Height = 351
      Align = alClient
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      inherited AutoPanel1: TAutoPanel
        Width = 533
      end
      inherited dxPage: TdxPageControl
        Width = 533
        Height = 298
        ClientRectBottom = 296
        ClientRectLeft = 2
        ClientRectRight = 531
        ClientRectTop = 22
        inherited dxTabSheet1: TdxTabSheet
          inherited AutoPanel3: TAutoPanel
            Width = 529
            Height = 274
          end
        end
        inherited dxTabSheet2: TdxTabSheet
          inherited AutoPanel4: TAutoPanel
            Width = 529
            Height = 274
          end
        end
        inherited dxTabSheet3: TdxTabSheet
          inherited AutoPanel2: TAutoPanel
            Width = 529
            Height = 274
            inherited Label29: TLabel
              Top = 132
            end
            inherited Label30: TLabel
              Top = 201
            end
            inherited DBMemo6: TDBMemo
              Top = 131
              Height = 66
            end
            inherited DBMemo7: TDBMemo
              Top = 199
              Height = 66
            end
          end
        end
      end
    end
  end
  object AutoPanel2: TAutoPanel
    Left = 0
    Top = 355
    Width = 537
    Height = 37
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    object SaveBtn: TBitBtn
      Left = 80
      Top = 7
      Width = 85
      Height = 25
      Caption = #20445#23384'(&S)'
      TabOrder = 0
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        888888000000000000088033000000AA03088033000000AA03088033000000AA
        03088033000000000308803333333333330880330000000033088030BBBBBBBB
        03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
        00088030BBBBBBBB080880000000000000088888888888888888}
    end
    object ExitBtn: TBitBtn
      Left = 360
      Top = 8
      Width = 85
      Height = 25
      Caption = #36864#20986'(&X)'
      TabOrder = 1
      OnClick = ExitBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
    end
  end
end
