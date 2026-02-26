inherited FrmKwKcSel: TFrmKwKcSel
  Caption = #20174#24211#20301#36873#25321#20986#24211
  ClientHeight = 577
  ClientWidth = 885
  ExplicitWidth = 901
  ExplicitHeight = 616
  PixelsPerInch = 96
  TextHeight = 12
  object PnlLeft: TAutoPanel [0]
    Left = 0
    Top = 0
    Width = 185
    Height = 577
    Align = alLeft
    BevelInner = bvLowered
    TabOrder = 0
    object Pnlt1: TAutoPanel
      Left = 2
      Top = 2
      Width = 181
      Height = 41
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 0
      object lbl1: TLabel
        Left = 6
        Top = 15
        Width = 12
        Height = 12
        Caption = #25628
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
      end
      object btn1: TSpeedButton
        Left = 151
        Top = 10
        Width = 23
        Height = 22
        Cursor = crDrag
        Caption = #26597
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = btn1Click
      end
      object BoxSee: TcxTextEdit
        Left = 19
        Top = 11
        TabOrder = 0
        Width = 121
      end
    end
    object CkkListBox1: TcxCheckListBox
      Left = 2
      Top = 43
      Width = 181
      Height = 496
      Cursor = crHandPoint
      Align = alClient
      Items = <>
      TabOrder = 1
      OnClickCheck = CkkListBox1ClickCheck
    end
    object PnlB1: TAutoPanel
      Left = 2
      Top = 539
      Width = 181
      Height = 36
      Align = alBottom
      BevelInner = bvLowered
      TabOrder = 2
      object btn2: TSpeedButton
        Left = 16
        Top = 7
        Width = 57
        Height = 22
        Cursor = crHandPoint
        Caption = #20840#36873
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = btn2Click
      end
      object btn3: TSpeedButton
        Left = 104
        Top = 7
        Width = 57
        Height = 22
        Cursor = crHandPoint
        Caption = #20840#19981#36873
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = btn3Click
      end
    end
  end
  object cxSplitter1: TcxSplitter [1]
    Left = 185
    Top = 0
    Width = 4
    Height = 577
    Control = PnlLeft
  end
  object AutoPanel1: TAutoPanel [2]
    Left = 189
    Top = 0
    Width = 696
    Height = 577
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 2
    object AutoPanel2: TAutoPanel
      Left = 2
      Top = 2
      Width = 692
      Height = 41
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 0
    end
    object cxCheckListBox2: TcxCheckListBox
      Left = 2
      Top = 43
      Width = 692
      Height = 496
      Align = alClient
      Items = <>
      TabOrder = 1
    end
    object AutoPanel3: TAutoPanel
      Left = 2
      Top = 539
      Width = 692
      Height = 36
      Align = alBottom
      BevelInner = bvLowered
      TabOrder = 2
      object btnFresh: TSpeedButton
        Left = 16
        Top = 7
        Width = 81
        Height = 22
        Cursor = crHandPoint
        Caption = #21047#26032#25968#25454
        Flat = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = [fsUnderline]
        ParentFont = False
        OnClick = btnFreshClick
      end
      object btn4: TBitBtn
        Left = 304
        Top = 4
        Width = 97
        Height = 29
        Cursor = crHandPoint
        Caption = #30830#35748'(&O)'
        TabOrder = 0
        OnClick = btn4Click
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
      object btn5: TBitBtn
        Left = 488
        Top = 4
        Width = 97
        Height = 29
        Cursor = crHandPoint
        Caption = #21462#28040'(&X)'
        TabOrder = 1
        Kind = bkCancel
      end
      object chkAll: TcxCheckBox
        Left = 144
        Top = 8
        Cursor = crHandPoint
        Caption = #20840#36873
        ParentFont = False
        Style.Font.Charset = ANSI_CHARSET
        Style.Font.Color = clBlue
        Style.Font.Height = -12
        Style.Font.Name = #23435#20307
        Style.Font.Style = [fsUnderline]
        Style.IsFontAssigned = True
        TabOrder = 2
        OnClick = chkAllClick
        Width = 49
      end
    end
    object cxGrid1: TcxGrid
      Left = 2
      Top = 43
      Width = 692
      Height = 496
      Align = alClient
      TabOrder = 3
      object View1: TcxGridDBBandedTableView
        NavigatorButtons.ConfirmDelete = False
        DataController.DataSource = dsKWMx
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465
            Kind = skCount
            FieldName = #20135#21697#26465#30721
            Column = View1TM
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #24211#23384#31665#25968
            Column = View1XS
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #24211#23384#25968#37327
            Column = View1SL
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
        OptionsData.Deleting = False
        OptionsData.Editing = False
        OptionsData.Inserting = False
        OptionsSelection.MultiSelect = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.Indicator = True
        OptionsView.BandHeaders = False
        Bands = <
          item
            Caption = #22522#30784
            FixedKind = fkLeft
          end
          item
            Caption = #38468#21152
          end>
        object View1TM: TcxGridDBBandedColumn
          DataBinding.FieldName = #20135#21697#26465#30721
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 0
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object View1KW: TcxGridDBBandedColumn
          DataBinding.FieldName = #24211#20301#21517#31216
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 60
          Position.BandIndex = 0
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object View1XS: TcxGridDBBandedColumn
          DataBinding.FieldName = #24211#23384#31665#25968
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 60
          Position.BandIndex = 0
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object View1SL: TcxGridDBBandedColumn
          DataBinding.FieldName = #24211#23384#25968#37327
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 60
          Position.BandIndex = 0
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object View1MC: TcxGridDBBandedColumn
          DataBinding.FieldName = #36135#21697#21517#31216
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 200
          Position.BandIndex = 0
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
        object View1GG: TcxGridDBBandedColumn
          DataBinding.FieldName = #23610#23544
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 0
          Position.RowIndex = 0
        end
        object View1YS: TcxGridDBBandedColumn
          DataBinding.FieldName = #39068#33394
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 1
          Position.RowIndex = 0
        end
        object View1GY: TcxGridDBBandedColumn
          DataBinding.FieldName = #24037#33402
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 2
          Position.RowIndex = 0
        end
        object View1XG: TcxGridDBBandedColumn
          DataBinding.FieldName = #31665#35268
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 3
          Position.RowIndex = 0
        end
        object View1BM: TcxGridDBBandedColumn
          DataBinding.FieldName = #36135#21697#32534#30721
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
          Position.BandIndex = 1
          Position.ColIndex = 4
          Position.RowIndex = 0
        end
      end
      object Level1: TcxGridLevel
        GridView = View1
      end
    end
  end
  object cdsKWMx: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT A.'#20135#21697#26465#30721',A.'#24211#20301#21517#31216',A.'#24211#23384#31665#25968',A.'#24211#23384#25968#37327',B.'#36135#21697#21517#31216',B.'#23610#23544',B.'#39068#33394',B.'#24037#33402',B.'#31665#35268',B.' +
        #36135#21697#32534#30721' '
      'FROM '#25104#21697#26465#30721#24211#20301#24211#23384'VIEW A'
      'LEFT JOIN '#20135#21697#26465#30721#34920' B ON A.'#20135#21697#26465#30721'=B.'#20135#21697#26465#30721
      'WHERE (1=2)'
      'ORDER BY A.'#24211#20301#21517#31216',B.'#36135#21697#21517#31216',B.'#23610#23544)
    Left = 392
    Top = 208
  end
  object dsKWMx: TDataSource
    DataSet = cdsKWMx
    Left = 424
    Top = 208
  end
  object tmrOpen: TTimer
    Interval = 300
    OnTimer = tmrOpenTimer
    Left = 120
    Top = 216
  end
end
