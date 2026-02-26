inherited FrmSalesEdt: TFrmSalesEdt
  Caption = #38144#21806#21333
  ClientHeight = 553
  ClientWidth = 932
  ExplicitWidth = 948
  ExplicitHeight = 592
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 932
    ExplicitWidth = 932
    inherited Label1: TLabel
      Left = 678
      Caption = #38144#21806#21333#21495':'
      ExplicitLeft = 678
    end
    inherited TtlLbl: TcxLabel
      Left = 431
      Caption = #38144#21806#21333
      Style.IsFontAssigned = True
      ExplicitLeft = 431
      ExplicitWidth = 70
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      Left = 738
      ExplicitLeft = 738
      ExplicitHeight = 20
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 517
    Width = 932
    ExplicitTop = 517
    ExplicitWidth = 932
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
    inherited NewBtn: TBitBtn
      Left = 224
      ExplicitLeft = 224
    end
    inherited SaveBtn: TBitBtn
      Left = 327
      ExplicitLeft = 327
    end
    inherited SaveAsBtn: TBitBtn
      Left = 531
      ExplicitLeft = 531
    end
    inherited DelBtn: TBitBtn
      Left = 634
      ExplicitLeft = 634
    end
    inherited PrintBtn: TBitBtn
      Left = 736
      ExplicitLeft = 736
    end
    inherited ExitBtn: TBitBtn
      Left = 838
      ExplicitLeft = 838
    end
    inherited SubmitBtn: TBitBtn
      Left = 429
      ExplicitLeft = 429
    end
  end
  inherited PnlHdr: TAutoPanel
    Width = 932
    Height = 86
    ExplicitWidth = 932
    ExplicitHeight = 86
    object Label2: TLabel
      Left = 12
      Top = 13
      Width = 54
      Height = 12
      Caption = #21046#21333#26085#26399':'
    end
    object Label3: TLabel
      Left = 213
      Top = 14
      Width = 54
      Height = 12
      Caption = #35746' '#21333' '#21495':'
    end
    object Label4: TLabel
      Left = 12
      Top = 37
      Width = 54
      Height = 12
      Caption = #21457#36135#26085#26399':'
    end
    object Label5: TLabel
      Left = 413
      Top = 14
      Width = 54
      Height = 12
      Caption = #23458#25143#31616#31216':'
    end
    object Label6: TLabel
      Left = 614
      Top = 14
      Width = 54
      Height = 12
      Caption = #23458#25143#21517#31216':'
    end
    object Label7: TLabel
      Left = 213
      Top = 37
      Width = 54
      Height = 12
      Caption = #19994' '#21153' '#21592':'
    end
    object Label8: TLabel
      Left = 413
      Top = 37
      Width = 54
      Height = 12
      Caption = #23458#25143#30005#35805':'
    end
    object Label9: TLabel
      Left = 614
      Top = 37
      Width = 54
      Height = 12
      Caption = #36865#36135#22320#22336':'
    end
    object Label10: TLabel
      Left = 12
      Top = 61
      Width = 54
      Height = 12
      Caption = #20986#24211#29366#24577':'
    end
    object Label11: TLabel
      Left = 413
      Top = 61
      Width = 54
      Height = 12
      Caption = #21496#26426#30005#35805':'
    end
    object Label12: TLabel
      Left = 213
      Top = 61
      Width = 54
      Height = 12
      Caption = #32463' '#21150' '#20154':'
    end
    object Label13: TLabel
      Left = 614
      Top = 61
      Width = 54
      Height = 12
      Caption = #29289#27969#20844#21496':'
    end
    object BoxDDH: TcxDBButtonEdit
      Left = 271
      Top = 9
      DataBinding.DataField = #35746#21333#21495
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxDDHPropertiesButtonClick
      TabOrder = 0
      Width = 121
    end
    object cxDBDateEdit2: TcxDBDateEdit
      Left = 72
      Top = 34
      DataBinding.DataField = #21457#36135#26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 121
    end
    object BoxKHJC: TcxDBButtonEdit
      Left = 473
      Top = 9
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxKHJCPropertiesButtonClick
      TabOrder = 2
      Width = 121
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 672
      Top = 9
      DataBinding.DataField = #23458#25143#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 254
    end
    object BoxYWY: TcxDBComboBox
      Left = 271
      Top = 34
      DataBinding.DataField = #19994#21153#21592
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 121
    end
    object cxDBTextEdit2: TcxDBTextEdit
      Left = 473
      Top = 34
      DataBinding.DataField = #23458#25143#30005#35805
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 121
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 672
      Top = 34
      DataBinding.DataField = #23458#25143#22320#22336
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 254
    end
    object cxDBComboBox2: TcxDBComboBox
      Left = 72
      Top = 9
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 7
      Width = 121
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 473
      Top = 59
      DataBinding.DataField = #21496#26426#30005#35805
      DataBinding.DataSource = dsMain
      TabOrder = 8
      Width = 121
    end
    object BoxJBR: TcxDBComboBox
      Left = 271
      Top = 59
      DataBinding.DataField = #32463#21150#20154
      DataBinding.DataSource = dsMain
      TabOrder = 9
      Width = 121
    end
    object BoxWLGS: TcxDBComboBox
      Left = 672
      Top = 59
      DataBinding.DataField = #29289#27969#20844#21496
      DataBinding.DataSource = dsMain
      TabOrder = 10
      Width = 254
    end
    object cxDBComboBox5: TcxDBComboBox
      Left = 72
      Top = 58
      DataBinding.DataField = #20986#24211#29366#24577
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #24050#20986#24211
        #24453#21457#36135)
      TabOrder = 11
      Width = 121
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 121
    Width = 932
    Height = 360
    ExplicitTop = 121
    ExplicitWidth = 932
    ExplicitHeight = 360
    inherited PnlTool: TAutoPanel
      Left = 849
      Height = 356
      ExplicitLeft = 849
      ExplicitHeight = 356
    end
    inherited cxGrid1: TcxGrid
      Width = 847
      Height = 356
      ExplicitWidth = 847
      ExplicitHeight = 356
      inherited View1: TcxGridDBTableView
        object View1CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1CPBHPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 90
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1CPMCPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 180
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1COLOR: TcxGridDBColumn
          DataBinding.FieldName = #39068#33394
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SLDW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1SLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1PRICE: TcxGridDBColumn
          DataBinding.FieldName = #21547#31246#21333#20215
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0.00'
          Properties.OnValidate = View1PRICEPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1Amount: TcxGridDBColumn
          DataBinding.FieldName = #21547#31246#37329#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '0.00'
          Properties.OnValidate = View1AmountPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 180
        end
      end
    end
  end
  inherited PnlQs: TAutoPanel
    Top = 481
    Width = 932
    ExplicitTop = 481
    ExplicitWidth = 932
    inherited unQSBtn: TBitBtn
      Left = 122
      ExplicitLeft = 122
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited attGrpBox: TAutoGrpBox
    inherited cxListView1: TcxListView
      Style.IsFontAssigned = True
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    BeforePost = cdsMainBeforePost
    SQL.Strings = (
      'Select * From '#38144#21806#21333' Where ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'Select * From '#38144#21806#21333#26126#32454' Where ID=0')
  end
  inherited POPMustInPut: TPopupMenu
    Left = 192
    Top = 160
  end
end
