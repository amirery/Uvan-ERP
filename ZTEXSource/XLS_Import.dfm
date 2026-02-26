inherited FrmXLSImport: TFrmXLSImport
  ActiveControl = BtnOK
  BorderStyle = bsDialog
  Caption = #25968#25454#23548#20837'-('#20174'Excel'#23548#20837') '
  ClientHeight = 195
  ClientWidth = 471
  ExplicitWidth = 477
  ExplicitHeight = 224
  PixelsPerInch = 96
  TextHeight = 12
  object AutoGrpBox1: TAutoGrpBox [0]
    Left = 8
    Top = 24
    Width = 449
    Height = 97
    Caption = #25991#20214#25968#25454#28304' '#65288#23548#20837#30446#26631#65306#24037#21378#24320#31080#25968#25454#65289
    TabOrder = 0
    object Label1: TLabel
      Left = 10
      Top = 40
      Width = 42
      Height = 12
      Caption = #25991#20214#21517':'
    end
    object Label2: TLabel
      Left = 10
      Top = 72
      Width = 72
      Height = 12
      Caption = #26631#39064#34892': '#22312#31532
    end
    object Label3: TLabel
      Left = 156
      Top = 72
      Width = 12
      Height = 12
      Caption = #34892
    end
    object BoxFile: TcxButtonEdit
      Left = 58
      Top = 37
      ParentFont = False
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.ReadOnly = True
      Properties.OnButtonClick = BoxFilePropertiesButtonClick
      Style.Color = clBtnFace
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clSilver
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Text = #21452#20987#36873#25321#25991#20214#12290#12290#12290
      OnDblClick = BoxFileDblClick
      Width = 375
    end
    object BoxSpin: TcxSpinEdit
      Left = 85
      Top = 70
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      Value = 1
      Width = 65
    end
  end
  object BtnOK: TButton [1]
    Left = 91
    Top = 141
    Width = 81
    Height = 37
    Caption = #24320#22987#23548#20837
    TabOrder = 1
    OnClick = BtnOKClick
  end
  object BtnExit: TButton [2]
    Left = 299
    Top = 141
    Width = 81
    Height = 37
    Caption = #21462#28040
    ModalResult = 2
    TabOrder = 2
  end
  inherited ClassTimer: TTimer
    Left = 312
    Top = 0
  end
  object OpenDialog1: TOpenDialog
    Filter = 'EXCEL'#25991#20214'(*.xls)|*.xls'
    Left = 376
    Top = 16
  end
  object XlsRW1: TXLSReadWriteII5
    ComponentVersion = '6.00.47'
    Version = xvExcel2007
    DirectRead = False
    DirectWrite = False
    Left = 240
    Top = 144
  end
end
