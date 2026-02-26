object FrmCompanyInfo: TFrmCompanyInfo
  Left = 75
  Top = 97
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #20844#21496#20449#24687#35774#32622
  ClientHeight = 669
  ClientWidth = 1211
  Color = clBtnFace
  Font.Charset = GB2312_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnMouseMove = FormMouseMove
  PixelsPerInch = 96
  TextHeight = 12
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 1211
    Height = 624
    ActivePage = TabSheet1
    Align = alClient
    MultiLine = True
    Style = tsFlatButtons
    TabOrder = 0
    TabStop = False
    OnChange = PageControl1Change
    object TabSheet2: TTabSheet
      Caption = #20844#21496#20449#24687#21015#34920
      ImageIndex = 1
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 1203
        Height = 593
        Align = alClient
        TabOrder = 0
        object View1: TcxGridDBTableView
          PopupMenu = PopupMenu1
          OnDblClick = View1DblClick
          NavigatorButtons.ConfirmDelete = False
          NavigatorButtons.Insert.Visible = False
          NavigatorButtons.Delete.Visible = False
          NavigatorButtons.Edit.Visible = False
          NavigatorButtons.Post.Visible = False
          NavigatorButtons.Cancel.Visible = False
          NavigatorButtons.Refresh.Visible = False
          DataController.DataSource = dsList
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.NavigatorHints = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnFiltering = False
          OptionsCustomize.ColumnHidingOnGrouping = False
          OptionsCustomize.ColumnsQuickCustomizationMaxDropDownCount = 15
          OptionsData.CancelOnExit = False
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsView.NavigatorOffset = 10
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object View1JM: TcxGridDBColumn
            DataBinding.FieldName = #31616#30721
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 58
          end
          object View1JC: TcxGridDBColumn
            DataBinding.FieldName = #31616#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 104
          end
          object View1ZWMC: TcxGridDBColumn
            DataBinding.FieldName = #20013#25991#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 204
          end
          object View1YWMC: TcxGridDBColumn
            DataBinding.FieldName = #33521#25991#21517#31216
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 204
          end
          object View1ZWDZ: TcxGridDBColumn
            DataBinding.FieldName = #20013#25991#22320#22336
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 277
          end
          object View1HGDM: TcxGridDBColumn
            DataBinding.FieldName = #28023#20851#20195#30721
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 80
          end
          object View1FRDB: TcxGridDBColumn
            DataBinding.FieldName = #27861#20154#20195#34920
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 56
          end
          object View1ZJL: TcxGridDBColumn
            DataBinding.FieldName = #24635#32463#29702
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 67
          end
          object View1MR: TcxGridDBColumn
            DataBinding.FieldName = #40664#35748
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
          object View1BC: TcxGridDBColumn
            DataBinding.FieldName = #29256#26435
            HeaderAlignmentHorz = taCenter
            HeaderAlignmentVert = vaCenter
            Width = 60
          end
        end
        object Level1: TcxGridLevel
          GridView = View1
        end
      end
    end
    object TabSheet1: TTabSheet
      Caption = #20844#21496#35814#32454#20449#24687
      object ScrollBox1: TScrollBox
        Left = 0
        Top = 0
        Width = 1203
        Height = 593
        Align = alClient
        PopupMenu = PopupMenu1
        TabOrder = 0
        object AutoPanel3: TAutoPanel
          Left = 0
          Top = 0
          Width = 1199
          Height = 561
          Align = alTop
          BevelInner = bvLowered
          PopupMenu = PopupMenu1
          TabOrder = 0
          object Label1: TLabel
            Left = 11
            Top = 16
            Width = 60
            Height = 12
            Caption = #20844#21496#31616#30721#65306
          end
          object Label2: TLabel
            Left = 193
            Top = 16
            Width = 66
            Height = 12
            Caption = '*'#20844#21496#31616#31216#65306
            Font.Charset = GB2312_CHARSET
            Font.Color = clBlue
            Font.Height = -12
            Font.Name = #23435#20307
            Font.Style = []
            ParentFont = False
          end
          object Label3: TLabel
            Left = 11
            Top = 41
            Width = 66
            Height = 12
            Caption = '*'#20013#25991#21517#31216#65306
            Font.Charset = GB2312_CHARSET
            Font.Color = clBlue
            Font.Height = -12
            Font.Name = #23435#20307
            Font.Style = []
            ParentFont = False
          end
          object Label4: TLabel
            Left = 11
            Top = 66
            Width = 60
            Height = 12
            Caption = #33521#25991#21517#31216#65306
          end
          object Label5: TLabel
            Left = 376
            Top = 41
            Width = 60
            Height = 12
            Caption = #20013#25991#22320#22336#65306
          end
          object Label6: TLabel
            Left = 376
            Top = 66
            Width = 60
            Height = 12
            Caption = #33521#25991#22320#22336#65306
          end
          object Label7: TLabel
            Left = 561
            Top = 16
            Width = 60
            Height = 12
            Caption = #20844#21496#20195#30721#65306
          end
          object Label8: TLabel
            Left = 739
            Top = 16
            Width = 60
            Height = 12
            Caption = #28023#20851#20195#30721#65306
          end
          object Label9: TLabel
            Left = 376
            Top = 140
            Width = 60
            Height = 12
            Caption = #27861#20154#20195#34920#65306
          end
          object Label10: TLabel
            Left = 561
            Top = 140
            Width = 60
            Height = 12
            Caption = #24635' '#32463' '#29702#65306
          end
          object Label11: TLabel
            Left = 739
            Top = 41
            Width = 60
            Height = 12
            Caption = #20844#21496#30005#35805#65306
          end
          object Label12: TLabel
            Left = 968
            Top = 41
            Width = 60
            Height = 12
            Caption = #20844#21496#20256#30495#65306
          end
          object Label13: TLabel
            Left = 968
            Top = 66
            Width = 60
            Height = 12
            Caption = #37038#25919#32534#30721#65306
          end
          object Label15: TLabel
            Left = 739
            Top = 66
            Width = 60
            Height = 12
            Caption = #30005#23376#37038#20214#65306
          end
          object Label16: TLabel
            Left = 11
            Top = 90
            Width = 60
            Height = 12
            Caption = #22269#20869#38134#34892#65306
          end
          object Label17: TLabel
            Left = 376
            Top = 90
            Width = 60
            Height = 12
            Caption = #22269#20869#36134#21495#65306
          end
          object Label19: TLabel
            Left = 739
            Top = 115
            Width = 54
            Height = 12
            Caption = #20844#21496#31246#21495':'
          end
          object Label20: TLabel
            Left = 376
            Top = 115
            Width = 60
            Height = 12
            Caption = #22269#22806#36134#21495#65306
          end
          object Label21: TLabel
            Left = 11
            Top = 115
            Width = 54
            Height = 12
            Caption = #22269#22806#38134#34892':'
          end
          object lblSN: TLabel
            Left = 739
            Top = 140
            Width = 54
            Height = 12
            Caption = #30005#20256#20195#30721':'
          end
          object Label23: TLabel
            Left = 739
            Top = 90
            Width = 72
            Height = 12
            Caption = #24320#25143#34892#22320#22336#65306
          end
          object Label14: TLabel
            Left = 12
            Top = 138
            Width = 54
            Height = 12
            Caption = #20844#21496#32593#22336':'
          end
          object Label24: TLabel
            Left = 12
            Top = 319
            Width = 24
            Height = 24
            Caption = #20844#21496#13#10'LOGO'
          end
          object Label25: TLabel
            Left = 264
            Top = 319
            Width = 24
            Height = 24
            Caption = #20844#21496#13#10#21360#31456
          end
          object Label26: TLabel
            Left = 519
            Top = 319
            Width = 24
            Height = 24
            Caption = #20844#21496#13#10#31614#21517
          end
          object Label27: TLabel
            Left = 376
            Top = 16
            Width = 54
            Height = 12
            Caption = #32534#30721#26631#35782':'
          end
          object Label28: TLabel
            Left = 968
            Top = 16
            Width = 66
            Height = 12
            Caption = #22478#24066#26631#35782#30721':'
          end
          object lbl1: TLabel
            Left = 968
            Top = 141
            Width = 60
            Height = 12
            Caption = 'ERP '#21517#31216#65306
          end
          object lbl2: TLabel
            Left = 770
            Top = 319
            Width = 24
            Height = 24
            Caption = #32972#26223#13#10#22270#29255
          end
          object DBEdit1: TcxDBTextEdit
            Left = 72
            Top = 11
            DataBinding.DataField = #31616#30721
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 0
            OnKeyDown = DBEdit1KeyDown
            Width = 115
          end
          object DBEdit2: TcxDBTextEdit
            Left = 252
            Top = 11
            DataBinding.DataField = #31616#31216
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 1
            OnKeyDown = DBEdit1KeyDown
            Width = 115
          end
          object DBEdit3: TcxDBTextEdit
            Left = 72
            Top = 36
            DataBinding.DataField = #20013#25991#21517#31216
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 6
            OnKeyDown = DBEdit1KeyDown
            Width = 295
          end
          object DBEdit4: TcxDBTextEdit
            Left = 72
            Top = 61
            DataBinding.DataField = #33521#25991#21517#31216
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 10
            OnKeyDown = DBEdit1KeyDown
            Width = 295
          end
          object DBEdit5: TcxDBTextEdit
            Left = 437
            Top = 36
            DataBinding.DataField = #20013#25991#22320#22336
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 7
            OnKeyDown = DBEdit1KeyDown
            Width = 295
          end
          object DBEdit6: TcxDBTextEdit
            Left = 437
            Top = 61
            DataBinding.DataField = #33521#25991#22320#22336
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 11
            OnKeyDown = DBEdit1KeyDown
            Width = 295
          end
          object DBEdit7: TcxDBTextEdit
            Left = 617
            Top = 11
            DataBinding.DataField = #20844#21496#20195#30721
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 3
            OnKeyDown = DBEdit1KeyDown
            Width = 115
          end
          object DBEdit8: TcxDBTextEdit
            Left = 800
            Top = 12
            DataBinding.DataField = #28023#20851#20195#30721
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 4
            OnKeyDown = DBEdit1KeyDown
            Width = 160
          end
          object DBEdit9: TcxDBTextEdit
            Left = 437
            Top = 136
            DataBinding.DataField = #27861#20154#20195#34920
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 21
            OnKeyDown = DBEdit1KeyDown
            Width = 115
          end
          object DBEdit10: TcxDBTextEdit
            Left = 617
            Top = 136
            DataBinding.DataField = #24635#32463#29702
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 22
            OnKeyDown = DBEdit1KeyDown
            Width = 115
          end
          object DBEdit11: TcxDBTextEdit
            Left = 800
            Top = 37
            DataBinding.DataField = #30005#35805
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 8
            OnKeyDown = DBEdit1KeyDown
            Width = 160
          end
          object DBEdit12: TcxDBTextEdit
            Left = 1029
            Top = 37
            DataBinding.DataField = #20256#30495
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 9
            OnKeyDown = DBEdit1KeyDown
            Width = 160
          end
          object DBEdit13: TcxDBTextEdit
            Left = 1029
            Top = 62
            DataBinding.DataField = #37038#32534
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 13
            OnKeyDown = DBEdit1KeyDown
            Width = 160
          end
          object DBEdit14: TcxDBTextEdit
            Left = 800
            Top = 62
            DataBinding.DataField = #30005#23376#37038#20214
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 12
            OnKeyDown = DBEdit1KeyDown
            Width = 160
          end
          object DBEdit15: TcxDBTextEdit
            Left = 72
            Top = 86
            DataBinding.DataField = #24320#25143#38134#34892
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 14
            OnKeyDown = DBEdit1KeyDown
            Width = 295
          end
          object DBEdit16: TcxDBTextEdit
            Left = 437
            Top = 86
            DataBinding.DataField = #22269#20869#24080#21495
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 15
            OnKeyDown = DBEdit1KeyDown
            Width = 295
          end
          object DBEdit18: TcxDBTextEdit
            Left = 800
            Top = 112
            DataBinding.DataField = #31246#21495
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 19
            OnKeyDown = DBEdit1KeyDown
            Width = 389
          end
          object DBEdit19: TcxDBTextEdit
            Left = 437
            Top = 111
            DataBinding.DataField = #22269#22806#24080#21495
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 18
            OnKeyDown = DBEdit1KeyDown
            Width = 295
          end
          object DBEdit20: TcxDBTextEdit
            Left = 72
            Top = 111
            DataBinding.DataField = #22269#22806#24320#25143#38134#34892
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 17
            OnKeyDown = DBEdit1KeyDown
            Width = 295
          end
          object SNBox: TcxDBTextEdit
            Left = 800
            Top = 137
            DataBinding.DataField = #30005#20256#20195#30721
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 23
            OnKeyDown = DBEdit1KeyDown
            Width = 160
          end
          object DBEdit22: TcxDBTextEdit
            Left = 800
            Top = 87
            DataBinding.DataField = #24320#25143#34892#22320#22336
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 16
            OnKeyDown = DBEdit1KeyDown
            Width = 389
          end
          object DBEdit23: TcxDBTextEdit
            Left = 72
            Top = 136
            DataBinding.DataField = #20844#21496#32593#22336
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 20
            OnKeyDown = DBEdit1KeyDown
            Width = 295
          end
          object cxDBImage1: TcxDBImage
            Left = 42
            Top = 309
            DataBinding.DataField = #20844#21496'LOGO'
            DataBinding.DataSource = dsCorp
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            Style.BorderStyle = ebs3D
            TabOrder = 27
            OnDblClick = cxDBImage1DblClick
            Height = 200
            Width = 200
          end
          object cxDBImage2: TcxDBImage
            Left = 292
            Top = 313
            DataBinding.DataField = #20844#21496#21360#31456
            DataBinding.DataSource = dsCorp
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            Style.BorderStyle = ebs3D
            TabOrder = 28
            OnDblClick = cxDBImage1DblClick
            Height = 200
            Width = 200
          end
          object cxDBImage3: TcxDBImage
            Left = 549
            Top = 313
            DataBinding.DataField = #20844#21496#31614#21517
            DataBinding.DataSource = dsCorp
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            Style.BorderStyle = ebs3D
            TabOrder = 29
            OnDblClick = cxDBImage1DblClick
            Height = 200
            Width = 200
          end
          object DBEdit24: TcxDBTextEdit
            Left = 437
            Top = 11
            DataBinding.DataField = #32534#30721#26631#35782
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 2
            OnKeyDown = DBEdit1KeyDown
            Width = 115
          end
          object DBEdit25: TcxDBTextEdit
            Left = 1029
            Top = 12
            DataBinding.DataField = #22478#24066#26631#35782#30721
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 5
            OnKeyDown = DBEdit1KeyDown
            Width = 160
          end
          object PgtPanel1: TPgtPanel
            Left = 12
            Top = 163
            Width = 577
            Height = 131
            Performance = kspNoBuffer
            ShowHint = True
            Transparent = False
            AnimateRoll = False
            BevelWidth = 1
            BorderWidth = 3
            ButtonCursor = crDefault
            ButtonKind = pbkRoll
            Color = clBtnFace
            Caption = #31532#19968#21463#30410#20154#36164#26009
            Rolled = False
            ParentRoll = False
            ShowBevel = True
            ShowButton = False
            ShowCaption = True
            Button1Hint = #25353#26684#24335#29983#25104#21463#30410#20154#36164#26009
            Button1Enabled = True
            Button2Enabled = True
            OnButton1Click = PgtPanel1Button1Click
            Button1Show = True
            Button1Glyph.Data = {
              DE000000424DDE0000000000000076000000280000000D0000000D0000000100
              0400000000006800000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7000777777777777700077777707777770007777706077777000777706660777
              7000777066666077700077066666660770007000066600007000777706660777
              7000777706660777700077770666077770007777000007777000777777777777
              7000}
            Button2Show = False
            CaptionColor = clBtnFace
            TabOrder = 25
            NormalHeight = {00000000}
            object DBMemo1: TcxDBMemo
              Left = 4
              Top = 24
              Align = alClient
              DataBinding.DataField = #21463#30410#20154#36164#26009
              DataBinding.DataSource = dsCorp
              TabOrder = 0
              OnKeyDown = DBMemo1KeyDown
              Height = 103
              Width = 569
            end
          end
          object PgtPanel2: TPgtPanel
            Left = 612
            Top = 164
            Width = 577
            Height = 131
            Performance = kspNoBuffer
            ShowHint = True
            Transparent = False
            AnimateRoll = False
            BevelWidth = 1
            BorderWidth = 3
            ButtonCursor = crDefault
            ButtonKind = pbkRoll
            Color = clBtnFace
            Caption = #31532#20108#21463#30410#20154#36164#26009
            Rolled = False
            ParentRoll = False
            ShowBevel = True
            ShowButton = False
            ShowCaption = True
            Button1Hint = #25353#26684#24335#29983#25104#21463#30410#20154#36164#26009
            Button1Enabled = False
            Button2Enabled = False
            OnButton1Click = PgtPanel2Button1Click
            Button1Show = True
            Button1Glyph.Data = {
              DE000000424DDE0000000000000076000000280000000D0000000D0000000100
              0400000000006800000000000000000000001000000010000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
              7000777777777777700077777707777770007777706077777000777706660777
              7000777066666077700077066666660770007000066600007000777706660777
              7000777706660777700077770666077770007777000007777000777777777777
              7000}
            Button2Show = False
            CaptionColor = clBtnFace
            TabOrder = 26
            NormalHeight = {00000000}
            object DBMemo2: TcxDBMemo
              Left = 4
              Top = 24
              Align = alClient
              DataBinding.DataField = #21463#30410#20154'2'
              DataBinding.DataSource = dsCorp
              TabOrder = 0
              OnKeyDown = DBMemo1KeyDown
              Height = 103
              Width = 569
            end
          end
          object cxDBTextEdit1: TcxDBTextEdit
            Left = 1034
            Top = 137
            DataBinding.DataField = 'APP'#21517#31216
            DataBinding.DataSource = dsCorp
            ParentFont = False
            TabOrder = 24
            OnKeyDown = DBEdit1KeyDown
            Width = 160
          end
          object cxDBImage4: TcxDBImage
            Left = 800
            Top = 313
            DataBinding.DataField = 'APP'#22721#32440
            DataBinding.DataSource = dsCorp
            Properties.GraphicClassName = 'TJPEGImage'
            Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
            Properties.Stretch = True
            Style.BorderStyle = ebs3D
            TabOrder = 30
            OnDblClick = cxDBImage1DblClick
            Height = 200
            Width = 385
          end
        end
      end
    end
  end
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 624
    Width = 1211
    Height = 45
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 2
    object SBSave: TSpeedButton
      Tag = 99
      Left = 860
      Top = 6
      Width = 104
      Height = 32
      Cursor = crHandPoint
      Caption = #20445#23384'(&S)'
      Enabled = False
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000000000000000000000000000
        0000000000000000000000000000000000000000000000BFBFBFBFBFBF000000
        008780008780000000000000000000000000000000000000C0C7C0C0C7C00000
        00008780000000BFBFBFBFBFBF00000000878000878000000000000000000000
        0000000000000000C0C7C0C0C7C0000000008780000000BFBFBFBFBFBF000000
        008780008780000000000000000000000000000000000000C0C7C0C0C7C00000
        00008780000000BFBFBFBFBFBF00000000878000878000000000000000000000
        0000000000000000000000000000000000008780000000BFBFBFBFBFBF000000
        0087800087800087800087800087800087800087800087800087800087800087
        80008780000000BFBFBFBFBFBF00000000878000878000000000000000000000
        0000000000000000000000000000008780008780000000BFBFBFBFBFBF000000
        008780000000C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C00000
        00008780000000BFBFBFBFBFBF000000008780000000C0C7C0C0C7C0C0C7C0C0
        C7C0C0C7C0C0C7C0C0C7C0C0C7C0000000008780000000BFBFBFBFBFBF000000
        008780000000C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C00000
        00008780000000BFBFBFBFBFBF000000008780000000C0C7C0C0C7C0C0C7C0C0
        C7C0C0C7C0C0C7C0C0C7C0C0C7C0000000008780000000BFBFBFBFBFBF000000
        008780000000C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C0C0C7C00000
        00000000000000BFBFBFBFBFBF000000008780000000C0C7C0C0C7C0C0C7C0C0
        C7C0C0C7C0C0C7C0C0C7C0C0C7C0000000C0C7C0000000BFBFBFBFBFBF000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF}
      OnClick = SBSaveClick
      OnMouseMove = SBSaveMouseMove
    end
    object SBExit: TSpeedButton
      Tag = 99
      Left = 1064
      Top = 6
      Width = 104
      Height = 32
      Cursor = crHandPoint
      Caption = #36864#20986'(&E)'
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000757455757455
        757455757455757455757455757455989879727224807F687574557574557574
        55757455757455757455757455757455757455757455757455757455757455AD
        AD78D8D80090900B71702E7F7F67757455757455757455757455777657777657
        777657777657757455757455757455AAAA79CFCF00C2C200C4C40095950B7171
        287F7E6675745575745585857985857985857982817068686385846B757455AA
        A97ACECE00BCBC00BFBF00C4C400C5C5009B9B0B5D5D3478775D757455757455
        7574557574558F8F7B5D5D5D8281799E9E66D6D601BCBC00BFBF00BFBF00BFBF
        00CACA0072722175745575745575745575745575745593927D41414065657195
        955DD7D700C6C600C4C400BEBE00BFBF00C6C600707024757455757455757455
        75745575745574749559595382828D9E9E66D6D6006F6F00999900C5C500BFBF
        00C6C6007070247574557A795B7B7A5C7F7E627F7E622727EE3232A582827EA3
        A362C3C30B51516E747406CBCB00BFBF00C6C6007070247574559191F27C7CF0
        0F0FE20F0FE20303FD0000FB3636B19D9D62DBDB03A0A02E9B9B03C4C400BFBF
        00C6C6007070247574558080FF6868FF0000FF0000FF0000FF0000FF0909F090
        9068D9D900C1C100C4C400BEBE00BFBF00C6C6007070247574558A89828B8A8A
        7B7BB77B7BB71717FF0E0EF0696996A2A261D5D500BCBC00BFBF00BFBF00BFBF
        00C6C6007070247574557574557574557574557574554747C651517B8282819F
        9F63DFDF00BABA00BEBE00BFBF00BFBF00C6C600707024757455757455757455
        75745575745589897754544D8282898B8B74C4C435D6D605CACA00BDBD00BEBE
        00C6C6007070247574557574557574557574557574558B8A755353538585857C
        7C81797987939370C0C037D6D606CACA00C4C4006F6F24757455757455757455
        7574557574558A89755959598E8E8E88888888888884848C8282909A9A7BC7C7
        44E7E70E7878247574557574557574557574557574558A89743737374E4E4E4B
        4B4B4B4B4B4B4B4A4A4A4B47474E45455360603B606033757455}
      OnClick = SBExitClick
      OnMouseMove = SBExitMouseMove
    end
    object SBNew: TSpeedButton
      Tag = 99
      Left = 441
      Top = 6
      Width = 104
      Height = 32
      Cursor = crHandPoint
      Caption = #26032#24314'(&N)'
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000000000000000000000000000
        0000000000000000000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
        00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
        00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
        00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
        00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000
        00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000FFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFF000000FFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000000000BFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000000000000000000000000000
        0000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF}
      OnClick = SBNewClick
      OnMouseMove = SBNewMouseMove
    end
    object SBDel: TSpeedButton
      Tag = 99
      Left = 646
      Top = 7
      Width = 104
      Height = 32
      Cursor = crHandPoint
      Caption = #21024#38500'(&D)'
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF
        000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000000000000000BFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000
        00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBF000000000000000000BFBFBFBFBFBF000000000000BFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        0000000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000000000BFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        0000000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBF000000000000000000BFBFBFBFBFBF000000000000BFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000000000000000000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        000000000000000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF0000
        00000000BFBFBFBFBFBFBFBFBFBFBFBF000000000000000000BFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF}
      OnClick = SBDelClick
      OnMouseMove = SBDelMouseMove
    end
    object SBNext: TSpeedButton
      Tag = 99
      Left = 93
      Top = 6
      Width = 70
      Height = 32
      Caption = #19979#19968#26465
      Glyph.Data = {
        EE030000424DEE030000000000003600000028000000160000000E0000000100
        180000000000B803000000000000000000000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
        00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFF000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF000000808080000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFF000000808080808080000000FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000
        0000000000000000000000000000000000808080BFBFBF808080000000FFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFF000000808080
        808080808080808080808080808080808080808080808080BFBFBFBFBFBF8080
        80000000FFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFF0000
        00808080BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFDFDFDFFFFFFF7F7F7FFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFF
        FFFF000000808080DFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
        BFBFBFDFDFDFFFFFFF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFF
        FFFFFFFFFFFF0000007F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F0000
        00DFDFDFDFDFDFFFFFFF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFF000000DFDFDFFFFFFF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFF000000FFFFFF7F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFF0000007F7F7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000}
      OnClick = SBNextClick
      OnMouseMove = SBNextMouseMove
    end
    object SBPrior: TSpeedButton
      Tag = 99
      Left = 19
      Top = 7
      Width = 70
      Height = 32
      Caption = #19978#19968#26465
      Glyph.Data = {
        EE030000424DEE030000000000003600000028000000160000000E0000000100
        180000000000B8030000C40E0000C40E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7F7F000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7F7FFFFF
        FF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7F7FFF
        FFFFDFDFDF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7F7F
        FFFFFFDFDFDFDFDFDF0000007F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F000000FFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFF7F7F
        7FFFFFFFDFDFDFBFBFBFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDFDF
        DFDF808080000000FFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFF7F
        7F7FFFFFFFDFDFDFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBF808080000000FFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFF
        FFFFFFFFFFFF000000808080BFBFBFBFBFBF8080808080808080808080808080
        80808080808080808080808080000000FFFFFFFFFFFFFFFFFFFFFFFF0000FFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFF000000808080BFBFBF80808000000000000000
        0000000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF
        0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000808080808080000000
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000008080
        80000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFF000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFF000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000}
      OnClick = SBPriorClick
      OnMouseMove = SBPriorMouseMove
    end
  end
  object MsgPnl: TAutoPanel
    Left = 320
    Top = 208
    Width = 489
    Height = 185
    BevelInner = bvLowered
    Caption = #27491#22312#25171#24320#25968#25454#65292#35831#31245#20505#12290#12290#12290
    Color = clLime
    Font.Charset = GB2312_CHARSET
    Font.Color = clBlue
    Font.Height = -24
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Visible = False
  end
  object cdsCorp: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterInsert = cdsCorpAfterEdit
    AfterEdit = cdsCorpAfterEdit
    CommandTimeout = 0
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM '#20844#21496#21517#31216' WHERE ID=0')
    Left = 514
    Top = 299
  end
  object dsCorp: TDataSource
    DataSet = cdsCorp
    Left = 546
    Top = 299
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 578
    Top = 299
    object DefMnu: TMenuItem
      Caption = #35774#32622#20026#40664#35748#21496
      OnClick = DefMnuClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object BCMnu: TMenuItem
      Caption = #35774#32622#20026#29256#26435#21496
      OnClick = BCMnuClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object snMnu: TMenuItem
      Caption = #26174#31034#27880#20876#30721
      OnClick = snMnuClick
    end
  end
  object tmrOpen: TTimer
    Interval = 300
    OnTimer = tmrOpenTimer
    Left = 192
    Top = 160
  end
  object cdsList: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT '#31616#30721','#31616#31216','#20013#25991#21517#31216','#33521#25991#21517#31216','#20013#25991#22320#22336','#28023#20851#20195#30721','#27861#20154#20195#34920','#24635#32463#29702','#40664#35748','#29256#26435',ID FROM '#20844#21496#21517#31216
      'ORDER BY ID ')
    Left = 320
    Top = 168
  end
  object dsList: TDataSource
    DataSet = cdsList
    Left = 352
    Top = 144
  end
end
