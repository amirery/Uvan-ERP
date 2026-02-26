object FrmHXD_Reg: TFrmHXD_Reg
  Left = 88
  Top = 50
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #30331#35760#26680#38144#21333
  ClientHeight = 430
  ClientWidth = 614
  Color = clBtnFace
  Font.Charset = GB2312_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnClick = FormClick
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoGrpBox1: TAutoGrpBox
    Left = 0
    Top = 0
    Width = 614
    Height = 168
    Align = alTop
    Caption = #22522#26412#36164#26009
    TabOrder = 0
    OnClick = FormClick
    object Label1: TLabel
      Left = 7
      Top = 19
      Width = 60
      Height = 12
      Caption = #26680#38144#21333#21495#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label2: TLabel
      Left = 215
      Top = 19
      Width = 66
      Height = 13
      Caption = #21457' '#31080' '#21495#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label5: TLabel
      Left = 7
      Top = 94
      Width = 60
      Height = 12
      Caption = #36135#29289#21517#31216#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label6: TLabel
      Left = 7
      Top = 44
      Width = 60
      Height = 12
      Caption = #25253#20851#21333#21495#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label11: TLabel
      Left = 424
      Top = 44
      Width = 60
      Height = 12
      Caption = #25253#20851#37329#39069#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label3: TLabel
      Left = 424
      Top = 144
      Width = 60
      Height = 12
      Caption = #19994' '#21153' '#21592#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label7: TLabel
      Left = 215
      Top = 44
      Width = 65
      Height = 13
      Caption = #25253#20851#26085#26399#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label12: TLabel
      Left = 424
      Top = 95
      Width = 60
      Height = 12
      Caption = #20986#21475#37329#39069#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label9: TLabel
      Left = 424
      Top = 69
      Width = 60
      Height = 12
      Caption = #37329'    '#39069#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label8: TLabel
      Left = 7
      Top = 120
      Width = 60
      Height = 12
      Caption = #36135#20195#20844#21496#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label10: TLabel
      Left = 215
      Top = 70
      Width = 60
      Height = 12
      Caption = #20986#21475#21475#23736#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label4: TLabel
      Left = 422
      Top = 19
      Width = 60
      Height = 12
      Caption = #22269'    '#23478#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label13: TLabel
      Left = 7
      Top = 68
      Width = 65
      Height = 13
      Caption = #39046#29992#26085#26399#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label14: TLabel
      Left = 7
      Top = 142
      Width = 54
      Height = 12
      Caption = #26680#38144#25260#22836':'
    end
    object Label15: TLabel
      Left = 422
      Top = 120
      Width = 60
      Height = 12
      Caption = #20154#27665#24065#37329#39069
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object DBEdit1: TDBEdit
      Tag = 2
      Left = 67
      Top = 41
      Width = 144
      Height = 20
      DataField = #25253#20851#21333#21495
      DataSource = HXD_DJs
      TabOrder = 3
    end
    object DBNumberEditEh1: TDBNumberEditEh
      Tag = 2
      Left = 483
      Top = 41
      Width = 121
      Height = 20
      currency = True
      DataField = #25253#20851#37329#39069
      DataSource = HXD_DJs
      DisplayFormat = '$0.00'
      EditButtons = <>
      TabOrder = 5
      Visible = True
    end
    object DBNumberEditEh2: TDBNumberEditEh
      Left = 483
      Top = 91
      Width = 121
      Height = 20
      currency = True
      DataField = #20986#21475#37329#39069
      DataSource = HXD_DJs
      DisplayFormat = '$0.00'
      EditButtons = <>
      TabOrder = 10
      Visible = True
    end
    object DBNumberEditEh3: TDBNumberEditEh
      Left = 483
      Top = 65
      Width = 121
      Height = 20
      currency = True
      DataField = #37329#39069
      DataSource = HXD_DJs
      DisplayFormat = '$0.00'
      EditButtons = <>
      TabOrder = 8
      Visible = True
    end
    object DBEdit2: TDBEdit
      Tag = 2
      Left = 67
      Top = 91
      Width = 352
      Height = 20
      DataField = #36135#29289#21517#31216
      DataSource = HXD_DJs
      TabOrder = 9
    end
    object DBEdit3: TDBEdit
      Left = 275
      Top = 65
      Width = 144
      Height = 20
      DataField = #20986#21475#21475#23736
      DataSource = HXD_DJs
      TabOrder = 7
    end
    object RxDBComboEdit2: TRxDBComboEdit
      Left = 483
      Top = 139
      Width = 121
      Height = 21
      DataField = #25805#20316#21592#21517#31216
      DataSource = HXD_DJs
      GlyphKind = gkEllipsis
      NumGlyphs = 1
      TabOrder = 14
      OnButtonClick = RxDBComboEdit2ButtonClick
    end
    object DBEdit4: TDBEdit
      Left = 483
      Top = 15
      Width = 121
      Height = 20
      DataField = #22269#23478
      DataSource = HXD_DJs
      TabOrder = 0
    end
    object HdGsBox: TcxDBMRUEdit
      Left = 67
      Top = 115
      DataBinding.DataField = #36135#20195#20844#21496
      DataBinding.DataSource = HXD_DJs
      Properties.ShowEllipsis = False
      Style.BorderStyle = ebs3D
      Style.Color = clWindow
      TabOrder = 11
      Width = 354
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Tag = 2
      Left = 275
      Top = 41
      DataBinding.DataField = #25253#20851#26085#26399
      DataBinding.DataSource = HXD_DJs
      Style.BorderStyle = ebs3D
      TabOrder = 4
      Width = 144
    end
    object FphBox: TcxDBMRUEdit
      Left = 275
      Top = 16
      DataBinding.DataField = #21457#31080#21495
      DataBinding.DataSource = HXD_DJs
      Properties.ShowEllipsis = False
      Properties.OnValidate = FphBoxPropertiesValidate
      Style.BorderStyle = ebs3D
      TabOrder = 2
      Width = 144
    end
    object cxDBDateEdit5: TcxDBDateEdit
      Tag = 2
      Left = 67
      Top = 65
      DataBinding.DataField = #39046#29992#26085#26399
      DataBinding.DataSource = HXD_DJs
      Style.BorderStyle = ebs3D
      TabOrder = 6
      Width = 144
    end
    object HxdTtBox: TcxDBMRUEdit
      Left = 67
      Top = 139
      DataBinding.DataField = #26680#38144#21333#25260#22836
      DataBinding.DataSource = HXD_DJs
      Properties.ShowEllipsis = False
      Style.BorderStyle = ebs3D
      Style.Color = clWindow
      TabOrder = 13
      Width = 354
    end
    object DBNumberEditEh5: TDBNumberEditEh
      Left = 483
      Top = 115
      Width = 121
      Height = 20
      currency = True
      DataField = #20154#27665#24065#37329#39069
      DataSource = HXD_DJs
      DisplayFormat = #65509'0.00'
      EditButtons = <>
      TabOrder = 12
      Visible = True
    end
    object HxdhBox: TcxDBTextEdit
      Left = 67
      Top = 16
      TabStop = False
      DataBinding.DataField = #26680#38144#21333#21495
      DataBinding.DataSource = HXD_DJs
      Properties.ReadOnly = True
      Style.BorderStyle = ebs3D
      Style.Color = clBtnFace
      TabOrder = 1
      Width = 144
    end
  end
  object AutoGrpBox2: TAutoGrpBox
    Left = 0
    Top = 168
    Width = 614
    Height = 41
    Align = alTop
    Caption = #36864#22238#24773#20917
    TabOrder = 1
    OnClick = FormClick
    object lbl13: TLabel
      Left = 218
      Top = 16
      Width = 60
      Height = 12
      Caption = #36864#22238#26085#26399#65306
      Transparent = True
    end
    object lbl12: TLabel
      Left = 427
      Top = 16
      Width = 60
      Height = 12
      Caption = #36864' '#22238' '#20154#65306
      Transparent = True
    end
    object DBCheck1: TDBCheckBox
      Left = 70
      Top = 14
      Width = 81
      Height = 17
      Caption = #26159#21542#36864#22238
      DataField = #26159#21542#36864#22238
      DataSource = HXD_DJs
      Font.Charset = GB2312_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object DBCboEdit: TRxDBComboEdit
      Left = 486
      Top = 12
      Width = 121
      Height = 21
      DataField = #36864#22238#20154
      DataSource = HXD_DJs
      GlyphKind = gkEllipsis
      NumGlyphs = 1
      TabOrder = 0
      OnButtonClick = DBCboEditButtonClick
    end
    object cxDBDateEdit2: TcxDBDateEdit
      Tag = 2
      Left = 275
      Top = 13
      DataBinding.DataField = #36864#22238#26085#26399
      DataBinding.DataSource = HXD_DJs
      Style.BorderStyle = ebs3D
      TabOrder = 1
      Width = 144
    end
  end
  object AutoGrpBox3: TAutoGrpBox
    Left = 0
    Top = 209
    Width = 614
    Height = 57
    Align = alTop
    Caption = #26680#38144#24773#20917
    TabOrder = 2
    OnClick = FormClick
    object lbl15: TLabel
      Left = 219
      Top = 15
      Width = 60
      Height = 12
      Caption = #26680#38144#26085#26399#65306
      Transparent = True
    end
    object lbl14: TLabel
      Left = 428
      Top = 15
      Width = 60
      Height = 12
      Caption = #26680#38144#37329#39069#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label19: TLabel
      Left = 69
      Top = 37
      Width = 60
      Height = 12
      Caption = #27700#21333#30003#25253#21495
    end
    object DBCheck2: TDBCheckBox
      Left = 68
      Top = 13
      Width = 81
      Height = 17
      Caption = #26159#21542#26680#38144
      DataField = #26159#21542#26680#38144
      DataSource = HXD_DJs
      Font.Charset = GB2312_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
    object DBNumberEdit: TDBNumberEditEh
      Left = 487
      Top = 11
      Width = 119
      Height = 20
      currency = True
      DataField = #26680#38144#37329#39069
      DataSource = HXD_DJs
      DisplayFormat = '$0.00'
      EditButtons = <>
      TabOrder = 0
      Visible = True
    end
    object cxDBDateEdit3: TcxDBDateEdit
      Tag = 2
      Left = 275
      Top = 13
      DataBinding.DataField = #26680#38144#26085#26399
      DataBinding.DataSource = HXD_DJs
      Style.BorderStyle = ebs3D
      TabOrder = 2
      Width = 144
    end
    object SDSBHBox: TcxDBMRUEdit
      Left = 134
      Top = 34
      DataBinding.DataField = #27700#21333#30003#25253#21495
      DataBinding.DataSource = HXD_DJs
      Properties.CharCase = ecUpperCase
      Properties.ShowEllipsis = False
      Style.BorderStyle = ebs3D
      TabOrder = 3
      Width = 285
    end
  end
  object AutoGrpBox4: TAutoGrpBox
    Left = 0
    Top = 266
    Width = 614
    Height = 62
    Align = alTop
    Caption = #36864#31246#24773#20917
    TabOrder = 3
    OnClick = FormClick
    object lbl17: TLabel
      Left = 219
      Top = 37
      Width = 60
      Height = 12
      Caption = #36864#31246#26085#26399#65306
      Transparent = True
    end
    object lbl18: TLabel
      Left = 428
      Top = 37
      Width = 60
      Height = 12
      Caption = #36864#31246#37329#39069#65306
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object Label16: TLabel
      Left = 219
      Top = 13
      Width = 54
      Height = 12
      Caption = #30003#25253#26085#26399':'
      Transparent = True
    end
    object Label17: TLabel
      Left = 68
      Top = 14
      Width = 54
      Height = 12
      Caption = #30003#25253#29366#24577':'
    end
    object Label18: TLabel
      Left = 426
      Top = 14
      Width = 60
      Height = 12
      Caption = #24212#36864#31246#37329#39069
      Font.Charset = GB2312_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      Transparent = True
    end
    object DBCheck3: TDBCheckBox
      Left = 68
      Top = 35
      Width = 141
      Height = 17
      Caption = #26159#21542#36864#31246
      DataField = #26159#21542#36864#31246
      DataSource = HXD_DJs
      Font.Charset = GB2312_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      ValueChecked = 'True'
      ValueUnchecked = 'False'
      OnClick = DBCheck3Click
    end
    object DBNumberEditEh4: TDBNumberEditEh
      Left = 487
      Top = 33
      Width = 119
      Height = 20
      currency = True
      DataField = #36864#31246#37329#39069
      DataSource = HXD_DJs
      DisplayFormat = '$0.00'
      EditButtons = <>
      TabOrder = 3
      Visible = True
    end
    object cxDBDateEdit4: TcxDBDateEdit
      Tag = 2
      Left = 275
      Top = 34
      DataBinding.DataField = #36864#31246#26085#26399
      DataBinding.DataSource = HXD_DJs
      Style.BorderStyle = ebs3D
      TabOrder = 4
      Width = 144
    end
    object cxDBDateEdit6: TcxDBDateEdit
      Tag = 2
      Left = 275
      Top = 11
      DataBinding.DataField = #30003#25253#26085#26399
      DataBinding.DataSource = HXD_DJs
      Style.BorderStyle = ebs3D
      TabOrder = 2
      Width = 144
    end
    object DBNumberEditEh6: TDBNumberEditEh
      Left = 487
      Top = 10
      Width = 119
      Height = 20
      currency = True
      DataField = #24212#36864#31246#37329#39069
      DataSource = HXD_DJs
      DisplayFormat = '$0.00'
      EditButtons = <>
      TabOrder = 1
      Visible = True
    end
    object CxSBBox: TcxDBComboBox
      Left = 123
      Top = 10
      DataBinding.DataField = #30003#25253#29366#24577
      DataBinding.DataSource = HXD_DJs
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        #26410#23457#25253
        #23457#25253#20013
        #24050#36864)
      Style.BorderStyle = ebs3D
      TabOrder = 0
      Width = 88
    end
  end
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 391
    Width = 614
    Height = 39
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 5
    OnClick = FormClick
    object BtnDel: TBitBtn
      Left = 104
      Top = 7
      Width = 75
      Height = 25
      Caption = #21024#38500'(&D)'
      TabOrder = 0
      OnClick = BtnDelClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F000000F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E
        F75EF75EF75EF75EF75EF75E407CF75EF75EF75EF75EF75EF75EF75EF75EF75E
        F75E407CF75EF75EF75E407C407C407CF75EF75EF75EF75EF75EF75EF75EF75E
        F75EF75EF75EF75EF75E407C407C407C407CF75EF75EF75EF75EF75EF75EF75E
        407CF75EF75EF75EF75EF75E407C407C407CF75EF75EF75EF75EF75EF75E407C
        F75EF75EF75EF75EF75EF75EF75E407C407C407CF75EF75EF75EF75E407C407C
        F75EF75EF75EF75EF75EF75EF75EF75E407C407C407CF75EF75E407C407CF75E
        F75EF75EF75EF75EF75EF75EF75EF75EF75E407C407C407C407C407CF75EF75E
        F75EF75EF75EF75EF75EF75EF75EF75EF75EF75E407C407C407CF75EF75EF75E
        F75EF75EF75EF75EF75EF75EF75EF75EF75E407C407C407C407C407CF75EF75E
        F75EF75EF75EF75EF75EF75EF75EF75E407C407C407CF75EF75E407C407CF75E
        F75EF75EF75EF75EF75EF75E407C407C407C407CF75EF75EF75EF75E407C407C
        F75EF75EF75EF75EF75E407C407C407C407CF75EF75EF75EF75EF75EF75E407C
        407CF75EF75EF75EF75E407C407C407CF75EF75EF75EF75EF75EF75EF75EF75E
        F75E407CF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E
        F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E
        F75EF75EF75E}
    end
    object BtnSave: TBitBtn
      Tag = 99
      Left = 272
      Top = 7
      Width = 75
      Height = 25
      Caption = #20445#23384'(&S)'
      Enabled = False
      TabOrder = 1
      OnClick = BtnSaveClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000000000000000000000000000
        0000000000000000000000000000000000000000000000BFBFBFBFBFBF000000
        30D0F830D0F8000000000000000000000000000000000000C0C7C0C0C7C00000
        0030D0F8000000BFBFBFBFBFBF00000030D0F830D0F800000000000000000000
        0000000000000000C0C7C0C0C7C000000030D0F8000000BFBFBFBFBFBF000000
        30D0F830D0F8000000000000000000000000000000000000C0C7C0C0C7C00000
        0030D0F8000000BFBFBFBFBFBF00000030D0F830D0F800000000000000000000
        000000000000000000000000000000000030D0F8000000BFBFBFBFBFBF000000
        30D0F830D0F830D0F830D0F830D0F830D0F830D0F830D0F830D0F830D0F830D0
        F830D0F8000000BFBFBFBFBFBF00000030D0F830D0F800000000000000000000
        000000000000000000000000000030D0F830D0F8000000BFBFBFBFBFBF000000
        30D0F8000000C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C00000
        0030D0F8000000BFBFBFBFBFBF00000030D0F8000000C0C7C0C0C7C0C0C7C0C0
        C7C0C0C7C0C0C7C0C0C7C0C0C7C000000030D0F8000000BFBFBFBFBFBF000000
        30D0F8000000C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C00000
        0030D0F8000000BFBFBFBFBFBF00000030D0F8000000C0C7C0C0C7C0C0C7C0C0
        C7C0C0C7C0C0C7C0C0C7C0C0C7C000000030D0F8000000BFBFBFBFBFBF000000
        30D0F8000000C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C00000
        00000000000000BFBFBFBFBFBF00000030D0F8000000C0C7C0C0C7C0C0C7C0C0
        C7C0C0C7C0C0C7C0C0C7C0C0C7C0000000C0C7C0000000BFBFBFBFBFBF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF}
    end
    object BtnExit: TBitBtn
      Tag = 99
      Left = 432
      Top = 7
      Width = 75
      Height = 25
      Caption = #36864#20986'(&E)'
      TabOrder = 2
      OnClick = BtnExitClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000757455757455
        757455757455757455757455757455989879727224807F687574557574557574
        55757455757455757455757455757455757455757455757455757455757455AD
        AD78D8D80090900B71702E7F7F67757455757455757455757455777657777657
        777657777657757455757455757455AAAA79CFCF00C2C200C4C40095950B7171
        287F7E6675745575745585857985857985857982817068686385846B757455AA
        A97ACECE00BCBC00BFBF00C4C400C5C5009B9B0B5D5D3478775D757455757455
        7574557574558F8F7B5D5D5D8281799E9E66D6D601BCBC00BFBF00BFBF00BFBF
        00CACA0072722175745575745575745575745575745593927D41414065657195
        955DD7D700C6C600C4C400BEBE00BFBF00C6C600707024757455757455757455
        75745575745574749559595382828D9E9E66D6D6006F6F00999900C5C500BFBF
        00C6C6007070247574557A795B7B7A5C7F7E627F7E622727EE3232A582827EA3
        A362C3C30B51516E747406CBCB00BFBF00C6C6007070247574559191F27C7CF0
        0F0FE20F0FE20303FD0000FB3636B19D9D62DBDB03A0A02E9B9B03C4C400BFBF
        00C6C6007070247574558080FF6868FF0000FF0000FF0000FF0000FF0909F090
        9068D9D900C1C100C4C400BEBE00BFBF00C6C6007070247574558A89828B8A8A
        7B7BB77B7BB71717FF0E0EF0696996A2A261D5D500BCBC00BFBF00BFBF00BFBF
        00C6C6007070247574557574557574557574557574554747C651517B8282819F
        9F63DFDF00BABA00BEBE00BFBF00BFBF00C6C600707024757455757455757455
        75745575745589897754544D8282898B8B74C4C435D6D605CACA00BDBD00BEBE
        00C6C6007070247574557574557574557574557574558B8A755353538585857C
        7C81797987939370C0C037D6D606CACA00C4C4006F6F24757455757455757455
        7574557574558A89755959598E8E8E88888888888884848C8282909A9A7BC7C7
        44E7E70E7878247574557574557574557574557574558A89743737374E4E4E4B
        4B4B4B4B4B4B4B4A4A4A4B47474E45455360603B606033757455}
    end
  end
  object AutoGrpBox5: TAutoGrpBox
    Tag = 99
    Left = 0
    Top = 328
    Width = 614
    Height = 63
    Align = alClient
    Caption = #22791#27880
    TabOrder = 4
    object cxDBMemo1: TcxDBMemo
      Tag = 99
      Left = 2
      Top = 14
      Align = alClient
      DataBinding.DataField = #22791#27880
      DataBinding.DataSource = HXD_DJs
      Properties.ScrollBars = ssVertical
      TabOrder = 0
      OnDblClick = cxDBMemo1DblClick
      Height = 47
      Width = 610
    end
  end
  object HXD_DJs: TDataSource
    DataSet = HXD_DJ
    Left = 264
    Top = 94
  end
  object HXD_DJ: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = HXD_DJAfterOpen
    AfterEdit = HXD_DJAfterEdit
    CommandText = 'select * from '#26680#38144#21333' where id=-1'
    CommandTimeout = 0
    Parameters = <>
    Left = 200
    Top = 94
  end
  object Query1: TADOQuery
    Connection = SvData.ADOC
    Parameters = <>
    Left = 320
    Top = 96
  end
end
