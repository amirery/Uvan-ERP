inherited FrmCLtjbMng: TFrmCLtjbMng
  Caption = #20135#37327#32479#35745#34920#31649#29702
  ClientHeight = 627
  ClientWidth = 1249
  OnCloseQuery = FormCloseQuery
  ExplicitWidth = 1265
  ExplicitHeight = 666
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTitle: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1249
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    Caption = #32461#20852#32511#23736#23478#32442#26377#38480#20844#21496'6-7'#26376#20221#20135#37327#32479#35745#34920
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = #26999#20307
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object PnlTop: TAutoPanel [1]
    Left = 0
    Top = 41
    Width = 1249
    Height = 42
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Label1: TLabel
      Left = 11
      Top = 14
      Width = 48
      Height = 12
      Caption = #36215#22987#26085#26399
    end
    object Label2: TLabel
      Left = 195
      Top = 14
      Width = 48
      Height = 12
      Caption = #32467#26463#26085#26399
    end
    object BtnSee: TSpeedButton
      Left = 648
      Top = 6
      Width = 102
      Height = 31
      Cursor = crHandPoint
      Caption = #31435#21363#21047#26032
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnSeeClick
    end
    object BtnExport: TSpeedButton
      Left = 973
      Top = 6
      Width = 102
      Height = 31
      Cursor = crHandPoint
      Caption = #23548#20986'(&E)'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnExportClick
    end
    object BtnExit: TSpeedButton
      Left = 1122
      Top = 6
      Width = 102
      Height = 31
      Cursor = crHandPoint
      Caption = #20851#38381'(&X)'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnExitClick
    end
    object BtnSave: TSpeedButton
      Left = 816
      Top = 6
      Width = 102
      Height = 31
      Cursor = crHandPoint
      Caption = #20445#23384'(^&S)'
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666666
        66666666600066660006666660A066660A066666600086680006666660A00000
        0A06666660A000000A066666600000000006680000000080006660FFBBF00B00
        066660BBFFB00F00066660FFBBF00B00066660BBFFBFBF06666660BBFBFBFB06
        666660FF00000086666666006666666666666666666666666666}
      OnClick = BtnSaveClick
    end
    object BtnAdd: TSpeedButton
      Left = 408
      Top = 15
      Width = 57
      Height = 22
      Cursor = crHandPoint
      Caption = #28155#34892
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000003000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
        DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
        B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
        DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
      ParentFont = False
      OnClick = BtnAddClick
    end
    object BtnInsert: TSpeedButton
      Left = 472
      Top = 15
      Width = 57
      Height = 22
      Cursor = crHandPoint
      Caption = #25554#34892
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000FF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FFFF00FFFF00FF000000000000000000000000FF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000000000000000
        FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FF00000000FFFF00000000FFFF00FFFF000000FF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000FFFF00000000
        FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        00000000000000000000000000000000FFFF00FFFF0000000000000000000000
        00000000FF00FFFF00FFFF00FFFF00FF00000000FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF000000FF00FFFF00FF000000000000
        00000000FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF000000FF00FFFF00FF00000000FFFF00000000000000000000000000000000
        FFFF00FFFF000000000000000000000000000000FF00FFFF00FF00000000FFFF
        00FFFF00FFFF00FFFF00FFFF00000000FFFF00FFFF00000000FFFF00FFFF0000
        00FF00FFFF00FFFF00FF00000000000000000000000000000000FFFF00000000
        FFFF00FFFF000000000000000000000000FF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FF00000000FFFF00000000FFFF00FFFF000000FF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000FFFF00000000
        0000000000000000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF
        FF00FFFF00FF00000000FFFF00FFFF000000FF00FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF00000000000000000000
        0000FF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FF}
      ParentFont = False
      OnClick = BtnInsertClick
    end
    object BtnDel: TSpeedButton
      Left = 536
      Top = 15
      Width = 57
      Height = 22
      Cursor = crHandPoint
      Caption = #21024#38500
      Flat = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FFFFF99FFFFFFF99FFFF9999FFFFFF
        9FFFFFF999FFFFF9FFFFFFFF999FFF99FFFFFFFFF999999FFFFFFFFFFF9999FF
        FFFFFFFFFF9999FFFFFFFFFFF999999FFFFFFFF9999FFF99FFFFFF9999FFFFF9
        9FFFFF99FFFFFFFF99FFFFFFFFFFFFFFF9FFFFFFFFFFFFFFFFFF}
      ParentFont = False
      OnClick = BtnDelClick
    end
    object cxDateEdit1: TcxDateEdit
      Left = 64
      Top = 10
      Properties.OnCloseUp = cxDateEdit1PropertiesCloseUp
      Properties.OnValidate = cxDateEdit1PropertiesValidate
      TabOrder = 0
      Width = 121
    end
    object cxDateEdit2: TcxDateEdit
      Left = 248
      Top = 10
      Properties.OnCloseUp = cxDateEdit2PropertiesCloseUp
      Properties.OnValidate = cxDateEdit2PropertiesValidate
      TabOrder = 1
      Width = 121
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 83
    Width = 1249
    Height = 544
    Align = alClient
    TabOrder = 2
    object View1: TcxGridDBTableView
      NavigatorButtons.ConfirmDelete = False
      OnEditing = View1Editing
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = #20849' 0 '#34892
          Kind = skCount
          FieldName = #35746#21333#21495
          Column = View1DDH
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #25968#37327
          Column = View1SL
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #35009#21098#25968#37327
          Column = View1CJSL
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #32541#32427#25968#37327
          Column = View1FRSL
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #21253#35013#25968#37327
          Column = View1BZSL
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #25171#31665#25968#37327
          Column = View1DXSL
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      OptionsView.Indicator = True
      object View1XH: TcxGridDBColumn
        DataBinding.FieldName = #39033#21495
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 60
      end
      object View1RQ: TcxGridDBColumn
        DataBinding.FieldName = #26085#26399
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1DDH: TcxGridDBColumn
        DataBinding.FieldName = #35746#21333#21495
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = View1DDHPropertiesButtonClick
        Properties.OnValidate = View1DDHPropertiesValidate
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 111
      end
      object View1HX: TcxGridDBColumn
        Caption = #33457#22411
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = View1HXPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 180
      end
      object View1GG: TcxGridDBColumn
        Caption = #23610#23544
        DataBinding.FieldName = #20135#21697#35268#26684
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.OnButtonClick = View1GGPropertiesButtonClick
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 123
      end
      object View1SL: TcxGridDBColumn
        Caption = #35746#21333#25968#37327
        DataBinding.FieldName = #25968#37327
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1DW: TcxGridDBColumn
        DataBinding.FieldName = #25968#37327#21333#20301
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1CJSL: TcxGridDBColumn
        DataBinding.FieldName = #35009#21098#25968#37327
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1FRSL: TcxGridDBColumn
        DataBinding.FieldName = #32541#32427#25968#37327
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1BZSL: TcxGridDBColumn
        DataBinding.FieldName = #21253#35013#25968#37327
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
      object View1DXSL: TcxGridDBColumn
        DataBinding.FieldName = #25171#31665#25968#37327
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Width = 100
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [3]
    Left = 472
    Top = 320
    Width = 345
    Height = 137
    BevelInner = bvLowered
    Caption = #27491#22312#25171#24320#25968#25454#65292#35831#31245#20505#12290#12290#12290
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #26999#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Visible = False
  end
  inherited ClassTimer: TTimer
    Enabled = False
    Left = 64
    Top = 216
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    AfterOpen = cdsMainAfterOpen
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    BeforePost = cdsMainBeforePost
    AfterPost = cdsMainAfterPost
    OnNewRecord = cdsMainNewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#20135#37327#32479#35745#34920
      'WHERE CONVERT(varchar(8),'#26085#26399',112)>='#39'20210701'#39
      '  AND CONVERT(varchar(8),'#26085#26399',112)<='#39'20210731'#39
      'ORDER BY '#39033#21495' ')
    Left = 208
    Top = 224
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 248
    Top = 224
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 120
    Top = 264
  end
end
