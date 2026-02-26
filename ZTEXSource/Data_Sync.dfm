inherited FrmDataSync: TFrmDataSync
  BorderStyle = bsDialog
  Caption = #25968#25454#21516#27493
  ClientHeight = 452
  ClientWidth = 581
  Font.Height = -19
  Font.Name = 'Khmer UI'
  ExplicitWidth = 587
  ExplicitHeight = 481
  PixelsPerInch = 96
  TextHeight = 23
  object cxRG1: TcxRadioGroup [0]
    Left = 0
    Top = 0
    Cursor = crHandPoint
    Align = alTop
    Caption = #25968#25454#21516#27493#26041#21521
    ParentFont = False
    Properties.Columns = 2
    Properties.Items = <
      item
        Caption = '  '#20013#22269'  -->  '#26604#22484#23528
        Value = False
      end
      item
        Caption = '  '#26604#22484#23528' -->  '#20013#22269' '
      end>
    ItemIndex = 0
    Style.Font.Charset = ANSI_CHARSET
    Style.Font.Color = clBlue
    Style.Font.Height = -19
    Style.Font.Name = 'Khmer UI'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 0
    Height = 73
    Width = 581
  end
  object cxCG1: TcxCheckGroup [1]
    Left = 0
    Top = 73
    Cursor = crHandPoint
    Align = alTop
    Caption = #35831#36873#25321#35201#21516#27493#30340#35746#21333#21495'  ('#21452#20987#28155#21152#26032#30340#35746#21333#21495')'
    ParentBackground = False
    ParentColor = False
    ParentFont = False
    Properties.Columns = 5
    Properties.EditValueFormat = cvfCaptions
    Properties.Items = <
      item
        Caption = '15389'
      end>
    Style.Color = clBtnFace
    Style.Font.Charset = ANSI_CHARSET
    Style.Font.Color = clMaroon
    Style.Font.Height = -19
    Style.Font.Name = 'Khmer UI'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 1
    OnMouseDown = cxCG1MouseDown
    Height = 72
    Width = 581
  end
  object cxGroupBox1: TcxGroupBox [2]
    Left = 0
    Top = 145
    Align = alClient
    Caption = #29366#24577
    TabOrder = 2
    Height = 247
    Width = 581
    object cxMemo1: TcxMemo
      Left = 2
      Top = 28
      Align = alClient
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      TabOrder = 0
      Height = 217
      Width = 577
    end
  end
  object PnlBottom: TAutoPanel [3]
    Left = 0
    Top = 392
    Width = 581
    Height = 60
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 3
    object SpeedButton1: TSpeedButton
      Left = 2
      Top = 4
      Width = 63
      Height = 25
      Cursor = crHandPoint
      Caption = #21516#27493#20135#21697
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = 'Khmer UI'
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = SpeedButton1Click
    end
    object BtnStart: TBitBtn
      Left = 71
      Top = 6
      Width = 126
      Height = 43
      Cursor = crHandPoint
      Caption = #24320#22987#21516#27493
      TabOrder = 0
      OnClick = BtnStartClick
    end
    object BtnStop: TBitBtn
      Left = 376
      Top = 9
      Width = 126
      Height = 43
      Cursor = crHandPoint
      Caption = #20851#38381
      TabOrder = 1
      OnClick = BtnStopClick
    end
    object cxChkTest: TcxCheckBox
      Left = 2
      Top = 32
      Cursor = crHandPoint
      Caption = #27979#35797
      ParentFont = False
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clMaroon
      Style.Font.Height = -12
      Style.Font.Name = 'Khmer UI'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 2
      Width = 51
    end
  end
  inherited ClassTimer: TTimer
    Left = 552
    Top = 8
  end
end
