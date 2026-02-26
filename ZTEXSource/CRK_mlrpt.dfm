inherited FrmCRKmlrpt: TFrmCRKmlrpt
  Caption = #38754#26009#20986#20837#24211#25253#34920
  ClientHeight = 526
  ClientWidth = 1092
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 1108
  ExplicitHeight = 565
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter [0]
    Left = 0
    Top = 484
    Width = 1092
    Height = 3
    Cursor = crVSplit
    Align = alBottom
    ExplicitTop = 409
    ExplicitWidth = 78
  end
  object PnlTitle: TAutoPanel [1]
    Left = 0
    Top = 0
    Width = 1092
    Height = 41
    Caption = '2025'#24180'00'#26376#20986#20837#24211#25253#34920
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -21
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object PnlCond: TAutoPanel [2]
    Left = 0
    Top = 41
    Width = 1092
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object LblRQ: TLabel
      Left = 12
      Top = 16
      Width = 30
      Height = 12
      Caption = #26085#26399':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 143
      Top = 16
      Width = 12
      Height = 12
      Caption = #8594
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 265
      Top = 16
      Width = 42
      Height = 12
      Caption = #35746#21333#21495':'
    end
    object BtnSee: TSpeedButton
      Left = 752
      Top = 4
      Width = 56
      Height = 33
      Cursor = crHandPoint
      Caption = #26597#35810
      Flat = True
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C000000001F7C1F7C1F7C1F7C1F7C000000001F7C
        1F7C1F7C1F7C1F7C1F7C0000FF7FFF7F00001F7C1F7C1F7C0000FF7FFF7F0000
        1F7C1F7C1F7C1F7C0000FF7FFF7F0000000000001F7C0000FF7FFF7F00000000
        00001F7C1F7C1F7C0000FF7FFF7F0000000000001F7C0000FF7FFF7F00000000
        00001F7C1F7C1F7C0000FF7FFF7F0000000000001F7C0000FF7FFF7F00000000
        00001F7C1F7C1F7C0000FF7FFF7FFF7FFF7F00001F7C0000FF7FFF7FFF7FFF7F
        00001F7C1F7C1F7C1F7C0000FF7FFF7F00001F7C1F7C1F7C0000FF7FFF7F0000
        1F7C1F7C1F7C1F7C1F7C1F7C000000001F7C1F7C1F7C1F7C1F7C000000001F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C00000000000000001F7C1F7C1F7C0000000000000000
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C}
      OnClick = BtnSeeClick
    end
    object BtnEpt: TSpeedButton
      Left = 933
      Top = 4
      Width = 56
      Height = 33
      Cursor = crHandPoint
      Caption = #23548#20986
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777777777777777777777777777777777777770077007777777777700007777
        7777777770077777777777770000777777777770077007777777777777777711
        1777777777777717777777777777777177777777777777771777777777777711
        7777777777777777777777777777777777777777777777777777}
      OnClick = BtnEptClick
    end
    object BtnPrn: TSpeedButton
      Left = 1008
      Top = 4
      Width = 56
      Height = 33
      Cursor = crHandPoint
      Caption = #25171#21360
      Flat = True
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00C89561FDCA9865FFCA9765FFCA9765FFCA9765FFCA9764FFC997
        64FFC99764FFCA9865FFC89461FDFFFFFF00FFFFFF00FFFFFF00636363995D5D
        5DD2585858FFC79561FFF9F7F6FFF9F1ECFFF9F1EBFFF8F0E9FFF7EDE6FFF4EA
        E1FFF2E8DEFFFAF8F6FFC79461FF242424FF232323D12323237A6A6A6AFDA7A7
        A7FFB5B5B5FF818181FFAFACAAFFC5C0BDFFC5C0BDFFC5C0BDFFC5C0BDFFC5C0
        BDFFC5C0BDFFADAAA8FF2C2C2CFFB5B5B5FF9B9B9BFF232323FF707070FFB5B5
        B5FFB5B5B5FF959595FF818181FF818181FF797979FF6E6E6EFF616161FF5252
        52FF434343FF424242FF6E6E6EFFB5B5B5FFB5B5B5FF252525FF757575FFBBBB
        BBFFBBBBBBFF8D8D8DFFD4D4D4FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9B9FFB9B9
        B9FFB9B9B9FFD3D3D3FF838383FFBBBBBBFFBBBBBBFF2A2A2AFF7A7A7AFFD7D7
        D7FFD7D7D7FF979797FFD8D8D8FFBFBFBFFFBFBFBFFFBFBFBFFFBFBFBFFFBFBF
        BFFFBFBFBFFFD7D7D7FF8E8E8EFFD7D7D7FFD7D7D7FF3F3F3FFF7E7E7EFFF9F9
        F9FFF9F9F9FFABABABFFDFDFDFFFCBCBCBFFCBCBCBFFCBCBCBFFCBCBCBFFCBCB
        CBFFCBCBCBFFDFDFDFFFA3A3A3FFF9F9F9FFF9F9F9FF616161FF818181F9FCFC
        FCFFFCFCFCFFCBCBCBFFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2F2FFF2F2
        F2FFF2F2F2FFF2F2F2FFC6C6C6FFFCFCFCFFFCFCFCFF707070FE818181D2D2D2
        D2FFE8E8E8FF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D7DFF7D7D
        7DFF7D7D7DFF7D7D7DFF7D7D7DFFE8E8E8FFC4C4C4FF565656DC818181459A9A
        9AFFCCCCCCFFC78B4EFFF9F4EDFFFEE8D8FFFEE8D7FFFDE5D3FFFCE4D1FFFAE0
        C7FFF9DDC3FFFAF4EDFFC7854AFFC3C3C3FF747474FF47474745FFFFFF008181
        8163818181F3C5894CFFF9F4EFFFFEE7D7FFFDE7D5FFFCE6D2FFFBE1CCFFF8DC
        C2FFF6DABDFFFAF4EFFFC48348FF595959F353535363FFFFFF00FFFFFF00FFFF
        FF0081818109C5894BF9F9F4F0FFFCE6D3FFFDE7D3FFFBE3CDFFFAE0C8FFF5D6
        BBFFF3D4B5FFF8F4F0FFC38246F960606009FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C6894BF7F9F5F1FFFCE3CFFFFCE4CFFFFAE1CAFFF9DDC4FFF4E9
        DFFFF7F2ECFFF5EFE9FFC27E45FBFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C6894CF6F9F5F1FFFCE3CDFFFBE3CDFFF9E0C8FFF8DCC2FFFDFB
        F8FFFCE6CDFFE2B684FFBF7942A6FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C48649FAF7F2ECFFF8F4EEFFF8F3EDFFF8F3EDFFF8F2ECFFF2E6
        D7FFE2B27DFFDA9163F6B46B3E07FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00C17D4460C88B4DBBC88C4FFEC88C4FFFC88D4FF7C98C4FF7C589
        4CFEC4763B94FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      OnClick = BtnPrnClick
    end
    object BtnImport: TSpeedButton
      Left = 857
      Top = 4
      Width = 56
      Height = 33
      Cursor = crHandPoint
      Caption = #23548#20837
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
        000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
        0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
        080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
      OnClick = BtnImportClick
    end
    object Label3: TLabel
      Left = 428
      Top = 15
      Width = 30
      Height = 12
      Caption = #31867#22411':'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object cxDateEdit1: TcxDateEdit
      Left = 40
      Top = 12
      Properties.OnCloseUp = cxDateEdit1PropertiesCloseUp
      TabOrder = 0
      Width = 99
    end
    object cxDateEdit2: TcxDateEdit
      Left = 160
      Top = 12
      Properties.OnCloseUp = cxDateEdit2PropertiesCloseUp
      TabOrder = 1
      Width = 99
    end
    object BoxDDH: TcxButtonEdit
      Left = 307
      Top = 12
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxDDHPropertiesButtonClick
      TabOrder = 2
      Width = 103
    end
    object RB1: TRadioButton
      Left = 464
      Top = 13
      Width = 49
      Height = 17
      Cursor = crHandPoint
      Caption = #20986#24211
      Checked = True
      TabOrder = 3
      TabStop = True
      OnClick = RB1Click
    end
    object RB2: TRadioButton
      Left = 519
      Top = 13
      Width = 49
      Height = 17
      Cursor = crHandPoint
      Caption = #20837#24211
      TabOrder = 4
      OnClick = RB1Click
    end
    object RB3: TRadioButton
      Left = 574
      Top = 13
      Width = 49
      Height = 17
      Cursor = crHandPoint
      Caption = #20840#37096
      TabOrder = 5
      OnClick = RB1Click
    end
  end
  object cxGrid1: TcxGrid [3]
    Left = 0
    Top = 82
    Width = 1092
    Height = 402
    Align = alClient
    TabOrder = 2
    ExplicitTop = 84
    object View1: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      OnEditing = View1Editing
      DataController.DataSource = dsRCK
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsCustomize.BandHiding = True
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      OptionsView.BandHeaders = False
      OnColumnPosChanged = View1ColumnPosChanged
      OnColumnSizeChanged = View1ColumnPosChanged
      Bands = <
        item
          Caption = #22266#23450
          FixedKind = fkLeft
        end
        item
          Caption = #28014#21160
        end>
      object View1RQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #26085#26399
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1LX: TcxGridDBBandedColumn
        DataBinding.FieldName = #20986#20837#24211
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 62
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1DW: TcxGridDBBandedColumn
        DataBinding.FieldName = #21333#20301
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 47
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1BDDH: TcxGridDBBandedColumn
        DataBinding.FieldName = #32465#23450#35746#21333#21495
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1DDH: TcxGridDBBandedColumn
        DataBinding.FieldName = #35746#21333#21495
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1DDHPropertiesValidate
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 164
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1PM: TcxGridDBBandedColumn
        DataBinding.FieldName = #21697#21517
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 153
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1MF: TcxGridDBBandedColumn
        DataBinding.FieldName = #38376#24133
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1YS: TcxGridDBBandedColumn
        DataBinding.FieldName = #39068#33394#25110#33457#22411
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 129
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1CKPS: TcxGridDBBandedColumn
        DataBinding.FieldName = #20986#24211#21305#25968
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1CKPSPropertiesValidate
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1CKMS: TcxGridDBBandedColumn
        DataBinding.FieldName = #20986#24211#31859#25968
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1CKMSPropertiesValidate
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1BZ: TcxGridDBBandedColumn
        DataBinding.FieldName = #22791#27880
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 95
        Position.BandIndex = 1
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object View1XJRQ: TcxGridDBBandedColumn
        DataBinding.FieldName = #26032#24314#26085#26399
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1XJR: TcxGridDBBandedColumn
        DataBinding.FieldName = #26032#24314#20154
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object View1ID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
    end
    object Lv1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [4]
    Left = 128
    Top = 229
    Width = 665
    Height = 113
    Caption = #27491#22312#26597#35810#25968#25454#20013','#35831#31245#20505'......'
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Visible = False
    object PBar: TProgressBar
      Left = 2
      Top = 98
      Width = 661
      Height = 13
      Align = alBottom
      TabOrder = 0
    end
  end
  object cxDBMemo1: TcxDBMemo [5]
    Left = 0
    Top = 487
    Align = alBottom
    DataBinding.DataField = #20462#25913#35760#24405
    DataBinding.DataSource = dsRCK
    Properties.ReadOnly = True
    Properties.ScrollBars = ssVertical
    Style.Color = clBtnFace
    TabOrder = 4
    Height = 39
    Width = 1092
  end
  inherited ClassTimer: TTimer
    Left = 16
    Top = 184
  end
  object cdsRCK: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#38754#26009#20986#20837#24211#25253#34920
      'WHERE ID=0')
    Left = 192
    Top = 181
  end
  object dsRCK: TDataSource
    DataSet = cdsRCK
    Left = 232
    Top = 181
  end
  object opDlg1: TOpenDialog
    DefaultExt = '.xlsx'
    Filter = 'Excel'#25991#20214'(*.xls*)|*.xls*|'#25152#26377#25991#20214'(*.*)|*.*'
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Left = 296
    Top = 184
  end
end
