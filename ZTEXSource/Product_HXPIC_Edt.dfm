inherited FrmHxPicEdt: TFrmHxPicEdt
  Caption = #20135#21697#33457#22411#32534#36753
  ClientHeight = 625
  ClientWidth = 949
  OnResize = FormResize
  ExplicitWidth = 965
  ExplicitHeight = 664
  PixelsPerInch = 96
  TextHeight = 12
  object PnlTop: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 949
    Height = 109
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 0
    object Label1: TLabel
      Left = 6
      Top = 14
      Width = 66
      Height = 12
      Caption = '('#33457#22411#32534#21495')'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 6
      Top = 36
      Width = 78
      Height = 12
      Caption = #33457#22411#20013#25991#21517#31216
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 477
      Top = 36
      Width = 78
      Height = 12
      Caption = #33457#22411#33521#25991#21517#31216
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 258
      Top = 14
      Width = 48
      Height = 12
      Caption = #25152#23646#20998#31867
    end
    object Label5: TLabel
      Left = 477
      Top = 14
      Width = 78
      Height = 12
      Caption = '     '#33457#22411#31867#22411
    end
    object Label6: TLabel
      Left = 653
      Top = 14
      Width = 48
      Height = 12
      Caption = #21360#33457#26041#24335
    end
    object Label7: TLabel
      Left = 800
      Top = 14
      Width = 48
      Height = 12
      Caption = #32463' '#32428' '#21521
    end
    object Label8: TLabel
      Left = 6
      Top = 60
      Width = 66
      Height = 12
      Caption = '('#23458#25143#31616#31216')'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 258
      Top = 60
      Width = 48
      Height = 12
      Caption = #21360#33457#24037#21378
    end
    object Label10: TLabel
      Left = 6
      Top = 82
      Width = 72
      Height = 12
      Caption = #24320#29256#23610#23544'('#31859')'
    end
    object Label11: TLabel
      Left = 258
      Top = 78
      Width = 48
      Height = 24
      Caption = #24320#29256#39068#33394#13#10'('#22871#25968')'
    end
    object Label12: TLabel
      Left = 479
      Top = 82
      Width = 72
      Height = 12
      Caption = '    '#26159#21542#24320#29256
    end
    object Label13: TLabel
      Left = 654
      Top = 82
      Width = 48
      Height = 12
      Caption = #24320#29256#26102#38388
    end
    object BoxHxBh: TcxDBTextEdit
      Left = 87
      Top = 10
      DataBinding.DataField = #33457#22411#32534#21495
      DataBinding.DataSource = dsMain
      Properties.OnValidate = BoxHxBhPropertiesValidate
      TabOrder = 0
      Width = 161
    end
    object BoxHxZwMc: TcxDBTextEdit
      Left = 87
      Top = 33
      DataBinding.DataField = #33457#22411#20013#25991#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 5
      Width = 386
    end
    object BoxHxywMC: TcxDBTextEdit
      Left = 558
      Top = 33
      DataBinding.DataField = #33457#22411#33521#25991#21517#31216
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 386
    end
    object BoxHxPicLx: TcxDBComboBox
      Left = 312
      Top = 10
      DataBinding.DataField = #31867#22411
      DataBinding.DataSource = dsMain
      TabOrder = 1
      Width = 161
    end
    object boxHXLX: TcxDBComboBox
      Left = 558
      Top = 10
      DataBinding.DataField = #33457#22411#31867#22411
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 90
    end
    object BoxYFFS: TcxDBComboBox
      Left = 707
      Top = 10
      DataBinding.DataField = #21360#33457#26041#24335
      DataBinding.DataSource = dsMain
      TabOrder = 3
      Width = 90
    end
    object BoxJWX: TcxDBComboBox
      Left = 854
      Top = 10
      DataBinding.DataField = #32463#32428#21521
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #32463#21521
        #32428#21521)
      TabOrder = 4
      Width = 90
    end
    object BoxKHJC: TcxDBButtonEdit
      Left = 87
      Top = 57
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxKHJCPropertiesButtonClick
      TabOrder = 7
      Width = 161
    end
    object BoxGCJC: TcxDBButtonEdit
      Left = 312
      Top = 57
      DataBinding.DataField = #21360#33457#24037#21378
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      Properties.OnButtonClick = BoxGCJCPropertiesButtonClick
      TabOrder = 8
      Width = 161
    end
    object BoxKBCC: TcxDBTextEdit
      Left = 87
      Top = 80
      DataBinding.DataField = #24320#29256#23610#23544
      DataBinding.DataSource = dsMain
      TabOrder = 9
      Width = 161
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 312
      Top = 80
      DataBinding.DataField = #24320#29256#39068#33394
      DataBinding.DataSource = dsMain
      TabOrder = 10
      Width = 161
    end
    object BoxSFKB: TcxDBComboBox
      Left = 558
      Top = 80
      DataBinding.DataField = #26159#21542#24320#29256
      DataBinding.DataSource = dsMain
      Properties.Items.Strings = (
        #26159
        #21542
        '')
      TabOrder = 11
      Width = 90
    end
    object BoxKBSJ: TcxDBTextEdit
      Left = 707
      Top = 80
      DataBinding.DataField = #24320#29256#26102#38388
      DataBinding.DataSource = dsMain
      TabOrder = 12
      Width = 237
    end
  end
  object PnlBtm: TAutoPanel [1]
    Left = 0
    Top = 587
    Width = 949
    Height = 38
    Align = alBottom
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 2
    object SaveBtn: TBitBtn
      Left = 281
      Top = 6
      Width = 91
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
    object ExitBtn: TBitBtn
      Tag = 99
      Left = 510
      Top = 6
      Width = 91
      Height = 25
      Cursor = crHandPoint
      Caption = #20851#38381'(&X)'
      TabOrder = 1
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
    Top = 109
    Width = 949
    Height = 478
    Cursor = crHandPoint
    ActivePage = cxTabSheet1
    Align = alClient
    Style = 9
    TabOrder = 1
    ClientRectBottom = 478
    ClientRectRight = 949
    ClientRectTop = 19
    object cxTabSheet1: TcxTabSheet
      Caption = #33457#22411#22270#29255
      ImageIndex = 0
      object cxDBImage1: TcxDBImage
        Left = 0
        Top = 0
        Align = alClient
        DataBinding.DataField = #33457#22411#22270#29255
        DataBinding.DataSource = dsMain
        Properties.GraphicClassName = 'TJPEGImage'
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        TabOrder = 0
        OnDblClick = cxDBImage1DblClick
        Height = 459
        Width = 949
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = #21253#35013#22270
      ImageIndex = 1
      object cxDBImage2: TcxDBImage
        Left = 0
        Top = 0
        Align = alClient
        DataBinding.DataField = #20135#21697#22270'1'
        DataBinding.DataSource = dsMain
        Properties.GraphicClassName = 'TJPEGImage'
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        TabOrder = 0
        OnDblClick = cxDBImage1DblClick
        Height = 459
        Width = 949
      end
    end
    object cxTabSheet3: TcxTabSheet
      Caption = #20135#21697#22270'(2)'
      ImageIndex = 2
      object cxDBImage3: TcxDBImage
        Left = 0
        Top = 0
        Align = alClient
        DataBinding.DataField = #20135#21697#22270'2'
        DataBinding.DataSource = dsMain
        Properties.GraphicClassName = 'TJPEGImage'
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        TabOrder = 0
        OnDblClick = cxDBImage1DblClick
        Height = 459
        Width = 949
      end
    end
    object cxTabSheet4: TcxTabSheet
      Caption = #24425#21345#22270
      ImageIndex = 3
      object cxDBImage4: TcxDBImage
        Left = 0
        Top = 0
        Align = alClient
        DataBinding.DataField = #24425#21345#22270
        DataBinding.DataSource = dsMain
        Properties.GraphicClassName = 'TJPEGImage'
        Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
        TabOrder = 0
        OnDblClick = cxDBImage1DblClick
        Height = 459
        Width = 949
      end
    end
  end
  object cdsMain: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsMainAfterEdit
    AfterEdit = cdsMainAfterEdit
    OnNewRecord = cdsMainNewRecord
    Parameters = <>
    SQL.Strings = (
      'Select * From '#20135#21697#34920#33457#22411#22270#29255#24211' Where ID=0')
    Left = 176
    Top = 200
  end
  object dsMain: TDataSource
    DataSet = cdsMain
    Left = 224
    Top = 200
  end
  object OpenTimer: TTimer
    Interval = 200
    OnTimer = OpenTimerTimer
    Left = 128
    Top = 192
  end
end
