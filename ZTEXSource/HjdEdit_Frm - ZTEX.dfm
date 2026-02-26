inherited FrmHjdEdit: TFrmHjdEdit
  Caption = #26680#20215#21333#32534#36753
  ClientHeight = 533
  ClientWidth = 953
  PopupMenu = PopupMenu1
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  ExplicitWidth = 961
  ExplicitHeight = 564
  PixelsPerInch = 96
  TextHeight = 12
  object MPanel: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 953
    Height = 480
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    ExplicitHeight = 400
    object VGrid1: TcxDBVerticalGrid
      Tag = 98
      Left = 2
      Top = 2
      Width = 329
      Height = 476
      Align = alLeft
      OptionsView.RowHeaderWidth = 110
      TabOrder = 0
      DataController.DataSource = dsMain
      ExplicitHeight = 396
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
      object RowFSFHFM: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #38450#27700#38450#28779#38450#38665
      end
      object RowYG: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.OnValidate = RowPBEditPropertiesValidate
        Properties.DataBinding.FieldName = #21387#20809
      end
      object RowMLCB: TcxDBEditorRow
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
        Properties.EditProperties.EditFormat = ',0.00;-,0.00'
        Properties.EditProperties.ReadOnly = True
        Properties.DataBinding.FieldName = #38754#26009#25104#26412
        Styles.Header = SvData.cxStyle11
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
    end
    object VGrid2: TcxDBVerticalGrid
      Tag = 98
      Left = 331
      Top = 2
      Width = 329
      Height = 476
      Align = alLeft
      OptionsView.RowHeaderWidth = 110
      TabOrder = 1
      DataController.DataSource = dsMain
      ExplicitHeight = 396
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
        Properties.EditPropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.EditProperties.DisplayFormat = ',0.00;-,0.00'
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
      Height = 476
      HotZoneClassName = 'TcxSimpleStyle'
      Control = PnlRIght
      ExplicitHeight = 396
    end
    object PnlRIght: TAutoPanel
      Left = 666
      Top = 2
      Width = 285
      Height = 476
      Align = alRight
      BevelInner = bvLowered
      TabOrder = 3
      ExplicitHeight = 396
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
        Height = 246
        Width = 281
      end
      object PnlAttach: TAutoPanel
        Left = 2
        Top = 248
        Width = 281
        Height = 226
        Align = alBottom
        BevelInner = bvLowered
        TabOrder = 1
        ExplicitTop = 168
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
          ImeName = #20013#25991'('#31616#20307') - '#25628#29399#25340#38899#36755#20837#27861
          ItemHeight = 12
          TabOrder = 1
          OnDblClick = lstAttachDblClick
        end
      end
    end
  end
  object AutoPanel1: TAutoPanel [1]
    Left = 0
    Top = 480
    Width = 953
    Height = 53
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitTop = 400
    object BtnSet: TSpeedButton
      Tag = 99
      Left = 8
      Top = 16
      Width = 25
      Height = 25
      Cursor = crHandPoint
      Hint = #35774#32622
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF8482848482848482848482848482848482848482
        84FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF848284FF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
        84FFFFFFFFFFFFFFFFFFFFFFFF000000000000000000000000000000848284FF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF848284000000000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
        84FFFFFF000000FFFFFFFFFFFF000000FFFFFF840000FFFFFFFFFFFF848284FF
        FFFF000000000000000000FFFFFF848284FFFFFF000000FFFFFFFFFFFF000000
        FFFFFF840000840000FFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
        84FFFFFF000000FFFFFF840000840000840000840000840000840000848284FF
        FFFF000000000000000000FFFFFF848284FFFFFF000000FFFFFFFFFFFF000000
        FFFFFF840000840000FFFFFF848284FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8482
        84FFFFFF000000FFFFFFFFFFFF000000FFFFFF840000848284CED3D684828484
        8284848284848284848284848284848284FFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF000000FFFFFF848284848284848284848284FF
        FFFF848284848284FFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFF000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000FFFFFFFFFFFF84000084000084000084000084000084000084
        0000840000840000840000840000840000840000840000FFFFFFFFFFFF840000
        8400008400008400008400008400008400008400008400008400008400008400
        00840000840000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      OnClick = BtnSetClick
    end
    object SaveBtn: TBitBtn
      Left = 174
      Top = 12
      Width = 91
      Height = 33
      Cursor = crHandPoint
      Caption = #20445#23384'(&S)'
      Enabled = False
      TabOrder = 1
      OnClick = SaveBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        888888000000000000088033000000AA03088033000000AA03088033000000AA
        03088033000000000308803333333333330880330000000033088030BBBBBBBB
        03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB03088030BBBBBBBB
        00088030BBBBBBBB080880000000000000088888888888888888}
    end
    object DelBtn: TBitBtn
      Left = 569
      Top = 12
      Width = 91
      Height = 33
      Cursor = crHandPoint
      Caption = #21024#38500'(&D)'
      TabOrder = 3
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBF3F3FBF3F3F7FFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBF7F7FBFFFFFFFFFFFFF7F7FBF
        0000DF0000DF3F3F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBF
        BF7F7F9FFFFFFFFFFFFFFFFFFF7F7FBF0000FF0000FF0000DF7F7F9FFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFBFBFBF3F3F5F7F7FBFFFFFFFFFFFFFFFFFFFFFFFFF
        3F3FDF0000FF0000FF3F3F7FBFBFBFFFFFFFFFFFFFFFFFFFBFBFBF3F3F5F3F3F
        7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3FDF0000FF0000DF3F3F5FBF
        BFBFFFFFFFBFBFBF3F3F5F0000DF7F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF3F3FDF0000FF0000DF3F3F5F7F7F7F3F3F5F0000DF3F3FDFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3FDF0000FF00
        00DF00007F0000DF3F3FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF7F7F7F0000DF0000FF0000FF0000DF7F7F9FFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBF3F3F5F0000DF00
        00FF0000FF0000DF3F3F5FBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF7F7F7F3F3F5F0000DF0000FF3F3FDFFFFFFF3F3FDF0000DF3F3F5FBFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3F7F00003F0000DF0000FF3F3FDFFF
        FFFFFFFFFFFFFFFF3F3FDF0000BF3F3F5FBFBFBFFFFFFFFFFFFFFFFFFF7F7F7F
        0000DF0000FF0000FF3F3FDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3F3FDF0000
        BF3F3F5FBFBFBFFFFFFFFFFFFF7F7FBF0000FF0000FF3F3FDFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7FBF3F3F9F7F7F9FFFFFFFFFFFFFBFBFBF
        7F7FBF7F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object PrintBtn: TBitBtn
      Tag = 100
      Left = 700
      Top = 12
      Width = 91
      Height = 33
      Cursor = crHandPoint
      Caption = #25171#21360'(&P)'
      TabOrder = 4
      Glyph.Data = {
        EE030000424DEE03000000000000360000002800000012000000110000000100
        180000000000B803000000000000000000000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF4902BFBFBFBFBFBFBFBFBF0000000000
        00000000000000000000000000000000000000000000000000000000BFBFBFBF
        BFBFBFBFBFBFBFBFFE00BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFBFBFBFBFBFBF
        2F02BFBFBF000000000000000000000000000000000000000000000000000000
        000000000000000000000000BFBFBF000000BFBFBFBFBFBFA602BFBFBF000000
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00FF0000FF0000FF00BFBFBFBFBF
        BF000000000000000000BFBFBFBFBFBFE201BFBFBF000000BFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBF00FF0000FF0000FF00BFBFBFBFBFBF000000BFBFBF00
        0000BFBFBFBFBFBF0600BFBFBF00000000000000000000000000000000000000
        0000000000000000000000000000000000000000BFBFBFBFBFBF000000BFBFBF
        7301BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBF000000BFBFBF000000BFBFBF000000BFBFBF1902BFBFBFBFBFBF
        000000000000000000000000000000000000000000000000000000000000BFBF
        BF000000BFBFBF000000000000BFBFBFAC01BFBFBFBFBFBFBFBFBF000000FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF000000BF
        BFBF000000BFBFBF8002BFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFF00000000
        0000000000000000000000FFFFFF000000000000000000000000BFBFBFBFBFBF
        D301BFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBF000000FFFFFF000000000000000000000000000000FFFF
        FF000000BFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFA602BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        0000000000000000000000000000000000000000000000BFBFBFBFBFBFBFBFBF
        A602BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFA602BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF9101}
    end
    object ExitBtn: TBitBtn
      Tag = 99
      Left = 832
      Top = 12
      Width = 91
      Height = 33
      Cursor = crHandPoint
      Caption = #20851#38381'(&X)'
      TabOrder = 5
      OnClick = ExitBtnClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C2104210421042104210421041F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C210421046003EF3BEE37EE37EE37E70221042104
        1F7C1F7C1F7C1F7C1F7C21046003F143F13FF03FEF3BEF3BEF3BEE37ED33E702
        21041F7C1F7C1F7C21046003F347F24760032104210421042104E002EE37EE37
        E70221041F7C1F7C2104F54FF44BC01121041F7C1F7C1F7C1F7C2104C011EF3B
        EE3721041F7C21046003F54F600321041F7C1F7C210421041F7C1F7C2104E002
        EF3BE70221042104F753F65321041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F03FEF3B21042104F857F75721041F7C1F7C2104F17FF17F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F13FF03F21042104F857F75721041F7C1F7C2104E97FE97F21041F7C1F7C2104
        F243F13F210421046003F857E00221041F7C1F7C210421041F7C1F7C21044002
        F347600321041F7C2104F857F757E00221041F7C1F7C1F7C1F7C2104C011F44B
        F34721041F7C1F7C21046003F857F757E00221041F7C1F7C21044002F54FF54F
        600321041F7C1F7C1F7C21046003F857F85721041F7C1F7C2104F653F6536003
        21041F7C1F7C1F7C1F7C1F7C21042104F85721041F7C1F7C2104F75721042104
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C210421041F7C1F7C210421041F7C1F7C
        1F7C1F7C1F7C}
    end
    object CalcBtn: TBitBtn
      Left = 437
      Top = 12
      Width = 91
      Height = 33
      Cursor = crHandPoint
      Caption = #35745#31639#25253#20215
      TabOrder = 2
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
    object SaveAsBtn: TBitBtn
      Tag = 99
      Left = 42
      Top = 12
      Width = 91
      Height = 33
      Cursor = crHandPoint
      Caption = #21478#23384#20026'(&A)'
      Enabled = False
      TabOrder = 0
      OnClick = SaveAsBtnClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
        0000000000000000000000000000000000000000000000FFFFFFFFFFFF003730
        00777000484F000000000000000000000000000000202020B0B0B09F9F9F0008
        0F006F6F000000FFFFFFFFFFFF00383F008080004F4F00000000000000000000
        000000000020272000FF00A0A7A0000F0F007770000000FFFFFFFFFFFF00383F
        008080004F4F00000000000000000000000000000020272000FF00A0A7A0000F
        0F007770000000FFFFFFFFFFFF00383F008080004F4F00000000000000000000
        00000000000007001F1F1F1F181F000F0F007770000000FFFFFFFFFFFF00383F
        0080800077700067600067600067600067600067600067600067600067600068
        6F007770000000FFFFFFFFFFFF00383F00808000585F001F1F001F1F001F1F00
        1F1F001F1F001F1F001F1F00282F008080007770000000FFFFFFFFFFFF00383F
        005750FF0000DEDEDEDEDEDEDEDEDEFF0000DEDEDEFF0000FF0000FF0000FF00
        00007770000000FFFFFFFFFFFF00383F00484FFF0000FF0000FF0000FF0000FF
        0000DEDEDEDEDEDEDEDEDEDEDEDEFF0000007770000000FFFFFFFFFFFF00383F
        00484FFF0000DEDEDEDEDEDEDEDEDEFF0000DEDEDEDEDEDEFF0000FF0000DEDE
        DE007770000000FFFFFFFFFFFF00383F00484FFF0000DEDEDEDEDEDEDEDEDEFF
        0000DEDEDEFF0000DEDEDEDEDEDEDEDEDE007770000000FFFFFFFFFFFF00383F
        00484FDEDEDEFF0000DEDEDEFF0000DEDEDEDEDEDEFF0000DEDEDEDEDEDEFF00
        00002F2F000000FFFFFFFFFFFF00383F00484FDEDEDEDEDEDEFF0000DEDEDEDE
        DEDEDEDEDEFF0000FF0000FF0000DEDEDE606760000000FFFFFFFFFFFF00181F
        0020202020205057505057505057505057505057505057505057504F484F0F08
        0F505050000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object SubmitBtn: TBitBtn
      Tag = 99
      Left = 305
      Top = 12
      Width = 91
      Height = 33
      Cursor = crHandPoint
      Caption = #25552#20132'(&M)'
      TabOrder = 6
      OnClick = SubmitBtnClick
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF001C811F231B7E1F7D1B7A1FDB1A731EF31A701EF31B71
        1FDB1B711F7D1B6C1F23FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF001C8A21531B831FE642A052FF87CA9AFF9BD3ABFF9BD2ABFF83C7
        96FF3D974CFF1A6E1EE61B701F53FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF001C912B531B8A20F46DBE83FFA8DBB5FF87CC98FF66BC7DFF64BA7CFF86CB
        98FFA5D9B4FF66B77DFF1A6C1DF41B711F53FFFFFF00FFFFFF00FFFFFF001D9B
        36221C962FE572C287FFA8DBB2FF60BC77FF5CBA73FF59B870FF59B56FFF58B5
        6FFF5BB774FFA5D9B3FF69B87FFF1A711EE51B711F22FFFFFF00FFFFFF001EA4
        3D7E4CB064FFAADDB4FF64C179FF5FBE71FF75C585FFD4ECD9FF8ACD99FF56B6
        6CFF58B56EFF5CB774FFA6DAB4FF419B4EFF1B771F7EFFFFFF00FFFFFF001FA9
        42DB91D29FFF8DD49AFF64C374FF79C987FFF2FAF4FFFFFFFFFFFDFEFDFF86CB
        96FF57B76DFF5BB972FF85CC97FF87C79AFF1B781FDBFFFFFF00FFFFFF001FAD
        42F6A6DCAFFF70CA7FFF73CA80FFF0F9F1FFFFFFFFFFEBF7EDFFFFFFFFFFFBFD
        FCFF88CD96FF5BB971FF67BE7DFFA0D7AFFF1B7A1EF6FFFFFF00FFFFFF0026B4
        4BF6A7DDB1FF72CC80FF66C773FFB0E1B7FFD2EED6FF63C170FFB8E3BFFFFFFF
        FFFFFBFDFCFF8CD099FF69C17EFFA1D7AEFF1B7F1EF6FFFFFF00FFFFFF002DBB
        54DB95D7A1FF91D79BFF69C976FF64C66FFF61C46EFF61C36FFF61C26FFFB9E4
        C0FFFFFFFFFFE3F4E6FF8BD199FF8BCE9DFF1C8820DBFFFFFF00FFFFFF0034BE
        597E57BF70FFAFE1B7FF6DCC7AFF68C872FF65C770FF63C56EFF62C46EFF63C4
        71FFB6E3BEFF6FC77EFFACDFB5FF48A95EFF1C8F267EFFFFFF00FFFFFF0039C2
        5C2234BE55E57FCE90FFAEE1B5FF6DCC7AFF6ACA76FF68C872FF68C874FF68C8
        75FF6BC979FFACDFB4FF76C489FF1C962DE51C942D22FFFFFF00FFFFFF00FFFF
        FF003BC55E5334C055F47FCE90FFAFE1B7FF92D89DFF77CE83FF77CE83FF92D8
        9DFFAEE1B5FF78C88BFF1D9D32F41D9D3653FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF003DC7605336C259E659C274FF96D7A3FFA5DCAEFFA5DCAEFF95D6
        A1FF50B96AFF1FAB42E61FA94253FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF0040C962233BC55E7D39C25BDB31BD54F32DBB52F32BB9
        52DB2BB7527D28B44E23FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
    end
  end
  inherited ClassTimer: TTimer
    Left = 136
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsMainAfterOpen
    AfterInsert = cdsMainAfterInsert
    AfterEdit = cdsMainAfterEdit
    OnNewRecord = cdsMainNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#26680#20215#21333#26126#32454)
    Left = 273
    Top = 128
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 322
    Top = 128
  end
  object CalcUnit1: TCalcUnit
    Tag = 1
    Left = 720
    Top = 264
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 472
    Top = 264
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
      OnClick = reloadMnuClick
    end
  end
end
