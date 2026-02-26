inherited FrmMTEdtML: TFrmMTEdtML
  Caption = #32534#36753#29289#26009#20449#24687' ('#38754#26009')'
  ClientHeight = 422
  ClientWidth = 731
  ExplicitWidth = 747
  ExplicitHeight = 461
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 731
    Height = 41
    Caption = #29289#26009#20449#24687#32534#36753' ('#38754#26009')'
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -16
    Font.Name = #24494#36719#38597#40657
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object PnlBottom: TAutoPanel [1]
    Left = 0
    Top = 381
    Width = 731
    Height = 41
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 2
    object NewBtn: TBitBtn
      Tag = 99
      Left = 39
      Top = 8
      Width = 76
      Height = 25
      Cursor = crHandPoint
      Caption = #26032#24314'(&N)'
      TabOrder = 1
      OnClick = NewBtnClick
      Glyph.Data = {
        42020000424D4202000000000000420000002800000010000000100000000100
        1000030000000002000000000000000000000000000000000000007C0000E003
        00001F0000001F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C1F7C007C00001F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C007C007C007C0000000000000000000000000000
        00001F7C1F7C1F7C1F7C1F7C007C007C007CE07FE07FE07FE07FE07FE07FE07F
        00001F7C1F7C1F7C1F7C007C007C007C007C007CE07FE07FE07FE07FE07FE07F
        00001F7C1F7C1F7C007C007C007C007C007C007C1F001F001F001F001F00E07F
        00001F7C1F7CE01C007C007C0000E07F007C007C007CE07FE07FE07FE07FE07F
        00001F7C1F7C007C00001F7C0000E07F1F00007C007C1F001F001F001F00E07F
        00001F7C1F7C1F7C1F7C1F7C0000E07FE07F007C007C007CE07FE07FE07FE07F
        00001F7C1F7C1F7C1F7C1F7C0000E07F1F001F00007C007C1F001F001F00E07F
        00001F7C1F7C007C1F7C1F7C0000E07F007CE07FE07F007C007CE07FE07FE07F
        00001F7C1F7C1F7C007C007C0000E07F007C1F001F001F00E01C007C00000000
        00001F7C1F7C1F7C1F7C007C007C007C007CE07FE07FE07FE07FE01C007C0000
        1F7C1F7C1F7C1F7C1F7C007C007C007C007CE07FE07FE07FE07F00000000007C
        007C1F7C1F7C007C007C007C007C007C007C007C007C0000000000001F7C1F7C
        1F7C1F7C1F7C1F7C1F7C1F7C007C007C1F7C1F7C1F7C1F7C1F7C1F7C1F7C1F7C
        1F7C1F7C1F7C}
    end
    object SaveBtn: TBitBtn
      Left = 231
      Top = 8
      Width = 76
      Height = 25
      Cursor = crHandPoint
      Caption = #20445#23384'(&S)'
      Enabled = False
      TabOrder = 0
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
    object SaveAsBtn: TBitBtn
      Tag = 99
      Left = 423
      Top = 8
      Width = 76
      Height = 25
      Cursor = crHandPoint
      Caption = #22797#21046#20026
      Enabled = False
      TabOrder = 2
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
    object ExitBtn: TBitBtn
      Tag = 99
      Left = 615
      Top = 8
      Width = 76
      Height = 25
      Cursor = crHandPoint
      Caption = #20851#38381'(&X)'
      TabOrder = 3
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
  end
  object cxPage1: TcxPageControl [2]
    Left = 0
    Top = 41
    Width = 731
    Height = 340
    ActivePage = cxTabSheet2
    Align = alClient
    Style = 8
    TabOrder = 1
    TabPosition = tpBottom
    ClientRectBottom = 317
    ClientRectRight = 731
    ClientRectTop = 0
    object cxTabSheet1: TcxTabSheet
      Caption = #38754#26009
      ImageIndex = 0
      object PnlML: TAutoPanel
        Left = 0
        Top = 0
        Width = 731
        Height = 317
        Align = alClient
        BevelInner = bvLowered
        TabOrder = 0
        object Label1: TLabel
          Left = 20
          Top = 20
          Width = 54
          Height = 12
          AutoSize = False
          Caption = #29289#26009#32534#30721':'
          OnClick = Label1Click
        end
        object Label2: TLabel
          Left = 20
          Top = 49
          Width = 54
          Height = 12
          AutoSize = False
          Caption = #29289#26009#21517#31216':'
        end
        object LblMLMC: TLabel
          Left = 20
          Top = 79
          Width = 54
          Height = 12
          Cursor = crHandPoint
          AutoSize = False
          Caption = #38754#26009#21517#31216':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
          OnClick = LblMLMCClick
        end
        object Label4: TLabel
          Left = 20
          Top = 109
          Width = 54
          Height = 12
          Cursor = crHandPoint
          AutoSize = False
          Caption = #20811'    '#37325':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
          OnClick = LblMLMCClick
        end
        object Label7: TLabel
          Left = 20
          Top = 170
          Width = 54
          Height = 12
          Cursor = crHandPoint
          AutoSize = False
          Caption = #33457#22411#32534#21495':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
          OnClick = Label7Click
        end
        object Label9: TLabel
          Left = 20
          Top = 244
          Width = 54
          Height = 12
          AutoSize = False
          Caption = #22791'    '#27880':'
        end
        object Label3: TLabel
          Left = 20
          Top = 140
          Width = 54
          Height = 12
          Cursor = crHandPoint
          Hint = #38754#26009#24037#24207
          AutoSize = False
          Caption = #24037'    '#24207':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
          OnClick = LblMLMCClick
        end
        object Label13: TLabel
          Left = 20
          Top = 196
          Width = 54
          Height = 12
          AutoSize = False
          Caption = #21333'    '#32791':'
        end
        object Label5: TLabel
          Left = 247
          Top = 109
          Width = 54
          Height = 12
          Cursor = crHandPoint
          AutoSize = False
          Caption = #38376'    '#24133':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
          OnClick = LblMLMCClick
        end
        object Label6: TLabel
          Left = 247
          Top = 140
          Width = 54
          Height = 12
          Cursor = crHandPoint
          AutoSize = False
          Caption = #39068'    '#33394':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
          OnClick = LblMLMCClick
        end
        object Label8: TLabel
          Left = 246
          Top = 170
          Width = 54
          Height = 12
          Cursor = crHandPoint
          AutoSize = False
          Caption = #22788'    '#29702':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
          OnClick = LblMLMCClick
        end
        object Label14: TLabel
          Left = 246
          Top = 196
          Width = 54
          Height = 12
          Cursor = crHandPoint
          AutoSize = False
          Caption = #25968#37327#21333#20301':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
          OnClick = LblMLMCClick
        end
        object Label23: TLabel
          Left = 20
          Top = 220
          Width = 54
          Height = 12
          Caption = #20379' '#24212' '#21830':'
        end
        object BoxBM: TcxDBTextEdit
          Tag = 99
          Left = 82
          Top = 17
          DataBinding.DataField = #29289#26009#32534#30721
          DataBinding.DataSource = dsWL
          Properties.ReadOnly = True
          Style.Color = clBtnFace
          TabOrder = 0
          Width = 371
        end
        object BoxMC: TcxDBTextEdit
          Left = 82
          Top = 46
          DataBinding.DataField = #29289#26009#21517#31216
          DataBinding.DataSource = dsWL
          TabOrder = 1
          Width = 371
        end
        object BoxMLMC: TcxDBComboBox
          Left = 82
          Top = 76
          DataBinding.DataField = #38754#26009#21517#31216
          DataBinding.DataSource = dsWL
          Properties.OnCloseUp = BoxMLMCPropertiesCloseUp
          TabOrder = 3
          Width = 371
        end
        object BoxKZ: TcxDBComboBox
          Left = 82
          Top = 106
          DataBinding.DataField = #20811#37325
          DataBinding.DataSource = dsWL
          Properties.OnCloseUp = BoxMLMCPropertiesCloseUp
          TabOrder = 4
          Width = 150
        end
        object BoxMF: TcxDBComboBox
          Left = 303
          Top = 106
          DataBinding.DataField = #38376#24133
          DataBinding.DataSource = dsWL
          Properties.OnCloseUp = BoxMLMCPropertiesCloseUp
          TabOrder = 5
          Width = 150
        end
        object BoxYS: TcxDBComboBox
          Left = 303
          Top = 137
          DataBinding.DataField = #39068#33394
          DataBinding.DataSource = dsWL
          Properties.OnCloseUp = BoxMLMCPropertiesCloseUp
          TabOrder = 7
          Width = 150
        end
        object BoxHXBH: TcxDBButtonEdit
          Left = 82
          Top = 167
          DataBinding.DataField = #33457#22411#32534#21495
          DataBinding.DataSource = dsWL
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = BoxHXBHPropertiesButtonClick
          TabOrder = 8
          Width = 150
        end
        object BoxCL: TcxDBComboBox
          Left = 303
          Top = 167
          DataBinding.DataField = #22788#29702
          DataBinding.DataSource = dsWL
          Properties.OnCloseUp = BoxMLMCPropertiesCloseUp
          TabOrder = 9
          Width = 150
        end
        object BoxMBZ: TcxDBMemo
          Left = 82
          Top = 242
          DataBinding.DataField = #22791#27880
          DataBinding.DataSource = dsWL
          TabOrder = 12
          Height = 69
          Width = 371
        end
        object GrpPic: TAutoGrpBox
          Left = 459
          Top = 6
          Width = 267
          Height = 305
          Caption = #29289#26009#22270#29255
          TabOrder = 2
          object cxDBImage1: TcxDBImage
            Left = 2
            Top = 14
            Align = alClient
            DataBinding.DataField = #22270#29255'1'
            DataBinding.DataSource = dsWL
            Properties.Caption = '<'#22270#29255'1>'
            Properties.CustomFilter = 'JPG'#22270#29255'|*.jp*'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            TabOrder = 0
            OnDblClick = cxDBImage1DblClick
            Height = 289
            Width = 263
          end
        end
        object BoxGX: TcxDBComboBox
          Left = 82
          Top = 137
          DataBinding.DataField = #24037#24207
          DataBinding.DataSource = dsWL
          Properties.OnCloseUp = BoxMLMCPropertiesCloseUp
          TabOrder = 6
          Width = 150
        end
        object BoxDH: TcxDBTextEdit
          Left = 82
          Top = 193
          DataBinding.DataField = #21333#32791
          DataBinding.DataSource = dsWL
          TabOrder = 10
          Width = 150
        end
        object BoxDW: TcxDBComboBox
          Left = 303
          Top = 193
          DataBinding.DataField = #29289#26009#21333#20301
          DataBinding.DataSource = dsWL
          Properties.OnCloseUp = BoxMLMCPropertiesCloseUp
          TabOrder = 11
          Width = 150
        end
        object BoxMLGYS: TcxDBButtonEdit
          Left = 82
          Top = 217
          DataBinding.DataField = #20379#24212#21830
          DataBinding.DataSource = dsWL
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = BoxFLGYSPropertiesButtonClick
          TabOrder = 13
          Width = 150
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = #36741#26009
      ImageIndex = 1
      object PnlFL: TAutoPanel
        Left = 0
        Top = 0
        Width = 731
        Height = 317
        Align = alClient
        BevelInner = bvLowered
        TabOrder = 0
        object Label10: TLabel
          Left = 26
          Top = 20
          Width = 54
          Height = 12
          Caption = #29289#26009#32534#30721':'
          OnClick = Label1Click
        end
        object Label11: TLabel
          Left = 26
          Top = 74
          Width = 54
          Height = 12
          Caption = #29289#26009#21517#31216':'
        end
        object Label12: TLabel
          Left = 26
          Top = 47
          Width = 54
          Height = 12
          Cursor = crHandPoint
          Caption = #36741#26009#22823#31867':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
          OnClick = LblMLMCClick
        end
        object Label18: TLabel
          Left = 26
          Top = 227
          Width = 54
          Height = 12
          Caption = #22791'    '#27880':'
        end
        object Label15: TLabel
          Left = 26
          Top = 177
          Width = 54
          Height = 12
          Caption = #21333'    '#32791':'
        end
        object Label16: TLabel
          Left = 196
          Top = 177
          Width = 54
          Height = 12
          Cursor = crHandPoint
          Caption = #25968#37327#21333#20301':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlue
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = [fsUnderline]
          ParentFont = False
          OnClick = LblMLMCClick
        end
        object Label17: TLabel
          Left = 26
          Top = 100
          Width = 54
          Height = 12
          Caption = #29289#26009#35268#26684':'
        end
        object Label19: TLabel
          Left = 26
          Top = 126
          Width = 54
          Height = 12
          Caption = #22806#22411#23610#23544':'
        end
        object Label20: TLabel
          Left = 193
          Top = 100
          Width = 54
          Height = 12
          Cursor = crHandPoint
          AutoSize = False
          Caption = #39068'    '#33394':'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #23435#20307
          Font.Style = []
          ParentFont = False
          OnClick = LblMLMCClick
        end
        object Label21: TLabel
          Left = 26
          Top = 152
          Width = 54
          Height = 12
          Caption = #26448'    '#36136':'
        end
        object Label22: TLabel
          Left = 26
          Top = 202
          Width = 54
          Height = 12
          Caption = #20379' '#24212' '#21830':'
        end
        object BoxFBM: TcxDBTextEdit
          Tag = 99
          Left = 82
          Top = 17
          DataBinding.DataField = #29289#26009#32534#30721
          DataBinding.DataSource = dsWL
          Properties.ReadOnly = True
          Style.Color = clBtnFace
          TabOrder = 0
          Width = 273
        end
        object BoxFMC: TcxDBTextEdit
          Left = 82
          Top = 71
          DataBinding.DataField = #29289#26009#21517#31216
          DataBinding.DataSource = dsWL
          TabOrder = 3
          Width = 273
        end
        object BoxFDL: TcxDBComboBox
          Left = 82
          Top = 44
          DataBinding.DataField = #36741#26009#22823#31867
          DataBinding.DataSource = dsWL
          Properties.OnCloseUp = BoxMLMCPropertiesCloseUp
          TabOrder = 1
          Width = 273
        end
        object BoxFBZ: TcxDBMemo
          Left = 82
          Top = 225
          DataBinding.DataField = #22791#27880
          DataBinding.DataSource = dsWL
          TabOrder = 9
          Height = 84
          Width = 273
        end
        object AutoGrpBox1: TAutoGrpBox
          Left = 370
          Top = 6
          Width = 351
          Height = 303
          Caption = #29289#26009#22270#29255
          TabOrder = 2
          object cxDBImage2: TcxDBImage
            Left = 2
            Top = 14
            Align = alClient
            DataBinding.DataField = #22270#29255'1'
            DataBinding.DataSource = dsWL
            Properties.Caption = '<'#22270#29255'1>'
            Properties.CustomFilter = 'JPG'#22270#29255'|*.jp*'
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            TabOrder = 0
            OnDblClick = cxDBImage2DblClick
            Height = 287
            Width = 347
          end
        end
        object BoxFDH: TcxDBTextEdit
          Left = 82
          Top = 174
          DataBinding.DataField = #21333#32791
          DataBinding.DataSource = dsWL
          TabOrder = 8
          Width = 102
        end
        object BoxFDW: TcxDBComboBox
          Left = 253
          Top = 174
          DataBinding.DataField = #29289#26009#21333#20301
          DataBinding.DataSource = dsWL
          Properties.OnCloseUp = BoxMLMCPropertiesCloseUp
          TabOrder = 7
          Width = 101
        end
        object BoxGG: TcxDBTextEdit
          Left = 82
          Top = 97
          DataBinding.DataField = #20135#21697#35268#26684
          DataBinding.DataSource = dsWL
          TabOrder = 4
          Width = 102
        end
        object BoxCC: TcxDBTextEdit
          Left = 82
          Top = 123
          DataBinding.DataField = #22806#22411#23610#23544
          DataBinding.DataSource = dsWL
          TabOrder = 5
          Width = 272
        end
        object BoxFYS: TcxDBComboBox
          Left = 253
          Top = 97
          DataBinding.DataField = #39068#33394
          DataBinding.DataSource = dsWL
          Properties.OnCloseUp = BoxMLMCPropertiesCloseUp
          TabOrder = 6
          Width = 102
        end
        object BoxCZ: TcxDBTextEdit
          Left = 82
          Top = 149
          DataBinding.DataField = #26448#36136
          DataBinding.DataSource = dsWL
          TabOrder = 10
          Width = 272
        end
        object BoxFLGYS: TcxDBButtonEdit
          Left = 82
          Top = 200
          DataBinding.DataField = #20379#24212#21830
          DataBinding.DataSource = dsWL
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = BoxFLGYSPropertiesButtonClick
          TabOrder = 11
          Width = 102
        end
      end
    end
  end
  inherited ClassTimer: TTimer
    Left = 8
    Top = 8
  end
  object cdsWL: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = cdsWLAfterOpen
    AfterInsert = cdsWLAfterEdit
    AfterEdit = cdsWLAfterEdit
    BeforePost = cdsWLBeforePost
    OnNewRecord = cdsWLNewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#29289#26009#32534#30721#24211' WHERE ID=0')
    Left = 144
    Top = 284
  end
  object dsWL: TDataSource
    DataSet = cdsWL
    Left = 184
    Top = 284
  end
  object OpenTimer: TTimer
    Interval = 300
    OnTimer = OpenTimerTimer
    Left = 56
    Top = 8
  end
end
