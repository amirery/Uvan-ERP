object FrmLockBill: TFrmLockBill
  Left = 55
  Top = 102
  Caption = #21333#35777#38145#23450
  ClientHeight = 445
  ClientWidth = 688
  Color = clBtnFace
  Font.Charset = GB2312_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnResize = FormResize
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 688
    Height = 445
    ActivePage = TabSheet2
    Align = alClient
    Images = ImageList1
    TabOrder = 0
    OnChange = PageControl1Change
    object TabSheet1: TTabSheet
      Caption = #26410#38145#23450#30340#21333#35777
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Splitter1: TSplitter
        Left = 0
        Top = 244
        Width = 680
        Height = 5
        Cursor = crVSplit
        Align = alBottom
      end
      object Panel2: TPanel
        Left = 0
        Top = 249
        Width = 680
        Height = 175
        Align = alBottom
        Alignment = taLeftJustify
        TabOrder = 0
        object Panel3: TPanel
          Left = 1
          Top = 1
          Width = 678
          Height = 33
          Align = alTop
          Alignment = taLeftJustify
          Caption = #21333#35777#21830#21697#35814#32454#36164#26009
          TabOrder = 0
          object SaveBtn: TBitBtn
            Left = 399
            Top = 4
            Width = 98
            Height = 26
            Cursor = crHandPoint
            Caption = #20445#23384
            Enabled = False
            TabOrder = 0
            OnClick = SaveBtnClick
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000000000000000000000000
              8000008000000080800080000000800080008080000080808000C0C0C0000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
              8888880000000000000880330000008803088033000000880308803300000088
              0308803300000000030880333333333333088033000000003308803088888888
              0308803088888888030880308888888803088030888888880308803088888888
              0008803088888888080880000000000000088888888888888888}
          end
          object ExitBtn: TBitBtn
            Left = 559
            Top = 4
            Width = 98
            Height = 26
            Cursor = crHandPoint
            Caption = #36864#20986
            TabOrder = 1
            OnClick = ExitBtnClick
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0066777AA77007
              7A6677AA777AA0E07776A777AA7770E60777000000AA70E66000666666FCA0E6
              6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
              60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
              6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
          end
        end
        object cxGrid3: TcxGrid
          Left = 1
          Top = 34
          Width = 678
          Height = 140
          Align = alClient
          TabOrder = 1
          object ViewMx1: TcxGridDBTableView
            NavigatorButtons.ConfirmDelete = False
            NavigatorButtons.Insert.Visible = False
            NavigatorButtons.Delete.Visible = False
            NavigatorButtons.Edit.Visible = False
            NavigatorButtons.Post.Visible = False
            NavigatorButtons.Cancel.Visible = False
            NavigatorButtons.Refresh.Visible = False
            NavigatorButtons.Filter.Visible = False
            DataController.DataSource = UnLockBillMxS
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = #21512#35745': '#20849'0'#26465#35760#24405'  '
                Kind = skCount
                FieldName = #20135#21697#32534#21495
                Column = ViewMx1DBColumn1
              end
              item
                Format = ',0'
                Kind = skSum
                FieldName = #25968#37327
                Column = ViewMx1DBColumn15
              end
              item
                Format = ',0'
                Kind = skSum
                FieldName = #20214#25968
                Column = ViewMx1DBColumn22
              end
              item
                Format = '$,0.00'
                Kind = skSum
                FieldName = #37329#39069
                Column = ViewMx1DBColumn20
              end
              item
                Kind = skSum
                FieldName = #20307#31215
                Column = ViewMx1DBColumn29
              end
              item
                Kind = skSum
                FieldName = #21512#35745#27611#37325
                Column = ViewMx1DBColumn31
              end
              item
                Kind = skSum
                FieldName = #21512#35745#20928#37325
                Column = ViewMx1DBColumn33
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.NavigatorHints = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnSorting = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.MultiSelect = True
            OptionsView.Navigator = True
            OptionsView.NavigatorOffset = 10
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object ViewMx1DBColumn2: TcxGridDBColumn
              DataBinding.FieldName = #24207#21495
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              MinWidth = 50
              Options.Editing = False
              Options.Filtering = False
              Options.Focusing = False
              Options.IncSearch = False
              Options.Grouping = False
              Options.HorzSizing = False
              Options.Moving = False
              Options.Sorting = False
              Width = 50
            end
            object ViewMx1DBColumn14: TcxGridDBColumn
              DataBinding.FieldName = #21457#31080#21495
            end
            object ViewMx1DBColumn1: TcxGridDBColumn
              Caption = #35746#21333#21495
              DataBinding.FieldName = #21512#21516#21495
              SortIndex = 0
              SortOrder = soAscending
              Width = 102
            end
            object ViewMx1DBColumn9: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#21517#31216
              Width = 117
            end
            object ViewMx1DBColumn4: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#35268#26684
              Width = 106
            end
            object ViewMx1DBColumn7: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#32534#21495
              PropertiesClassName = 'TcxButtonEditProperties'
              Properties.Buttons = <
                item
                  Default = True
                  Kind = bkEllipsis
                end>
              Options.ShowEditButtons = isebAlways
              Width = 100
            end
            object ViewMx1DBColumn10: TcxGridDBColumn
              DataBinding.FieldName = #20013#25991#21517#31216
              Width = 152
            end
            object ViewMx1DBColumn8: TcxGridDBColumn
              DataBinding.FieldName = #28023#20851#32534#30721
              Width = 100
            end
            object ViewMx1DBColumn6: TcxGridDBColumn
              DataBinding.FieldName = #36135#21495
              Visible = False
              Width = 100
            end
            object ViewMx1DBColumn15: TcxGridDBColumn
              DataBinding.FieldName = #25968#37327
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.DisplayFormat = ',0;-,0'
              Width = 100
            end
            object ViewMx1DBColumn16: TcxGridDBColumn
              DataBinding.FieldName = #25968#37327#21333#20301
            end
            object ViewMx1DBColumn21: TcxGridDBColumn
              DataBinding.FieldName = #21253#35013#26041#24335
              PropertiesClassName = 'TcxComboBoxProperties'
              Visible = False
              Width = 100
            end
            object ViewMx1DBColumn3: TcxGridDBColumn
              DataBinding.FieldName = #21333#31665#25968
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.AssignedValues.DisplayFormat = True
            end
            object ViewMx1DBColumn22: TcxGridDBColumn
              DataBinding.FieldName = #20214#25968
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.AssignedValues.DisplayFormat = True
              Width = 100
            end
            object ViewMx1DBColumn23: TcxGridDBColumn
              DataBinding.FieldName = #20214#25968#21333#20301
              Width = 53
            end
            object ViewMx1DBColumn11: TcxGridDBColumn
              DataBinding.FieldName = #31665#21495
              Width = 77
            end
            object ViewMx1DBColumn17: TcxGridDBColumn
              DataBinding.FieldName = #21333#20215
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 81
            end
            object ViewMx1DBColumn20: TcxGridDBColumn
              DataBinding.FieldName = #37329#39069
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.DisplayFormat = '$,0.00;-$,0.00'
              Width = 80
            end
            object ViewMx1DBColumn25: TcxGridDBColumn
              Caption = #38271'(CM)'
              DataBinding.FieldName = #38271
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 42
            end
            object ViewMx1DBColumn26: TcxGridDBColumn
              Caption = #23485'(CM)'
              DataBinding.FieldName = #23485
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 44
            end
            object ViewMx1DBColumn27: TcxGridDBColumn
              Caption = #39640'(CM)'
              DataBinding.FieldName = #39640
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 37
            end
            object ViewMx1DBColumn28: TcxGridDBColumn
              DataBinding.FieldName = #21333#20214#20307#31215
              PropertiesClassName = 'TcxTextEditProperties'
            end
            object ViewMx1DBColumn29: TcxGridDBColumn
              DataBinding.FieldName = #20307#31215
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 82
            end
            object ViewMx1DBColumn30: TcxGridDBColumn
              DataBinding.FieldName = #21333#20214#27611#37325
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 72
            end
            object ViewMx1DBColumn31: TcxGridDBColumn
              DataBinding.FieldName = #21512#35745#27611#37325
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 90
            end
            object ViewMx1DBColumn32: TcxGridDBColumn
              DataBinding.FieldName = #21333#20214#20928#37325
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 66
            end
            object ViewMx1DBColumn33: TcxGridDBColumn
              DataBinding.FieldName = #21512#35745#20928#37325
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 100
            end
            object ViewMx1DBColumn5: TcxGridDBColumn
              DataBinding.FieldName = #24037#21378
              Width = 120
            end
            object ViewMx1DBColumn12: TcxGridDBColumn
              DataBinding.FieldName = #25910#36141#21333#20215
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.AssignedValues.DisplayFormat = True
              Properties.DecimalPlaces = 5
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
            end
            object ViewMx1DBColumn13: TcxGridDBColumn
              DataBinding.FieldName = #25910#36141#37329#39069
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
            end
          end
          object Level3: TcxGridLevel
            GridView = ViewMx1
          end
        end
      end
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 680
        Height = 244
        Align = alClient
        TabOrder = 1
        object View1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          NavigatorButtons.Insert.Visible = False
          NavigatorButtons.Delete.Visible = False
          NavigatorButtons.Edit.Visible = False
          NavigatorButtons.Post.Visible = False
          NavigatorButtons.Cancel.Visible = False
          NavigatorButtons.Refresh.Visible = False
          DataController.DataSource = unLockBillS
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#26465#35760#24405
              Kind = skCount
              Column = View1FPH
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.Inserting = False
          OptionsView.Navigator = True
          OptionsView.NavigatorOffset = 10
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View1SD: TcxGridDBColumn
            DataBinding.FieldName = #38145#23450
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Glyph.Data = {
              F6010000424DF601000000000000760000002800000030000000100000000100
              0400000000008001000000000000000000001000000000000000000000000000
              8000008000000080800080000000800080008080000080808000C0C0C0000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000FF00000000000
              000FF00000000000000FF0FFFFFFFFFFFF0FF0FFFFFFFFFFFF0FF08888888888
              880FF0FFFFFFFFFFFF0FF0FFFF0FFFFFFF0FF08888888888880FF0FFFFFFFFFF
              FF0FF0FFF090FFFFFF0FF08888888888880FF0FFFFFFFFFFFF0FF0FF09990FFF
              FF0FF08888888888880FF0FFFFFFFFFFFF0FF0F0999990FFFF0FF08888888888
              880FF0FFFFFFFFFFFF0FF0F999F9990FFF0FF08888888888880FF0FFFFFFFFFF
              FF0FF0F99FFF9990FF0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFF999
              0F0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFFF999F0FF08888888888
              880FF0FFFFFFFFFFFF0FF0FFFFFFFFF99F0FF08888888888880FF0FFFFFFFFFF
              FF0FF0FFFFFFFFFFFF0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFFFFF
              FF0FF08888888888880FF00000000000000FF00000000000000FF00000000000
              000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Properties.GlyphCount = 3
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 48
          end
          object View1SDR: TcxGridDBColumn
            DataBinding.FieldName = #38145#23450#20154
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 75
          end
          object View1FPH: TcxGridDBColumn
            DataBinding.FieldName = #21457#31080#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 74
          end
          object View1FPRQ: TcxGridDBColumn
            DataBinding.FieldName = #21457#31080#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1HTH: TcxGridDBColumn
            DataBinding.FieldName = #21512#21516#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 115
          end
          object View1MYGB: TcxGridDBColumn
            DataBinding.FieldName = #36152#26131#22269#21035
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1KHJC: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#31616#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 93
          end
          object View1KHMC: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 176
          end
          object View1BZ: TcxGridDBColumn
            DataBinding.FieldName = #24065#21046
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 46
          end
          object View1JDRQ: TcxGridDBColumn
            DataBinding.FieldName = #20132#21333#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1DY: TcxGridDBColumn
            DataBinding.FieldName = #25171#21360
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Glyph.Data = {
              F6010000424DF601000000000000760000002800000030000000100000000100
              0400000000008001000000000000000000001000000000000000000000000000
              8000008000000080800080000000800080008080000080808000C0C0C0000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000FF00000000000
              000FF00000000000000FF0FFFFFFFFFFFF0FF0FFFFFFFFFFFF0FF08888888888
              880FF0FFFFFFFFFFFF0FF0FFFF0FFFFFFF0FF08888888888880FF0FFFFFFFFFF
              FF0FF0FFF090FFFFFF0FF08888888888880FF0FFFFFFFFFFFF0FF0FF09990FFF
              FF0FF08888888888880FF0FFFFFFFFFFFF0FF0F0999990FFFF0FF08888888888
              880FF0FFFFFFFFFFFF0FF0F999F9990FFF0FF08888888888880FF0FFFFFFFFFF
              FF0FF0F99FFF9990FF0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFF999
              0F0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFFF999F0FF08888888888
              880FF0FFFFFFFFFFFF0FF0FFFFFFFFF99F0FF08888888888880FF0FFFFFFFFFF
              FF0FF0FFFFFFFFFFFF0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFFFFF
              FF0FF08888888888880FF00000000000000FF00000000000000FF00000000000
              000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Properties.GlyphCount = 3
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 47
          end
          object View1HXDH: TcxGridDBColumn
            DataBinding.FieldName = #26680#38144#21333#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 106
          end
          object View1BMMC: TcxGridDBColumn
            DataBinding.FieldName = #37096#38376#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1YWYMC: TcxGridDBColumn
            DataBinding.FieldName = #19994#21153#21592#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
          object View1ZDYMC: TcxGridDBColumn
            DataBinding.FieldName = #21046#21333#21592#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Options.Editing = False
            Width = 80
          end
        end
        object Level1: TcxGridLevel
          GridView = View1
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = #24050#32463#38145#23450#30340#21333#35777
      ImageIndex = 1
      object Splitter2: TSplitter
        Left = 0
        Top = 237
        Width = 680
        Height = 4
        Cursor = crVSplit
        Align = alBottom
        ExplicitTop = 245
      end
      object Panel4: TPanel
        Left = 0
        Top = 241
        Width = 680
        Height = 175
        Align = alBottom
        Alignment = taLeftJustify
        TabOrder = 0
        object Panel1: TPanel
          Left = 1
          Top = 1
          Width = 678
          Height = 33
          Align = alTop
          Alignment = taLeftJustify
          Caption = #21333#35777#21830#21697#35814#32454#36164#26009
          TabOrder = 0
          object SaveBtn2: TBitBtn
            Left = 418
            Top = 4
            Width = 98
            Height = 26
            Cursor = crHandPoint
            Caption = #20445#23384
            Enabled = False
            TabOrder = 0
            OnClick = SaveBtnClick
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000000000000000000000000
              8000008000000080800080000000800080008080000080808000C0C0C0000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
              8888880000000000000880330000008803088033000000880308803300000088
              0308803300000000030880333333333333088033000000003308803088888888
              0308803088888888030880308888888803088030888888880308803088888888
              0008803088888888080880000000000000088888888888888888}
          end
          object ExitBtn2: TBitBtn
            Left = 562
            Top = 4
            Width = 98
            Height = 26
            Cursor = crHandPoint
            Caption = #36864#20986
            TabOrder = 1
            OnClick = ExitBtnClick
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000000000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0066777AA77007
              7A6677AA777AA0E07776A777AA7770E60777000000AA70E66000666666FCA0E6
              6076666606CCC0E66076666600CCC0E660766666060CC0E8607660000960C0E0
              60760999999600E6607609999996C0E660766666096CC0E66076666606CCC0E6
              6076666606CCCC0E6076666666CCCCC0E0766666660000000066}
          end
        end
        object cxGrid4: TcxGrid
          Left = 1
          Top = 34
          Width = 678
          Height = 140
          Align = alClient
          TabOrder = 1
          object ViewMx2: TcxGridDBTableView
            NavigatorButtons.ConfirmDelete = False
            NavigatorButtons.Insert.Visible = False
            NavigatorButtons.Delete.Visible = False
            NavigatorButtons.Edit.Visible = False
            NavigatorButtons.Post.Visible = False
            NavigatorButtons.Cancel.Visible = False
            NavigatorButtons.Refresh.Visible = False
            NavigatorButtons.Filter.Visible = False
            DataController.DataSource = LockBillMxs
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <
              item
                Format = #21512#35745': '#20849'0'#26465#35760#24405'  '
                Kind = skCount
                FieldName = #20135#21697#32534#21495
                Column = cxGridDBColumn2
              end
              item
                Format = ',0'
                Kind = skSum
                FieldName = #25968#37327
                Column = cxGridDBColumn9
              end
              item
                Format = ',0'
                Kind = skSum
                FieldName = #20214#25968
                Column = cxGridDBColumn13
              end
              item
                Format = '$,0.00'
                Kind = skSum
                FieldName = #37329#39069
                Column = cxGridDBColumn17
              end
              item
                Kind = skSum
                FieldName = #20307#31215
                Column = cxGridDBColumn22
              end
              item
                Kind = skSum
                FieldName = #21512#35745#27611#37325
                Column = cxGridDBColumn24
              end
              item
                Kind = skSum
                FieldName = #21512#35745#20928#37325
                Column = cxGridDBColumn26
              end>
            DataController.Summary.SummaryGroups = <>
            OptionsBehavior.FocusCellOnTab = True
            OptionsBehavior.FocusFirstCellOnNewRecord = True
            OptionsBehavior.GoToNextCellOnEnter = True
            OptionsBehavior.NavigatorHints = True
            OptionsBehavior.FocusCellOnCycle = True
            OptionsCustomize.ColumnFiltering = False
            OptionsCustomize.ColumnHidingOnGrouping = False
            OptionsCustomize.ColumnSorting = False
            OptionsCustomize.ColumnsQuickCustomization = True
            OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
            OptionsData.Deleting = False
            OptionsData.Editing = False
            OptionsData.Inserting = False
            OptionsSelection.MultiSelect = True
            OptionsView.Navigator = True
            OptionsView.NavigatorOffset = 10
            OptionsView.Footer = True
            OptionsView.GroupByBox = False
            OptionsView.Indicator = True
            object cxGridDBColumn1: TcxGridDBColumn
              DataBinding.FieldName = #24207#21495
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
              MinWidth = 50
              Options.Editing = False
              Options.Filtering = False
              Options.Focusing = False
              Options.IncSearch = False
              Options.Grouping = False
              Options.HorzSizing = False
              Options.Moving = False
              Options.Sorting = False
              Width = 50
            end
            object ViewMx2DBColumn1: TcxGridDBColumn
              DataBinding.FieldName = #21457#31080#21495
            end
            object cxGridDBColumn2: TcxGridDBColumn
              Caption = #35746#21333#21495
              DataBinding.FieldName = #21512#21516#21495
              SortIndex = 0
              SortOrder = soAscending
              Width = 102
            end
            object cxGridDBColumn3: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#21517#31216
              Width = 117
            end
            object cxGridDBColumn4: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#35268#26684
              Width = 106
            end
            object cxGridDBColumn5: TcxGridDBColumn
              DataBinding.FieldName = #20135#21697#32534#21495
              PropertiesClassName = 'TcxButtonEditProperties'
              Properties.Buttons = <
                item
                  Default = True
                  Kind = bkEllipsis
                end>
              Options.ShowEditButtons = isebAlways
              Width = 100
            end
            object cxGridDBColumn6: TcxGridDBColumn
              DataBinding.FieldName = #20013#25991#21517#31216
              Width = 152
            end
            object cxGridDBColumn7: TcxGridDBColumn
              DataBinding.FieldName = #28023#20851#32534#30721
              Width = 100
            end
            object cxGridDBColumn8: TcxGridDBColumn
              DataBinding.FieldName = #36135#21495
              Visible = False
              Width = 100
            end
            object cxGridDBColumn9: TcxGridDBColumn
              DataBinding.FieldName = #25968#37327
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.DisplayFormat = ',0;-,0'
              Width = 100
            end
            object cxGridDBColumn10: TcxGridDBColumn
              DataBinding.FieldName = #25968#37327#21333#20301
            end
            object cxGridDBColumn11: TcxGridDBColumn
              DataBinding.FieldName = #21253#35013#26041#24335
              PropertiesClassName = 'TcxComboBoxProperties'
              Visible = False
              Width = 100
            end
            object cxGridDBColumn12: TcxGridDBColumn
              DataBinding.FieldName = #21333#31665#25968
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.AssignedValues.DisplayFormat = True
            end
            object cxGridDBColumn13: TcxGridDBColumn
              DataBinding.FieldName = #20214#25968
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.AssignedValues.DisplayFormat = True
              Width = 100
            end
            object cxGridDBColumn14: TcxGridDBColumn
              DataBinding.FieldName = #20214#25968#21333#20301
              Width = 53
            end
            object cxGridDBColumn15: TcxGridDBColumn
              DataBinding.FieldName = #31665#21495
              Width = 77
            end
            object cxGridDBColumn16: TcxGridDBColumn
              DataBinding.FieldName = #21333#20215
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 81
            end
            object cxGridDBColumn17: TcxGridDBColumn
              DataBinding.FieldName = #37329#39069
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.DisplayFormat = '$,0.00;-$,0.00'
              Width = 80
            end
            object cxGridDBColumn18: TcxGridDBColumn
              Caption = #38271'(CM)'
              DataBinding.FieldName = #38271
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 42
            end
            object cxGridDBColumn19: TcxGridDBColumn
              Caption = #23485'(CM)'
              DataBinding.FieldName = #23485
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 44
            end
            object cxGridDBColumn20: TcxGridDBColumn
              Caption = #39640'(CM)'
              DataBinding.FieldName = #39640
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 37
            end
            object cxGridDBColumn21: TcxGridDBColumn
              DataBinding.FieldName = #21333#20214#20307#31215
              PropertiesClassName = 'TcxTextEditProperties'
            end
            object cxGridDBColumn22: TcxGridDBColumn
              DataBinding.FieldName = #20307#31215
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 82
            end
            object cxGridDBColumn23: TcxGridDBColumn
              DataBinding.FieldName = #21333#20214#27611#37325
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 72
            end
            object cxGridDBColumn24: TcxGridDBColumn
              DataBinding.FieldName = #21512#35745#27611#37325
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 90
            end
            object cxGridDBColumn25: TcxGridDBColumn
              DataBinding.FieldName = #21333#20214#20928#37325
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 66
            end
            object cxGridDBColumn26: TcxGridDBColumn
              DataBinding.FieldName = #21512#35745#20928#37325
              PropertiesClassName = 'TcxTextEditProperties'
              Width = 100
            end
            object cxGridDBColumn27: TcxGridDBColumn
              DataBinding.FieldName = #24037#21378
              Width = 120
            end
            object cxGridDBColumn28: TcxGridDBColumn
              DataBinding.FieldName = #25910#36141#21333#20215
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Properties.AssignedValues.DisplayFormat = True
              Properties.DecimalPlaces = 5
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
            end
            object cxGridDBColumn29: TcxGridDBColumn
              DataBinding.FieldName = #25910#36141#37329#39069
              PropertiesClassName = 'TcxCurrencyEditProperties'
              Visible = False
              HeaderAlignmentHorz = taCenter
              HeaderAlignmentVert = vaCenter
            end
          end
          object Level4: TcxGridLevel
            GridView = ViewMx2
          end
        end
      end
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 680
        Height = 237
        Align = alClient
        TabOrder = 1
        object View2: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          NavigatorButtons.Insert.Visible = False
          NavigatorButtons.Delete.Visible = False
          NavigatorButtons.Edit.Visible = False
          NavigatorButtons.Post.Visible = False
          NavigatorButtons.Cancel.Visible = False
          NavigatorButtons.Refresh.Visible = False
          DataController.DataSource = LockBills
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = #20849'0'#26465#35760#24405
              Kind = skCount
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.Deleting = False
          OptionsData.Inserting = False
          OptionsView.Navigator = True
          OptionsView.NavigatorOffset = 10
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View2SD: TcxGridDBColumn
            DataBinding.FieldName = #38145#23450
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Glyph.Data = {
              F6010000424DF601000000000000760000002800000030000000100000000100
              0400000000008001000000000000000000001000000000000000000000000000
              8000008000000080800080000000800080008080000080808000C0C0C0000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000FF00000000000
              000FF00000000000000FF0FFFFFFFFFFFF0FF0FFFFFFFFFFFF0FF08888888888
              880FF0FFFFFFFFFFFF0FF0FFFF0FFFFFFF0FF08888888888880FF0FFFFFFFFFF
              FF0FF0FFF090FFFFFF0FF08888888888880FF0FFFFFFFFFFFF0FF0FF09990FFF
              FF0FF08888888888880FF0FFFFFFFFFFFF0FF0F0999990FFFF0FF08888888888
              880FF0FFFFFFFFFFFF0FF0F999F9990FFF0FF08888888888880FF0FFFFFFFFFF
              FF0FF0F99FFF9990FF0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFF999
              0F0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFFF999F0FF08888888888
              880FF0FFFFFFFFFFFF0FF0FFFFFFFFF99F0FF08888888888880FF0FFFFFFFFFF
              FF0FF0FFFFFFFFFFFF0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFFFFF
              FF0FF08888888888880FF00000000000000FF00000000000000FF00000000000
              000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Properties.GlyphCount = 3
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 48
          end
          object View2SDR: TcxGridDBColumn
            DataBinding.FieldName = #38145#23450#20154
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 69
          end
          object View2FPH: TcxGridDBColumn
            DataBinding.FieldName = #21457#31080#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2FPRQ: TcxGridDBColumn
            DataBinding.FieldName = #21457#31080#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2HTH: TcxGridDBColumn
            DataBinding.FieldName = #21512#21516#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 114
          end
          object View2HXDH: TcxGridDBColumn
            DataBinding.FieldName = #26680#38144#21333#21495
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2MYGB: TcxGridDBColumn
            DataBinding.FieldName = #36152#26131#22269#21035
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2KHJC: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#31616#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 73
          end
          object View2KHMC: TcxGridDBColumn
            DataBinding.FieldName = #23458#25143#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 194
          end
          object View2BZ: TcxGridDBColumn
            DataBinding.FieldName = #24065#21046
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 57
          end
          object View2JDRQ: TcxGridDBColumn
            DataBinding.FieldName = #20132#21333#26085#26399
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2DY: TcxGridDBColumn
            DataBinding.FieldName = #25171#21360
            PropertiesClassName = 'TcxCheckBoxProperties'
            Properties.Glyph.Data = {
              F6010000424DF601000000000000760000002800000030000000100000000100
              0400000000008001000000000000000000001000000000000000000000000000
              8000008000000080800080000000800080008080000080808000C0C0C0000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000FF00000000000
              000FF00000000000000FF0FFFFFFFFFFFF0FF0FFFFFFFFFFFF0FF08888888888
              880FF0FFFFFFFFFFFF0FF0FFFF0FFFFFFF0FF08888888888880FF0FFFFFFFFFF
              FF0FF0FFF090FFFFFF0FF08888888888880FF0FFFFFFFFFFFF0FF0FF09990FFF
              FF0FF08888888888880FF0FFFFFFFFFFFF0FF0F0999990FFFF0FF08888888888
              880FF0FFFFFFFFFFFF0FF0F999F9990FFF0FF08888888888880FF0FFFFFFFFFF
              FF0FF0F99FFF9990FF0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFF999
              0F0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFFF999F0FF08888888888
              880FF0FFFFFFFFFFFF0FF0FFFFFFFFF99F0FF08888888888880FF0FFFFFFFFFF
              FF0FF0FFFFFFFFFFFF0FF08888888888880FF0FFFFFFFFFFFF0FF0FFFFFFFFFF
              FF0FF08888888888880FF00000000000000FF00000000000000FF00000000000
              000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            Properties.GlyphCount = 3
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 50
          end
          object View2BMMC: TcxGridDBColumn
            DataBinding.FieldName = #37096#38376#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2YWYMC: TcxGridDBColumn
            DataBinding.FieldName = #19994#21153#21592#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View2ZDYMC: TcxGridDBColumn
            DataBinding.FieldName = #21046#21333#21592#21517#31216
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
  end
  object ImageList1: TImageList
    Left = 648
    Top = 16
    Bitmap = {
      494C010102000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C94C600525AB500525AB5003929CE001810CE001008C6001008C6001008
      A50010087B000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFF
      FF007BFFFF00000000000000000000000000000000000000000000000000ADC6
      D6004A8CF7004A8CF7002942CE000800CE000800A50008008C0000005A000000
      290000004A0000004A0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFF
      FF007BFFFF00000000000000000000000000000000000000000000000000D6DE
      E7009CC6FF00D6E7FF00FFFFFF00FFFFFF008C84FF004A39FF004A39FF004A39
      FF004A39FF000800A50000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007BFFFF00FF000000FF000000FF000000FF000000FF000000FF000000FF00
      00007BFFFF00000000000000000000000000000000000000000000000000ADB5
      D6004A8CF7006BA5FF004A8CF7004263DE00101810000800A50008008C000000
      5A000000290008008C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFF
      FF007BFFFF00000000000000000000000000000000000000000000000000E7EF
      EF00B5D6FF00B5D6FF00FFFFFF00FFFFFF00101810008C84FF008C84FF004A39
      FF004A39FF000800CE0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007BFFFF00FF000000FF000000FF000000FF000000FF000000FF000000FF00
      00007BFFFF00000000000000000000000000000000000000000000000000C6CE
      D6005A8CD6006BA5FF006BA5FF006BA5FF004A8CF700427BDE002942CE001810
      D6001808DE003931C60000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFF
      FF007BFFFF00000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7EFEF00D6DEE700ADB5
      D6008C94C6008484AD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007BFFFF00FF000000FF000000FF000000FF000000FF000000FF000000FF00
      00007BFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003929000000000000314A00000000
      000021CEFF00FF1000007B290000000000007B290000000000007B2900000000
      0000FF945A00000000000000000000000000FFFFFF00000000000000F7000000
      0000314A310018000000004A0000000000008C6B080000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFF
      FF007BFFFF000000000000000000000000000000000000000000000000000000
      000000000000CECECE0000000000FFFFFF00FFFFFF00FFFFFF00000000006B73
      6B0000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007BFFFF00FF000000FF000000FF000000FF000000FF000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000DEDEDE0000000000FFFFFF00FFFFFF00FFFFFF00000000008484
      840000000000000000000000000000000000FFFFFF00FFFFFF0000000000ADC6
      D6004A8CF7004A8CF7002942CE000800CE000800A50008008C0000005A000000
      290000004A0000004A0000000000FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF00000000007BFF
      FF00000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF0000000000FFFFFF00FFFFFF00FFFFFF0000000000A5A5
      9C0000000000000000000000000000000000FFFFFF00FFFFFF0000000000ADB5
      D6004A8CF7006BA5FF004A8CF7004263DE00101810000800A50008008C000000
      5A000000290008008C0000000000FFFFFF00E742BD000000C600845200009452
      C6007B52BD000000C600842173000800C600F731B5000000C600840000000000
      0000C608000000000000A573B5000000C6000000000000000000000000000000
      00007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF007BFFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000FFFFFF00CECECE00000000000000000000000000ADADAD00BDBD
      BD0000000000000000000000000000000000FFFFFF00FFFFFF0000000000C6CE
      D6005A8CD6006BA5FF006BA5FF006BA5FF004A8CF700427BDE002942CE001810
      D6001808DE003931C60000000000FFFFFF0029F721000000C600E79CFF001800
      C60084D610005229C60000424A003129C60063D66B0094E7D60000BD6B0094E7
      D60021529C001831840084D610005229C6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF00E7E7E700CECECE00CECECE000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FFFFFF00FFFFFF00841052000052C600D631FF00FF10
      00008C6BDE003900C60039F7F7003900C600A508000000000000841052000052
      C6000029F7009CCED60039000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0000000000DEDEDE0000000000FFFFFF00FFFFFF00FFFFFF00000000008484
      840000000000FFFFFF00FFFFFF00FFFFFF001000000000000000842163000800
      C60000ADF70084E7D60000E7F7005229C600C6A56B0094E7D600100000000000
      000000000000000000008C6384001800C600424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFF03000000FFFFF007FFFFFFFF
      E003E00359CE2000E003C001DFFFDFFFE003C001FFFFFFFFE003C001204A0000
      E003C001E06B12D7E003C001E86B12D7E003C001E86B12D7E003E003FFFFFFFF
      E003F0072000FFFFE003F00720002000E007F007FFFFFFFFE00FF0070C000000
      E01FF80F50E15BC1FFFFFC1F0000000000000000000000000000000000000000
      000000000000}
  end
  object UnLockBill: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = UnLockBillAfterOpen
    AfterEdit = UnLockBillAfterEdit
    BeforePost = UnLockBillBeforePost
    AfterScroll = UnLockBillAfterScroll
    CommandText = 
      'Select '#38145#23450','#38145#23450#20154','#21457#31080#21495','#21457#31080#26085#26399','#21512#21516#21495','#26680#38144#21333#21495','#36152#26131#22269#21035','#23458#25143#31616#31216','#23458#25143#21517#31216','#24065#21046','#20132#21333#26085#26399','#25171#21360','#37096#38376#21517#31216','#19994 +
      #21153#21592#21517#31216','#21046#21333#21592#21517#31216' From '#20449#29992#35777#26465#27454' Where IsNull('#38145#23450',0)=0 Order By '#21457#31080#21495' Desc'
    CommandTimeout = 0
    Parameters = <>
    Left = 140
    Top = 49
  end
  object UnLockBillMx: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    CommandText = 'Select * from '#26126#32454#25968#25454#19968#13#10'Where '#21457#31080#21495'=:'#21457#31080#21495#13#10' Order By '#24207#21495
    CommandTimeout = 0
    DataSource = unLockBillS
    IndexFieldNames = #21457#31080#21495
    Parameters = <
      item
        Name = #21457#31080#21495
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 30
        Value = '04100'
      end>
    Left = 212
    Top = 49
  end
  object unLockBillS: TDataSource
    DataSet = UnLockBill
    Left = 140
    Top = 105
  end
  object UnLockBillMxS: TDataSource
    DataSet = UnLockBillMx
    Left = 204
    Top = 105
  end
  object LockBill: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = LockBillAfterOpen
    AfterEdit = LockBillAfterEdit
    AfterScroll = LockBillAfterScroll
    CommandText = 
      'Select '#38145#23450','#38145#23450#20154','#21457#31080#21495','#21457#31080#26085#26399','#21512#21516#21495','#26680#38144#21333#21495','#36152#26131#22269#21035','#23458#25143#31616#31216','#23458#25143#21517#31216','#24065#21046','#20132#21333#26085#26399','#25171#21360','#37096#38376#21517#31216','#19994 +
      #21153#21592#21517#31216','#21046#21333#21592#21517#31216' From '#20449#29992#35777#26465#27454' Where IsNull('#38145#23450',0)=1'
    CommandTimeout = 0
    Parameters = <>
    Left = 356
    Top = 49
  end
  object LockBillMx: TADODataSet
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    CommandText = 'Select * from '#26126#32454#25968#25454#19968#13#10'Where '#21457#31080#21495'=:'#21457#31080#21495#13#10' Order By '#24207#21495
    CommandTimeout = 0
    DataSource = LockBills
    IndexFieldNames = #21457#31080#21495
    MasterFields = #21457#31080#21495
    Parameters = <
      item
        Name = #21457#31080#21495
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 428
    Top = 49
  end
  object LockBills: TDataSource
    DataSet = LockBill
    Left = 356
    Top = 105
  end
  object LockBillMxs: TDataSource
    DataSet = LockBillMx
    Left = 428
    Top = 105
  end
  object FormResizer1: TFormResizer
    MinFontSize = 8
    MaxFontSize = 48
    EnforceMinSize = False
    Left = 512
    Top = 8
  end
  object siLangLinked1: TsiLangLinked
    Version = '6.1'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    NumOfLanguages = 2
    LangDispatcher = SvData.siDisp1
    LangDelim = 1
    LangNames.Strings = (
      'CHINESE'
      'ENGLISH')
    Language = 'CHINESE'
    CommonContainer = SvData.siLang1
    ExcludedProperties.Strings = (
      'Category'
      'SecondaryShortCuts'
      'HelpKeyword'
      'InitialDir'
      'HelpKeyword'
      'ActivePage'
      'ImeName'
      'DefaultExt'
      'FileName'
      'FieldName'
      'PickList'
      'DisplayFormat'
      'EditMask'
      'KeyList'
      'LookupDisplayFields'
      'DropDownSpecRow'
      'TableName'
      'DatabaseName'
      'IndexName'
      'MasterFields')
    Left = 352
    Top = 152
    TranslationData = {
      737443617074696F6E730D0A5446726D4D61696E01D2B5CEF1B9DCC0EDCFB5CD
      B3202849434F4DC8EDBCFE2901010D0A546F6F6C6261723101CFB5CDB3B9A4BE
      DFCCF501010D0A426A644C7242746E0101010D0A426A64437842746E0101010D
      0A4E657742696C6C42746E0101010D0A4F70656E42696C6C42746E0101010D0A
      5072696E7442696C6C42746E0101010D0A496E4465706F7442746E0101010D0A
      4E4D485442746E0101010D0A4E4D6A6C515342746E0101010D0A4465706F7453
      656172636842746E0101010D0A546F6F6C626172427574746F6E393731010101
      0D0A5175697442746E01CDCBB3F601010D0A57785A474A4C515342746E010101
      0D0A51445758485442746E0101010D0A546F6F6C626172427574746F6E393733
      0101010D0A546F6F6C626172427574746F6E3937320101010D0A546F6F6C6261
      72427574746F6E3937340101010D0A546F6F6C626172427574746F6E39373501
      01010D0A546F6F6C626172427574746F6E3937360101010D0A57696E646F7754
      696C65486F72697A6F6E74616C3101CBAEC6BDC5C5C1D001010D0A57696E646F
      7754696C65566572746963616C3101B4B9D6B1C5C5C1D001010D0A57696E646F
      774D696E696D697A65416C6C3101D7EED0A1BBAFCBF9D3D001010D0A57696E64
      6F77417272616E67653101C5C5C1D0B4B0CCE501010D0A57696E646F77436C6F
      73653101B9D8B1D5B4B0BFDA2826432901010D0A57696E646F77436173636164
      653101B2E3B5FEC5C5C1D001010D0A426A476C4D6E7501B1A8BCDBB9DCC0ED28
      26462901010D0A4B48584A444D6E7501BFCDBBA7D1AFBCDBB5A528264B290101
      0D0A4743586A644D6E7501B9A4B3A7D1AFBCDBB5A52826462901010D0A476358
      6A51524D6E7501B9A4B3A7D1AFBCDBC8B7C8CF2826512901010D0A473101B9A4
      B3A7D1AFBCDBB2E9D1AF2826472901010D0A426A644C724D6E7501B1A8BCDBB5
      A5C2BCC8EB2826522901010D0A426A6443784D6E7501B1A8BCDBB5A5B2E9D1AF
      2826532901010D0A4347426A4D6E7501B4FDB1A8BCDBC7E5B5A528264A290101
      0D0A53706B476C4D6E7501C9CCC6B7BFE2B9DCC0ED2826432901010D0A47774B
      684D6E7501B9FACDE2BFCDBBA7B9DCC0ED28264C2901010D0A476E4B684D6E75
      01B9FAC4DABFCDBBA7B9DCC0ED28472901010D0A48647A6C4D6E7501BBF5B4FA
      D7CAC1CFB9DCC0ED2826482901010D0A52654C6F67696E4D6E7501D6D8D0C2B5
      C7C2BC2826442901010D0A457869744D6E7501CDCBB3F6CFB5CDB32826582901
      010D0A4874476C4D6E7501BACFCDACB9DCC0ED2826482901010D0A577868744C
      724D6E7501CDE2CFFABACFCDACC2BCC8EB2826522901010D0A5778687451734D
      6E7501CDE2CFFABEADC0EDC9F3C5FA2826512901010D0A5778487444794D6E75
      01CDE2CFFAD7DCBEADC0EDC9F3C5FA2826502901010D0A4E7848744C724D6E75
      01CAD5B9BABACFCDACC2BCC8EB28264E2901010D0A4E78487451734D6E7501CA
      D5B9BABEADC0EDC7A9C9F32826582901010D0A4E7848744A6C53504D6E7501CA
      D5B9BAD7DCBEADC0EDC9F3C5FA2826542901010D0A4D6A68744D6E7501C6E4CB
      FBBACFCDAC28264F2901010D0A503101B6A9B5A5B9DCC0ED2826502901010D0A
      577868744E7868744D6E7501B6A9B5A5D6B4D0D0C7E9BFF62826512901010D0A
      4E333801B4DFBBF5C8D5D6BE2826592901010D0A4348444D6E7501B4DFBBF5B5
      A528CEB4BDBBBBF5C3F7CFB82901010D0A636B6A63747A4D6E7501B2D6BFE2BD
      F8B2D6CDA8D6AA28264A2901010D0A526B644D6E7501B2D6BFE2C8EBBFE2B5A5
      2826522901010D0A467971646D6E7501B1B8CDD7BBF5CDA8D6AAB5A528264629
      01010D0A585A6D6E7501B7A2D4CBBCC6BBAE2826582901010D0A443101CAB5BC
      CAB7A2D4CBC7E5B5A52826442901010D0A593101D1E9BBF5B1A8B8E628265929
      01010D0A423101CDCBBBBBBBF5B5A52826422901010D0A4C6F636B44447A786D
      6E7501CBF8B6A82FBDE2CBF8CAFDBEDD28264C2901010D0A447A476C4D6E7501
      B5A5D6A4B9DCC0ED01010D0A4E6577447A4D6E7501D0C2BDA8B5A5D6A428264E
      2901010D0A4F70656E447A4D6E7501B4F2BFAAB5A5D6A428264F2901010D0A44
      7A4C6F636B4D6E7501B5A5D6A4CBF8B6A828264C2901010D0A4479447A4D6E75
      01B4F2D3A1B5A5D6A42826502901010D0A6267747343654D6E7501B1A8B9D82D
      CDCBCBB0B2EEB6EEB1ED2826452901010D0A4E323101B3F6D4CBCAFDBEDDB9DC
      C0ED28264D2901010D0A546443794D6E7501CCE1B5A5B3F6D4CB282654290101
      0D0A4661784D6E7501B4ABD5E6BCC7C2BC2826462901010D0A596C64446A4D6E
      7501D4A4C2BCB5A5B5C7BCC72826442901010D0A596C6443784D6E7501D4A4C2
      BCB5A5B2E9D1AF2826532901010D0A59704B6A4D6E7501D1F9C6B7BFECBCFE01
      010D0A59704A784C724D6E7501D1F9C6B7CAD5BCC4C2BCC8EB28264C2901010D
      0A59704A7843784D6E7501D1F9C6B7CAD5BCC4B2E9D1AF2826412901010D0A4E
      333001D1F9C6B7CAD5BCC4C7A9C9F32826512901010D0A4B6A4C724D6E7501BF
      ECBCFEC2BCC8EB2826522901010D0A4B6A43784D6E7501BFECBCFEB2E9D1AF28
      26532901010D0A487864476C4D6E7501BACBCFFAB5A501010D0A4A6C4878644D
      6E7501BCC7C2BCB9BAC8EBBACBCFFAB5A52826522901010D0A446A4878644D6E
      7501BACBCFFAB5A5B9DCC0ED28264D2901010D0A43784878644D6E7501B2E9D1
      AFBACBCFFAB5A528264B2901010D0A4E3401D5CACEF1B9DCC0ED01010D0A4B50
      547A3101BFAAC6B1CDA8D6AA28264B2901010D0A4E333201B8B6BFEEC9EAC7EB
      B5A52826422901010D0A597A4A784D6E7501D3AFBFF7BDE1CBE3282659290101
      0D0A66797973626D6E7501B7D1D3C3D4A4CBE3B1ED01010D0A536B4D6E7501CA
      D5BFEEBCC7C2BC2826492901010D0A466B4D6E7501B8B6BFEEBCC7C2BC28264F
      2901010D0A59735A6B43784D6E7501D3A6CAD5D5CABFEEB2E9D1AF2826532901
      010D0A4E333901D3A6B8B6D5CABFEEB2E9D1AF2826462901010D0A596651636D
      6E7501D3A6B8B6D5CABFEED3E0B6EEB3F5CABCBBAF2826492901010D0A587443
      784D6E7501CFB5CDB3B2E9D1AF01010D0A5A6A6C43784D6E7501D7DCBEADC0ED
      B2E9D1AF28264D2901010D0A426D4A6C43784D6E7501B2BFC3C5BEADC0EDB2E9
      D1AF28264A2901010D0A59777943784D6E7501D2B5CEF1D4B1B2E9D1AF282659
      2901010D0A677A6C746A4D6E7501B9A4D7F7C1BFCDB3BCC62826562901010D0A
      44785A784D6E7501B6A9B5A5CAFDC1BFD6B4B2E9D1AFA3A826442901010D0A54
      7872774D6E7501CCE1D0D1C8CECEF1B2E9D1AF2826542901010D0A5379734D6E
      7501CFB5CDB3B9DCC0ED01010D0A477874744D6E7501B9ABCBBECCA7CDB7B1E0
      BCAD2826472901010D0A59687951784D6E7501D3C3BBA7D3EBC8A8CFDEB9DCC0
      ED2826552901010D0A58674D6D4D6E7501D0DEB8C4D3C3BBA7C3DCC2EB282650
      2901010D0A446D6B476C4D6E7501BBF9B4A1B4FAC2EBBFE2B9DCC0ED28264A29
      01010D0A4461696C794D6E7501CFB5CDB3B2D9D7F7C8D5D6BE2826442901010D
      0A4461746152744D6E7501B7D6C5E4CAFDBEDDCAB9D3C3C8CBD4B12826462901
      010D0A48747A664D6E7501BACFCDACD7F7B7CFB9DCC0ED28264D2901010D0A57
      696E4D656E7501B4B0BFDA01010D0A486C704D6E7501B0EFD6FA01010D0A486C
      70436F6E4D6E7501B0EFD6FAD6F7CCE22826482901010D0A5A78576A4D6E7501
      D7D4CAF6CEC4BCFE2826522901010D0A4C6F61644E65774D6E7501C9CFB4ABD0
      C2B0E6B1BE2826552901010D0A5570645270744D6E7501B8FCD0C2D7EED0C2B1
      A8B1ED01010D0A7365744C696E6B547970654D6E7501C9E8D6C3C1ACBDD3C4A3
      CABD28264C2901010D0A4162744D6E7501B9D8D3DA2826412901010D0A526567
      4D6E7501CFB5CDB3D7A2B2E101010D0A4C697374426A4D6E7501CFD4CABEB5C8
      B1A8BCDBC7E5B5A528264C2901010D0A4E333701CBA2D0C2D0C5CFA228265229
      01010D0A51784D6E7501C8A1CFFBCCE1CABED0C5CFA228264D2901010D0A4D79
      496E666F4D6E7501CED2B2BBD0E8D2AAB1A8BCDBCCE1D0D128264E2901010D0A
      517569744D6E7501CDCBB3F62826582901010D0A737448696E74730D0A544672
      6D4D61696E01010D0A496D616765310101010D0A496D616765320101010D0A4E
      6574496D6701C1ACBDD3D6C12049434F4D20B9ABCBBECDF8C2E7BBE1D2E9B7FE
      CEF1C6F701010D0A5374617475734261720101010D0A446F636B393731010101
      0D0A546F6F6C626172310101010D0A426A644C7242746E01B1A8BCDBB5A5C2BC
      C8EB01010D0A426A64437842746E01B1A8BCDBB5A5B2E9D1AF01010D0A4E6577
      42696C6C42746E01D0C2BDA8B5A5D6A4CAFDBEDD01010D0A4F70656E42696C6C
      42746E01B4F2BFAAC0FACAB7B5A5D6A401010D0A546F6F6C6261725365703937
      310101010D0A546F6F6C6261725365703937320101010D0A5072696E7442696C
      6C42746E01B4F2D3A1B5A5D6A401010D0A496E4465706F7442746E01B6A9B5A5
      D6B4D0D0C7E9BFF601010D0A546F6F6C6261725365703937330101010D0A4E4D
      485442746E01B9FAC4DAC3B3D2D7BACFCDAC01010D0A4E4D6A6C515342746E01
      C4DAC3B3BACFCDACD7DCBEADC0EDC7A9C9F301010D0A4465706F745365617263
      6842746E01D7DCBEADC0EDB2E9D1AF01010D0A546F6F6C626172427574746F6E
      39373101D6D8D0C2B5C7C2BCCFB5CDB301010D0A546F6F6C6261725365703937
      360101010D0A546F6F6C6261725365703937370101010D0A5175697442746E01
      B9D8B1D501010D0A57785A474A4C515342746E01CDE2CFFABACFCDACD7DCBEAD
      C0EDC7A9C9F301010D0A51445758485442746E01CDE2CFFABACFCDACC2BCC8EB
      01010D0A546F6F6C626172427574746F6E39373301B3B7CFFBC9CFD2BBB2BDB2
      D9D7F701010D0A546F6F6C6261725365703937340101010D0A546F6F6C626172
      427574746F6E39373201D5B3CCF9D6C1BCF4C7D0B0E501010D0A546F6F6C6261
      72427574746F6E39373401B8B4D6C6D6C1BCF4C7D0B0E501010D0A546F6F6C62
      6172427574746F6E39373501BCF4C7D0D6C1BCF4C7D0B0E501010D0A546F6F6C
      6261725365703937350101010D0A546F6F6C626172427574746F6E3937360101
      010D0A57696E646F7754696C65486F72697A6F6E74616C3101BDABB4B0BFDAB0
      B4CBAEC6BDB7BDCFF2C5C5C1D001010D0A57696E646F7754696C655665727469
      63616C3101BDABB4B0BFDAB0B4B4B9D6B1B7BDCFF2C5C5C1D001010D0A57696E
      646F774D696E696D697A65416C6C3101D7EED0A1BBAFCBF9D3D0B4B0BFDA0101
      0D0A57696E646F77417272616E67653101C6BDC6CCB4B0CCE501010D0A57696E
      646F77436C6F73653101B9D8B1D5B4B0BFDA01010D0A57696E646F7743617363
      6164653101B2E3B5FEC5C5C1D001010D0A426A476C4D6E750101010D0A4B4858
      4A444D6E750101010D0A4743586A644D6E750101010D0A4763586A51524D6E75
      0101010D0A47310101010D0A4E34340101010D0A426A644C724D6E750101010D
      0A426A6443784D6E750101010D0A4E33330101010D0A4347426A4D6E7501B2C9
      B9BAC8CBD4B1B6D4B1A8BCDBB5A5B2FAC6B7B1A8B2C9B9BABCDBBCDB01010D0A
      4E330101010D0A53706B476C4D6E750101010D0A4E350101010D0A47774B684D
      6E750101010D0A476E4B684D6E750101010D0A48647A6C4D6E750101010D0A4E
      31340101010D0A52654C6F67696E4D6E750101010D0A4E370101010D0A457869
      744D6E750101010D0A4874476C4D6E750101010D0A577868744C724D6E750101
      010D0A5778687451734D6E750101010D0A5778487444794D6E750101010D0A4E
      390101010D0A4E7848744C724D6E750101010D0A4E78487451734D6E75010101
      0D0A4E7848744A6C53504D6E750101010D0A4E31350101010D0A4D6A68744D6E
      750101010D0A4E310101010D0A50310101010D0A577868744E7868744D6E7501
      01010D0A4E33380101010D0A4348444D6E750101010D0A4E380101010D0A636B
      6A63747A4D6E750101010D0A526B644D6E750101010D0A467971646D6E750101
      010D0A585A6D6E750101010D0A44310101010D0A59310101010D0A4231010101
      0D0A4E34330101010D0A4C6F636B44447A786D6E750101010D0A447A476C4D6E
      750101010D0A4E6577447A4D6E750101010D0A4F70656E447A4D6E750101010D
      0A447A4C6F636B4D6E750101010D0A4E31370101010D0A4479447A4D6E750101
      010D0A4E31380101010D0A6267747343654D6E750101010D0A4E32310101010D
      0A4E31360101010D0A546443794D6E750101010D0A4E32320101010D0A466178
      4D6E750101010D0A596C64446A4D6E750101010D0A596C6443784D6E75010101
      0D0A59704B6A4D6E750101010D0A59704A784C724D6E750101010D0A59704A78
      43784D6E750101010D0A4E32390101010D0A4E33300101010D0A4E3131010101
      0D0A4B6A4C724D6E750101010D0A4B6A43784D6E750101010D0A487864476C4D
      6E750101010D0A4A6C4878644D6E750101010D0A446A4878644D6E750101010D
      0A43784878644D6E750101010D0A4E340101010D0A4B50547A310101010D0A4E
      34360101010D0A4E33320101010D0A4E33310101010D0A597A4A784D6E750101
      010D0A4E32300101010D0A66797973626D6E750101010D0A4E31390101010D0A
      536B4D6E750101010D0A466B4D6E750101010D0A4E320101010D0A59735A6B43
      784D6E750101010D0A4E33390101010D0A4E34300101010D0A596651636D6E75
      0101010D0A587443784D6E750101010D0A5A6A6C43784D6E750101010D0A426D
      4A6C43784D6E750101010D0A59777943784D6E750101010D0A4E34350101010D
      0A677A6C746A4D6E750101010D0A4E32330101010D0A44785A784D6E75010101
      0D0A4E32340101010D0A547872774D6E750101010D0A5379734D6E750101010D
      0A477874744D6E750101010D0A4E32350101010D0A59687951784D6E75010101
      0D0A58674D6D4D6E750101010D0A4E32360101010D0A446D6B476C4D6E750101
      010D0A4E31320101010D0A4461696C794D6E750101010D0A4E31330101010D0A
      4461746152744D6E7501BDABB1A8BCDBB5A5A1A2CDE2CFFABACFCDACA1A2C4DA
      CFFABACFCDACB5C4CAB9D3C3C8A8CFDEB8B3D3E8C6E4CBFBC8CBD4B101010D0A
      4E34310101010D0A48747A664D6E750101010D0A57696E4D656E750101010D0A
      486C704D6E750101010D0A486C70436F6E4D6E750101010D0A5A78576A4D6E75
      0101010D0A4E32370101010D0A4C6F61644E65774D6E750101010D0A4E323801
      01010D0A5570645270744D6E750101010D0A4E34320101010D0A7365744C696E
      6B547970654D6E750101010D0A4E31300101010D0A4162744D6E750101010D0A
      5265674D6E750101010D0A4C697374426A4D6E750101010D0A4E33360101010D
      0A4E33370101010D0A51784D6E750101010D0A4E33340101010D0A4D79496E66
      6F4D6E750101010D0A4E33350101010D0A517569744D6E750101010D0A434963
      6F6E310101010D0A7374446973706C61794C6162656C730D0A7374466F6E7473
      0D0A5446726D4D61696E01CBCECCE501010D0A53746174757342617201CEA2C8
      EDD1C5BADA01010D0A73744D756C74694C696E65730D0A7374537472696E6773
      0D0A73744F74686572537472696E67730D0A7374436F6C6C656374696F6E730D
      0A5374617475734261722E50616E656C735B305D2E5465787401CCE1CABED0C5
      CFA2A3BA01010D0A5374617475734261722E50616E656C735B315D2E54657874
      01B2BFC3C5C3FBB3C601010D0A5374617475734261722E50616E656C735B325D
      2E5465787401D2B5CEF1D4B1C3FBB3C601010D0A5374617475734261722E5061
      6E656C735B335D2E5465787401CFB5CDB3C8D5C6DA01010D0A53746174757342
      61722E50616E656C735B345D2E5465787401B0E6C8A8B1EAD6BE01010D0A7374
      43686172536574730D0A5446726D4D61696E014742323331325F434841525345
      5401010D0A5374617475734261720144454641554C545F434841525345540101
      0D0A}
  end
end
