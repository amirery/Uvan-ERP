inherited FrmInMoney: TFrmInMoney
  Caption = #32467#27719#35760#24405
  ClientHeight = 528
  ClientWidth = 619
  ExplicitWidth = 635
  ExplicitHeight = 566
  PixelsPerInch = 96
  TextHeight = 12
  inherited MsgPnl: TAutoPanel [0]
    TabOrder = 3
  end
  inherited AutoPanel1: TAutoPanel [1]
    Width = 619
    ExplicitWidth = 619
    inherited Label1: TLabel
      Left = 421
      ExplicitLeft = 421
    end
    inherited TtlLbl: TcxLabel
      Left = 210
      Top = 4
      Caption = #32467#27719#35760#24405#32534#36753
      Style.IsFontAssigned = True
      ExplicitLeft = 210
      ExplicitTop = 4
      ExplicitWidth = 136
      ExplicitHeight = 21
    end
    inherited NoBox: TcxButtonEdit
      Left = 478
      ExplicitLeft = 478
      ExplicitWidth = 121
      ExplicitHeight = 21
      Width = 121
    end
  end
  inherited AutoPanel2: TAutoPanel [2]
    Top = 456
    Width = 619
    TabOrder = 5
    ExplicitTop = 492
    ExplicitWidth = 619
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
  end
  object PnlMain: TAutoPanel [3]
    Left = 0
    Top = 35
    Width = 619
    Height = 421
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitHeight = 457
    object Label2: TLabel
      Left = 11
      Top = 17
      Width = 60
      Height = 12
      Caption = #25910' '#27454' '#26085#26399
    end
    object Label3: TLabel
      Left = 212
      Top = 17
      Width = 60
      Height = 12
      Caption = #21407#22987#21333#25454#21495
      FocusControl = YSDDHBox
    end
    object Label4: TLabel
      Left = 426
      Top = 17
      Width = 48
      Height = 12
      Caption = #20973' '#35777' '#21495
      FocusControl = PZHBox
    end
    object Label5: TLabel
      Left = 212
      Top = 45
      Width = 60
      Height = 12
      Caption = #21457'  '#31080'  '#21495
    end
    object Label6: TLabel
      Left = 11
      Top = 45
      Width = 60
      Height = 12
      Caption = #35746'  '#21333'  '#21495
    end
    object Label7: TLabel
      Left = 426
      Top = 45
      Width = 48
      Height = 12
      Caption = #23458#25143#31616#31216
    end
    object Label9: TLabel
      Left = 11
      Top = 72
      Width = 60
      Height = 12
      Caption = #25152#23646#19994#21153#21592
    end
    object Label10: TLabel
      Left = 212
      Top = 72
      Width = 60
      Height = 12
      Caption = #25910' '#27454' '#31867#22411
    end
    object Label11: TLabel
      Left = 426
      Top = 72
      Width = 48
      Height = 12
      Caption = #27454#39033#39033#30446
    end
    object Label8: TLabel
      Left = 11
      Top = 100
      Width = 60
      Height = 12
      Caption = #22806' '#24065' '#24065#21035
    end
    object Label12: TLabel
      Left = 212
      Top = 100
      Width = 60
      Height = 12
      Caption = #32654' '#37329' '#37329#39069
      FocusControl = MJJEBox
    end
    object Label13: TLabel
      Left = 426
      Top = 100
      Width = 48
      Height = 12
      Caption = #32654#37329#27719#29575
      FocusControl = MJHLBox
    end
    object Label14: TLabel
      Left = 211
      Top = 127
      Width = 60
      Height = 12
      Caption = #20154#27665#24065#37329#39069
      FocusControl = RMBJEBox
    end
    object Label24: TLabel
      Left = 412
      Top = 127
      Width = 66
      Height = 12
      Caption = #25187#36153#37329#39069'($)'
      FocusControl = KHJEBox
    end
    object Label25: TLabel
      Left = 11
      Top = 155
      Width = 60
      Height = 12
      Caption = #25910' '#27454' '#38134#34892
    end
    object Label30: TLabel
      Left = 11
      Top = 182
      Width = 60
      Height = 12
      Caption = #29305' '#27530' '#35828#26126
      FocusControl = TSSMBox
    end
    object Label15: TLabel
      Left = 11
      Top = 210
      Width = 60
      Height = 12
      Caption = #25910' '#27454' '#22791#27880
      FocusControl = SKBZBox
    end
    object Label16: TLabel
      Left = 219
      Top = 155
      Width = 48
      Height = 12
      Caption = #25910' '#27454' '#20154
    end
    object Label17: TLabel
      Left = 11
      Top = 128
      Width = 60
      Height = 12
      Caption = #32467' '#27719' '#26085#26399
    end
    object SKRQBox: TcxDBDateEdit
      Left = 79
      Top = 14
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      Style.BorderStyle = ebs3D
      TabOrder = 0
      Width = 121
    end
    object YSDDHBox: TcxDBTextEdit
      Left = 278
      Top = 14
      DataBinding.DataField = #21407#22987#21333#25454#21495
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 121
    end
    object PZHBox: TcxDBTextEdit
      Left = 478
      Top = 14
      DataBinding.DataField = #20973#35777#21495
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 121
    end
    object FphBox: TcxDBButtonEdit
      Left = 278
      Top = 40
      DataBinding.DataField = #22806#38144#21457#31080#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = FphBoxPropertiesButtonClick
      Style.BorderStyle = ebs3D
      TabOrder = 4
      Width = 121
    end
    object DDHBox: TcxDBButtonEdit
      Left = 79
      Top = 40
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      Properties.OnValidate = DDHBoxPropertiesValidate
      TabOrder = 3
      Width = 121
    end
    object KHJCBox: TcxDBButtonEdit
      Left = 478
      Top = 40
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = KHJCBoxPropertiesButtonClick
      Properties.OnValidate = KHJCBoxPropertiesValidate
      TabOrder = 5
      Width = 121
    end
    object SKLXBox: TcxDBComboBox
      Left = 278
      Top = 68
      DataBinding.DataField = #25910#27454#31867#22411
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 121
    end
    object KXXMBox: TcxDBComboBox
      Left = 478
      Top = 68
      DataBinding.DataField = #27454#39033#39033#30446
      DataBinding.DataSource = dsMain
      TabOrder = 8
      Width = 121
    end
    object WBBBBox: TcxDBComboBox
      Left = 79
      Top = 96
      DataBinding.DataField = #22806#24065#24065#21035
      DataBinding.DataSource = dsMain
      Properties.OnCloseUp = WBBBBoxPropertiesCloseUp
      Properties.OnValidate = WBBBBoxPropertiesValidate
      TabOrder = 9
      Width = 121
    end
    object MJJEBox: TcxDBCurrencyEdit
      Left = 278
      Top = 96
      DataBinding.DataField = #32654#37329#37329#39069
      DataBinding.DataSource = dsMain
      Properties.DisplayFormat = '$,0.00;$-,0.00'
      Properties.OnValidate = MJJEBoxPropertiesValidate
      TabOrder = 10
      Width = 121
    end
    object MJHLBox: TcxDBCurrencyEdit
      Left = 478
      Top = 96
      DataBinding.DataField = #32654#37329#27719#29575
      DataBinding.DataSource = dsMain
      Properties.DecimalPlaces = 6
      Properties.DisplayFormat = ',0.000000'
      Properties.OnValidate = MJHLBoxPropertiesValidate
      TabOrder = 11
      Width = 121
    end
    object RMBJEBox: TcxDBCurrencyEdit
      Left = 279
      Top = 125
      DataBinding.DataField = #20154#27665#24065#37329#39069
      DataBinding.DataSource = dsMain
      TabOrder = 13
      Width = 121
    end
    object KHJEBox: TcxDBCurrencyEdit
      Left = 478
      Top = 125
      DataBinding.DataField = #25187#36153
      DataBinding.DataSource = dsMain
      Properties.DisplayFormat = '$,0.00;$-,0.00'
      TabOrder = 14
      Width = 121
    end
    object SKYHBox: TcxDBComboBox
      Left = 79
      Top = 153
      DataBinding.DataField = #25910#27454#38134#34892
      DataBinding.DataSource = dsMain
      Style.BorderStyle = ebs3D
      TabOrder = 15
      Width = 121
    end
    object TSSMBox: TcxDBTextEdit
      Left = 79
      Top = 181
      DataBinding.DataField = #25910#27454#29305#27530#35828#26126
      DataBinding.DataSource = dsMain
      TabOrder = 17
      Width = 520
    end
    object SKBZBox: TcxDBMemo
      Left = 79
      Top = 209
      DataBinding.DataField = #22791#27880
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssVertical
      TabOrder = 18
      Height = 216
      Width = 520
    end
    object YWYBox: TcxDBComboBox
      Left = 79
      Top = 68
      DataBinding.DataField = #19994#21153#21592#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 121
    end
    object SKRBox: TcxDBComboBox
      Left = 278
      Top = 153
      DataBinding.DataField = #25910#27454#20154
      DataBinding.DataSource = dsMain
      Style.BorderStyle = ebs3D
      TabOrder = 16
      Width = 121
    end
    object JHRQBox: TcxDBDateEdit
      Left = 79
      Top = 125
      DataBinding.DataField = #32467#27719#26085#26399
      DataBinding.DataSource = dsMain
      Style.BorderStyle = ebs3D
      TabOrder = 12
      Width = 121
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 492
    Width = 619
    ExplicitTop = 492
    ExplicitWidth = 619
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
  end
  inherited OpenTimer: TTimer
    Left = 256
    Top = 248
  end
end
