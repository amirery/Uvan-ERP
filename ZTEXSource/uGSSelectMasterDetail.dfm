object FrmSelectMasterDetail: TFrmSelectMasterDetail
  Left = 160
  Top = 96
  BorderStyle = bsSingle
  Caption = #36873#25321
  ClientHeight = 368
  ClientWidth = 606
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 327
    Width = 606
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    object BtnOk: TBitBtn
      Left = 192
      Top = 8
      Width = 75
      Height = 25
      Caption = #30830#23450
      TabOrder = 0
      Kind = bkOK
    end
    object BtnCancel: TBitBtn
      Left = 350
      Top = 8
      Width = 75
      Height = 25
      Caption = #21462#28040
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 384
    Height = 327
    Align = alClient
    BevelOuter = bvLowered
    Caption = 'Panel3'
    TabOrder = 0
    object GridDetail: TcxGrid
      Left = 1
      Top = 169
      Width = 382
      Height = 157
      Align = alClient
      TabOrder = 0
      object TVDetail: TcxGridDBTableView
        OnDblClick = btnMoveRightClick
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsDetail
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
      end
      object LevelDetail: TcxGridLevel
        GridView = TVDetail
      end
    end
    object GridMaster: TcxGrid
      Left = 1
      Top = 1
      Width = 382
      Height = 160
      Align = alTop
      TabOrder = 1
      object TVMaster: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsMaster
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
      end
      object LevelMaster: TcxGridLevel
        GridView = TVMaster
      end
    end
    object cxSplitter2: TcxSplitter
      Left = 1
      Top = 161
      Width = 8
      Height = 8
      HotZoneClassName = 'TcxSimpleStyle'
      AlignSplitter = salTop
      Control = GridMaster
    end
  end
  object Panel4: TPanel
    Left = 425
    Top = 0
    Width = 181
    Height = 327
    Align = alRight
    BevelOuter = bvLowered
    Caption = 'Panel4'
    TabOrder = 2
    object PanelMK: TPanel
      Left = 1
      Top = 1
      Width = 179
      Height = 24
      Align = alTop
      Caption = #36873#25321#30340#20027#34920#32534#21495':'
      TabOrder = 0
    end
    object STMaster: TStaticText
      Left = 1
      Top = 25
      Width = 179
      Height = 16
      Align = alTop
      Caption = ' '
      TabOrder = 1
      ExplicitWidth = 10
    end
    object PanelDK: TPanel
      Left = 1
      Top = 41
      Width = 179
      Height = 24
      Align = alTop
      Caption = #36873#25321#30340#20135#21697':'
      TabOrder = 2
    end
    object CheckList: TListBox
      Left = 1
      Top = 65
      Width = 179
      Height = 261
      Align = alClient
      ItemHeight = 12
      TabOrder = 3
      OnDblClick = ListBox1DblClick
    end
  end
  object Panel2: TPanel
    Left = 384
    Top = 0
    Width = 41
    Height = 327
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 1
    object btnMoveRight: TButton
      Left = 5
      Top = 143
      Width = 33
      Height = 23
      Caption = '>'
      TabOrder = 0
      OnClick = btnMoveRightClick
    end
    object btnMoveLeft: TButton
      Left = 5
      Top = 223
      Width = 33
      Height = 23
      Caption = '<'
      TabOrder = 1
      OnClick = btnMoveLeftClick
    end
    object Button1: TButton
      Left = 5
      Top = 183
      Width = 33
      Height = 23
      Caption = '>>'
      TabOrder = 2
      OnClick = N1Click
    end
    object Button2: TButton
      Left = 5
      Top = 263
      Width = 33
      Height = 23
      Caption = '<<'
      TabOrder = 3
      OnClick = N2Click
    end
  end
  object cxGridPopupMenu: TcxGridPopupMenu
    PopupMenus = <>
    Left = 64
    Top = 64
  end
  object AdsDetail: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    CommandText = 
      'select '#20135#21697#32534#21495'=a.'#20135#21697#32534#21495','#23458#25143#21517#31216'=b.'#20379#26041','#20215#26684#26085#26399'=b.'#31614#35746#26102#38388', '#20154#27665#24065#20215#26684'=a.'#21333#20215#13#10' from '#36141#38144#21512#21516 +
      #26126#32454' as a,'#36141#38144#21512#21516' as b '#13#10'where   a.'#21512#21516#32534#21495'=b.'#21512#21516#32534#21495'  and '#13#10'a.'#20135#21697#32534#21495'=:cpbh'#13#10#13 +
      #10
    CommandTimeout = 0
    Parameters = <
      item
        Name = 'cpbh'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 20
        Value = Null
      end>
    Left = 136
    Top = 232
  end
  object dsDetail: TDataSource
    DataSet = AdsDetail
    Left = 136
    Top = 280
  end
  object PopupMenu1: TPopupMenu
    MenuAnimation = [maTopToBottom]
    Left = 529
    Top = 147
    object N1: TMenuItem
      Caption = #36873#25321#25152#26377
      ImageIndex = 26
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #21462#28040#25152#26377
      ImageIndex = 27
      OnClick = N2Click
    end
  end
  object AdsMaster: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterScroll = AdsMasterAfterScroll
    CommandText = 'select  *  from '#21378#23478#20215#26684' where '#20135#21697#32534#21495'=:cpbh'
    CommandTimeout = 0
    Parameters = <
      item
        Name = 'cpbh'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 20
        Value = Null
      end>
    Left = 280
    Top = 56
  end
  object dsMaster: TDataSource
    DataSet = AdsMaster
    Left = 200
    Top = 48
  end
end
