inherited FrmYHZEdt: TFrmYHZEdt
  Caption = #38134#34892#36134#32534#36753
  ExplicitWidth = 320
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited TtlLbl: TcxLabel
      Caption = #38134#34892#36134#32534#36753
      Style.IsFontAssigned = True
      ExplicitWidth = 114
    end
  end
  inherited AutoPanel2: TAutoPanel
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited PnlHdr: TAutoPanel
    Height = 41
    ExplicitHeight = 41
    object Label2: TLabel
      Left = 16
      Top = 15
      Width = 48
      Height = 12
      Caption = #21046#21333#26085#26399
    end
    object Label3: TLabel
      Left = 205
      Top = 15
      Width = 48
      Height = 12
      Caption = #20250#35745#24180#26376
    end
    object Label4: TLabel
      Left = 392
      Top = 15
      Width = 48
      Height = 12
      Caption = #20844#21496#38134#34892
    end
    object LblQCYE: TLabel
      Left = 584
      Top = 16
      Width = 48
      Height = 12
      Cursor = crHandPoint
      Caption = #26399#21021#20313#39069
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      OnClick = LblQCYEClick
    end
    object BoxZDRQ: TcxDBDateEdit
      Left = 66
      Top = 13
      DataBinding.DataField = #21046#21333#26085#26399
      DataBinding.DataSource = dsMain
      Properties.OnCloseUp = BoxZDRQPropertiesCloseUp
      TabOrder = 0
      Width = 121
    end
    object BoxYeaMon: TcxDBTextEdit
      Left = 256
      Top = 13
      DataBinding.DataField = #24180#26376
      DataBinding.DataSource = dsMain
      Properties.OnValidate = BoxYeaMonPropertiesValidate
      TabOrder = 1
      Width = 121
    end
    object BoxGSMC: TcxDBComboBox
      Left = 448
      Top = 13
      DataBinding.DataField = #20844#21496
      DataBinding.DataSource = dsMain
      Properties.DropDownListStyle = lsEditFixedList
      Properties.Items.Strings = (
        #20840#37096)
      Properties.OnValidate = BoxGSMCPropertiesValidate
      TabOrder = 2
      Width = 121
    end
    object BoxQCYE: TcxCurrencyEdit
      Left = 640
      Top = 13
      Properties.DisplayFormat = ',0.00;-,0.00'
      Properties.ReadOnly = True
      Style.Color = 16776176
      TabOrder = 3
      OnDblClick = BoxQCYEDblClick
      Width = 137
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 76
    Height = 467
    ExplicitTop = 76
    ExplicitHeight = 408
    inherited PnlTool: TAutoPanel
      Height = 404
      ExplicitHeight = 404
      inherited InportRecBtn: TSpeedButton
        Enabled = False
      end
      inherited CopyRecBtn: TSpeedButton
        Top = 142
        ExplicitTop = 142
      end
      inherited CutRecBtn: TSpeedButton
        Top = 162
        ExplicitTop = 162
      end
      inherited PasteRecBtn: TSpeedButton
        Top = 182
        ExplicitTop = 182
      end
      inherited InsertRecBtn: TSpeedButton
        Top = 202
        ExplicitTop = 202
      end
    end
    inherited cxGrid1: TcxGrid
      Height = 404
      ExplicitHeight = 404
      inherited View1: TcxGridDBTableView
        OnFocusedItemChanged = View1FocusedItemChanged
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '0'#26465#35760#24405
            Kind = skCount
            FieldName = #20107#39033#25688#35201
            Column = View1SXZY
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = #25910#20837
            Column = View1SR
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = #25903#20986
            Column = View1ZC
          end>
        object View1RQ: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1PZBH: TcxGridDBColumn
          DataBinding.FieldName = #20973#35777#32534#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SXZY: TcxGridDBColumn
          DataBinding.FieldName = #20107#39033#25688#35201
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 250
        end
        object View1SR: TcxGridDBColumn
          DataBinding.FieldName = #25910#20837
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object View1ZC: TcxGridDBColumn
          DataBinding.FieldName = #25903#20986
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object View1YE: TcxGridDBColumn
          DataBinding.FieldName = #20313#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Styles.Content = SvData.cxStyle1
          Width = 100
        end
      end
    end
  end
  inherited PnlQs: TAutoPanel
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
    inherited BitBtn2: TBitBtn
      TabOrder = 2
    end
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    AfterPost = cdsDtlAfterPost
    SQL.Strings = (
      'Select * From '#29616#37329#36134#26126#32454' '
      'Where ID=0 '
      'Order By '#24207#21495' ')
  end
end
