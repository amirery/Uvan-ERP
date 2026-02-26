inherited FrmQtyfRecEdt: TFrmQtyfRecEdt
  Caption = #20854#20182#24212#20184#35760#24405#32534#36753
  ClientHeight = 554
  ClientWidth = 776
  ExplicitWidth = 792
  ExplicitHeight = 593
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 776
    ExplicitWidth = 776
    inherited Label1: TLabel
      Left = 498
      ExplicitLeft = 498
    end
    inherited TtlLbl: TcxLabel
      Left = 264
      Top = 7
      Caption = #20854#20182#24212#20184#35760#24405
      Style.IsFontAssigned = True
      ExplicitLeft = 264
      ExplicitTop = 7
      ExplicitWidth = 136
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      Left = 558
      ExplicitLeft = 558
      ExplicitHeight = 20
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 482
    Width = 776
    TabOrder = 4
    ExplicitTop = 187
    ExplicitWidth = 776
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
  end
  inherited MsgPnl: TAutoPanel
    Left = 274
    Top = 114
    TabOrder = 2
    ExplicitLeft = 274
    ExplicitTop = 114
  end
  object AutoPanel3: TAutoPanel [3]
    Left = 0
    Top = 35
    Width = 776
    Height = 447
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitHeight = 152
    object lbl1: TLabel
      Left = 16
      Top = 24
      Width = 48
      Height = 12
      Caption = #21046#21333#26085#26399
    end
    object lbl2: TLabel
      Left = 283
      Top = 24
      Width = 48
      Height = 12
      Caption = #32467#31639#21333#20301
    end
    object lbl4: TLabel
      Left = 16
      Top = 64
      Width = 66
      Height = 12
      Caption = #36153#29992#21517'/'#21697#21517
    end
    object lbl6: TLabel
      Left = 283
      Top = 64
      Width = 48
      Height = 12
      Caption = #21305'    '#25968
    end
    object lbl8: TLabel
      Left = 40
      Top = 141
      Width = 24
      Height = 12
      Caption = #22791#27880
    end
    object Label2: TLabel
      Left = 536
      Top = 24
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object Label3: TLabel
      Left = 16
      Top = 104
      Width = 60
      Height = 12
      Caption = #25968'      '#37327
    end
    object Label4: TLabel
      Left = 283
      Top = 104
      Width = 48
      Height = 12
      Caption = #21333'    '#20215
    end
    object Label5: TLabel
      Left = 536
      Top = 104
      Width = 48
      Height = 12
      Caption = #24212#20184#37329#39069
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 80
      Top = 21
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 172
    end
    object cxDBButtonEdit2: TcxDBButtonEdit
      Left = 339
      Top = 21
      DataBinding.DataField = #32467#31639#21333#20301
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = cxDBButtonEdit2PropertiesButtonClick
      TabOrder = 2
      Width = 172
    end
    object PSBox: TcxDBCurrencyEdit
      Left = 339
      Top = 61
      DataBinding.DataField = #21305#25968
      DataBinding.DataSource = dsMain
      Properties.DisplayFormat = ',0.00;-,0.00'
      TabOrder = 4
      Width = 172
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 80
      Top = 138
      DataBinding.DataField = #22791#27880
      DataBinding.DataSource = dsMain
      TabOrder = 8
      Width = 684
    end
    object BoxFYMC: TcxDBComboBox
      Left = 80
      Top = 61
      DataBinding.DataField = #36153#29992#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 172
    end
    object DDHBox: TcxDBButtonEdit
      Left = 592
      Top = 20
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      Properties.OnValidate = DDHBoxPropertiesValidate
      TabOrder = 0
      Width = 172
    end
    object SLBox: TcxDBCurrencyEdit
      Left = 80
      Top = 101
      DataBinding.DataField = #25968#37327
      DataBinding.DataSource = dsMain
      Properties.DisplayFormat = ',0.00;-,0.00'
      Properties.OnValidate = SLBoxPropertiesValidate
      TabOrder = 5
      Width = 172
    end
    object DJBox: TcxDBCurrencyEdit
      Left = 339
      Top = 101
      DataBinding.DataField = #21333#20215
      DataBinding.DataSource = dsMain
      Properties.DisplayFormat = ',0.00;-,0.00'
      Properties.OnValidate = DJBoxPropertiesValidate
      TabOrder = 6
      Width = 172
    end
    object JEBox: TcxDBCurrencyEdit
      Left = 592
      Top = 101
      DataBinding.DataField = #36153#29992#37329#39069
      DataBinding.DataSource = dsMain
      Properties.DisplayFormat = ',0.00;-,0.00'
      TabOrder = 7
      Width = 172
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 518
    Width = 776
    TabOrder = 5
    ExplicitTop = 223
    ExplicitWidth = 776
    inherited QSBtn: TBitBtn
      TabOrder = 1
    end
    inherited unQSBtn: TBitBtn
      TabOrder = 2
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
    inherited BitBtn2: TBitBtn
      TabOrder = 3
    end
  end
  inherited FrameSignRS1: TFrameSignRS
    TabOrder = 3
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#24320#31080#35760#24405' Where '#21333#25454#32534#21495'='#39#39)
  end
end
