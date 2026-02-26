inherited FrmPMCWeekGxSCJH: TFrmPMCWeekGxSCJH
  Caption = 'PMC '#24037#24207#21608#29983#20135#35745#21010
  PixelsPerInch = 96
  TextHeight = 12
  inherited PnlTitle: TAutoPanel
    Caption = 'PMC ('#31532'10'#21608')'#24037#24207#29983#20135#35745#21010
    object Label3: TLabel
      Left = 117
      Top = 8
      Width = 19
      Height = 25
      Caption = #31532
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 219
      Top = 8
      Width = 19
      Height = 25
      Caption = #21608
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object BtnPWeek: TSpeedButton
      Left = 40
      Top = 7
      Width = 73
      Height = 27
      Cursor = crHandPoint
      Caption = '<'#19978#19968#21608
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -16
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      OnClick = BtnPWeekClick
    end
    object BtnNWeek: TSpeedButton
      Left = 244
      Top = 7
      Width = 73
      Height = 27
      Cursor = crHandPoint
      Caption = '>'#19979#19968#21608
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -16
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
      OnClick = BtnNWeekClick
    end
    object cxWeek: TcxComboBox
      Left = 143
      Top = 6
      TabStop = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      Properties.OnCloseUp = cxWeekPropertiesCloseUp
      Properties.OnValidate = cxWeekPropertiesValidate
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -16
      Style.Font.Name = #24494#36719#38597#40657
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Text = '10'
      Width = 69
    end
  end
  inherited PnlTool: TAutoPanel
    inherited cxDateEdit1: TcxDateEdit
      TabOrder = 5
      ExplicitHeight = 20
    end
    inherited cxDateEdit2: TcxDateEdit
      Top = 10
      ExplicitTop = 10
      ExplicitHeight = 20
    end
    inherited BtnExport: TBitBtn
      Left = 679
      Top = 5
      ExplicitLeft = 679
      ExplicitTop = 5
    end
    inherited BtnExit: TBitBtn
      Left = 1056
      Top = 5
      TabOrder = 3
      ExplicitLeft = 1056
      ExplicitTop = 5
    end
    inherited BoxDDH: TcxButtonEdit
      TabOrder = 6
      ExplicitHeight = 20
    end
    object BtnSaveTo: TBitBtn
      Left = 868
      Top = 5
      Width = 126
      Height = 31
      Cursor = crHandPoint
      Caption = #21478#23384#20026
      TabOrder = 2
      OnClick = BtnSaveToClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        04000000000080000000C40E0000C40E00001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        88888888888888888888800000000078888880BFFBFFF077777880F44444F000
        000880FFBFFBF0FFFF0880F44444F0444F0880FFBFFBF0FFFF0880F444000FF0
        008880BFFF0FFF70A08880F4440B0000A00080FFFF00F0AAAAA0800000044000
        A0008888880FF770A08888888800088000888888888888888888}
    end
  end
  inherited cxGrid1: TcxGrid
    inherited View1: TcxGridDBBandedTableView
      Bands = <
        item
          Caption = #35746#21333
          FixedKind = fkLeft
          Tag = 99
        end
        item
          Caption = #24635#35745
        end>
      inherited View1SQJY: TcxGridDBBandedColumn
        Caption = #19978#21608#32467#20313
      end
      inherited ViewDay01: TcxGridDBBandedColumn
        Caption = #21608#19968
      end
      inherited View1HJ: TcxGridDBBandedColumn
        MinWidth = 50
        Width = 80
      end
    end
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 808
    Top = 152
    object MnuSasCJjhB: TMenuItem
      Caption = #21478#23384#20026'<'#35009#21098'-'#21608#35745#21010#34920'>(&C)'
      Hint = #35009#21098
      OnClick = MnuSasCJjhBClick
    end
    object MnuSasFRjhB: TMenuItem
      Caption = #21478#23384#20026'<'#32541#32427'-'#21608#35745#21010#34920'>(&F)'
      Hint = #32541#32427
      OnClick = MnuSasCJjhBClick
    end
    object MnuSasKKjhB: TMenuItem
      Caption = #21478#23384#20026'<'#25335#25187'-'#21608#35745#21010#34920'>(&K)'
      Hint = #25335#25187
      OnClick = MnuSasCJjhBClick
    end
    object MnuSasBZjhB: TMenuItem
      Caption = #21478#23384#20026'<'#21253#35013'-'#21608#35745#21010#34920'>(&B)'
      Hint = #21253#35013
      OnClick = MnuSasCJjhBClick
    end
  end
end
