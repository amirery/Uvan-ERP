object FrmSelBG_KPMx: TFrmSelBG_KPMx
  Left = 0
  Top = 0
  Caption = #36873#25321#25253#20851#24320#31080#25968#25454
  ClientHeight = 370
  ClientWidth = 686
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter
    Left = 185
    Top = 37
    Height = 333
    ExplicitLeft = 200
    ExplicitTop = 176
    ExplicitHeight = 100
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 37
    Width = 185
    Height = 333
    Align = alLeft
    Caption = #36873#25321#21457#31080#21644#24037#21378'('#20165#36873#19968#26465')'
    TabOrder = 0
    ExplicitTop = 0
    object cxGrid1: TcxGrid
      Left = 2
      Top = 14
      Width = 181
      Height = 317
      Align = alClient
      TabOrder = 0
      object View1: TcxGridDBTableView
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.Insert.Visible = False
        NavigatorButtons.Delete.Visible = False
        NavigatorButtons.Edit.Visible = False
        NavigatorButtons.Post.Visible = False
        NavigatorButtons.Cancel.Visible = False
        NavigatorButtons.Refresh.Visible = False
        DataController.DataSource = FPHGCs
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465#35760#24405
            Kind = skCount
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #20184#27454#37329#39069
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = #24320#31080#24635#37329#39069
          end
          item
            Format = ',0.00'
            Kind = skSum
            FieldName = #25187#27454#37329#39069
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.NavigatorHints = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 20
        OptionsData.CancelOnExit = False
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsView.Navigator = True
        OptionsView.NavigatorOffset = 10
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        Styles.Selection = SvData.cxStyle14
        object View1FPH: TcxGridDBColumn
          DataBinding.FieldName = #21457#31080#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CJMC: TcxGridDBColumn
          DataBinding.FieldName = #21378#23478#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
      object Level1: TcxGridLevel
        GridView = View1
      end
    end
  end
  object AutoPanel2: TAutoPanel
    Left = 0
    Top = 0
    Width = 686
    Height = 37
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 2
    ExplicitTop = -2
    object Label1: TLabel
      Left = 181
      Top = 11
      Width = 12
      Height = 12
      Caption = #33267
    end
    object Label2: TLabel
      Left = 11
      Top = 11
      Width = 42
      Height = 12
      Caption = #26085#26399' '#20174
    end
    object OkBtn: TBitBtn
      Left = 455
      Top = 6
      Width = 81
      Height = 25
      Caption = #30830#35748'(&O)'
      Default = True
      TabOrder = 1
      OnClick = OkBtnClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 559
      Top = 6
      Width = 81
      Height = 25
      Caption = #21462#28040'(&C)'
      TabOrder = 0
      Kind = bkCancel
    end
    object cxDateEdit1: TcxDateEdit
      Left = 56
      Top = 7
      TabOrder = 2
      Width = 122
    end
    object cxDateEdit2: TcxDateEdit
      Left = 197
      Top = 7
      TabOrder = 3
      Width = 122
    end
    object BitBtn1: TBitBtn
      Left = 335
      Top = 6
      Width = 81
      Height = 25
      Cancel = True
      Caption = #26597#35810'(&Q)'
      TabOrder = 4
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        000000000000000000000000000000000000000000000000000000007F5F3F00
        00007F5F3F0000007F5F3F0000007F5F3F000000000000000000000000000000
        0000007F6F4F7F5F4FF0E8E08058400000008058400000008058400000008060
        507F573F0000000000000000000000000000007F6F4F8060507F573F00000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000008068508060507F583F0000000000000000000000000000000000008060
        507F573F0000000000000000000000000000008F6F5F8068507F5F4F00000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000008060
        507F573F000000000000000000000000A05020A05020A0502090482090482080
        4020000000000000A05020A05020A05020904820904820804020C07040B05830
        A0502030D8FF30D8FF30D8FF30D8FF904020C07040B05830A0502030D8FF30D8
        FF30D8FF30D8FF904020C07850F0D8D0A05020A05020A0502090482090482090
        4820C07850F0D8D0A05020A05020A05020904820904820904820D08860FFFFFF
        FFF0F0FFF0F0FFE8E0F0D0B0904820000000D08860FFFFFFFFF0F0FFF0F0FFE8
        E0F0D0B0904820000000D09070FFFFFFD08050D08050D08050F0D0B090482000
        0000D09070FFFFFFD08050D08050D08050F0D0B0904820000000E0A080FFFFFF
        FFF0F0FFF0F0FFE8E0F0D0C0A04820000000E0A080FFFFFFFFF0F0FFF0F0FFE8
        E0F0D0C0A04820000000E0A890FFFFFFE09870E09060D08050F0D8D0A0502000
        0000E0A890FFFFFFE09870E09060D08050F0D8D0A05020000000E0B8A0FFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFA05020000000E0B8A0FFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFA05020000000F0C8B0F0C0B0E0A080D09070D08860C07850C0704000
        0000F0C8B0F0C0B0E0A080D09070D08860C07850C07040000000}
    end
  end
  object AutoPanel3: TAutoPanel
    Left = 188
    Top = 37
    Width = 498
    Height = 333
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    ExplicitTop = 0
    object AutoPanel4: TAutoPanel
      Left = 324
      Top = 2
      Width = 172
      Height = 329
      Align = alRight
      BevelInner = bvLowered
      TabOrder = 1
      object AutoPanel5: TAutoPanel
        Left = 2
        Top = 2
        Width = 168
        Height = 23
        Align = alTop
        BevelInner = bvLowered
        Caption = #36873#25321#21015#34920
        TabOrder = 0
      end
      object ListBox1: TListBox
        Left = 27
        Top = 25
        Width = 143
        Height = 302
        Align = alClient
        ItemHeight = 12
        TabOrder = 2
      end
      object AutoPanel6: TAutoPanel
        Left = 2
        Top = 25
        Width = 25
        Height = 302
        Align = alLeft
        BevelInner = bvLowered
        TabOrder = 1
        object OneToR: TSpeedButton
          Left = 2
          Top = 32
          Width = 23
          Height = 22
          Caption = '>'
          OnClick = OneToRClick
        end
        object allToR: TSpeedButton
          Left = 2
          Top = 64
          Width = 23
          Height = 22
          Caption = '>>'
          OnClick = allToRClick
        end
        object OneToL: TSpeedButton
          Left = 2
          Top = 96
          Width = 23
          Height = 22
          Caption = '<'
          OnClick = OneToLClick
        end
        object AlltoL: TSpeedButton
          Left = 2
          Top = 128
          Width = 23
          Height = 22
          Caption = '<<'
          OnClick = AlltoLClick
        end
      end
    end
    object cxGrid2: TcxGrid
      Left = 2
      Top = 2
      Width = 322
      Height = 329
      Align = alClient
      TabOrder = 0
      object View2: TcxGridDBTableView
        OnDblClick = OneToRClick
        NavigatorButtons.ConfirmDelete = False
        NavigatorButtons.Insert.Visible = False
        NavigatorButtons.Delete.Visible = False
        NavigatorButtons.Edit.Visible = False
        NavigatorButtons.Post.Visible = False
        NavigatorButtons.Cancel.Visible = False
        NavigatorButtons.Refresh.Visible = False
        OnCustomDrawCell = View2CustomDrawCell
        BackgroundBitmaps.Preview.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000A6F2E700A5F1
          E600A5F1E600A5F1E600A5F1E600A6F2E700A7F3E800A7F3E800A8F4E9009CE8
          DD009BE4DA00A4EDE300ACF5EB00AAF3E900A8F1E700A9F3E700A6F2E700A6F2
          E700A6F2E700A6F2E700A6F2E700A7F3E800A7F3E800A7F3E800A8F4E900A2EE
          E300A1EDE200A5F1E600AAF6EB00A9F5EA00A7F3E800A8F2E600A8F4E900A8F4
          E900A8F4E900A8F4E900A8F4E900A8F4E900A7F3E800A7F3E800A8F4E900AAF6
          EB00AAF6EB00A7F3E800A7F3E800A8F4E900A7F3E800A6F0E400A8F4E900A9F5
          EA00A9F5EA00A9F5EA00A9F5EA00A8F4E900A7F3E800A7F3E800A9F5EA00AFFB
          F000ADF9EE00A3EFE4009FEBE000A4F0E500A7F3E800A6F0E400A8F4E900A9F5
          EA00AAF6EB00AAF6EB00AAF6EB00A8F4E900A6F2E700A5F1E600A9F5EA00AEFA
          EF00AAF6EB009DE9DE0098E4D9009FEBE000A6F2E700A9F3E700A8F4E900A9F5
          EA00AAF6EB00ABF7EC00A9F5EA00A7F3E800A4F0E500A3EFE400A9F5EA00AAF6
          EB00A5F1E6009DE9DE0099E5DA009EEADF00A6F2E700AAF6EA00A7F3E800A8F4
          E900AAF6EB00AAF6EB00A9F5EA00A6F2E700A2EEE300A0ECE100A8F4E900A4F0
          E500A2EEE300A3EFE400A2EEE300A2EEE300A7F3E800ADF9ED00A6F2E700A7F3
          E800A9F5EA00AAF6EB00A8F4E900A5F1E600A1EDE2009FEBE000A7F3E800A1ED
          E200A2EEE300A9F5EA00ABF7EC00A6F2E700A8F4E900AFFBF000A8F4E900ADF9
          EE00ACF8ED00A5F1E600A4F0E500AAF6EB00AAF6EB00A4F0E500A7F3E800A7F3
          E800A8F4E900A8F4E900A8F4E900A6F2E700A5F1E600A4F0E500A7F3E800A9F5
          EA00A9F5EA00A6F2E700A6F2E700A9F5EA00A9F5EA00A7F3E800A6F2E700A7F3
          E800A9F5EA00AAF6EB00AAF6EB00AAF6EB00A9F5EA00A8F4E900A7F3E800A5F1
          E600A5F1E600A8F4E900A8F4E900A6F2E700A5F1E600A8F4E900A6F2E700A7F3
          E800A9F5EA00ABF7EC00ACF8ED00ACF8ED00ABF7EC00ABF7EC00AAF6EB00A4F0
          E500A4F0E500AAF6EB00A9F5EA00A2EEE300A1EDE200A6F2E700A7F3E800A7F3
          E800A9F5EA00AAF6EB00AAF6EB00A9F5EA00A8F4E900A8F4E900ACF8ED00A6F2
          E700A6F2E700ACF8ED00AAF6EB00A1EDE2009EEADF00A2EEE300A8F4E900A8F4
          E900A8F4E900A8F4E900A6F2E700A4F0E500A2EEE300A1EDE200AAF6EB00A8F4
          E900A9F5EA00ABF7EC00A9F5EA00A3EFE400A0ECE100A0ECE100A8F4E900A8F4
          E900A8F4E900A7F3E800A4F0E500A2EEE3009FEBE0009EEADF00A4F0E500A8F4
          E900ABF7EC00AAF6EB00A9F5EA00AAF6EB00A7F3E800A2EEE300A8F4E900A8F4
          E900A8F4E900A8F4E900A6F2E700A4F0E500A2EEE300A0ECE1009FEBE000A8F4
          E900ABF7EC00A8F4E900A9F5EA00AEFAEF00ACF8ED00A5F1E600A7F3E800A8F4
          E900A9F5EA00A9F5EA00A8F4E900A7F3E800A6F2E700A5F1E600}
        DataController.DataSource = BGMXs
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.ImmediateEditor = False
        OptionsBehavior.NavigatorHints = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Deleting = False
        OptionsData.DeletingConfirmation = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.MultiSelect = True
        OptionsView.Navigator = True
        OptionsView.NavigatorOffset = 10
        OptionsView.GroupByBox = False
        object View2FPH: TcxGridDBColumn
          DataBinding.FieldName = #21457#31080#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 65
        end
        object View2BGFPH: TcxGridDBColumn
          DataBinding.FieldName = #25253#20851#21457#31080#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 20
        end
        object View2CJMC: TcxGridDBColumn
          DataBinding.FieldName = #21378#23478#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 176
        end
        object View2CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2HGBM: TcxGridDBColumn
          DataBinding.FieldName = #28023#20851#32534#30721
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2SLDW: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327#21333#20301
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2DJ: TcxGridDBColumn
          DataBinding.FieldName = #21333#20215
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2JE: TcxGridDBColumn
          DataBinding.FieldName = #37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2SGDJ: TcxGridDBColumn
          DataBinding.FieldName = #25910#36141#21333#20215
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2SGJE: TcxGridDBColumn
          DataBinding.FieldName = #25910#36141#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2TSJE: TcxGridDBColumn
          DataBinding.FieldName = #36864#31246#37329#39069
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2CKVAT: TcxGridDBColumn
          DataBinding.FieldName = #20652#24320'VAT'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2VATNo: TcxGridDBColumn
          DataBinding.FieldName = 'VATNo'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2CGID: TcxGridDBColumn
          DataBinding.FieldName = #37319#36141'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2HHCB: TcxGridDBColumn
          DataBinding.FieldName = #25442#27719#25104#26412
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View2ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
      object Level2: TcxGridLevel
        GridView = View2
      end
    end
  end
  object FPHGC: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select Distinct '#21457#31080#21495','#21378#23478#31616#31216','#21378#23478#21517#31216' From '#26126#32454#25968#25454#20108' Order BY '#21457#31080#21495','#21378#23478#21517#31216)
    Left = 48
    Top = 104
  end
  object FPHGCs: TDataSource
    DataSet = FPHGC
    Left = 88
    Top = 104
  end
  object BGMX: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'Select '#21457#31080#21495','#25253#20851#21457#31080#21495','#21378#23478#21517#31216','#20135#21697#32534#21495','#20135#21697#21517#31216','#20135#21697#35268#26684','#28023#20851#32534#30721','#25968#37327','#25968#37327#21333#20301','#21333#20215','#37329#39069','#25910#36141#21333#20215','#25910#36141#37329 +
        #39069','#36864#31246#37329#39069','#20652#24320'VAT,VATNo,'#37319#36141'ID,'#25442#27719#25104#26412',ID From '#26126#32454#25968#25454#20108' '
      'Where '#21457#31080#21495'='#39#39)
    Left = 288
    Top = 104
  end
  object BGMXs: TDataSource
    DataSet = BGMX
    Left = 328
    Top = 104
  end
  object Timer1: TTimer
    Interval = 200
    OnTimer = Timer1Timer
    Left = 224
    Top = 56
  end
end
