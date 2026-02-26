inherited FrmBillYFEdt: TFrmBillYFEdt
  Caption = #35746#21333#36153#29992#32534#36753
  ClientWidth = 1085
  ExplicitWidth = 1101
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 1085
    ExplicitWidth = 1085
    inherited Label1: TLabel
      Left = 575
      Width = 42
      Caption = #21457#31080#21495':'
      ExplicitLeft = 575
      ExplicitWidth = 42
    end
    inherited TtlLbl: TcxLabel
      Left = 332
      Caption = #35746#21333#36153#29992#32534#36753
      Style.IsFontAssigned = True
      ExplicitLeft = 332
      ExplicitWidth = 136
    end
    inherited NoBox: TcxButtonEdit
      Tag = 99
      Properties.ReadOnly = True
      Style.Color = clBtnFace
    end
  end
  inherited AutoPanel2: TAutoPanel
    Width = 1085
    ExplicitWidth = 1085
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
    inherited NewBtn: TBitBtn
      Width = 106
      Visible = False
      ExplicitWidth = 106
    end
    inherited SaveBtn: TBitBtn
      Left = 174
      Width = 106
      ExplicitLeft = 174
      ExplicitWidth = 106
    end
    inherited SaveAsBtn: TBitBtn
      Left = 465
      Width = 106
      Visible = False
      ExplicitLeft = 465
      ExplicitWidth = 106
    end
    inherited DelBtn: TBitBtn
      Left = 611
      Width = 106
      ExplicitLeft = 611
      ExplicitWidth = 106
    end
    inherited PrintBtn: TBitBtn
      Left = 758
      Width = 106
      ExplicitLeft = 758
      ExplicitWidth = 106
    end
    inherited ExitBtn: TBitBtn
      Left = 905
      Width = 106
      ExplicitLeft = 905
      ExplicitWidth = 106
    end
    inherited SubmitBtn: TBitBtn
      Left = 318
      Width = 106
      ExplicitLeft = 318
      ExplicitWidth = 106
    end
  end
  inherited PnlHdr: TAutoPanel
    Width = 1085
    Height = 35
    ExplicitWidth = 1085
    ExplicitHeight = 35
    object Label2: TLabel
      Left = 205
      Top = 12
      Width = 48
      Height = 12
      Caption = #21457#31080#26085#26399
    end
    object Label3: TLabel
      Left = 14
      Top = 12
      Width = 36
      Height = 12
      Caption = #35746#21333#21495
    end
    object Label4: TLabel
      Left = 413
      Top = 12
      Width = 48
      Height = 12
      Caption = #23458#25143#31616#31216
    end
    object Label5: TLabel
      Left = 609
      Top = 11
      Width = 60
      Height = 12
      Caption = #25152#23646#19994#21153#21592
    end
    object DDHBox: TcxComboBox
      Left = 54
      Top = 7
      Properties.OnCloseUp = DDHBoxPropertiesCloseUp
      Properties.OnEditValueChanged = DDHBoxPropertiesEditValueChanged
      Properties.OnValidate = DDHBoxPropertiesValidate
      TabOrder = 1
      Width = 121
    end
    object FPRQBox: TcxDBDateEdit
      Tag = 99
      Left = 260
      Top = 7
      DataBinding.DataField = #21457#31080#26085#26399
      DataBinding.DataSource = dsMain
      Enabled = False
      Style.Color = clBtnFace
      StyleDisabled.BorderColor = clWindowFrame
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
    object KHJCBox: TcxDBTextEdit
      Tag = 99
      Left = 465
      Top = 7
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = dsMain
      Enabled = False
      Style.Color = clBtnFace
      StyleDisabled.BorderColor = clWindowFrame
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object YWYBox: TcxDBTextEdit
      Tag = 99
      Left = 672
      Top = 6
      DataBinding.DataField = #19994#21153#21592#21517#31216
      DataBinding.DataSource = dsMain
      Enabled = False
      Style.Color = clBtnFace
      StyleDisabled.BorderColor = clWindowFrame
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 70
    Width = 1085
    Height = 473
    ExplicitTop = 70
    ExplicitWidth = 1085
    ExplicitHeight = 473
    inherited PnlTool: TAutoPanel
      Left = 1002
      Height = 469
      ExplicitLeft = 1002
      ExplicitHeight = 469
    end
    inherited cxGrid1: TcxGrid
      Width = 1000
      Height = 469
      ExplicitWidth = 1000
      ExplicitHeight = 469
      inherited View1: TcxGridDBTableView
        inherited View1XH: TcxGridDBColumn
          Width = 50
        end
        object View1RQ: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object View1HDMC: TcxGridDBColumn
          Caption = #32467#31639#21333#20301#65288#20844#21496#65289
          DataBinding.FieldName = #36135#20195#21517#31216
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 222
        end
        object View1FYMC: TcxGridDBColumn
          DataBinding.FieldName = #36153#29992#21517#31216
          PropertiesClassName = 'TcxMRUEditProperties'
          Properties.OnButtonClick = View1FYMCPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 218
        end
        object View1KTDH: TcxGridDBColumn
          DataBinding.FieldName = #24555#36882#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 100
        end
        object View1JE: TcxGridDBColumn
          DataBinding.FieldName = #37329#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1Memo: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 300
        end
      end
    end
  end
  inherited PnlQs: TAutoPanel
    Width = 1085
    ExplicitWidth = 1085
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited attGrpBox: TAutoGrpBox
    inherited cxListView1: TcxListView
      Style.IsFontAssigned = True
    end
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    AfterOpen = cdsDtlAfterOpen
    SQL.Strings = (
      'Select * From '#21457#31080#36153#29992#26126#32454' Where ID=0')
  end
end
