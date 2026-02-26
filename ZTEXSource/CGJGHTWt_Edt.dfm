inherited FrmCGJGHTWtEdt: TFrmCGJGHTWtEdt
  Caption = #22996#25176#21152#24037#20070
  ExplicitWidth = 320
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 12
  inherited FrameSignRS1: TFrameSignRS [1]
  end
  inherited MsgPnl: TAutoPanel [2]
  end
  inherited AutoPanel1: TAutoPanel [3]
    inherited TtlLbl: TcxLabel
      Caption = #22996#25176#21152#24037#20070
      Style.IsFontAssigned = True
      ExplicitWidth = 114
      ExplicitHeight = 21
    end
    inherited NoBox: TcxButtonEdit
      ExplicitHeight = 21
    end
    inherited htLxBox: TcxDBComboBox
      ExplicitHeight = 20
    end
  end
  inherited AutoPanel2: TAutoPanel [4]
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited PnlTop: TAutoPanel [5]
    inherited cxDBDateEdit1: TcxDBDateEdit
      ExplicitHeight = 20
    end
    inherited GFJCBox: TcxDBButtonEdit
      ExplicitHeight = 20
    end
    inherited cxDBTextEdit1: TcxDBTextEdit
      ExplicitHeight = 20
    end
    inherited cxDBTextEdit2: TcxDBTextEdit
      ExplicitHeight = 20
    end
    inherited cxDBTextEdit3: TcxDBTextEdit
      ExplicitHeight = 20
    end
    inherited XFJCBox: TcxDBComboBox
      ExplicitHeight = 20
    end
    inherited XFDBBox: TcxDBComboBox
      ExplicitHeight = 20
    end
    inherited JHRQBox: TcxDBDateEdit
      ExplicitHeight = 20
    end
    inherited cxDBTextEdit4: TcxDBTextEdit
      ExplicitHeight = 20
    end
    inherited DDHBox: TcxDBButtonEdit
      ExplicitHeight = 20
    end
    inherited cxDBTextEdit5: TcxDBTextEdit
      ExplicitHeight = 20
    end
    inherited GCPOHBox: TcxDBTextEdit
      ExplicitHeight = 20
    end
    inherited PMJXbox: TcxDBTextEdit
      ExplicitHeight = 20
    end
    inherited BBBox: TcxDBComboBox
      ExplicitHeight = 20
    end
  end
  inherited PnlMx: TAutoPanel [6]
    inherited cxGrid1: TcxGrid
      LevelTabs.Style = 9
      RootLevelOptions.DetailTabsPosition = dtpTop
      object View2: TcxGridDBTableView [1]
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsFLMX
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnFiltering = False
        OptionsCustomize.ColumnGrouping = False
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnMoving = False
        OptionsCustomize.ColumnSorting = False
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsView.GroupByBox = False
        object View2XH: TcxGridDBColumn
          DataBinding.FieldName = #24207#21495
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 56
        end
        object View2DSEP: TcxGridDBColumn
          DataBinding.FieldName = #25551#36848
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View2CPBHPropertiesButtonClick
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View2CPMCPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2YFS: TcxGridDBColumn
          DataBinding.FieldName = #24212#21457#25968
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 60
        end
        object View2SLDW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 60
        end
        object View2SFS1: TcxGridDBColumn
          DataBinding.FieldName = #23454#21457#25968'1'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View2SFS1PropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 60
        end
        object View2SFS2: TcxGridDBColumn
          DataBinding.FieldName = #23454#21457#25968'2'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View2SFS2PropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 60
        end
        object View2SFHJ: TcxGridDBColumn
          DataBinding.FieldName = #23454#21457#21512#35745
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 60
        end
        object View2FLR: TcxGridDBColumn
          DataBinding.FieldName = #21457#26009#20154
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
      end
      inherited Level1: TcxGridLevel
        Caption = #22996#25176#21830#21697#26126#32454
      end
      object Level2: TcxGridLevel
        Caption = #38754#36741#26009#26126#32454
        GridView = View2
      end
    end
  end
  inherited GroupBox1: TGroupBox [7]
    inherited TKMemo: TcxDBMemo
      Style.IsFontAssigned = True
    end
  end
  inherited PnlQs: TAutoPanel [8]
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited ClassTimer: TTimer
    Left = 446
    Top = 291
  end
  inherited cdsMain: TADOQuery
    Left = 414
    Top = 259
  end
  inherited dsMain: TDataSource
    Left = 478
    Top = 259
  end
  inherited cdsDtl: TADOQuery
    Left = 382
    Top = 259
  end
  inherited dsDtl: TDataSource
    Left = 254
    Top = 291
  end
  inherited ActionList1: TActionList
    Left = 254
    Top = 259
  end
  inherited PopupMenu1: TPopupMenu
    Left = 350
    Top = 291
  end
  inherited FontDialog1: TFontDialog
    Left = 286
    Top = 291
  end
  inherited OpenTimer: TTimer
    Left = 510
    Top = 291
  end
  inherited POPMustInPut: TPopupMenu
    Left = 318
    Top = 291
  end
  inherited cxMenu1: TcxGridPopupMenu
    Left = 446
    Top = 259
  end
  inherited FlashTimer: TTimer
    Left = 478
    Top = 291
  end
  inherited cdsPics: TADOQuery
    Left = 350
    Top = 259
  end
  inherited RMPics: TRMDBDataSet
    Left = 414
    Top = 291
  end
  inherited cdsHXMX: TADOQuery
    Left = 318
    Top = 259
  end
  inherited dsHXMX: TDataSource
    Left = 510
    Top = 259
  end
  inherited RMHXMX: TRMDBDataSet
    Left = 382
    Top = 291
  end
  object cdsFLMX: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    AfterDelete = cdsMainAfterEdit
    OnNewRecord = cdsDtlNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * from '#37319#36141#21152#24037#21512#21516#36741#26009#26126#32454' Where '#21512#21516#21495'='#39#39' ORDER BY '#24207#21495)
    Left = 286
    Top = 259
  end
  object dsFLMX: TDataSource
    DataSet = cdsFLMX
    Left = 542
    Top = 259
  end
end
