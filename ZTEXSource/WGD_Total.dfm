inherited FrmWGDTotal: TFrmWGDTotal
  Caption = #24037#36164#27719#24635#34920
  ClientHeight = 573
  ClientWidth = 1124
  WindowState = wsMaximized
  OnDestroy = FormDestroy
  OnShow = FormShow
  ExplicitWidth = 1140
  ExplicitHeight = 611
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTTl: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 1124
    Height = 41
    Caption = #24037#36164'/'#25968#37327#27719#24635#34920
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -24
    Font.Name = #23435#20307
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object RB1: TRadioButton
      Tag = 1
      Left = 24
      Top = 16
      Width = 97
      Height = 17
      Cursor = crHandPoint
      Caption = #24037#36164#27719#24635#34920
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -14
      Font.Name = #23435#20307
      Font.Style = [fsBold, fsUnderline]
      ParentFont = False
      TabOrder = 0
      OnClick = RB1Click
    end
    object RB2: TRadioButton
      Tag = 2
      Left = 125
      Top = 16
      Width = 97
      Height = 17
      Cursor = crHandPoint
      Caption = #29983#20135#26085#25253#34920
      Checked = True
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -14
      Font.Name = #23435#20307
      Font.Style = [fsBold, fsUnderline]
      ParentFont = False
      TabOrder = 1
      TabStop = True
      OnClick = RB1Click
    end
    object RB3: TRadioButton
      Tag = 3
      Left = 226
      Top = 16
      Width = 97
      Height = 17
      Cursor = crHandPoint
      Caption = #20854#20182#27719#24635#34920
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -14
      Font.Name = #23435#20307
      Font.Style = [fsBold, fsUnderline]
      ParentFont = False
      TabOrder = 2
      OnClick = RB1Click
    end
  end
  object PnlHdr: TAutoPanel [1]
    Left = 0
    Top = 41
    Width = 1124
    Height = 115
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object Bevel1: TBevel
      Left = 2
      Top = 77
      Width = 1120
      Height = 36
      Align = alBottom
      Shape = bsTopLine
      ExplicitTop = 65
    end
    object cxButton1: TcxButton
      Left = 136
      Top = 84
      Width = 105
      Height = 25
      Cursor = crHandPoint
      Caption = #26597#35810
      TabOrder = 26
      OnClick = cxButton1Click
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        04000000000080000000000000000000000010000000100000000E0F0C00C29B
        5C00AD9B9200EAD7A3009F593800745B5000FCFDF900FCFE0400F8F3AD00B832
        1700F9DC6000D8B961009A762E00B07B68003B322400DDB99200666666666666
        666666666666666665566255C55C555659466F6663333FE597D661FCF8A31C59
        7D6664C8A422D497D6666C8A4668634D56666AABF66333F5466666B16888BF84
        25666661833833841C666666D3F3363BC1666666DF8866DAC166666660D550B0
        A466666662C2C2C24E6666666606060606666666666666666666}
    end
    object cxButton2: TcxButton
      Left = 293
      Top = 84
      Width = 105
      Height = 25
      Cursor = crHandPoint
      Caption = #27719#24635
      TabOrder = 27
      OnClick = cxButton2Click
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000BE0B0B009096
        9600F802ED00C8CDD0005C595B003C393B00ECF4F300BAA9AA00CC2A1E00DC7E
        840078757400E75E5E00E48E9400CF383A00D6DADA00BBB6B700222222222222
        222222222222222222222008888888888802286336633663368220655A355F15
        5E82206FF36FF63FF682286441E44374468220611FE11EF11E82206AAFEAAEFA
        A682206AA7EAA37AAE822861136116E1168220DBBBD9BDBBBD0220F00DC009B0
        0782208000800800080222222222222222222222222222222222}
    end
    object cxButton3: TcxButton
      Left = 763
      Top = 84
      Width = 105
      Height = 25
      Cursor = crHandPoint
      Caption = #25171#21360
      TabOrder = 30
      OnClick = cxButton3Click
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
    end
    object cxButton4: TcxButton
      Left = 920
      Top = 84
      Width = 105
      Height = 25
      Cursor = crHandPoint
      Caption = #36864#20986
      TabOrder = 31
      OnClick = cxButton4Click
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00666666666006
        666666AA666660E06666A666AA6660E60666000000AA60E66000666666FCA0E6
        6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
        60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
        6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
    end
    object ExportBtn: TcxButton
      Left = 606
      Top = 84
      Width = 105
      Height = 25
      Cursor = crHandPoint
      Caption = #23548#20986'XLS'
      TabOrder = 29
      OnClick = ExportBtnClick
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD00000DD00000000006660DD08888880E00
        000DD000000000EEE080DD07778E0EEE0080DDD078E0EEE07700DDDD0E0EEE00
        0000DDD0E0EEE080DDDDDD0E0EEE07080DDDD0E0EEE0777080DD0E0EEE0D0777
        080D00EEE0DDD077700D00000DDDDD00000DDDDDDDDDDDDDDDDD}
    end
    object BoxChkDate1: TCheckBox
      Left = 247
      Top = 10
      Width = 69
      Height = 17
      Caption = #20174'  '#26085#26399' '
      Checked = True
      State = cbChecked
      TabOrder = 9
      OnClick = BoxChkDate1Click
    end
    object cxDateEdit1: TcxDateEdit
      Left = 318
      Top = 7
      StyleDisabled.Color = clSilver
      TabOrder = 0
      Width = 126
    end
    object BoxChkDate2: TCheckBox
      Left = 472
      Top = 8
      Width = 61
      Height = 17
      Caption = #33267' '#26085#26399
      Checked = True
      State = cbChecked
      TabOrder = 6
      OnClick = BoxChkDate2Click
    end
    object cxDateEdit2: TcxDateEdit
      Left = 534
      Top = 7
      StyleDisabled.Color = clSilver
      TabOrder = 1
      Width = 126
    end
    object BoxChkDDH: TCheckBox
      Left = 665
      Top = 8
      Width = 81
      Height = 17
      Caption = #25353'  '#35746#21333#21495
      TabOrder = 7
      OnClick = BoxChkDDHClick
    end
    object BoxChkWGBM: TCheckBox
      Left = 11
      Top = 33
      Width = 85
      Height = 17
      Caption = #25353' '#23436#24037#37096#38376
      TabOrder = 10
      OnClick = BoxChkWGBMClick
    end
    object BoxChkWGRY: TCheckBox
      Left = 230
      Top = 33
      Width = 86
      Height = 17
      Caption = #25353' '#23436#24037#20154#21592
      Checked = True
      State = cbChecked
      TabOrder = 12
      OnClick = BoxChkWGRYClick
    end
    object BoxDDH: TcxButtonEdit
      Left = 744
      Top = 7
      Enabled = False
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      StyleDisabled.Color = clSilver
      TabOrder = 2
      Width = 126
    end
    object BoxWGBM: TcxComboBox
      Left = 98
      Top = 33
      Enabled = False
      Properties.OnValidate = BoxWGBMPropertiesValidate
      StyleDisabled.Color = clSilver
      TabOrder = 11
      Width = 126
    end
    object BoxWGRY: TcxComboBox
      Left = 318
      Top = 33
      Properties.OnInitPopup = BoxWGRYPropertiesInitPopup
      StyleDisabled.Color = clSilver
      TabOrder = 13
      Width = 126
    end
    object BoxChkCP: TCheckBox
      Left = 664
      Top = 34
      Width = 81
      Height = 17
      Caption = #25353'  '#20135#21697#21517
      Checked = True
      State = cbChecked
      TabOrder = 19
      OnClick = BoxChkCPClick
    end
    object BoxCPMC: TcxComboBox
      Left = 744
      Top = 33
      Style.Color = clWhite
      StyleDisabled.Color = clSilver
      TabOrder = 16
      Width = 125
    end
    object BoxCPGG: TcxComboBox
      Left = 957
      Top = 33
      Enabled = False
      Style.Color = clWhite
      StyleDisabled.Color = clSilver
      TabOrder = 18
      Width = 125
    end
    object BoxChkGX: TCheckBox
      Left = 875
      Top = 8
      Width = 76
      Height = 17
      Caption = #25353'   '#24037#24207
      Checked = True
      State = cbChecked
      TabOrder = 8
      OnClick = BoxChkGXClick
    end
    object BoxGX: TcxComboBox
      Left = 957
      Top = 7
      StyleDisabled.Color = clSilver
      TabOrder = 3
      Width = 126
    end
    object BoxChkHX: TCheckBox
      Left = 450
      Top = 33
      Width = 86
      Height = 17
      Caption = #25353' '#33457#22411#21517#31216
      TabOrder = 14
      OnClick = BoxChkHXClick
    end
    object BoxHxMC: TcxComboBox
      Left = 533
      Top = 33
      Enabled = False
      StyleDisabled.Color = clSilver
      TabOrder = 15
      Width = 126
    end
    object BoxChkYea: TCheckBox
      Left = 11
      Top = 8
      Width = 72
      Height = 17
      Caption = #26174#31034#24180#26376
      Checked = True
      State = cbChecked
      TabOrder = 4
      OnClick = BoxChkYeaClick
    end
    object BoxChkDay: TCheckBox
      Left = 136
      Top = 8
      Width = 72
      Height = 17
      Caption = #26174#31034#26085#21495
      TabOrder = 5
      OnClick = BoxChkDayClick
    end
    object BoxChkKHCPBH: TCheckBox
      Left = 11
      Top = 57
      Width = 85
      Height = 17
      Hint = #25353' '#23458#25143#20135#21697#32534#21495
      Caption = #25353' '#23458#25143#20135#21697#32534#21495
      ParentShowHint = False
      ShowHint = True
      TabOrder = 25
      OnClick = BoxChkKHCPBHClick
    end
    object BoxKHCPBH: TcxComboBox
      Left = 98
      Top = 56
      Hint = #25353' '#23458#25143#20135#21697#32534#21495
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      StyleDisabled.Color = clSilver
      TabOrder = 22
      Width = 126
    end
    object BtnToGZ: TcxButton
      Left = 450
      Top = 84
      Width = 105
      Height = 25
      Cursor = crHandPoint
      Caption = #29983#25104#24037#36164
      TabOrder = 28
      OnClick = BtnToGZClick
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00007D21F5037B1EFF00791521FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF0001832BF543A15FFF007B1FE400791927FFFFFF00FFFFFF00A97151A9C38E
        68FFC08B66FFBE8864FFBB8561FFB9835FFF229751FF1C9149FF168F43FF108B
        3BFF3A9F5EFF80C196FF46A362FF107C24FF827344B7FFFFFF00C8926CFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF299B5BFF90CAA9FF8DC8A5FF8AC6
        A1FF88C59EFF6AB685FF82C297FF48A566FF0E7C25FF00791B30CA946EFFFFFF
        FFFFFFFFFFFFFFFFFEFFFFFFFDFFFEFEFDFF319F63FF94CDADFF6FBA8EFF6BB8
        89FF66B685FF61B380FF67B582FF83C298FF3CA05CFF007F25FCCC976FFFFFFF
        FFFFFFFFFCFFFFFFFDFFFEFEFCFFFEFEFCFF37A36BFF96CEB0FF94CDADFF91CB
        AAFF90CBA8FF74BC90FF8AC7A1FF46A568FF088735FF01832D0FD19C73FFFFFF
        FFFFFEFEFCFFFEFEFCFFFEFEFCFFFDFDFBFF3DA56FFF39A46EFF35A268FF319E
        62FF55AF7CFF91CBAAFF4FAB74FF199046FFA97B57FFFFFFFF00D49E75FFFFFF
        FFFFFEFEFCFFFDFDFBFFFDFDFCFFFDFDFBFFFDFDF9FFFCFCF8FFFBF9F7FFFBF9
        F5FF39A269FF5AB381FF289857FFF7FBF9FFB27C5AFFFFFFFF00D5A076FFFFFF
        FFFFFDFDFCFFFDFDFBFFFDFDFAFFFCFCF9FFFCFBF7FFFBF9F5FFFBF8F4FFFBF7
        F3FF3FA670FF319F65FFF1EFE7FFFFFFFFFFB57E5CFFFFFFFF00D8A279FFFFFF
        FFFFFDFDFAFFFCFCFAFFFCFBF9FFFBFAF6FFFBF8F5FFFBF7F4FFFBF6F1FFF8F4
        EEFFF7F2EBFFF7F0EAFFF6ECE8FFFFFFFFFFB7815EFFFFFFFF00D9A379FFFFFF
        FFFFFCFBF9FFFCFBF8FFFBF9F7FFFBF7F4FFFAF7F2FFF9F5F0FFF7F3EDFFF6EF
        EAFFF5EBE7FFF3EAE4FFF2E7DEFFFFFFFFFFBA8560FFFFFFFF00DBA47AFFFFFF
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
    end
    object BoxChkGJ: TCheckBox
      Left = 230
      Top = 56
      Width = 85
      Height = 17
      Hint = #25353' '#24037#20215
      Caption = #25353' '#24037#20215
      Checked = True
      ParentShowHint = False
      ShowHint = True
      State = cbChecked
      TabOrder = 23
      OnClick = BoxChkGJClick
    end
    object BoxGJ: TcxComboBox
      Left = 317
      Top = 55
      Hint = #25353' '#23458#25143#20135#21697#32534#21495
      ParentShowHint = False
      ShowHint = True
      StyleDisabled.Color = clSilver
      TabOrder = 20
      Width = 126
    end
    object BoxChkCPGG: TCheckBox
      Left = 875
      Top = 33
      Width = 81
      Height = 17
      Caption = #25353#20135#21697#35268#26684
      TabOrder = 17
      OnClick = BoxChkCPGGClick
    end
    object BoxChkTJPM: TCheckBox
      Left = 450
      Top = 56
      Width = 85
      Height = 17
      Hint = #25353' '#24037#20215
      Caption = #25353' '#32479#35745#21697#21517
      ParentShowHint = False
      ShowHint = True
      TabOrder = 24
      OnClick = BoxChkTJPMClick
    end
    object BoxTJPM: TcxComboBox
      Left = 533
      Top = 55
      Hint = #25353' '#23458#25143#20135#21697#32534#21495
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      StyleDisabled.Color = clSilver
      TabOrder = 21
      Width = 126
    end
    object BoxShowTTL: TCheckBox
      Left = 11
      Top = 86
      Width = 85
      Height = 17
      Cursor = crHandPoint
      Caption = #26174#31034#23567#35745#26639
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsUnderline]
      ParentFont = False
      TabOrder = 32
      OnClick = BoxChkDayClick
    end
  end
  object cxGrid1: TcxGrid [2]
    Left = 0
    Top = 156
    Width = 1124
    Height = 417
    Align = alClient
    TabOrder = 2
    object View1: TcxGridDBTableView
      OnDblClick = View1DblClick
      NavigatorButtons.ConfirmDelete = False
      OnCustomDrawCell = View1CustomDrawCell
      DataController.DataSource = dsMain
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skSum
          FieldName = #23436#24037#25968#37327
          Column = View1WGSL
          DisplayText = #23436#24037#25968#37327
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = #37329#39069
          Column = View1JE
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skSum
          FieldName = #23436#24037#25968#37327
          Column = View1WGSL
        end
        item
          Kind = skSum
          FieldName = #35745#20214#24037#36164
          Column = View1JE
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.FocusFirstCellOnNewRecord = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsBehavior.PullFocusing = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      object View1XH: TcxGridDBColumn
        DataBinding.FieldName = #24207#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.Editing = False
        Width = 40
      end
      object View1YeaMon: TcxGridDBColumn
        DataBinding.FieldName = #26376
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.CellMerging = True
      end
      object View1Day: TcxGridDBColumn
        DataBinding.FieldName = #26085
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.CellMerging = True
      end
      object View1DDH: TcxGridDBColumn
        DataBinding.FieldName = #35746#21333#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.CellMerging = True
        Width = 80
      end
      object View1WGBM: TcxGridDBColumn
        DataBinding.FieldName = #23436#24037#37096#38376
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.CellMerging = True
        Width = 80
      end
      object View1WGRY: TcxGridDBColumn
        DataBinding.FieldName = #23436#24037#20154#21592
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.CellMerging = True
        Width = 80
      end
      object View1KHCPBH: TcxGridDBColumn
        DataBinding.FieldName = #23458#25143#20135#21697#32534#21495
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 90
      end
      object View1TJPM: TcxGridDBColumn
        DataBinding.FieldName = #32479#35745#21697#21517
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1CPMC: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.CellMerging = True
        Width = 80
      end
      object View1CPGG: TcxGridDBColumn
        DataBinding.FieldName = #20135#21697#35268#26684
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.CellMerging = True
        Width = 80
      end
      object View1HXZWMC: TcxGridDBColumn
        DataBinding.FieldName = #33457#22411#20013#25991#21517#31216
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1GX: TcxGridDBColumn
        DataBinding.FieldName = #24037#24207
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Options.CellMerging = True
        Width = 80
      end
      object View1GJ: TcxGridDBColumn
        DataBinding.FieldName = #24037#20215
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 3
        Properties.DisplayFormat = ',0.000;-,0.000'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 60
      end
      object View1WGSL: TcxGridDBColumn
        DataBinding.FieldName = #23436#24037#25968#37327
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 80
      end
      object View1JE: TcxGridDBColumn
        DataBinding.FieldName = #35745#20214#24037#36164
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        HeaderAlignmentVert = vaCenter
        Width = 146
      end
    end
    object Level1: TcxGridLevel
      GridView = View1
    end
  end
  object MsgPnl: TAutoPanel [3]
    Left = 293
    Top = 192
    Width = 388
    Height = 137
    BevelInner = bvLowered
    Color = clLime
    TabOrder = 3
    Visible = False
    object Label1: TLabel
      Left = 64
      Top = 24
      Width = 260
      Height = 27
      Caption = #27491#22312#26597#35810#25968#25454#65292#35831#31245#20505#12290#12290#12290
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -20
      Font.Name = #24494#36719#38597#40657
      Font.Style = []
      ParentFont = False
    end
    object PBar: TProgressBar
      Left = 7
      Top = 88
      Width = 377
      Height = 17
      TabOrder = 0
    end
  end
  inherited ClassTimer: TTimer
    Left = 208
    Top = 336
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'Select Hdr.'#23436#24037#21333#21495',Hdr.'#26085#26399',Dtl.'#35746#21333#21495',Dtl.'#20135#21697#21517#31216',Dtl.'#20135#21697#35268#26684',Dtl.'#23436#24037#37096#38376',Dtl.'#23436#24037 +
        #20154#21592','
      'Dtl.'#23436#24037#25968#37327',Dtl.'#25968#37327#21333#20301',Hdr.'#19994#21153#21592#21517#31216' as '#21046#21333#21592' '
      'From '#23436#24037#21333#26126#32454' Dtl'
      'Left Join '#23436#24037#21333' Hdr On Hdr.'#23436#24037#21333#21495'=Dtl.'#23436#24037#21333#21495
      'Where (1<>1)'
      'and CONVERT(varchar(8),Hdr.'#26085#26399',112)>='#39'20120117'#39)
    Left = 216
    Top = 240
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 264
    Top = 240
  end
  object OpenTimer1: TTimer
    Interval = 200
    OnTimer = OpenTimer1Timer
    Left = 168
    Top = 296
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 56
    Top = 264
  end
  object rmGZHZBMain: TRMDBDataSet
    DataSet = cdsMain
    Left = 248
    Top = 280
  end
end
