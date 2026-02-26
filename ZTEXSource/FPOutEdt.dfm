inherited FrmFPOutEdt: TFrmFPOutEdt
  Caption = #21457#31080#35760#24405
  ClientHeight = 484
  ExplicitWidth = 320
  ExplicitHeight = 522
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    object lbl1: TLabel [3]
      Left = 104
      Top = 11
      Width = 24
      Height = 12
      Caption = #26085#26399
    end
    inherited TtlLbl: TcxLabel
      Caption = #21457#31080#35760#24405
      Style.IsFontAssigned = True
    end
    object BoxZDRQ: TcxDBDateEdit
      Left = 136
      Top = 8
      DataBinding.DataField = #21046#21333#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 121
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 412
    TabOrder = 5
    ExplicitTop = 448
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
  end
  object PnlMain: TAutoPanel [3]
    Left = 0
    Top = 35
    Width = 803
    Height = 377
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 3
    ExplicitHeight = 413
    object lbl2: TLabel
      Left = 40
      Top = 16
      Width = 48
      Height = 12
      Caption = #21457#31080#21495#30721
    end
    object lbl3: TLabel
      Left = 301
      Top = 16
      Width = 48
      Height = 12
      Caption = #21457#31080#26085#26399
    end
    object lbl4: TLabel
      Left = 40
      Top = 52
      Width = 48
      Height = 12
      Caption = #23458#25143#31616#31216
    end
    object lbl5: TLabel
      Left = 301
      Top = 52
      Width = 48
      Height = 12
      Caption = #23458#25143#21517#31216
    end
    object lbl6: TLabel
      Left = 40
      Top = 88
      Width = 48
      Height = 12
      Caption = #24320#31080#21697#21517
    end
    object lbl7: TLabel
      Left = 40
      Top = 124
      Width = 48
      Height = 12
      Caption = #24320#31080#31246#29575
    end
    object lbl8: TLabel
      Left = 301
      Top = 124
      Width = 48
      Height = 12
      Caption = #21457#31080#37329#39069
    end
    object lbl9: TLabel
      Left = 556
      Top = 52
      Width = 48
      Height = 12
      Caption = #32463' '#21150' '#20154
    end
    object lbl10: TLabel
      Left = 562
      Top = 124
      Width = 48
      Height = 12
      Caption = #25910' '#31080' '#20154
    end
    object lbl11: TLabel
      Left = 40
      Top = 160
      Width = 48
      Height = 12
      Caption = #20854#20182#22791#27880
    end
    object lbl12: TLabel
      Left = 41
      Top = 321
      Width = 48
      Height = 12
      Caption = #38468#20214#25991#20214
    end
    object Label11: TLabel
      Left = 562
      Top = 15
      Width = 48
      Height = 12
      Caption = #35746' '#21333' '#21495
    end
    object boxFPHM: TcxDBTextEdit
      Left = 94
      Top = 13
      DataBinding.DataField = #21457#31080#21495#30721
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 171
    end
    object BoxKPRQ: TcxDBDateEdit
      Left = 355
      Top = 13
      DataBinding.DataField = #24320#31080#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 171
    end
    object BoxJBR: TcxDBComboBox
      Left = 616
      Top = 49
      DataBinding.DataField = #32463#21150#20154
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 171
    end
    object BoxKHJC: TcxDBButtonEdit
      Left = 94
      Top = 49
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxKHJCPropertiesButtonClick
      Properties.OnValidate = BoxKHJCPropertiesValidate
      TabOrder = 3
      Width = 171
    end
    object BoxKHMC: TcxDBTextEdit
      Left = 355
      Top = 49
      DataBinding.DataField = #23458#25143#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 171
    end
    object BoxKPPM: TcxDBTextEdit
      Left = 94
      Top = 85
      DataBinding.DataField = #24320#31080#21697#21517
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 699
    end
    object BoxTAX: TcxDBCurrencyEdit
      Left = 94
      Top = 121
      DataBinding.DataField = #31246#29575
      DataBinding.DataSource = dsMain
      Properties.DisplayFormat = '0%'
      TabOrder = 6
      Width = 171
    end
    object BoxFPJE: TcxDBCurrencyEdit
      Left = 355
      Top = 121
      DataBinding.DataField = #21457#31080#37329#39069
      DataBinding.DataSource = dsMain
      Properties.DisplayFormat = ',0.00;-,0.00'
      TabOrder = 7
      Width = 171
    end
    object BoxSPR: TcxDBComboBox
      Left = 616
      Top = 121
      DataBinding.DataField = #25910#31080#20154
      DataBinding.DataSource = dsMain
      TabOrder = 8
      Width = 171
    end
    object BoxMemo: TcxDBMemo
      Left = 94
      Top = 157
      DataBinding.DataField = #22791#27880
      DataBinding.DataSource = dsMain
      TabOrder = 9
      Height = 148
      Width = 699
    end
    object PnlAttach: TAutoPanel
      Left = 93
      Top = 311
      Width = 700
      Height = 90
      BevelInner = bvLowered
      TabOrder = 10
      object pnlTool: TAutoPanel
        Left = 600
        Top = 2
        Width = 98
        Height = 86
        Align = alRight
        BevelInner = bvLowered
        TabOrder = 0
        object btnaddattach: TSpeedButton
          Left = 14
          Top = 8
          Width = 71
          Height = 22
          Cursor = crHandPoint
          Caption = '+ '#28155#21152#25991#20214
          Flat = True
          OnClick = btnaddattachClick
        end
        object btndelattach: TSpeedButton
          Left = 14
          Top = 32
          Width = 71
          Height = 22
          Cursor = crHandPoint
          Caption = '- '#21024#38500#25991#20214
          Flat = True
          OnClick = btndelattachClick
        end
        object btndownattach: TSpeedButton
          Left = 14
          Top = 56
          Width = 71
          Height = 22
          Cursor = crHandPoint
          Caption = '~ '#19979#36733#25991#20214
          Flat = True
          OnClick = btndownattachClick
        end
      end
      object lstAttach: TListBox
        Left = 2
        Top = 2
        Width = 598
        Height = 86
        Align = alClient
        ItemHeight = 12
        TabOrder = 1
        OnDblClick = lstAttachDblClick
      end
    end
    object DDHBox: TcxDBButtonEdit
      Left = 616
      Top = 13
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      TabOrder = 11
      Width = 171
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 448
    inherited QSBtn: TBitBtn
      TabOrder = 0
    end
    inherited unQSBtn: TBitBtn
      TabOrder = 1
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
    inherited BitBtn2: TBitBtn
      TabOrder = 2
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * from '#21457#31080#35760#24405
      'Where ID=0')
  end
end
