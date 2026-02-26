inherited FrmCkdEdit: TFrmCkdEdit
  Caption = #20986#24211#21333#32534#36753
  ClientWidth = 971
  OnShow = FormShow
  ExplicitWidth = 987
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    Width = 971
    ExplicitWidth = 971
    inherited Label1: TLabel
      Left = 730
      Caption = #20986#24211#21333#21495':'
      ExplicitLeft = 730
    end
    object LblHtLx: TLabel [2]
      Left = 42
      Top = 13
      Width = 48
      Height = 12
      Caption = #20135#21697#31867#22411
    end
    object SetGridBtn: TSpeedButton [3]
      Left = 232
      Top = 8
      Width = 23
      Height = 22
      Hint = #35774#32622#23545#24212#20135#21697#31867#22411#34920#26684#26684#24335
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777077777777
        0777777077777777077777707777777707770000000000000000777077777777
        0777777077777777077777707777777707777770777777770777777077777777
        0777777077777777077777707777777707770000000000000000777077777777
        0777777077777777077777707777777707777770777777770777}
      ParentShowHint = False
      ShowHint = True
      OnClick = SetViewMnuClick
    end
    object Label2: TLabel [5]
      Left = 539
      Top = 12
      Width = 48
      Height = 12
      Caption = #21046#21333#26085#26399
    end
    inherited TtlLbl: TcxLabel
      Left = 364
      Caption = #20986#24211#21333
      Style.IsFontAssigned = True
      ExplicitLeft = 364
      ExplicitWidth = 70
      ExplicitHeight = 25
    end
    inherited NoBox: TcxButtonEdit
      Left = 790
      TabOrder = 3
      ExplicitLeft = 790
      ExplicitHeight = 20
    end
    object CPLxBox: TcxDBComboBox
      Tag = 99
      Left = 95
      Top = 9
      DataBinding.DataField = #20135#21697#31867#22411
      DataBinding.DataSource = dsMain
      Properties.DropDownListStyle = lsEditFixedList
      Properties.OnCloseUp = CPLxBoxPropertiesCloseUp
      Properties.OnValidate = CPLxBoxPropertiesValidate
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      StyleHot.BorderStyle = ebsUltraFlat
      StyleHot.ButtonStyle = btsUltraFlat
      TabOrder = 1
      OnEnter = CPLxBoxEnter
      Width = 130
    end
    object KCDJBox: TcxDBCheckBox
      Left = 272
      Top = 11
      Cursor = crHandPoint
      Caption = #24211#23384#21333#25454
      DataBinding.DataField = #24211#23384
      DataBinding.DataSource = dsMain
      ParentFont = False
      Properties.Alignment = taRightJustify
      Properties.Glyph.Data = {
        46050000424D46050000000000003600000028000000240000000C0000000100
        18000000000010050000130B0000130B00000000000000000000F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F01B1B1B0000000000000000000000000000000000000000
        00000000222222F0F0F0F0F0F01B1B1B00000000000000000000000000000000
        00000000000000001B1B1BF0F0F0F0F0F0222222000000000000000000000000
        000000000000000000000000141414F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
        FFFFB7B7B1DEDED8FFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
        F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
        F0F0F0F0F0000000FFFFFF9F9F860202840E0E72D2D2B9FFFFFFFFFFFFFFFFFF
        000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFD
        FDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000B7B7AC02027E0202FF0202F7
        1A1A64CFCFBCFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
        FFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000
        4949C90202FF7474FC4848FB0202F41A1A64CACAB4FFFFFF000000F0F0F0F0F0
        F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
        F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF
        000000F0F0F0F0F0F00000008282FF5858F5FFFFFDFFFFFF3434FE0202FC0B0B
        62D6D6C9000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFD
        FDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
        FFFCFCFEFFFFFF4040FF0202F65353AC000000F0F0F0F0F0F0000000FFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
        F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2929F26161FF000000F0
        F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        505050F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F02A2A2A0000000000000000
        00000000000000000000000000000000323232F0F0F0F0F0F000000000000000
        00000000000000000000000000000000000000002A2A2AF0F0F0F0F0F0000000
        000000000000000000000000000000000000000000000000232323F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
        F0F0F0F0F0F0F0F0F0F0}
      Properties.GlyphCount = 3
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clBlue
      Style.Font.Height = -12
      Style.Font.Name = #23435#20307
      Style.Font.Style = [fsUnderline]
      Style.IsFontAssigned = True
      TabOrder = 4
      Width = 71
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 593
      Top = 9
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 121
    end
  end
  inherited AutoPanel2: TAutoPanel
    Width = 971
    ExplicitWidth = 971
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
    inherited NewBtn: TBitBtn
      Left = 108
      Top = 5
      Width = 74
      TabOrder = 1
      ExplicitLeft = 108
      ExplicitTop = 5
      ExplicitWidth = 74
    end
    inherited SaveBtn: TBitBtn
      Left = 234
      Top = 5
      Width = 74
      TabOrder = 2
      ExplicitLeft = 234
      ExplicitTop = 5
      ExplicitWidth = 74
    end
    inherited SaveAsBtn: TBitBtn
      Left = 484
      Width = 74
      TabOrder = 4
      ExplicitLeft = 484
      ExplicitWidth = 74
    end
    inherited DelBtn: TBitBtn
      Left = 610
      Top = 5
      Width = 74
      ExplicitLeft = 610
      ExplicitTop = 5
      ExplicitWidth = 74
    end
    inherited PrintBtn: TBitBtn
      Left = 736
      Top = 5
      Width = 74
      ExplicitLeft = 736
      ExplicitTop = 5
      ExplicitWidth = 74
    end
    inherited ExitBtn: TBitBtn
      Left = 861
      Top = 5
      Width = 74
      ExplicitLeft = 861
      ExplicitTop = 5
      ExplicitWidth = 74
    end
    inherited SubmitBtn: TBitBtn
      Left = 359
      Width = 74
      TabOrder = 3
      ExplicitLeft = 359
      ExplicitWidth = 74
    end
  end
  inherited PnlHdr: TAutoPanel
    Width = 971
    Height = 31
    ExplicitWidth = 971
    ExplicitHeight = 31
    object Label4: TLabel
      Left = 9
      Top = 9
      Width = 48
      Height = 12
      Caption = #20986#24211#26085#26399
    end
    object Label3: TLabel
      Left = 789
      Top = 9
      Width = 48
      Height = 12
      Caption = #21333#25454#25260#22836
    end
    object LabelCK: TLabel
      Left = 585
      Top = 9
      Width = 48
      Height = 12
      Caption = #20179#24211#21517#31216
    end
    object Label5: TLabel
      Left = 196
      Top = 9
      Width = 60
      Height = 12
      Caption = #29983#20135#35746#21333#21495
    end
    object Label6: TLabel
      Left = 401
      Top = 10
      Width = 48
      Height = 12
      Caption = #29983#20135#37096#38376
    end
    object SHRQBox: TcxDBDateEdit
      Left = 61
      Top = 5
      DataBinding.DataField = #20986#36135#26085#26399
      DataBinding.DataSource = dsMain
      Properties.ShowTime = False
      TabOrder = 0
      Width = 121
    end
    object GSTTBox: TcxDBComboBox
      Left = 844
      Top = 6
      DataBinding.DataField = #20844#21496#25260#22836
      DataBinding.DataSource = dsMain
      TabOrder = 4
      Width = 121
    end
    object SCDDHBox: TcxDBTextEdit
      Left = 264
      Top = 6
      DataBinding.DataField = #29983#20135#35746#21333#21495
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 121
    end
    object SCBMBox: TcxDBComboBox
      Left = 454
      Top = 6
      DataBinding.DataField = #29983#20135#37096#38376
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 121
    end
    object StockBox: TcxDBComboBox
      Left = 636
      Top = 6
      DataBinding.DataField = #20179#24211#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 145
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 66
    Width = 971
    Height = 477
    ExplicitTop = 66
    ExplicitWidth = 971
    ExplicitHeight = 477
    inherited PnlTool: TAutoPanel
      Left = 888
      Height = 473
      ExplicitLeft = 888
      ExplicitHeight = 473
      inherited InportRecBtn: TSpeedButton
        Hint = #20174#37319#36141#21152#24037#21512#21516#23548#20837#25968#25454
      end
    end
    inherited cxGrid1: TcxGrid
      Width = 886
      Height = 473
      ExplicitWidth = 886
      ExplicitHeight = 473
      inherited View1: TcxGridDBTableView
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            FieldName = #20837#24211#24207#21495
            Column = View1CKXH
          end
          item
            Kind = skSum
            FieldName = #25968#37327
            Column = View1SL
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = #21547#31246#37329#39069
            Column = View1JE
          end
          item
            Kind = skSum
            FieldName = #32467#31639#25968#37327
            Column = View1JSSL
          end>
        OnColumnSizeChanged = View1ColumnPosChanged
        inherited View1XH: TcxGridDBColumn
          Visible = False
        end
        object View1CKXH: TcxGridDBColumn
          Caption = #24207#21495
          DataBinding.FieldName = #20986#24211#24207#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 51
        end
        object View1DDH: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnValidate = View1DDHPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1QXDDH: TcxGridDBColumn
          DataBinding.FieldName = #21435#21521#35746#21333#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1QXDDHPropertiesButtonClick
          Properties.OnValidate = View1QXDDHPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1GX: TcxGridDBColumn
          DataBinding.FieldName = #24037#24207
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.OnValidate = View1GXPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1GCJC: TcxGridDBColumn
          DataBinding.FieldName = #24037#21378#31616#31216
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1GCJCPropertiesButtonClick
          Properties.OnValidate = View1GCJCPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1QXGCJC: TcxGridDBColumn
          Caption = #21435#21521#24037#21378
          DataBinding.FieldName = #21435#21521#24037#21378#31616#31216
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1QXGCJCPropertiesButtonClick
          Properties.OnValidate = View1QXGCJCPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1CPBHPropertiesValidate
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderGlyphAlignmentHorz = taCenter
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.ReadOnly = True
          Properties.OnButtonClick = View1CPMCPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Options.Editing = False
          Styles.Content = SvData.cxStyle1
          Width = 80
        end
        object View1MF: TcxGridDBColumn
          DataBinding.FieldName = #38376#24133
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1COLOR: TcxGridDBColumn
          DataBinding.FieldName = #39068#33394
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1KHCPBH: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1Hxzwmc: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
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
          Caption = #25968#37327'('#21547#27425#21697')'
          DataBinding.FieldName = #25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1SLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 91
        end
        object View1SLC: TcxGridDBColumn
          DataBinding.FieldName = #27425#21697#25968#37327
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1MC: TcxGridDBColumn
          DataBinding.FieldName = #30721#23610
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1MCPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1ZL: TcxGridDBColumn
          Caption = #37325#37327'(KG)'
          DataBinding.FieldName = #37325#37327
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1JSSL: TcxGridDBColumn
          DataBinding.FieldName = #32467#31639#25968#37327
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1JSSLPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CKJLX: TcxGridDBColumn
          DataBinding.FieldName = #20986#24211#20215#31867#22411
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Items.Strings = (
            ''
            #22825#29483#20215
            #20140#19996#20215
            'A1688'#20215
            #20998#38144#20215
            #28120#23453#20215)
          Properties.OnCloseUp = View1CKJLXPropertiesCloseUp
          Properties.OnValidate = View1CKJLXPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DJ: TcxGridDBColumn
          DataBinding.FieldName = #21547#31246#21333#20215
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.OnValidate = View1DJPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JE: TcxGridDBColumn
          DataBinding.FieldName = #21547#31246#37329#39069
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CHPT: TcxGridDBColumn
          DataBinding.FieldName = #20986#36135#24179#21488
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1PS: TcxGridDBColumn
          DataBinding.FieldName = #21305#25968
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1isCP: TcxGridDBColumn
          DataBinding.FieldName = #26159#21542#27425#21697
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
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFF0000000000FF00
            0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFF0000000000FF0000FF0000FF000000FFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF0000000000FF0000FF0000FF00
            00FF0000FF000000FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFF0000FF0000FF0000FFFFFFFF0000FF0000FF0000FF000000FFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF0000FF0000FFFFFFFFFFFFFFFF
            FFFF0000FF0000FF0000FF000000FFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000
            00FFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000FFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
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
        object View1CFQ: TcxGridDBColumn
          DataBinding.FieldName = #24211#20301
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1NetCPBH: TcxGridDBColumn
          DataBinding.FieldName = #32593#36141#20135#21697#32534#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1BINDCPBH: TcxGridDBColumn
          DataBinding.FieldName = #32465#23450#20135#21697#32534#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPDesp: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#25551#36848
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPColor: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#39068#33394
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DJZL: TcxGridDBColumn
          DataBinding.FieldName = #21333#20214#37325#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPSXFL: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#23646#24615#20998#31867
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XBMH: TcxGridDBColumn
          DataBinding.FieldName = #29616#24067#38376#24133
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1HXCX: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#26397#21521
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XBMS: TcxGridDBColumn
          DataBinding.FieldName = #29616#24067#31859#25968
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1JYSJ: TcxGridDBColumn
          DataBinding.FieldName = #24314#35758#21806#20215
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
    end
  end
  inherited PnlQs: TAutoPanel
    Width = 971
    ExplicitWidth = 971
    inherited QSBtn: TBitBtn
      Left = 337
      TabOrder = 2
      ExplicitLeft = 337
    end
    inherited unQSBtn: TBitBtn
      Left = 108
      ExplicitLeft = 108
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitWidth = 67
      ExplicitHeight = 32
    end
    inherited BitBtn2: TBitBtn
      Left = 565
      TabOrder = 3
      ExplicitLeft = 565
    end
  end
  inherited attGrpBox: TAutoGrpBox
    inherited cxListView1: TcxListView
      Style.IsFontAssigned = True
    end
  end
  inherited cdsMain: TADOQuery
    BeforePost = cdsMainBeforePost
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    AfterPost = cdsDtlAfterPost
    SQL.Strings = (
      'Select * from  '#20837#24211#21333#26126#32454' Where ID=0')
  end
  inherited POPMustInPut: TPopupMenu
    object N1: TMenuItem
      Caption = '-'
    end
    object SetViewMnu: TMenuItem
      Caption = #35774#32622#20135#21697#31867#22411#34920#26684#26684#24335
      OnClick = SetViewMnuClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object SaveViewMnu: TMenuItem
      Caption = #20445#23384#24403#21069#20135#21697#31867#22411#34920#26684#26684#24335
      OnClick = SaveViewMnuClick
    end
    object LoadViewMnu: TMenuItem
      Caption = #24674#22797#24403#21069#20135#21697#31867#22411#30340#34920#26684#26684#24335
      OnClick = LoadViewMnuClick
    end
  end
  object FlashTimer: TTimer
    Enabled = False
    Interval = 500
    OnTimer = FlashTimerTimer
    Left = 184
    Top = 208
  end
end
