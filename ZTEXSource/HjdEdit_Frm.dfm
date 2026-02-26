inherited FrmHjdEdit: TFrmHjdEdit
  Caption = #26680#20215#21333#32534#36753
  ClientHeight = 624
  ClientWidth = 953
  PopupMenu = PopupMenu1
  OnShow = FormShow
  ExplicitWidth = 969
  ExplicitHeight = 663
  PixelsPerInch = 96
  TextHeight = 12
  object MPanel: TAutoPanel [0]
    Left = 0
    Top = 35
    Width = 953
    Height = 503
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 5
    object VGrid1: TcxDBVerticalGrid
      Tag = 98
      Left = 2
      Top = 2
      Width = 329
      Height = 499
      Align = alLeft
      OptionsView.RowHeaderWidth = 110
      TabOrder = 0
      DataController.DataSource = dsMain
      object RowHJDH: TcxDBEditorRow
        Tag = 98
        Properties.Caption = #26680#20215#21333#21495
        Properties.EditPropertiesClassName = 'TcxTextEditProperties'
        Properties.EditProperties.OnValidate = RowHJDHEditPropertiesValidate
        Properties.DataBinding.FieldName = 'SysID'
      end
      object RowCPLB: TcxDBEditorRow
        Tag = 98
        Properties.DataBinding.FieldName = #20135#21697#31867#21035
      end
      object RowHX: TcxDBEditorRow
        Tag = 98
        Properties.DataBinding.FieldName = #33457#22411
      end
      object RowColor: TcxDBEditorRow
        Tag = 98
        Properties.DataBinding.FieldName = #39068#33394
      end
      object RowGB: TcxDBEditorRow
        Tag = 98
        Properties.Caption = #22269#23478
        Properties.DataBinding.FieldName = #22269#21035
      end
      object RowKHJC: TcxDBEditorRow
        Tag = 98
        Properties.EditPropertiesClassName = 'TcxButtonEditProperties'
        Properties.EditProperties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.EditProperties.OnButtonClick = RowKHJCEditPropertiesButtonClick
        Properties.EditProperties.OnValidate = RowKHJCEditPropertiesValidate
        Properties.DataBinding.FieldName = #23458#25143#31616#31216
      end
      object RowBJRQ: TcxDBEditorRow
        Tag = 98
        Properties.EditPropertiesClassName = 'TcxDateEditProperties'
        Properties.EditProperties.ShowTime = False
        Properties.DataBinding.FieldName = #25253#20215#26085#26399
        Properties.Options.Filtering = False
        Properties.Options.IncSearch = False
        Properties.Options.ShowEditButtons = eisbNever
      end
      object RowCPMC: TcxDBEditorRow
        Tag = 98
        Properties.DataBinding.FieldName = #20135#21697#21517#31216
      end
      object RowCPGG: TcxDBEditorRow
        Tag = 98
        Properties.DataBinding.FieldName = #20135#21697#35268#26684
      end
      object RowPB: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #22383#24067
      end
      object RowSL: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00%;-,0.00%'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #32553#29575
      end
      object RowMH: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #38376#24133
      end
      object RowKZ: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #20811#37325
        Visible = False
      end
      object RowRS: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #26579#33394
      end
      object RowYF: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #21360#33457
      end
      object RowTC: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #28034#23618
      end
      object RowYiaoLi: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #25671#31890
        Visible = False
      end
      object RowLama: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = '0.00;-0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #25289#27611
        Visible = False
      end
      object RowHuhe: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #22797#21512
        Visible = False
      end
      object RowTangJin: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #28907#37329
        Visible = False
      end
      object RowFSFHFM: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #38450#27700#38450#28779#38450#38665
      end
      object RowYahua: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #21387#33457
        Visible = False
      end
      object RowYG: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #21387#20809
      end
      object RowJianHua: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #21098#33457
        Visible = False
      end
      object RowJGSH: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = '0.00%'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #21152#24037#25439#32791
        Visible = False
      end
      object RowBLCB: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #24067#26009#25104#26412
        Styles.Header = SvData.cxStyle11
        Styles.Content = SvData.cxStyle11
        Visible = False
      end
      object RowYHSL: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00%;-,0.00%'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #35009#21098#25439#32791
        Visible = False
      end
      object RowMLCA: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = '0.00'
        Properties.DataBinding.FieldName = #38754#26009#25104#26412
        Styles.Header = SvData.cxStyle1
        Styles.Content = SvData.cxStyle11
      end
      object RowYL: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #29992#26009
      end
      object RowCBDJ: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #34924#24067#21333#20215
      end
      object RowCBYL: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #34924#24067#29992#26009
      end
      object RowZG: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #20570#24037
      end
      object RowDZ: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #34955#23376
      end
      object RowCB: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #34924#26495
      end
      object RowCBan: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #24425#21345
      end
      object RowQT: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #38085#26465
      end
      object RowGsb: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #38050#19997#21253
        Visible = False
      end
      object RowLalian: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #25289#38142
        Visible = False
      end
      object RowFDB: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #38450#30423#26631
        Visible = False
      end
      object RowSJD: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #26494#32039#24102
        Visible = False
      end
    end
    object VGrid2: TcxDBVerticalGrid
      Tag = 98
      Left = 331
      Top = 2
      Width = 329
      Height = 499
      Align = alLeft
      OptionsView.RowHeaderWidth = 110
      TabOrder = 1
      DataController.DataSource = dsMain
      object RowXiuhua: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #32483#33457
        Visible = False
      end
      object RowShougyh: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #25163#24037#21360#33457
        Visible = False
      end
      object RowShangBiao: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #21830#26631
        Visible = False
      end
      object RowSMYH: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #25968#30721#21360#33457
        Visible = False
      end
      object RowMianHua: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #26825#33457
        Visible = False
      end
      object RowDiaoPai: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #21514#29260
        Visible = False
      end
      object RowZhiHe: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #32440#30418
        Visible = False
      end
      object RowYijia: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #34915#26550
        Visible = False
      end
      object RowBangdai: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #32465#24102
        Visible = False
      end
      object Rowbgjtz: TcxDBEditorRow
        Tag = 90
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #19981#24178#33014#36148#32440
        Visible = False
      end
      object RowMC: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #26825#32499
      end
      object RowSHK: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #22235#21512#25187
      end
      object RowGG: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #25346#38057
      end
      object RowKK: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #25335#25187
      end
      object RowYCHD: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #33136#34924#25110#24102
      end
      object RowZX: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #32440#31665
      end
      object RowYH: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #36816#36153
      end
      object RowCM: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.AssignedValues.EditFormat = True
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #20805#26825
      end
      object RowSXB: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #27700#27927#26631
      end
      object RowQTGY: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #20854#20182#24037#33402
      end
      object RowHL: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #27719#29575
      end
      object RowLYL: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00%;-,0.00%'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #21033#28070#29575
      end
      object RowYJ: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = '0.00%'
        Properties.EditProperties.EditFormat = '0.00%'
        Properties.EditProperties.OnValidate = RowMCEditPropertiesValidate
        Properties.DataBinding.FieldName = #20323#37329
      end
      object RowBB: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxComboBoxProperties'
        Properties.DataBinding.FieldName = #24065#21035
      end
      object RowBJ: TcxDBEditorRow
        Tag = 98
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.EditFormat = ',0.00;-,0.00'
        Properties.EditProperties.ReadOnly = True
        Properties.DataBinding.FieldName = #25253#20215
        Styles.Header = SvData.cxStyle11
        Styles.Content = SvData.cxStyle11
      end
      object RowSJBJ: TcxDBEditorRow
        Tag = 98
        Properties.EditPropertiesClassName = 'TcxTextEditProperties'
        Properties.DataBinding.FieldName = #23454#38469#25253#20215
        Styles.Header = SvData.cxStyle1
        Styles.Content = SvData.cxStyle1
      end
      object RowJGTJ: TcxDBEditorRow
        Tag = 98
        Properties.EditPropertiesClassName = 'TcxComboBoxProperties'
        Properties.DataBinding.FieldName = #20215#26684#26465#20214
      end
      object RowDW: TcxDBEditorRow
        Tag = 98
        Properties.EditPropertiesClassName = 'TcxComboBoxProperties'
        Properties.DataBinding.FieldName = #21333#20301
      end
      object RowMemo: TcxDBEditorRow
        Tag = 98
        Properties.DataBinding.FieldName = #22791#27880
      end
      object RowMLYQ: TcxDBEditorRow
        Tag = 98
        Properties.DataBinding.FieldName = #38754#26009#35201#27714
      end
      object RowBZYQ: TcxDBEditorRow
        Tag = 98
        Properties.DataBinding.FieldName = #21253#35013#35201#27714
      end
      object RowHY: TcxDBEditorRow
        Tag = 98
        Properties.DataBinding.FieldName = #21547#20323
      end
      object RowYWY: TcxDBEditorRow
        Properties.Caption = '*'#19994#21153#21592
        Properties.EditPropertiesClassName = 'TcxComboBoxProperties'
        Properties.DataBinding.FieldName = #19994#21153#21592
      end
      object RowBJR: TcxDBEditorRow
        Tag = 98
        Properties.EditPropertiesClassName = 'TcxComboBoxProperties'
        Properties.EditProperties.Items.Strings = (
          #26417#27167#21494
          #20911#25996)
        Properties.DataBinding.FieldName = #25253#20215#20154
      end
      object RowYXQ: TcxDBEditorRow
        Tag = 98
        Properties.DataBinding.FieldName = #26377#25928#26399
      end
      object RowQDL: TcxDBEditorRow
        Tag = 98
        Properties.DataBinding.FieldName = #36215#35746#37327
      end
    end
    object cxSplitter1: TcxSplitter
      Left = 660
      Top = 2
      Width = 8
      Height = 499
      HotZoneClassName = 'TcxSimpleStyle'
      Control = PnlRIght
    end
    object PnlRIght: TAutoPanel
      Left = 666
      Top = 2
      Width = 285
      Height = 499
      Align = alRight
      BevelInner = bvLowered
      TabOrder = 3
      object cxDBImage1: TcxDBImage
        Tag = 98
        Left = 2
        Top = 2
        Align = alClient
        DataBinding.DataField = #21442#32771#22270#29255
        DataBinding.DataSource = dsMain
        Properties.Caption = '<'#21442#32771#22270#29255'>'
        Properties.GraphicClassName = 'TJPEGImage'
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        TabOrder = 0
        Height = 269
        Width = 281
      end
      object PnlAttach: TAutoPanel
        Left = 2
        Top = 271
        Width = 281
        Height = 226
        Align = alBottom
        BevelInner = bvLowered
        TabOrder = 1
        object pnlTool: TAutoPanel
          Left = 2
          Top = 2
          Width = 277
          Height = 36
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object btnaddattach: TSpeedButton
            Left = 14
            Top = 8
            Width = 71
            Height = 22
            Cursor = crHandPoint
            Caption = '+ '#28155#21152#25991#20214
            Flat = True
            OnClick = btnaddattachClick
          end
          object btndelattach: TSpeedButton
            Left = 104
            Top = 8
            Width = 71
            Height = 22
            Cursor = crHandPoint
            Caption = '- '#21024#38500#25991#20214
            Flat = True
            OnClick = btndelattachClick
          end
          object btndownattach: TSpeedButton
            Left = 195
            Top = 8
            Width = 71
            Height = 22
            Cursor = crHandPoint
            Caption = '~ '#19979#36733#25991#20214
            Flat = True
            OnClick = btndownattachClick
          end
        end
        object lstAttach: TListBox
          Left = 2
          Top = 38
          Width = 277
          Height = 186
          Align = alClient
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
          ItemHeight = 12
          TabOrder = 1
          OnDblClick = lstAttachDblClick
        end
      end
    end
  end
  inherited AutoPanel1: TAutoPanel
    Width = 953
    ExplicitWidth = 953
    inherited Label1: TLabel
      Left = 714
      Top = 13
      Visible = False
      ExplicitLeft = 714
      ExplicitTop = 13
    end
    inherited TtlLbl: TcxLabel
      Left = 419
      Caption = #26680#20215#21333#26126#32454
      Style.IsFontAssigned = True
      ExplicitLeft = 419
      ExplicitWidth = 114
    end
    inherited NoBox: TcxButtonEdit
      Left = 774
      Top = 9
      Visible = False
      ExplicitLeft = 774
      ExplicitTop = 9
    end
  end
  inherited AutoPanel2: TAutoPanel
    Top = 538
    Width = 953
    Height = 43
    ExplicitTop = 538
    ExplicitWidth = 953
    ExplicitHeight = 43
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
      ExplicitHeight = 39
    end
    inherited NewBtn: TBitBtn
      Left = 91
      Top = 9
      Caption = #35774#32622
      ExplicitLeft = 91
      ExplicitTop = 9
    end
    inherited SaveBtn: TBitBtn
      Left = 201
      Top = 9
      ExplicitLeft = 201
      ExplicitTop = 9
    end
    inherited SaveAsBtn: TBitBtn
      Left = 421
      Top = 9
      ExplicitLeft = 421
      ExplicitTop = 9
    end
    inherited DelBtn: TBitBtn
      Left = 640
      Top = 9
      ExplicitLeft = 640
      ExplicitTop = 9
    end
    inherited PrintBtn: TBitBtn
      Left = 750
      Top = 9
      ExplicitLeft = 750
      ExplicitTop = 9
    end
    inherited ExitBtn: TBitBtn
      Left = 860
      Top = 9
      ExplicitLeft = 860
      ExplicitTop = 9
    end
    inherited SubmitBtn: TBitBtn
      Left = 311
      Top = 9
      ExplicitLeft = 311
      ExplicitTop = 9
    end
    object CalcBtn: TBitBtn
      Left = 530
      Top = 9
      Width = 76
      Height = 25
      Cursor = crHandPoint
      Caption = #35745#31639#25253#20215
      TabOrder = 8
      OnClick = CalcBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        040000000000800000000000000000000000100000001000000014101100299A
        990053535300CAC9CA00BD0708007CFAF900B24746002F2C2B00D08B8C00B6B4
        B40072737300B0333400C06B6B00F3F9F800740204007C8E9000999999999993
        93939000000000A3933990DDDDDDD22D9933F0D33939DA23393990D00770A2AD
        99399037D5D1002A933990D01A129F72AF3390D2027067B8E06C90D30D8BCCCC
        A8A4F0D3AF825555555490DD323655555554907200BC555555549FAAF204BBBB
        B6B43333336CC444444433333384444444443993939999999999}
    end
  end
  inherited MsgPnl: TAutoPanel
    Left = 238
    Top = 318
    Width = 416
    Height = 121
    ExplicitLeft = 238
    ExplicitTop = 318
    ExplicitWidth = 416
    ExplicitHeight = 121
  end
  inherited PnlQs: TAutoPanel
    Top = 581
    Width = 953
    Height = 43
    ExplicitTop = 581
    ExplicitWidth = 953
    ExplicitHeight = 43
    inherited QSBtn: TBitBtn
      Left = 91
      ExplicitLeft = 91
    end
    inherited unQSBtn: TBitBtn
      Left = 432
      ExplicitLeft = 432
    end
    inherited BitBtn1: TBitBtn
      Left = 774
      ExplicitLeft = 774
    end
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
      ExplicitHeight = 39
    end
  end
  inherited ClassTimer: TTimer
    Left = 574
    Top = 282
  end
  inherited cdsMain: TADOQuery
    AfterInsert = cdsMainAfterInsert
    SQL.Strings = (
      'Select * From '#26680#20215#21333#26126#32454
      'WHERE 1=2')
    Left = 350
    Top = 282
  end
  inherited dsMain: TDataSource
    Left = 478
    Top = 282
  end
  inherited cdsDtl: TADOQuery
    Left = 318
    Top = 282
  end
  inherited dsDtl: TDataSource
    Left = 446
    Top = 282
  end
  inherited OpenTimer: TTimer
    Left = 606
    Top = 282
  end
  inherited POPMustInPut: TPopupMenu
    Left = 542
    Top = 282
  end
  inherited cxMenu1: TcxGridPopupMenu
    Left = 414
    Top = 282
  end
  object CalcUnit1: TCalcUnit
    Tag = 1
    Left = 382
    Top = 282
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 510
    Top = 282
    object ModiCalcExpMnu: TMenuItem
      Caption = #20462#25913#35745#31639#20844#24335'(&M)'
      OnClick = ModiCalcExpMnuClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object SaveAsMnu: TMenuItem
      Caption = #23558#24403#21069#25968#25454#21478#23384#20026#27169#26495'(&P)'
      OnClick = SaveAsMnuClick
    end
    object LoadMnu: TMenuItem
      Caption = #20174#27169#26495#21152#36733#25968#25454#21040#24403#21069'(&L)'
      OnClick = LoadMnuClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object reloadMnu: TMenuItem
      Caption = #37325#26032#21152#36733#34920#26684#39033
      Visible = False
      OnClick = reloadMnuClick
    end
  end
end
