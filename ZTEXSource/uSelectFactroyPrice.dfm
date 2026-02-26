object FrmSelectFactroyPrice: TFrmSelectFactroyPrice
  Left = 166
  Top = 96
  BorderStyle = bsDialog
  Caption = #36873#25321#21378#23478#20215#26684
  ClientHeight = 366
  ClientWidth = 600
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter2: TSplitter
    Left = 422
    Top = 0
    Height = 325
    Align = alRight
  end
  object Panel1: TPanel
    Left = 0
    Top = 325
    Width = 600
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    object Label1: TLabel
      Left = 466
      Top = 6
      Width = 129
      Height = 13
      AutoSize = False
      Caption = #36873#25321#30340#20135#21697#20215#26684':'
    end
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
  object Panel2: TPanel
    Left = 425
    Top = 0
    Width = 42
    Height = 325
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 1
    object btnMoveRight: TButton
      Left = 5
      Top = 79
      Width = 33
      Height = 23
      Caption = '>'
      TabOrder = 0
      OnClick = btnMoveRightClick
    end
    object btnMoveRightAll: TButton
      Left = 5
      Top = 280
      Width = 33
      Height = 23
      Caption = '<'
      TabOrder = 1
      OnClick = btnMoveLeftClick
    end
    object btnMoveLeft: TButton
      Left = 5
      Top = 113
      Width = 33
      Height = 23
      Caption = '<'
      TabOrder = 2
      OnClick = btnMoveLeftClick
    end
    object btnMoveLeftAll: TButton
      Left = 5
      Top = 251
      Width = 33
      Height = 23
      Caption = '>'
      TabOrder = 3
      OnClick = btnMoveLeftAllClick
    end
  end
  object CheckList: TCheckListBox
    Left = 467
    Top = 0
    Width = 133
    Height = 325
    Align = alRight
    ItemHeight = 12
    PopupMenu = PopupMenu1
    TabOrder = 2
    OnDblClick = CheckListDblClick
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 422
    Height = 325
    Align = alClient
    BevelOuter = bvLowered
    Caption = 'Panel3'
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 1
      Top = 177
      Width = 420
      Height = 3
      Cursor = crVSplit
      Align = alTop
    end
    object GridChinaClient: TcxGrid
      Left = 1
      Top = 180
      Width = 420
      Height = 144
      Align = alClient
      TabOrder = 0
      object TVChinaClient: TcxGridDBTableView
        OnDblClick = btnMoveLeftAllClick
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsChinaClient
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        object TVChinaClientCPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          Width = 100
        end
        object TVChinaClientKHMC: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#21517#31216
          Width = 100
        end
        object TVChinaClientJGRQ: TcxGridDBColumn
          DataBinding.FieldName = #20215#26684#26085#26399
          Width = 100
        end
        object TVChinaClientRMBJG: TcxGridDBColumn
          DataBinding.FieldName = #20154#27665#24065#20215#26684
          Width = 100
        end
      end
      object LevelChinaClient: TcxGridLevel
        GridView = TVChinaClient
      end
    end
    object GridFactory: TcxGrid
      Left = 1
      Top = 1
      Width = 420
      Height = 176
      Align = alTop
      TabOrder = 1
      object TVFactory: TcxGridDBTableView
        OnDblClick = btnMoveRightClick
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsFactory
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        object TVFactoryCPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          Width = 80
        end
        object TVFactoryCJMC: TcxGridDBColumn
          DataBinding.FieldName = #21378#23478#21517#31216
          Width = 80
        end
        object TVFactoryJGRQ: TcxGridDBColumn
          DataBinding.FieldName = #20215#26684#26085#26399
          Width = 80
        end
        object TVFactoryCJJG: TcxGridDBColumn
          DataBinding.FieldName = #21378#23478#20215#26684
          Width = 80
        end
        object TVFactoryDBColumn1: TcxGridDBColumn
          DataBinding.FieldName = #32654#20803#20215#26684
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0.00;-$,0.00'
          Width = 80
        end
        object TVFactoryZWMC: TcxGridDBColumn
          DataBinding.FieldName = #20013#25991#21517#31216
          Width = 80
        end
        object TVFactoryCJBH: TcxGridDBColumn
          DataBinding.FieldName = #21378#23478#32534#21495
          Width = 80
        end
        object TVFactoryBZ: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          Width = 80
        end
      end
      object LevelFactory: TcxGridLevel
        GridView = TVFactory
      end
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 64
    Top = 64
  end
  object adsChinaClient: TADODataSet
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
  object dsChinaClient: TDataSource
    DataSet = adsChinaClient
    Left = 136
    Top = 280
  end
  object PopupMenu1: TPopupMenu
    MenuAnimation = [maTopToBottom]
    Left = 529
    Top = 147
    object mnuItem1: TMenuItem
      Caption = #36873#25321#25152#26377
      ImageIndex = 26
      OnClick = mnuItem1Click
    end
    object N2: TMenuItem
      Caption = #21462#28040#25152#26377
      ImageIndex = 27
      OnClick = N2Click
    end
  end
  object adsFactory: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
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
  object dsFactory: TDataSource
    DataSet = adsFactory
    Left = 200
    Top = 48
  end
end
