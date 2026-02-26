object FrmManRightSet: TFrmManRightSet
  Left = 0
  Top = 0
  Caption = #20154#21592#31867#22411#26435#38480#34920
  ClientHeight = 482
  ClientWidth = 754
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter
    Left = 185
    Top = 41
    Height = 441
    ExplicitLeft = 240
    ExplicitTop = 160
    ExplicitHeight = 100
  end
  object Pnltop: TAutoPanel
    Left = 0
    Top = 0
    Width = 754
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Bevel2: TBevel
      Left = 219
      Top = 2
      Width = 78
      Height = 37
      Align = alLeft
      Shape = bsRightLine
    end
    object Bevel1: TBevel
      Left = 2
      Top = 2
      Width = 217
      Height = 37
      Align = alLeft
      Shape = bsRightLine
    end
    object Label1: TLabel
      Left = 8
      Top = 15
      Width = 48
      Height = 12
      Caption = #20154#21592#31867#22411
    end
    object saveBtn: TSpeedButton
      Left = 225
      Top = 6
      Width = 64
      Height = 30
      Cursor = crHandPoint
      Caption = #20445#23384
      Enabled = False
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777770080000000800770330888887703077033088888770307703308888877
        0307703300000000030770333333333333077030000000003307703077777777
        0307703077777777030770307777777703077030777777770307703077777777
        0007703077777777070770000000000000077777777777777777}
      OnClick = saveBtnClick
    end
    object ExitBtn: TSpeedButton
      Left = 301
      Top = 7
      Width = 64
      Height = 30
      Cursor = crHandPoint
      Caption = #36864#20986
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
      OnClick = ExitBtnClick
    end
    object ManTypeBox: TcxComboBox
      Left = 59
      Top = 11
      Properties.DropDownListStyle = lsEditFixedList
      Properties.OnChange = ManTypeBoxPropertiesChange
      TabOrder = 0
      Width = 150
    end
  end
  object pnlGrpBox: TGroupBox
    Left = 0
    Top = 41
    Width = 185
    Height = 441
    Align = alLeft
    Caption = #21333#25454#21015#34920' ('#25171'"'#8730'"'#25165#29983#25928')'
    TabOrder = 1
    object BillChkList: TcxCheckListBox
      Left = 2
      Top = 14
      Width = 181
      Height = 314
      Align = alClient
      Items = <>
      TabOrder = 0
      OnClick = BillChkListClick
      OnClickCheck = BillChkListClickCheck
    end
    object AutoGrpBox1: TAutoGrpBox
      Left = 2
      Top = 328
      Width = 181
      Height = 111
      Align = alBottom
      Caption = #21333#25454#23646#24615
      TabOrder = 1
      object Label2: TLabel
        Left = 8
        Top = 21
        Width = 24
        Height = 12
        Caption = #31867#21035
      end
      object Label3: TLabel
        Left = 8
        Top = 43
        Width = 24
        Height = 12
        Caption = #21517#31216
      end
      object Label4: TLabel
        Left = 8
        Top = 67
        Width = 24
        Height = 12
        Caption = #20027#34920
      end
      object Label5: TLabel
        Left = 8
        Top = 89
        Width = 24
        Height = 12
        Caption = #20174#34920
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 36
        Top = 18
        DataBinding.DataField = #31383#20307#31867#21035
        DataBinding.DataSource = sQryClass
        TabOrder = 0
        Width = 141
      end
      object cxDBTextEdit2: TcxDBTextEdit
        Left = 36
        Top = 40
        DataBinding.DataField = #21333#25454#21517#31216
        DataBinding.DataSource = sQryClass
        TabOrder = 1
        Width = 141
      end
      object TblMainBox: TcxDBButtonEdit
        Left = 36
        Top = 62
        DataBinding.DataField = #20027#34920#34920#21517
        DataBinding.DataSource = sQryClass
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = False
        Properties.OnButtonClick = cxDBButtonEdit1PropertiesButtonClick
        TabOrder = 2
        Width = 141
      end
      object TblDtlBox: TcxDBButtonEdit
        Left = 36
        Top = 84
        DataBinding.DataField = #20174#34920#34920#21517
        DataBinding.DataSource = sQryClass
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = False
        Properties.OnButtonClick = cxDBButtonEdit2PropertiesButtonClick
        TabOrder = 3
        Width = 141
      end
    end
  end
  object pnlMain: TAutoPanel
    Left = 188
    Top = 41
    Width = 566
    Height = 441
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 2
    object Splitter2: TSplitter
      Left = 2
      Top = 262
      Width = 562
      Height = 3
      Cursor = crVSplit
      Align = alBottom
      ExplicitTop = 209
      ExplicitWidth = 23
    end
    object TblMainGrpBox: TGroupBox
      Left = 2
      Top = 2
      Width = 562
      Height = 260
      Align = alClient
      Caption = #20027#34920'-'#38480#21046#35775#38382#23383#27573#21015#34920' ('#38480#21046#35831#25171' "'#8730'")'
      TabOrder = 0
      object MainLimitBox: TcxDBCheckListBox
        Left = 2
        Top = 14
        Width = 558
        Height = 244
        Align = alClient
        Columns = 4
        DataBinding.DataSource = sBillRight
        DataBinding.DataField = #20027#34920#38480#21046#23383#27573
        EditValueFormat = cvfCaptions
        Items = <>
        ParentColor = False
        TabOrder = 0
      end
    end
    object TblDtlGrpBox: TGroupBox
      Left = 2
      Top = 265
      Width = 562
      Height = 174
      Align = alBottom
      Caption = #20174#34920'-'#38480#21046#35775#38382#23383#27573#21015#34920' ('#38480#21046#35831#25171' "'#8730'")'
      TabOrder = 1
      object DtlLimitBox: TcxDBCheckListBox
        Left = 2
        Top = 14
        Width = 558
        Height = 158
        Align = alClient
        Columns = 4
        DataBinding.DataSource = sBillRight
        DataBinding.DataField = #34920#26684#38480#21046#23383#27573
        EditValueFormat = cvfCaptions
        Items = <>
        ParentColor = False
        TabOrder = 0
      end
    end
  end
  object OpenTimer1: TTimer
    Interval = 200
    OnTimer = OpenTimer1Timer
    Left = 40
    Top = 144
  end
  object QryClass: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    AfterEdit = QryClassAfterEdit
    Parameters = <>
    SQL.Strings = (
      'Select  * From '#31383#20307#31867#21035#34920
      'Where '#31383#20307#31867#21035'='#39#39)
    Left = 40
    Top = 248
  end
  object sQryClass: TDataSource
    DataSet = QryClass
    Left = 96
    Top = 248
  end
  object BillRight: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = BillRightAfterEdit
    AfterEdit = BillRightAfterEdit
    AfterDelete = BillRightAfterEdit
    Parameters = <>
    SQL.Strings = (
      'Select * From '#21333#25454#26435#38480#34920
      'Where '#20154#21592#31867#22411'='#39#39' '
      'Order By '#21333#25454#21517#31216
      '')
    Left = 312
    Top = 144
  end
  object sBillRight: TDataSource
    DataSet = BillRight
    Left = 368
    Top = 144
  end
end
