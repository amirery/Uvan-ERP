inherited FrmCTDtoExcel: TFrmCTDtoExcel
  Caption = #20256#36882#21333#36755#20986
  ClientHeight = 436
  ClientWidth = 1251
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  ExplicitWidth = 1267
  ExplicitHeight = 475
  PixelsPerInch = 96
  TextHeight = 12
  object pnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1251
    Height = 57
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object lbl1: TLabel
      Left = 2
      Top = 2
      Width = 60
      Height = 53
      Align = alLeft
      Alignment = taRightJustify
      Caption = ' '#35746' '#21333' '#21495':'
      Layout = tlCenter
      ExplicitLeft = -4
      ExplicitHeight = 12
    end
    object btnSeeBtn: TSpeedButton
      Left = 318
      Top = 7
      Width = 51
      Height = 44
      Cursor = crHandPoint
      Caption = #26597#35810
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
      Layout = blGlyphTop
      OnClick = btnSeeBtnClick
    end
    object btnExportBtn: TSpeedButton
      Left = 375
      Top = 7
      Width = 51
      Height = 44
      Cursor = crHandPoint
      Caption = #23548#20986
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000241CED241CED
        241CED241CED241CED241CED241CED241CED241CED241CED241CED241CED241C
        ED241CED241CED241CED241CED241CED241CED241CEDEDEAE770584070504060
        483070504070504070504070504070504087625A977D70241CED241CED241CED
        241CEDE4E0DB805840C07870705040604030B06860B06870C07070C07070C078
        80C08080C08080A07060241CED241CEDE4E0DB805840C07870E0D8D0A0786090
        7860A08070D0B8B0D0D0C0E0D8D0F0E0E0E0E0E0C07880B06860241CEDDBD5CF
        805840C07870D098A0E0D8D0A07860E0D0C0E0D0C0A07860B09080E0D0D0F0E0
        E0F0E0E0C08080B07070241CED805840B07070D09890F0E8F0E0D8D0A07860E0
        C8C0F0E0E0F0E8E0D0C0B0A07860E0D8D0F0E8E0D08890C07870241CEDAC8181
        C07880F0F8F0F0E8F0E0D8D0A08060E0C8C0F0E0E0F0F8F0F0E8F0F0F8F09078
        60F0E8F0D09090C07880241CEDB58078C07880F0F8F0F0E8F0E0D8D0B08070E0
        C8C0F0E0E0F0F8F0F0E8F0F0F8F0907860F0E8E0D09090D08880241CEDC08880
        C08080F0F8F0F0E8F0E0D8D0B08870E0C8C0F0E0E0F0F8F0F0E8F0F0F8F0A078
        60F0E8E0D098A0D08890241CEDC08880C08080F0F8F0F0E8F0E0D8D0C09880E0
        C8C0F0E0E0F0F8F0F0E8F0F0F8F0A08060F0E8E0D098A0D09090241CEDD09090
        C08080F0F8F0F0E8F0E0D8D0D09880E0C8C0F0E0E0F0F8F0F0E8F0F0F8F0B080
        70F0E0E0D098A0D098A0241CEDD09890C08880F0F8F0F0E8F0E0D0C0E0B8B0E0
        C8B0F0E0E0F0F8F0F0E8F0F0F8F0C08870E098A0E0A8B0FEFBFB241CEDD0A0A0
        C08880F0F8F0F0E8E0E0C0B0241CEDECD2CDD0B0A0D0A090F0F0F0F0F8F0C090
        70241CED241CED241CED241CEDE0B0B0D09080F0F8F0F0E8E0E2B597241CED24
        1CED241CEDEDD7C9C0B0A0D0A090D0A890241CED241CED241CED241CED241CED
        D0A090F0F8F0E4BA9DF3E9E3241CED241CED241CED241CED241CED241CED241C
        ED241CED241CED241CED241CED241CED241CEDE0B090FAF0EB241CED241CED24
        1CED241CED241CED241CED241CED241CED241CED241CED241CED}
      Layout = blGlyphTop
      OnClick = btnExportBtnClick
    end
    object btnExitBtn: TSpeedButton
      Left = 497
      Top = 7
      Width = 51
      Height = 44
      Cursor = crHandPoint
      Caption = #36864#20986
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
      Layout = blGlyphTop
      OnClick = btnExitBtnClick
    end
    object lblHint: TLabel
      Left = 1081
      Top = 2
      Width = 168
      Height = 53
      Hint = #25552#31034#65306#25353#20303'Ctrl'#25110'Shift'#21152#22238#36710#21487#25209#37327#36755#20837#24037#20215#65307#13#10#35201#32500#25252#24037#24207#65292#35831#32500#25252#8220#29983#20135#37096#38376#8221#35789#20856#12290
      Align = alRight
      Caption = #25552#31034#65306#25353#20303'Ctrl'#25110'Shift'#21152#22238#36710#21487#25209#37327#36755#20837#24037#20215#65307#35201#32500#25252#24037#24207#65292#35831#32500#25252#8220#29983#20135#37096#38376#8221#35789#20856#12290
      Font.Charset = ANSI_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Layout = tlCenter
      WordWrap = True
      ExplicitHeight = 36
    end
    object btnBtn: TSpeedButton
      Left = 436
      Top = 7
      Width = 51
      Height = 44
      Cursor = crHandPoint
      Caption = #25253#34920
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
      Layout = blGlyphTop
      OnClick = btnBtnClick
    end
    object lbl2: TLabel
      Left = 559
      Top = 22
      Width = 54
      Height = 12
      Caption = #24037#20215#26041#26696':'
    end
    object btnSet: TSpeedButton
      Left = 821
      Top = 14
      Width = 59
      Height = 28
      Cursor = crHandPoint
      Hint = #37197#32622#24037#20215
      Caption = #37197#32622
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000000000FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00007F000000FFFFFFFFFFFFFFFFFFFF
        FFFF000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        00000000007F000000FFFFFFFFFFFFFFFFFF0000000000FFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000007F00000000000000
        0000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF0000000000FF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000FF00000000
        007F000000FFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFF000000
        0000000000000000FF000000FFFFFF00000000007F000000FFFFFF000000007F
        7F000000FFFFFFFFFFFFFFFFFF000000000000000000000000FFFFFFFFFFFFFF
        FFFF00000000007F000000000000007F7F007F7F000000FFFFFFFFFFFF000000
        FFFFFF000000000000FFFFFFFFFFFFFFFFFFFFFFFF000000007F7F007F7F0000
        00000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000FFFFFFFFFFFFFF
        FFFFFFFFFF000000007F7F007F7F000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        000000000000000000FFFFFFFFFFFF000000000000000000007F7F007F7F0000
        00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000
        0000007F7F007F7F000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnSetClick
    end
    object btnSel: TSpeedButton
      Left = 753
      Top = 14
      Width = 59
      Height = 28
      Cursor = crHandPoint
      Hint = #36873#25321#24037#20215#26041#26696
      Caption = #36873#25321
      Glyph.Data = {
        06010000424D06010000000000007600000028000000140000000C0000000100
        0400000000009000000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00CCCCCCCCCCCC
        CCCCCCCC0000CCCCCC70000007CCCCCC0000CCCCC7788887707CCCCC0000CCCC
        C0F88777770CCCCC0000CCCCC7700000077CCCCC0000CCCCC7788887707CCCCC
        0000CCCCC0F88777770CCCCC0000CCCCC7700000077CCCCC0000CCCCC7788888
        807CCCCC0000CCCCC0F88888880CCCCC0000CCCCC78FFFFF877CCCCC0000CCCC
        CC77000077CCCCCC0000}
      ParentShowHint = False
      ShowHint = True
      OnClick = btnSelClick
    end
    object SpeedButton1: TSpeedButton
      Left = 920
      Top = 23
      Width = 105
      Height = 28
      Cursor = crHandPoint
      Hint = #37197#32622#24037#20215
      Caption = #21452#20987#36755#20837#20135#37327
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00113D55F7285F87FB4988BDFB428DBCC12D77B322FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF002B6583FB94C7F9FF91C9F9FF4185C9FF1C64AAF32E79
        B92FFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A97151A9C38E
        68FFC08B66FFBE8864FF4389AAFFE0F2FFFF549AD8FF1A7ABEFF4998C5FF4081
        B6FF99796BFFAB7554FFA97353FFA97151FFA97151A9FFFFFF00C8926CFFFFFF
        FFFFFFFFFFFFFFFFFFFFA7C5D9FF7AB6D5FF90B7D1FF55C9E4FF5BDFF5FF78D0
        EDFF519DDDFFE4F0FAFFFFFFFFFFFFFFFFFFA97251FFFFFFFF00CA946EFFFFFF
        FFFFFFFFFFFFFFFFFEFFFFFFFDFFB3D6E6FF76BAD7FFC2F6FDFF63DFF7FF5DE2
        F8FF79D3F0FF4A99DCFFE3EEF5FFFFFFFFFFAA7353FFFFFFFF00CC976FFFFFFF
        FFFFFFFFFCFFFFFFFDFFFEFEFCFFFEFEFCFFB0D5E4FF77CBE7FFC7F7FDFF5EDC
        F5FF5AE1F7FF7BD4F1FF4B9ADDFFD6E8F7FFAC7554FFFFFFFF00D19C73FFFFFF
        FFFFFEFEFCFFFEFEFCFFFEFEFCFFFDFDFBFFFDFDFBFFBEE7F1FF79D3EEFFC7F7
        FDFF5FDCF5FF5BE2F7FF7AD6F2FF51A2E2FF9C7E6EFFFFFFFF00D49E75FFFFFF
        FFFFFEFEFCFFFDFDFBFFFDFDFCFFFDFDFBFFFDFDF9FFFCFCF8FFBEE6F2FF7DD4
        EEFFC4F6FDFF6CDDF6FF6DCAEDFF63A3D7FF6399C9FF5192CA26D5A076FFFFFF
        FFFFFDFDFCFFFDFDFBFFFDFDFAFFFCFCF9FFFCFBF7FFFBF9F5FFFBF8F4FFB3E1
        EDFF81D6EEFFB2E3F9FF8BC0E7FFAED3F6FFC4E0FCFF669FD3F7D8A279FFFFFF
        FFFFFDFDFAFFFCFCFAFFFCFBF9FFFBFAF6FFFBF8F5FFFBF7F4FFFBF6F1FFF8F4
        EEFFABDDE8FF77BEE7FFB4D2F0FFE5F3FFFFACD2EFFF488CC7E8D9A379FFFFFF
        FFFFFCFBF9FFFCFBF8FFFBF9F7FFFBF7F4FFFAF7F2FFF9F5F0FFF7F3EDFFF6EF
        EAFFF5EBE7FFB4D7E2FF58A5D8FF85B1DBFF469DD0FF2B95D15EDBA47AFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBD8763FFFFFFFF00DCA77BFFDCA7
        7BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFDCA7
        7BFFDCA77BFFDCA77BFFDCA77BFFDCA77BFFC08B66FFFFFFFF00DDAC85FDE8B9
        92FFE8B992FFE8B992FFE8B992FFE8B992FFE8B992FFE8B992FFE8B992FFE8B9
        92FFE8B992FFE8B992FFE8B992FFE8B992FFC1906FFDFFFFFF00A971516BDDB1
        8DF4DCA77BFFDCA67AFFDAA47AFFD8A279FFD5A076FFD49E75FFD29D73FFCF9A
        72FFCE9970FFCB966FFFC9946CFFC49A7AF4A971516BFFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButton1Click
    end
    object DDHBox: TcxButtonEdit
      Left = 71
      Top = 19
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = DDHBoxPropertiesButtonClick
      TabOrder = 1
      OnKeyDown = DDHBoxKeyDown
      Width = 226
    end
    object GJFABox: TcxDBTextEdit
      Left = 616
      Top = 18
      DataBinding.DataField = #24037#20215#26041#26696
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 0
      Width = 129
    end
  end
  object cxGrid1: TcxGrid [1]
    Left = 0
    Top = 57
    Width = 1251
    Height = 379
    Align = alClient
    TabOrder = 1
    object View1: TcxGridDBBandedTableView
      PopupMenu = pm1
      NavigatorButtons.ConfirmDelete = False
      OnCellDblClick = View1CellDblClick
      OnCustomDrawCell = View1CustomDrawCell
      OnFocusedItemChanged = View1FocusedItemChanged
      OnFocusedRecordChanged = View1FocusedRecordChanged
      OnInitEdit = View1InitEdit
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
          FieldName = #25104#21697#25968#37327
          Column = View1CPSL
        end
        item
          Format = '0'
          Kind = skSum
          FieldName = #38754#26009#20986#24211#25968#37327
          Column = View1MLCKSL
        end
        item
          Kind = skSum
          FieldName = #36864#24211#25968#37327
          Column = View1TKSL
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
          FieldName = #25195#30721#20837#24211#25968#37327
          Column = View1SMRKSL
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnSorting = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsCustomize.BandMoving = False
      OptionsCustomize.BandSizing = False
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsSelection.MultiSelect = True
      OptionsSelection.UnselectFocusedRecordOnExit = False
      OptionsView.CellEndEllipsis = True
      OptionsView.NoDataToDisplayInfoText = '<'#30446#21069#27809#26377#25968#25454#35760#24405'>'
      OptionsView.Footer = True
      OptionsView.GridLineColor = clGrayText
      OptionsView.GroupByBox = False
      OptionsView.HeaderHeight = 40
      OptionsView.Indicator = True
      OptionsView.IndicatorWidth = 30
      OptionsView.BandHeaders = False
      OnCustomDrawFooterCell = View1CustomDrawFooterCell
      OnCustomDrawIndicatorCell = View1CustomDrawIndicatorCell
      Bands = <
        item
          Caption = #35746#21333#20449#24687
          FixedKind = fkLeft
        end
        item
          Caption = #29983#20135#20135#37327
        end>
      object View1DDH: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #35746#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 73
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1CPBH: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#32534#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle2
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1CPMC: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#21517#31216
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle2
        Width = 88
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1HXZWMC: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 181
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1CPGG: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#35268#26684
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1Color: TcxGridDBBandedColumn
        Tag = 99
        AlternateCaption = 'View1Color'
        DataBinding.FieldName = #39068#33394
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle2
        Width = 98
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object View1MBYS: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #38754#24067#39068#33394
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle2
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1PJYS: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #25340#25509#39068#33394
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle2
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object View1DKYS: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #22823#25187#39068#33394
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle2
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object View1KS: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#27454#24335
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object View1QR: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #33457#22411#30830#35748
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object View1MF: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #38376#24133
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle2
        Width = 51
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object View1KZ: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20811#37325
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle2
        Width = 46
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object View1KHCPBH: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle1
        Width = 80
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object View1SL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle2
        Width = 64
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object View1SMRKSL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #25195#30721#20837#24211#25968#37327
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        HeaderGlyphAlignmentHorz = taCenter
        Options.Editing = False
        Width = 50
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object View1CPZSL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #25104#21697#25240#31639#29575
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.OnValidate = View1CPZSLPropertiesValidate
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle11
        Width = 48
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object View1CPSL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #25104#21697#25968#37327
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Styles.Content = SvData.cxStyle6
        Width = 69
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
      object View1CJGJ: TcxGridDBBandedColumn
        Caption = #35009#21098#25968'AAAA'
        DataBinding.FieldName = #35009#21098#24037#20215
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle11
        Width = 59
        OnHeaderClick = View1CJGJHeaderClick
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object View1MLCKSL: TcxGridDBBandedColumn
        Tag = 99
        Caption = #20986#24211#25968#37327
        DataBinding.FieldName = #38754#26009#20986#24211#25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle13
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object View1CPGJ: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #20135#21697#24037#20215
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle10
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object View1XJCC: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #35009#21098#23610#23544
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle13
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object View1SLYL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #23454#38469#29992#26009
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle10
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object View1TKSL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #36864#24211#25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle13
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object View1SHS: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #25439#32791#25968
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle10
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object View1SHL: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #25439#32791#29575
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle13
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object View1TKS: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #36864#24211#25968
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle10
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object View1BGZT: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = #25253#24037#29366#24577
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle13
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object View1ID: TcxGridDBBandedColumn
        Tag = 99
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Styles.Content = SvData.cxStyle10
        Width = 80
        Position.BandIndex = 1
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object msgPnl: TAutoPanel [2]
    Left = 364
    Top = 309
    Width = 461
    Height = 113
    Caption = #27491#22312#22788#29702#25968#25454','#35831#31245#20505'...'
    BevelInner = bvLowered
    Color = clLime
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -20
    Font.Name = #23435#20307
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    Visible = False
    object lblMsg: TLabel
      Left = 2
      Top = 91
      Width = 457
      Height = 20
      Align = alBottom
      Alignment = taCenter
      Caption = '+'
      OnDblClick = lblMsgDblClick
      ExplicitWidth = 11
    end
  end
  inherited ClassTimer: TTimer
    Left = 136
    Top = 192
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsMainAfterOpen
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    BeforePost = cdsMainBeforePost
    AfterPost = cdsMainAfterPost
    Parameters = <>
    SQL.Strings = (
      
        'SELECT MX.UUID,MX.'#29983#20135#20256#36882#21333#21495',MX.'#24207#21495',HDR.'#35746#21333#21495',MX.'#20135#21697#32534#21495',MX.'#20135#21697#21517#31216',CP.'#20013#25991#21517#31216',M' +
        'X.'#33457#22411#20013#25991#21517#31216',MX.'#20135#21697#35268#26684','
      'MX.'#39068#33394',MX.'#38754#24067#39068#33394',MX.'#25340#25509#39068#33394',MX.'#22823#25187#39068#33394',MX.'#27969#36716#30721',MX.'#25195#30721#20837#24211#25968#37327','
      'KS.'#32483#29255#25968' AS '#32483#29255#21333#32791',MX.'#25968#37327'*KS.'#32483#29255#25968' AS '#32483#29255#25968',XP.'#20837#24211#32483#29255#25968',XP.'#20986#24211#32483#29255#25968','
      'MX.'#38376#24133',MX.'#20811#37325',MX.'#23458#25143#20135#21697#32534#21495',MX.'#25968#37327',MX.'#25104#21697#25240#31639#29575',MX.'#25104#21697#25968#37327','
      
        #35009#21098#25968','#35009#21098#24037#20215','#35009#21098#34917#36148#24037#20215','#30005#28909#19997#35009#21098#25968','#30005#28909#19997#35009#21098#24037#20215','#30005#28909#19997#35009#21098#34917#36148#24037#20215','#13#23450#20301#35009#21098#25968','#23450#20301#35009#21098#24037#20215','#23450#20301#35009#21098#34917#36148#24037#20215',' +
        #35009#23567#21475#34955#25968','#35009#23567#21475#34955#24037#20215','#35009#23567#21475#34955#34917#36148#24037#20215','#24320#36793#35009#21098#25968','#24320#36793#35009#21098#24037#20215','#24320#36793#35009#21098#34917#36148#24037#20215','#13#24320#36793#23450#20301#35009#21098#25968','#24320#36793#23450#20301#35009#21098#24037#20215','#24320#36793 +
        #23450#20301#35009#21098#34917#36148#24037#20215','#33258#21160#26426#35009#21098#25968','#33258#21160#26426#35009#21098#24037#20215','#33258#21160#26426#35009#21098#34917#36148#24037#20215','#25335#25187#25968','#25335#25187#24037#20215','#25335#25187#34917#36148#24037#20215','#13#39564#25187#25968','#39564#25187#24037#20215','#39564#25187#34917#36148 +
        #24037#20215','
      'MX.'#38754#26009#20986#24211#25968#37327',MX.'#20135#21697#24037#20215',HDR.'#24037#20215#26041#26696',MX.'#26126#32454#24037#20215#26041#26696','
      
        'MX.'#35009#21098#23610#23544',MX.'#23454#38469#29992#26009',MX.'#36864#24211#25968#37327',MX.'#25439#32791#25968',MX.'#25439#32791#29575',MX.'#36864#24211#25968',MX.'#25253#24037#29366#24577',MX.ID,MX.UU' +
        'ID'
      'FROM '#29983#20135#20256#36882#21333#26126#32454' MX '
      'LEFT JOIN '#29983#20135#20256#36882#21333' HDR ON HDR.'#29983#20135#20256#36882#21333#21495'=MX.'#29983#20135#20256#36882#21333#21495
      'LEFT JOIN '#20135#21697#34920' CP ON CP.'#20135#21697#32534#21495'=MX.'#20135#21697#32534#21495' '
      'LEFT JOIN F_'#20135#21697#27454#24335' KS ON KS.'#20135#21697#27454#24335'=CP.'#20135#21697#27454#24335' '
      'LEFT JOIN '#29983#20135'_'#32483#29255#27719#24635#25968'view XP ON XP.LDuuid=MX.UUID '
      'WHERE HDR.'#35746#21333#21495'='#39'##16061'#39
      'ORDER BY MX.'#29983#20135#20256#36882#21333#21495',MX.'#24207#21495',MX.ID ')
    Left = 80
    Top = 240
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 128
    Top = 240
  end
  object OpenTimer: TTimer
    Interval = 400
    OnTimer = OpenTimerTimer
    Left = 80
    Top = 192
  end
  object LoadTimer: TTimer
    Enabled = False
    Interval = 200
    OnTimer = LoadTimerTimer
    Left = 192
    Top = 192
  end
  object pm1: TPopupMenu
    OnPopup = pm1Popup
    Left = 344
    Top = 216
    object mnuBatch: TMenuItem
      Caption = #25209#37327#22635#20889#25968#25454'(&F8)'
      ShortCut = 119
      OnClick = mnuBatchClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object mnuWhHzs: TMenuItem
      Caption = #25209#37327#32500#25252#25253#24037#32479#35745#25968#25454
      OnClick = mnuWhHzsClick
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 200
    Top = 240
  end
end
