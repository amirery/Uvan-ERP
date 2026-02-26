inherited FrmTSQREdt: TFrmTSQREdt
  Caption = #36864#31246#30830#35748#32534#36753
  ClientHeight = 576
  ClientWidth = 800
  ExplicitWidth = 816
  ExplicitHeight = 614
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 800
    ExplicitWidth = 800
    inherited TtlLbl: TcxLabel
      Left = 332
      Caption = #36864#31246#30830#35748#32534#36753
      Style.IsFontAssigned = True
      ExplicitLeft = 332
      ExplicitWidth = 136
      ExplicitHeight = 21
    end
    inherited NoBox: TcxButtonEdit
      ExplicitHeight = 21
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 540
    Width = 800
    ExplicitTop = 540
    ExplicitWidth = 800
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 121
      ExplicitHeight = 21
    end
  end
  inherited MsgPnl: TAutoPanel
    TabOrder = 5
  end
  object PnlMain: TAutoPanel [3]
    Left = 0
    Top = 35
    Width = 800
    Height = 469
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitHeight = 505
    object Bevel1: TBevel
      Left = 2
      Top = 2
      Width = 796
      Height = 41
      Align = alTop
      Shape = bsBottomLine
      ExplicitLeft = 1
    end
    object Label2: TLabel
      Left = 12
      Top = 15
      Width = 48
      Height = 12
      Caption = #21046#21333#26085#26399
    end
    object Label3: TLabel
      Left = 200
      Top = 15
      Width = 48
      Height = 12
      Caption = #21040#36134#26085#26399
    end
    object Label4: TLabel
      Left = 382
      Top = 15
      Width = 72
      Height = 12
      Caption = #23454#38469#36864#31246#37329#39069
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 602
      Top = 15
      Width = 48
      Height = 12
      Caption = #20813#25269#37329#39069
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 63
      Top = 12
      DataBinding.DataField = #21046#21333#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 121
    end
    object cxDBDateEdit2: TcxDBDateEdit
      Left = 249
      Top = 12
      DataBinding.DataField = #21040#36134#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 121
    end
    object cxGroupBox1: TcxGroupBox
      Left = 2
      Top = 43
      Align = alClient
      Caption = #26412#27425#36864#31246#30456#20851#30003#25253#35760#24405
      TabOrder = 4
      Height = 424
      Width = 796
      object cxGrid1: TcxGrid
        Left = 2
        Top = 17
        Width = 792
        Height = 369
        Align = alClient
        TabOrder = 0
        ExplicitHeight = 405
        object View1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          OnEditing = View1Editing
          OnFocusedItemChanged = View1FocusedItemChanged
          DataController.DataSource = dsDtl
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = '0'#26465#35760#24405
              Kind = skCount
              FieldName = #21457#31080#21495
              Column = View1FPH
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #25253#21333#37329#39069
              Column = View1BDJE
            end
            item
              Format = ',0.00;-,0.00'
              Kind = skSum
              FieldName = #36864#31246#37329#39069
              Column = View1TSJE
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnGrouping = False
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Appending = True
          OptionsSelection.MultiSelect = True
          OptionsView.NavigatorOffset = 10
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View1QR: TcxGridDBColumn
            DataBinding.FieldName = #36864#31246#30830#35748
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Glyph.Data = {
              36090000424D3609000000000000360000002800000030000000100000000100
              18000000000000090000C40E0000C40E00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000FFFFFFFFFFFF000000
              0000000000000000000000000000000000000000000000000000000000000000
              00000000000000FFFFFFFFFFFF00000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000FFFFFFFFFFFF000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
              C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3
              C6C6C3C6000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
              FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000FFFFFFFFFFFF000000C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6
              C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6000000FFFFFFFFFFFF000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFF0000000000FF00
              0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
              C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3
              C6C6C3C6000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
              FFFFFFFFFFFF0000000000FF0000FF0000FF000000FFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000FFFFFFFFFFFF000000C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6
              C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6000000FFFFFFFFFFFF000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF0000000000FF0000FF0000FF00
              00FF0000FF000000FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
              C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3
              C6C6C3C6000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
              FFFFFF0000FF0000FF0000FFFFFFFF0000FF0000FF0000FF000000FFFFFFFFFF
              FFFFFFFF000000FFFFFFFFFFFF000000C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6
              C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6000000FFFFFFFFFFFF000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF0000FF0000FFFFFFFFFFFFFFFF
              FFFF0000FF0000FF0000FF000000FFFFFFFFFFFF000000FFFFFFFFFFFF000000
              C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3
              C6C6C3C6000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000
              00FFFFFF000000FFFFFFFFFFFF000000C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6
              C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6000000FFFFFFFFFFFF000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFF000000FFFFFFFFFFFF000000
              C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3
              C6C6C3C6000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000
              FFFFFFFF000000FFFFFFFFFFFF000000C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6
              C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6000000FFFFFFFFFFFF000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
              C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3
              C6C6C3C6000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFF000000FFFFFFFFFFFF000000C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6
              C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6C6C3C6000000FFFFFFFFFFFF000000
              0000000000000000000000000000000000000000000000000000000000000000
              00000000000000FFFFFFFFFFFF00000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000FFFFFFFFFFFF000000
              0000000000000000000000000000000000000000000000000000000000000000
              00000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Properties.GlyphCount = 3
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 58
          end
          object View1FPH: TcxGridDBColumn
            DataBinding.FieldName = #21457#31080#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1DJRQ: TcxGridDBColumn
            DataBinding.FieldName = #30331#35760#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1BDRQ: TcxGridDBColumn
            DataBinding.FieldName = #25253#21333#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1BDJE: TcxGridDBColumn
            DataBinding.FieldName = #25253#21333#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1BGDH: TcxGridDBColumn
            DataBinding.FieldName = #25253#20851#21333#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1TSBL: TcxGridDBColumn
            DataBinding.FieldName = #36864#31246#27604#20363
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1TSRQ: TcxGridDBColumn
            DataBinding.FieldName = #36864#31246#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1TSJE: TcxGridDBColumn
            DataBinding.FieldName = #36864#31246#37329#39069
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.DisplayFormat = ',0.00;-,0.00'
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1ZDY: TcxGridDBColumn
            DataBinding.FieldName = #21046#21333#21592
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1MEMO: TcxGridDBColumn
            DataBinding.FieldName = #22791#27880
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1QRDH: TcxGridDBColumn
            DataBinding.FieldName = #30830#35748#21333#21495
            Visible = False
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
        end
        object Level1: TcxGridLevel
          GridView = View1
        end
      end
      object AutoPanel3: TAutoPanel
        Left = 2
        Top = 386
        Width = 792
        Height = 36
        Align = alBottom
        BevelInner = bvLowered
        TabOrder = 1
        ExplicitTop = 422
        object Label6: TLabel
          Left = 14
          Top = 14
          Width = 48
          Height = 12
          Caption = #32479#35745#36164#26009
        end
        object Label7: TLabel
          Left = 112
          Top = 14
          Width = 78
          Height = 12
          Caption = #25253#21333#37329#39069#23567#35745':'
        end
        object LblBDJE: TLabel
          Left = 200
          Top = 14
          Width = 24
          Height = 12
          Caption = '0.00'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
        object Label8: TLabel
          Left = 328
          Top = 14
          Width = 78
          Height = 12
          Caption = #36864#31246#37329#39069#23567#35745':'
        end
        object LblTSJE: TLabel
          Left = 416
          Top = 14
          Width = 24
          Height = 12
          Caption = '0.00'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
        end
      end
    end
    object cxDBCalcEdit1: TcxDBCalcEdit
      Left = 456
      Top = 12
      DataBinding.DataField = #23454#38469#36864#31246#37329#39069
      DataBinding.DataSource = dsMain
      Properties.DisplayFormat = ',0.00;-,0.00'
      TabOrder = 2
      Width = 139
    end
    object cxDBCalcEdit2: TcxDBCalcEdit
      Left = 652
      Top = 12
      DataBinding.DataField = #20813#25269#37329#39069
      DataBinding.DataSource = dsMain
      Properties.DisplayFormat = ',0.00;-,0.00'
      TabOrder = 3
      Width = 139
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 504
    Width = 800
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
      'Select * From '#36864#31246#30830#35748#34920' Where ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    AfterPost = cdsDtlAfterPost
    SQL.Strings = (
      'Select * From dbo.'#36864#31246#34920
      'Where 1=1'
      'and ('#30830#35748#21333#21495'='#39#39
      '  Or ISNULL('#36864#31246#30830#35748',0)=0)'
      'Order By '#25253#21333#26085#26399)
  end
end
