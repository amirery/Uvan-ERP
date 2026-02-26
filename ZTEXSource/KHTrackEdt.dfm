inherited FrmKHTrackEdt: TFrmKHTrackEdt
  Caption = #23458#25143#36164#26009#31649#29702
  ClientHeight = 525
  ExplicitWidth = 320
  ExplicitHeight = 563
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited Label1: TLabel
      Caption = #21807#19968#32534#21495':'
    end
    object lbl1: TLabel [3]
      Left = 104
      Top = 11
      Width = 24
      Height = 12
      Caption = #26085#26399
    end
    inherited TtlLbl: TcxLabel
      Caption = #23458#25143#36164#26009#31649#29702
      Style.IsFontAssigned = True
      ExplicitWidth = 136
    end
    inherited NoBox: TcxButtonEdit
      Properties.ReadOnly = True
      Properties.OnValidate = nil
      Style.Color = clSilver
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 136
      Top = 8
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 121
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 453
    TabOrder = 5
    ExplicitTop = 489
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
  end
  inherited MsgPnl: TAutoPanel
    Left = 744
    Top = 147
    ExplicitLeft = 744
    ExplicitTop = 147
  end
  object PnlMain: TAutoPanel [3]
    Left = 0
    Top = 35
    Width = 803
    Height = 418
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 3
    ExplicitTop = 34
    ExplicitHeight = 454
    object lbl2: TLabel
      Left = 216
      Top = 16
      Width = 52
      Height = 12
      Caption = #23458#25143#31616#31216
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lbl3: TLabel
      Left = 420
      Top = 16
      Width = 48
      Height = 12
      Caption = #23458#25143#21517#31216
    end
    object lbl4: TLabel
      Left = 16
      Top = 42
      Width = 48
      Height = 12
      Caption = #23458#25143#31867#22411
    end
    object lbl5: TLabel
      Left = 216
      Top = 42
      Width = 48
      Height = 12
      Caption = #23458#25143#26469#28304
    end
    object lbl6: TLabel
      Left = 420
      Top = 42
      Width = 48
      Height = 12
      Caption = #32852' '#31995' '#20154
    end
    object lbl7: TLabel
      Left = 16
      Top = 68
      Width = 48
      Height = 12
      Caption = #23458#25143#37038#31665
    end
    object lbl8: TLabel
      Left = 420
      Top = 68
      Width = 48
      Height = 12
      Caption = #32852#31995#26041#24335
    end
    object lbl9: TLabel
      Left = 16
      Top = 94
      Width = 48
      Height = 12
      Caption = #20844#21496#32593#31449
    end
    object lbl10: TLabel
      Left = 420
      Top = 94
      Width = 48
      Height = 12
      Caption = #23458#25143#24066#22330
    end
    object lbl11: TLabel
      Left = 16
      Top = 120
      Width = 48
      Height = 12
      Caption = #23458#25143#22320#22336
    end
    object lbl12: TLabel
      Left = 420
      Top = 120
      Width = 48
      Height = 12
      Caption = #26159#21542#19979#21333
    end
    object lbl13: TLabel
      Left = 16
      Top = 196
      Width = 48
      Height = 24
      Caption = #37319#36141#25110#35810#13#10#20215#20135#21697
    end
    object lbl14: TLabel
      Left = 420
      Top = 282
      Width = 48
      Height = 12
      Caption = #25104#20132#35746#21333
    end
    object lbl15: TLabel
      Left = 16
      Top = 282
      Width = 48
      Height = 12
      Caption = #25104#20132#26102#38388
    end
    object lbl16: TLabel
      Left = 420
      Top = 196
      Width = 48
      Height = 24
      Caption = #19979#21333#32047#35745#13#10#37329#39069
    end
    object lbl17: TLabel
      Left = 16
      Top = 357
      Width = 48
      Height = 12
      Caption = #20854#20182#22791#27880
    end
    object lbl18: TLabel
      Left = 620
      Top = 120
      Width = 48
      Height = 12
      Caption = #19994' '#21153' '#21592
    end
    object Label2: TLabel
      Left = 16
      Top = 15
      Width = 52
      Height = 12
      Caption = #23458#25143#22269#21035
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 16
      Top = 146
      Width = 42
      Height = 12
      Caption = #24320#21457#20154'2'
    end
    object Label4: TLabel
      Left = 220
      Top = 146
      Width = 42
      Height = 12
      Caption = #24320#21457#20154'3'
    end
    object Label5: TLabel
      Left = 420
      Top = 146
      Width = 42
      Height = 12
      Caption = #24320#21457#20154'4'
    end
    object Label6: TLabel
      Left = 620
      Top = 146
      Width = 48
      Height = 12
      Caption = #19979#21333#21608#26399
    end
    object Label7: TLabel
      Left = 16
      Top = 169
      Width = 48
      Height = 12
      Caption = #36319#36827#24773#20917
    end
    object Label8: TLabel
      Left = 620
      Top = 94
      Width = 48
      Height = 12
      Caption = #37096'    '#38376
    end
    object boxKHJC: TcxDBTextEdit
      Left = 270
      Top = 13
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 121
    end
    object BoxKHMC: TcxDBTextEdit
      Left = 474
      Top = 13
      DataBinding.DataField = #23458#25143#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 321
    end
    object BoxKhdj: TcxDBComboBox
      Left = 70
      Top = 39
      DataBinding.DataField = #23458#25143#31561#32423
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 121
    end
    object BoxKhly: TcxDBComboBox
      Left = 270
      Top = 39
      DataBinding.DataField = #26469#28304
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 121
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 474
      Top = 39
      DataBinding.DataField = #32852#31995#20154
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 321
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 474
      Top = 65
      DataBinding.DataField = #32852#31995#26041#24335
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 321
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 70
      Top = 65
      DataBinding.DataField = #37038#31665
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 321
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 70
      Top = 91
      DataBinding.DataField = #20844#21496#32593#31449
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 321
    end
    object cxDBTextEdit7: TcxDBTextEdit
      Left = 474
      Top = 91
      DataBinding.DataField = #24066#22330
      DataBinding.DataSource = dsMain
      TabOrder = 8
      Width = 121
    end
    object cxDBTextEdit8: TcxDBTextEdit
      Left = 70
      Top = 117
      DataBinding.DataField = #22320#22336
      DataBinding.DataSource = dsMain
      TabOrder = 9
      Width = 321
    end
    object BoxCJZT: TcxDBComboBox
      Left = 474
      Top = 117
      DataBinding.DataField = #25104#20132#29366#24577
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #26410#25104#20132
        #24050#25104#20132)
      TabOrder = 10
      Width = 121
    end
    object cxDBMemo1: TcxDBMemo
      Left = 70
      Top = 282
      DataBinding.DataField = #25104#20132#26102#38388
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssBoth
      TabOrder = 11
      Height = 66
      Width = 321
    end
    object cxDBMemo2: TcxDBMemo
      Left = 474
      Top = 282
      DataBinding.DataField = #25104#20132#35746#21333
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssBoth
      TabOrder = 12
      Height = 66
      Width = 321
    end
    object cxDBMemo3: TcxDBMemo
      Left = 70
      Top = 189
      DataBinding.DataField = #37319#36141#20135#21697
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssBoth
      TabOrder = 13
      Height = 89
      Width = 321
    end
    object cxDBMemo4: TcxDBMemo
      Left = 474
      Top = 189
      DataBinding.DataField = #25104#20132#37329#39069
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssBoth
      TabOrder = 14
      Height = 89
      Width = 321
    end
    object cxDBMemo5: TcxDBMemo
      Left = 70
      Top = 354
      DataBinding.DataField = #22791#27880
      DataBinding.DataSource = dsMain
      Properties.ScrollBars = ssBoth
      TabOrder = 15
      Height = 89
      Width = 725
    end
    object BoxKFR: TcxDBComboBox
      Left = 674
      Top = 117
      DataBinding.DataField = #24320#21457#20154
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #26410#25104#20132
        #24050#25104#20132)
      TabOrder = 16
      Width = 121
    end
    object BoxKHGB: TcxDBComboBox
      Left = 70
      Top = 13
      DataBinding.DataField = #23458#25143#22269#21035
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #26410#25104#20132
        #24050#25104#20132)
      TabOrder = 17
      Width = 121
    end
    object BoxKFR2: TcxDBComboBox
      Left = 70
      Top = 143
      DataBinding.DataField = #24320#21457#20154'2'
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #26410#25104#20132
        #24050#25104#20132)
      TabOrder = 18
      Width = 121
    end
    object BoxKFR3: TcxDBComboBox
      Left = 270
      Top = 143
      DataBinding.DataField = #24320#21457#20154'3'
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #26410#25104#20132
        #24050#25104#20132)
      TabOrder = 19
      Width = 121
    end
    object BoxKFR4: TcxDBComboBox
      Left = 474
      Top = 143
      DataBinding.DataField = #24320#21457#20154'4'
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #26410#25104#20132
        #24050#25104#20132)
      TabOrder = 20
      Width = 121
    end
    object BoxXDZQ: TcxDBComboBox
      Left = 674
      Top = 143
      DataBinding.DataField = #19979#21333#21608#26399
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #19968#20010#26376
        #20004#20010#26376
        #19977#20010#21608
        #21322#24180
        #20061#20010#26376
        #19968#24180
        #20004#24180
        #19977#24180)
      TabOrder = 21
      Width = 121
    end
    object BoxGJQK: TcxDBTextEdit
      Left = 70
      Top = 166
      DataBinding.DataField = #36319#36827#24773#20917
      DataBinding.DataSource = dsMain
      TabOrder = 22
      Width = 723
    end
    object BoxDept: TcxDBComboBox
      Left = 674
      Top = 91
      DataBinding.DataField = #37096#38376#21517#31216
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #20256#32479#22806#36152
        #22269#38469#31449
        '1688'#22269#20869#31449)
      TabOrder = 23
      Width = 121
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 489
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
  inherited ClassTimer: TTimer
    Left = 132
    Top = 132
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * from '#23458#25143#36319#36394#34920' Where uuid='#39#39)
    Left = 132
    Top = 100
  end
  inherited dsMain: TDataSource
    Left = 228
    Top = 100
  end
  inherited cdsDtl: TADOQuery
    Left = 100
    Top = 100
  end
  inherited dsDtl: TDataSource
    Left = 196
    Top = 100
  end
  inherited OpenTimer: TTimer
    Left = 164
    Top = 132
  end
  inherited POPMustInPut: TPopupMenu
    Left = 100
    Top = 132
  end
  inherited cxMenu1: TcxGridPopupMenu
    Left = 164
    Top = 100
  end
end
