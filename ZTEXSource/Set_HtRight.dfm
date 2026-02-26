object FrmSetRight: TFrmSetRight
  Left = 12
  Top = 108
  Caption = #21464#26356#19994#21153#21592
  ClientHeight = 405
  ClientWidth = 774
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 774
    Height = 37
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 303
      Top = 10
      Width = 168
      Height = 20
      Caption = #25968#25454#20351#29992#20154#21592#20998#37197
      Font.Charset = GB2312_CHARSET
      Font.Color = clMaroon
      Font.Height = -20
      Font.Name = #26999#20307'_GB2312'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object RadioButton1: TRadioButton
      Left = 8
      Top = 11
      Width = 93
      Height = 17
      Cursor = crHandPoint
      Caption = #32500#25252#20351#29992#20154#21592
      Checked = True
      TabOrder = 0
      TabStop = True
      OnClick = RadioButton1Click
    end
    object RadioButton2: TRadioButton
      Left = 112
      Top = 11
      Width = 85
      Height = 17
      Cursor = crHandPoint
      Caption = #21464#26356#19994#21153#21592
      TabOrder = 1
      OnClick = RadioButton1Click
    end
  end
  object AutoPanel2: TAutoPanel
    Left = 0
    Top = 37
    Width = 774
    Height = 368
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    object Splitter1: TSplitter
      Left = 200
      Top = 2
      Height = 364
      ExplicitHeight = 372
    end
    object GroupBox1: TGroupBox
      Left = 2
      Top = 2
      Width = 198
      Height = 364
      Align = alLeft
      Caption = #21487#32500#25252#25968#25454#30340#34920
      TabOrder = 0
      object ChkBox1: TCheckListBox
        Left = 2
        Top = 14
        Width = 194
        Height = 348
        Align = alClient
        ImeName = #20013#25991'('#31616#20307') - '#25628#29399#20116#31508#36755#20837#27861
        ItemHeight = 12
        TabOrder = 0
      end
    end
    object AutoPanel3: TAutoPanel
      Left = 203
      Top = 2
      Width = 569
      Height = 364
      Align = alClient
      BevelInner = bvLowered
      TabOrder = 1
      object AutoPanel4: TAutoPanel
        Left = 2
        Top = 2
        Width = 565
        Height = 39
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object Label2: TLabel
          Left = 8
          Top = 14
          Width = 102
          Height = 12
          Caption = #32500#25252#23545#35937'('#19994#21153#21592'):'
        end
        object Label3: TLabel
          Left = 288
          Top = 14
          Width = 54
          Height = 12
          Caption = #37096#38376#21517#31216':'
        end
        object YWYBox1: TcxComboBox
          Left = 112
          Top = 10
          Properties.DropDownListStyle = lsEditFixedList
          Properties.OnChange = YWYBox1PropertiesChange
          Properties.OnCloseUp = YWYBox1PropertiesChange
          TabOrder = 0
          Width = 153
        end
        object BMBox1: TcxTextEdit
          Left = 344
          Top = 10
          Style.Color = clBtnFace
          TabOrder = 1
          Width = 121
        end
      end
      object cxPage1: TcxPageControl
        Left = 2
        Top = 41
        Width = 565
        Height = 280
        ActivePage = cxTabSheet2
        Align = alClient
        TabOrder = 1
        TabPosition = tpBottom
        ClientRectBottom = 256
        ClientRectLeft = 4
        ClientRectRight = 561
        ClientRectTop = 4
        object cxTabSheet1: TcxTabSheet
          Caption = #32500#25252#20351#29992#20154#21592
          ImageIndex = 0
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object UseManGrp: TAutoGrpBox
            Left = 0
            Top = 0
            Width = 557
            Height = 252
            Align = alClient
            Caption = #35813#29992#25143#36755#20837#30340#25968#25454#20801#35768#19979#36848#20154#21592#20351#29992
            Font.Charset = ANSI_CHARSET
            Font.Color = clMaroon
            Font.Height = -12
            Font.Name = #23435#20307
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            object cxMemo1: TcxMemo
              Left = 2
              Top = 46
              Align = alClient
              Lines.Strings = (
                'cxMemo1')
              Properties.ReadOnly = True
              Style.Color = clBtnFace
              TabOrder = 1
              OnDblClick = cxMemo1DblClick
              Height = 204
              Width = 553
            end
            object AutoPanel6: TAutoPanel
              Left = 2
              Top = 14
              Width = 553
              Height = 32
              Align = alTop
              BevelInner = bvLowered
              TabOrder = 0
              object Label7: TLabel
                Left = 24
                Top = 11
                Width = 54
                Height = 12
                Caption = #32500#25252#26041#24335':'
              end
              object Rb1: TRadioButton
                Left = 96
                Top = 9
                Width = 81
                Height = 17
                Caption = #30452#25509#26367#25442
                Font.Charset = ANSI_CHARSET
                Font.Color = clBlue
                Font.Height = -12
                Font.Name = #23435#20307
                Font.Style = []
                ParentFont = False
                TabOrder = 0
              end
              object Rb2: TRadioButton
                Left = 208
                Top = 9
                Width = 98
                Height = 17
                Caption = #21472#21152#20351#29992#20154#21592
                Checked = True
                Font.Charset = ANSI_CHARSET
                Font.Color = clBlue
                Font.Height = -12
                Font.Name = #23435#20307
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                TabStop = True
              end
            end
          end
        end
        object cxTabSheet2: TcxTabSheet
          Caption = #21464#26356#19994#21153#21592
          ImageIndex = 1
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label4: TLabel
            Left = 32
            Top = 16
            Width = 498
            Height = 24
            Caption = #27880#24847':'#21464#26356#19994#21153#21592#23558#22312#25968#25454#24211#20013#20462#25913#21407#19994#21153#21592#30340#25968#25454#30452#25509#21464#26356#20026#26032#19994#21153#30340#21517#19979','#27492#20026#19968#27425#24615#25805#20316','#13#10#19981#33021#36824#21407','#35831#35880#24910','#24182#30830#35748#21518#20877#25805#20316'.'
            Font.Charset = ANSI_CHARSET
            Font.Color = clBlue
            Font.Height = -12
            Font.Name = #23435#20307
            Font.Style = []
            ParentFont = False
          end
          object Label5: TLabel
            Left = 32
            Top = 102
            Width = 78
            Height = 12
            Caption = #21464#26356#20026#19994#21153#21592':'
          end
          object Label6: TLabel
            Left = 296
            Top = 102
            Width = 54
            Height = 12
            Caption = #37096#38376#21517#31216':'
          end
          object YwyBox2: TcxComboBox
            Left = 115
            Top = 98
            Properties.DropDownListStyle = lsEditFixedList
            Properties.OnChange = YwyBox2PropertiesChange
            Properties.OnCloseUp = YwyBox2PropertiesChange
            TabOrder = 0
            Width = 153
          end
          object BmBox2: TcxTextEdit
            Left = 352
            Top = 98
            Style.Color = clBtnFace
            TabOrder = 1
            Width = 121
          end
        end
      end
      object AutoPanel5: TAutoPanel
        Left = 2
        Top = 321
        Width = 565
        Height = 41
        Align = alBottom
        BevelInner = bvLowered
        TabOrder = 2
        object ExitBtn: TBitBtn
          Left = 392
          Top = 6
          Width = 125
          Height = 30
          Cursor = crHandPoint
          Caption = #36864#20986'(&X)'
          TabOrder = 1
          OnClick = ExitBtnClick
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
        object RunBtn: TBitBtn
          Left = 51
          Top = 6
          Width = 125
          Height = 30
          Cursor = crHandPoint
          Caption = #25191#34892'(&R)'
          TabOrder = 0
          OnClick = RunBtnClick
          Glyph.Data = {
            42010000424D4201000000000000760000002800000011000000110000000100
            040000000000CC00000000000000000000001000000010000000000000000000
            BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
            DDDDD0000000DDDDDDDDDDDDDDDDD0000000DDDDDDDD0000DDDDD0000000DDDD
            DDD066660DDDD0000000DDDDDD06666660DDD000000000000006666660DDD000
            0000D0444406666660DDD0000000DD0444066666600DD0000000DDD044406666
            0B0DD0000000DDDD04000000BF0DD0000000DDDDD0D0FBFBFB0DD0000000DDDD
            DDD0BFBFBF0DD0000000DDDDDDD0FBFBFB0DD0000000DDDDDDD0BFBFBF0DD000
            0000DDDDDDD00000000DD0000000DDDDDDDDDDDDDDDDD0000000DDDDDDDDDDDD
            DDDDD0000000}
        end
      end
    end
  end
  object QryList: TADOQuery
    Connection = SvData.ADOC
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 80
    Top = 228
  end
  object QryLists: TDataSource
    DataSet = QryList
    Left = 120
    Top = 228
  end
  object PopupMenu1: TPopupMenu
    Left = 208
    Top = 204
    object t1: TMenuItem
      Caption = #36873#25321#25152#26377'(&A)'
      ShortCut = 16449
    end
    object CancelMnu: TMenuItem
      Caption = #21462#28040#25152#26377'(&N)'
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object SetMnu1: TMenuItem
      Caption = #20998#37197#20351#29992#20154#21592'(&U)'
    end
    object setMnu2: TMenuItem
      Caption = #21464#26356#19994#21153#21592'(&H)'
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object FreshMnu: TMenuItem
      Caption = #21047#26032#25968#25454'(&F)'
    end
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 138
    Top = 159
  end
end
