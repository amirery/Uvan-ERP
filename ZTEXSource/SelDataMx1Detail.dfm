object FrmSelDataMx1Detail: TFrmSelDataMx1Detail
  Left = 139
  Top = 124
  BorderStyle = bsDialog
  Caption = #36873#25321#21333#35777#25968#25454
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
  object Panel1: TPanel
    Left = 0
    Top = 325
    Width = 600
    Height = 41
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 4
    object Label1: TLabel
      Left = 466
      Top = 6
      Width = 129
      Height = 13
      AutoSize = False
      Caption = #36873#25321#20135#21697#20849':'
    end
    object Label2: TLabel
      Left = 1
      Top = 6
      Width = 117
      Height = 13
      AutoSize = False
      Caption = #20849#35745#20135#21697':'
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
    Left = 415
    Top = 0
    Width = 42
    Height = 325
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 1
    object btnMoveRight: TButton
      Left = 5
      Top = 103
      Width = 33
      Height = 23
      Caption = '>'
      TabOrder = 0
      OnClick = btnMoveRightClick
    end
    object btnMoveRightAll: TButton
      Left = 5
      Top = 140
      Width = 33
      Height = 23
      Caption = '>>'
      TabOrder = 1
      OnClick = btnMoveRightAllClick
    end
    object btnMoveLeft: TButton
      Left = 5
      Top = 177
      Width = 33
      Height = 23
      Caption = '<'
      TabOrder = 2
      OnClick = btnMoveLeftClick
    end
    object btnMoveLeftAll: TButton
      Left = 5
      Top = 215
      Width = 33
      Height = 23
      Caption = '<<'
      TabOrder = 3
      OnClick = btnMoveLeftAllClick
    end
  end
  object CheckList: TCheckListBox
    Left = 457
    Top = 0
    Width = 133
    Height = 325
    Align = alRight
    ItemHeight = 12
    PopupMenu = PopupMenu1
    TabOrder = 2
    OnDblClick = CheckListDblClick
  end
  object CheckList1: TCheckListBox
    Left = 590
    Top = 0
    Width = 10
    Height = 325
    Align = alRight
    ItemHeight = 12
    PopupMenu = PopupMenu1
    TabOrder = 3
    Visible = False
    OnDblClick = CheckListDblClick
  end
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 415
    Height = 325
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    object cxGrid: TcxGrid
      Left = 2
      Top = 2
      Width = 411
      Height = 254
      Align = alClient
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object View1: TcxGridDBTableView
        OnDblClick = btnMoveRightClick
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.Insert.Visible = False
        NavigatorButtons.Delete.Visible = False
        NavigatorButtons.Edit.Visible = False
        NavigatorButtons.Post.Visible = False
        NavigatorButtons.Cancel.Visible = False
        NavigatorButtons.Refresh.Visible = False
        DataController.DataSource = adsMxdatas
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.NavigatorHints = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Navigator = True
        OptionsView.GroupByBox = False
        object View1FPH: TcxGridDBColumn
          DataBinding.FieldName = #21457#31080#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1HTH: TcxGridDBColumn
          DataBinding.FieldName = #21512#21516#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XH: TcxGridDBColumn
          DataBinding.FieldName = #24207#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1ZWMC: TcxGridDBColumn
          DataBinding.FieldName = #20013#25991#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1HGBM: TcxGridDBColumn
          DataBinding.FieldName = #28023#20851#32534#30721
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SLDW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SGDJ: TcxGridDBColumn
          DataBinding.FieldName = #25910#36141#21333#20215
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SGJE: TcxGridDBColumn
          DataBinding.FieldName = #25910#36141#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DJ: TcxGridDBColumn
          DataBinding.FieldName = #21333#20215
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JE: TcxGridDBColumn
          DataBinding.FieldName = #37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1BZFS: TcxGridDBColumn
          DataBinding.FieldName = #21253#35013#26041#24335
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JS: TcxGridDBColumn
          DataBinding.FieldName = #20214#25968
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JSDW: TcxGridDBColumn
          DataBinding.FieldName = #20214#25968#21333#20301
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XH2: TcxGridDBColumn
          DataBinding.FieldName = #31665#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
      object Level1: TcxGridLevel
        GridView = View1
      end
    end
    object cxMemo1: TcxMemo
      Left = 2
      Top = 264
      Align = alBottom
      ParentFont = False
      Properties.ReadOnly = True
      Properties.ScrollBars = ssVertical
      Style.Color = clBtnFace
      TabOrder = 1
      Height = 59
      Width = 411
    end
    object cxSplitter1: TcxSplitter
      Left = 2
      Top = 256
      Width = 411
      Height = 8
      HotZoneClassName = 'TcxSimpleStyle'
      AlignSplitter = salBottom
      Control = cxMemo1
      ExplicitWidth = 8
    end
  end
  object cxGridMenu1: TcxGridPopupMenu
    Grid = cxGrid
    PopupMenus = <>
    Left = 64
    Top = 64
  end
  object adsMxdata: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = adsMxdataAfterOpen
    CommandText = 'Select * From '#26126#32454#25968#25454#19968' Where '#21457#31080#21495'='#39#39
    CommandTimeout = 0
    Parameters = <>
    Left = 176
    Top = 184
  end
  object adsMxdatas: TDataSource
    DataSet = adsMxdata
    Left = 232
    Top = 184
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
end
