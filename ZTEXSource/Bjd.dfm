inherited FrmBjd: TFrmBjd
  Caption = #25253#20215#21333#32534#36753
  OnShow = FormShow
  ExplicitWidth = 320
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited Label1: TLabel
      Left = 770
      Width = 48
      Caption = #25253#20215#21333#21495
      ExplicitLeft = 770
      ExplicitWidth = 48
    end
    inherited TtlLbl: TcxLabel
      Caption = #25253#20215#21333
      Style.IsFontAssigned = True
      ExplicitWidth = 70
    end
    inherited NoBox: TcxButtonEdit
      Left = 823
      ExplicitLeft = 823
      ExplicitWidth = 170
      Width = 170
    end
  end
  inherited AutoPanel2: TAutoPanel
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited PnlHdr: TAutoPanel
    Height = 63
    ExplicitHeight = 63
    object Label2: TLabel
      Left = 11
      Top = 15
      Width = 48
      Height = 12
      Caption = #31614#35746#26085#26399
    end
    object Label4: TLabel
      Left = 11
      Top = 41
      Width = 48
      Height = 12
      Cursor = crDrag
      Caption = #22806#24065#24065#21035
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 770
      Top = 15
      Width = 48
      Height = 12
      Caption = #20215#26684#26465#27454
    end
    object Label6: TLabel
      Left = 517
      Top = 15
      Width = 48
      Height = 12
      Caption = #23458#25143#31616#31216
    end
    object Label16: TLabel
      Left = 264
      Top = 39
      Width = 48
      Height = 12
      Caption = #36215#36816#28207#21475
    end
    object Label21: TLabel
      Left = 517
      Top = 39
      Width = 48
      Height = 12
      Caption = #30446#30340#28207#21475
    end
    object GbLabel: TLabel
      Left = 264
      Top = 15
      Width = 48
      Height = 12
      Caption = #23458#25143#22269#21035
    end
    object Label14: TLabel
      Left = 770
      Top = 39
      Width = 48
      Height = 12
      Caption = #26412#20844#21496#21517
    end
    object KHJCBox: TcxDBButtonEdit
      Left = 570
      Top = 10
      DataBinding.DataField = #23458#25143#31616#31216
      DataBinding.DataSource = dsMain
      Properties.Buttons = <
        item
          Default = True
          Kind = bkEllipsis
        end>
      TabOrder = 0
      Width = 170
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 63
      Top = 10
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      Properties.ReadOnly = True
      Properties.ShowTime = False
      Style.BorderStyle = ebs3D
      TabOrder = 1
      Width = 170
    end
    object WbbbBox: TcxDBMRUEdit
      Left = 63
      Top = 36
      DataBinding.DataField = #22806#24065#24065#21035
      DataBinding.DataSource = dsMain
      Properties.ShowEllipsis = False
      Style.BorderStyle = ebs3D
      TabOrder = 2
      Width = 170
    end
    object JgTkBox: TcxDBMRUEdit
      Left = 823
      Top = 10
      DataBinding.DataField = #20215#26684#26465#27454
      DataBinding.DataSource = dsMain
      Properties.ShowEllipsis = False
      Style.BorderStyle = ebs3D
      TabOrder = 3
      Width = 170
    end
    object QYGKBox: TcxDBMRUEdit
      Left = 316
      Top = 36
      DataBinding.DataField = #36215#36816#28207#21475
      DataBinding.DataSource = dsMain
      Properties.ShowEllipsis = False
      Style.BorderStyle = ebs3D
      TabOrder = 4
      Width = 170
    end
    object MdGkBox: TcxDBMRUEdit
      Left = 570
      Top = 36
      DataBinding.DataField = #30446#30340#28207#21475
      DataBinding.DataSource = dsMain
      Properties.ShowEllipsis = False
      Style.BorderStyle = ebs3D
      TabOrder = 5
      Width = 170
    end
    object GbBox: TcxDBComboBox
      Left = 316
      Top = 10
      DataBinding.DataField = #22269#21035
      DataBinding.DataSource = dsMain
      TabOrder = 6
      Width = 170
    end
    object BgsMcBox: TcxDBMRUEdit
      Left = 823
      Top = 36
      DataBinding.DataField = #26412#20844#21496#21517#31216
      DataBinding.DataSource = dsMain
      Properties.ShowEllipsis = False
      Style.BorderStyle = ebs3D
      TabOrder = 7
      Width = 170
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 98
    Height = 445
    ExplicitTop = 98
    ExplicitHeight = 445
    inherited PnlTool: TAutoPanel
      Height = 310
      ExplicitHeight = 441
      object BtntoUSD: TSpeedButton
        Left = 5
        Top = 211
        Width = 72
        Height = 19
        Cursor = crHandPoint
        Caption = 'toUSD'
        Flat = True
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00144417B812401406FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF001A4D1D3817491AF7154517D9FFFFFF00FFFFFF00FFFFFF0045964DFF4191
          49FF3D8B44FF398540FF35803BFF317B37C62E74334028632D90245E29D82158
          25FF366D3AFF639C67FF477D4BFF154518CFFFFFFF00FFFFFF004A9D52FF89CA
          90FF86C88DFF83C68AFF80C487FF63AA69FF36793CFF5D9862FF85BE8BFF94CE
          99FF92CC97FF90CB94FF8ECA92FF487E4BFF164618C4FFFFFF004EA357FF8ECC
          95FF8BCB92FF87C98FFF84C78BFF71B477FF4D8E54FF9CD2A2FF98CF9EFF98CF
          9DFF96CE9BFF93CC98FF91CC96FF4B824FFF194B1CC9FFFFFF0053A95CFF4FA4
          58FF4B9F54FF4A9B53FF63AD6BFF559C5DFF7CB683FFA0D4A6FF7DB784FF4E8B
          53FF2A672FFF548E5AFF528A56FF1F5623D1FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF004CA0550C489A5085438E4CFFA0D3A7FFA2D4A8FF367A3DFC3274
          394BFFFFFF002A6830FD27622CDCFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF004C9E560C4999528573B37BFFAADAB1FF79B681FF3B8643FC3985
          404BFFFFFF00307236FD2E7633DCFFFFFF00FFFFFF00FFFFFF0057B063FF55AD
          60FF52A95DFF55A75FFF7BBC84FFA7D7AFFFADDCB4FF559C5DFF6CB173FF539E
          5BFF3A8641FF559D5BFF519958FF2E7734D1FFFFFF00FFFFFF0059B465FFB9E3
          C0FFB7E2BFFFB6E1BEFFB4E0BCFFB3DFBAFF9ACFA3FF509D59FF8ECD96FF8CCB
          94FF89CA90FF86C88DFF83C68AFF539A59FF2F7835C9FFFFFF005AB566FFBAE3
          C2FFB9E3C1FFB8E2C0FFB7E1BEFF91CB99FF65AF6EFF61AD6AFF89C991FF90CF
          99FF8ECC95FF8BCB92FF87C98FFF579F5EFF347E3AC4FFFFFF005AB566FF5AB5
          66FF5AB566FF58B264FF56AF62FF54AB5FC652A85D4054AA5D9050A559D84CA0
          55FF58A660FF73B87BFF5FA867FF3C8A43CFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF004DA15638499C51F745964DD9FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF004EA257B84A9D5206FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        ParentShowHint = False
        ShowHint = True
        OnClick = BtntoUSDClick
      end
      object BtntoRMB: TSpeedButton
        Left = 5
        Top = 231
        Width = 72
        Height = 19
        Cursor = crHandPoint
        Hint = #23558#24403#21069#25968#25454#21098#20999#21040#31896#36148#26495
        Caption = 'toRMB'
        Flat = True
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00144417B812401406FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF001A4D1D3817491AF7154517D9FFFFFF00FFFFFF00FFFFFF0045964DFF4191
          49FF3D8B44FF398540FF35803BFF317B37C62E74334028632D90245E29D82158
          25FF366D3AFF639C67FF477D4BFF154518CFFFFFFF00FFFFFF004A9D52FF89CA
          90FF86C88DFF83C68AFF80C487FF63AA69FF36793CFF5D9862FF85BE8BFF94CE
          99FF92CC97FF90CB94FF8ECA92FF487E4BFF164618C4FFFFFF004EA357FF8ECC
          95FF8BCB92FF87C98FFF84C78BFF71B477FF4D8E54FF9CD2A2FF98CF9EFF98CF
          9DFF96CE9BFF93CC98FF91CC96FF4B824FFF194B1CC9FFFFFF0053A95CFF4FA4
          58FF4B9F54FF4A9B53FF63AD6BFF559C5DFF7CB683FFA0D4A6FF7DB784FF4E8B
          53FF2A672FFF548E5AFF528A56FF1F5623D1FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF004CA0550C489A5085438E4CFFA0D3A7FFA2D4A8FF367A3DFC3274
          394BFFFFFF002A6830FD27622CDCFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF004C9E560C4999528573B37BFFAADAB1FF79B681FF3B8643FC3985
          404BFFFFFF00307236FD2E7633DCFFFFFF00FFFFFF00FFFFFF0057B063FF55AD
          60FF52A95DFF55A75FFF7BBC84FFA7D7AFFFADDCB4FF559C5DFF6CB173FF539E
          5BFF3A8641FF559D5BFF519958FF2E7734D1FFFFFF00FFFFFF0059B465FFB9E3
          C0FFB7E2BFFFB6E1BEFFB4E0BCFFB3DFBAFF9ACFA3FF509D59FF8ECD96FF8CCB
          94FF89CA90FF86C88DFF83C68AFF539A59FF2F7835C9FFFFFF005AB566FFBAE3
          C2FFB9E3C1FFB8E2C0FFB7E1BEFF91CB99FF65AF6EFF61AD6AFF89C991FF90CF
          99FF8ECC95FF8BCB92FF87C98FFF579F5EFF347E3AC4FFFFFF005AB566FF5AB5
          66FF5AB566FF58B264FF56AF62FF54AB5FC652A85D4054AA5D9050A559D84CA0
          55FF58A660FF73B87BFF5FA867FF3C8A43CFFFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF004DA15638499C51F745964DD9FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF004EA257B84A9D5206FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        ParentShowHint = False
        ShowHint = True
        OnClick = BtntoRMBClick
      end
    end
    inherited cxGrid1: TcxGrid
      Height = 310
      ExplicitWidth = 1011
      ExplicitHeight = 287
      inherited View1: TcxGridDBTableView
        object View1KHSPBH: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#21830#21697#32534#21495
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1CPBH: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#32534#21495
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1CPBHPropertiesButtonClick
          Properties.OnValidate = View1CPBHPropertiesValidate
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1CPLB: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#31867#21035' '
          PropertiesClassName = 'TcxComboBoxProperties'
        end
        object View1CPMC: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Buttons = <
            item
              Default = True
              Kind = bkEllipsis
            end>
          Properties.OnButtonClick = View1CPBHPropertiesButtonClick
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1CKTP: TcxGridDBColumn
          DataBinding.FieldName = #21442#32771#22270#29255
          PropertiesClassName = 'TcxImageProperties'
          Properties.Caption = '<'#21442#32771#22270#29255'>'
          Properties.GraphicClassName = 'TJPEGImage'
          Properties.PopupMenuLayout.MenuItems = [pmiCut, pmiCopy, pmiPaste, pmiDelete, pmiLoad, pmiSave, pmiZoom]
          Properties.Stretch = True
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1HXMC: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1HXYWMC: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411#33521#25991#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1COLOR: TcxGridDBColumn
          DataBinding.FieldName = #39068#33394
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1MLYQ: TcxGridDBColumn
          DataBinding.FieldName = #38754#26009#35201#27714
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1ZGYQ: TcxGridDBColumn
          DataBinding.FieldName = #20570#24037#35201#27714
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1BZYQ: TcxGridDBColumn
          DataBinding.FieldName = #21253#35013#35201#27714
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1CPDJ: TcxGridDBColumn
          Caption = #25253#20215'('#21333#20215')'
          DataBinding.FieldName = #20135#21697#21333#20215
          PropertiesClassName = 'TcxCurrencyEditProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1HY: TcxGridDBColumn
          DataBinding.FieldName = #21547#20323
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1BJR: TcxGridDBColumn
          DataBinding.FieldName = #25253#20215#20154
          PropertiesClassName = 'TcxComboBoxProperties'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1BJYXQ: TcxGridDBColumn
          DataBinding.FieldName = #25253#20215#26377#25928#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1QDL: TcxGridDBColumn
          DataBinding.FieldName = #36215#35746#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          PropertiesClassName = 'TcxBlobEditProperties'
          Properties.BlobEditKind = bekMemo
          Properties.BlobPaintStyle = bpsText
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 90
        end
      end
    end
    object PnlMemo: TAutoPanel
      Left = 2
      Top = 312
      Width = 1011
      Height = 131
      Align = alBottom
      BevelInner = bvLowered
      TabOrder = 2
      object AutoGrpBox1: TAutoGrpBox
        Left = 2
        Top = 2
        Width = 756
        Height = 127
        Align = alClient
        Caption = #22791#27880
        TabOrder = 0
        ExplicitWidth = 631
        ExplicitHeight = 93
        object cxDBMemo1: TcxDBMemo
          Left = 2
          Top = 14
          Align = alClient
          DataBinding.DataField = #22791#27880
          DataBinding.DataSource = dsMain
          Properties.ScrollBars = ssVertical
          TabOrder = 0
          Height = 111
          Width = 752
        end
      end
      object attGrpBox: TAutoGrpBox
        Left = 758
        Top = 2
        Width = 251
        Height = 127
        Align = alRight
        Caption = #38543#20184#21333#25454' ('#38468#20214')'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #23435#20307
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        object PnlAttach: TAutoPanel
          Left = 2
          Top = 14
          Width = 247
          Height = 31
          Align = alTop
          BevelInner = bvLowered
          TabOrder = 0
          object btn1: TSpeedButton
            Left = 9
            Top = 5
            Width = 69
            Height = 22
            Cursor = crHandPoint
            Caption = #28155#21152
            Flat = True
            Glyph.Data = {
              F6000000424DF600000000000000760000002800000010000000100000000100
              0400000000008000000000000000000000001000000003000000000000000000
              80000080000000808000800000008000800080800000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
              DDDDDDDDDDDDDDDDDDDDDDDDDD0000DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0BB0DDDDDDDD00000BB00000DDDD0BBBBBBBBBB0DDDD0BBBBBBBBB
              B0DDDD00000BB00000DDDDDDDD0BB0DDDDDDDDDDDD0BB0DDDDDDDDDDDD0BB0DD
              DDDDDDDDDD0000DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
            OnClick = btn1Click
          end
          object btn2: TSpeedButton
            Left = 89
            Top = 5
            Width = 69
            Height = 22
            Cursor = crHandPoint
            Caption = #21024#38500
            Flat = True
            Glyph.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              1800000000000003000000000000000000000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF00
              00FF0000FF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FFFFFFFFFFFFFF0000FF00
              00FF0000FF0000FFFFFFFFFFFFFF0000FF0000FFFFFFFFFFFFFFFFFFFF0000FF
              0000FFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFF
              FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF0000FF
              0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000
              FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FF0000FF0000FFFFFFFFFF
              FFFFFFFFFFFFFFFF0000FF0000FF0000FF0000FF0000FFFFFFFFFFFFFF0000FF
              0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000
              FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF0000FF
              0000FFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFF
              FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFF0000FF00
              00FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFF
              0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000
              FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000FF00
              00FF0000FF0000FF0000FF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            OnClick = btn2Click
          end
          object btn3: TSpeedButton
            Tag = 99
            Left = 168
            Top = 5
            Width = 69
            Height = 22
            Cursor = crHandPoint
            Caption = #19979#36733
            Flat = True
            Glyph.Data = {
              DE000000424DDE0000000000000076000000280000000D0000000D0000000100
              0400000000006800000000000000000000001000000000000000000000000000
              BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777077777
              7000777770607777700077770666077770007770660660777000770660606607
              7000700006660000700077706666607770007706666666077000700006660000
              7000777706660777700077770666077770007777066607777000777700000777
              7000}
            OnClick = btn3Click
          end
        end
        object cxListView1: TcxListView
          Tag = 99
          Left = 2
          Top = 45
          Width = 247
          Height = 80
          Cursor = crHandPoint
          Hint = #21452#20987#25991#20214#21517#30452#25509#19979#36733#24182#39044#35272
          Align = alClient
          Columns = <
            item
              Caption = #25991#20214#21517#31216
              Width = 240
            end>
          ParentFont = False
          ParentShowHint = False
          ReadOnly = True
          RowSelect = True
          ShowColumnHeaders = False
          ShowHint = True
          Style.Color = clBtnFace
          Style.Font.Charset = ANSI_CHARSET
          Style.Font.Color = clWindowText
          Style.Font.Height = -19
          Style.Font.Name = #23435#20307
          Style.Font.Style = []
          Style.IsFontAssigned = True
          TabOrder = 1
          ViewStyle = vsReport
          OnDblClick = cxListView1DblClick
        end
      end
    end
  end
  inherited PnlQs: TAutoPanel
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'SELECT * FROM '#25253#20215#21333' WHERE '#25253#20215#21333#21495'='#39#39)
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'SELECT * FROM '#25253#20215#21333#26126#32454' WHERE '#25253#20215#21333#21495'='#39#39' ORDER BY '#25253#20215#21333#21495','#24207#21495)
  end
end
