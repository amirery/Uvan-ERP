inherited FrmBLsqbEdt: TFrmBLsqbEdt
  Caption = #22791#26009#30003#35831#34920
  ExplicitTop = 8
  ExplicitWidth = 320
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited Label1: TLabel
      Caption = #30003#35831#32534#21495':'
    end
    inherited TtlLbl: TcxLabel
      Caption = #22791#26009#30003#35831#34920
      Style.IsFontAssigned = True
      ExplicitWidth = 114
    end
  end
  inherited AutoPanel2: TAutoPanel
    inherited cxLblState2: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited PnlHdr: TAutoPanel
    Height = 37
    ExplicitHeight = 37
    object Label2: TLabel
      Left = 12
      Top = 13
      Width = 54
      Height = 12
      Caption = #30003#35831#26085#26399':'
    end
    object Label4: TLabel
      Left = 419
      Top = 13
      Width = 90
      Height = 12
      Caption = #21697#21517#31616#36848'('#21482#35835'):'
    end
    object Label3: TLabel
      Left = 212
      Top = 13
      Width = 54
      Height = 12
      Caption = #19994' '#21153' '#21592':'
    end
    object BoxRQ: TcxDBDateEdit
      Left = 65
      Top = 9
      DataBinding.DataField = #26085#26399
      DataBinding.DataSource = dsMain
      TabOrder = 0
      Width = 130
    end
    object BoxPMJX: TcxDBTextEdit
      Tag = 99
      Left = 515
      Top = 9
      DataBinding.DataField = #21697#21517#31616#36848
      DataBinding.DataSource = dsMain
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 1
      Width = 417
    end
    object BoxYWY: TcxDBComboBox
      Left = 268
      Top = 9
      DataBinding.DataField = #19994#21153#21592
      DataBinding.DataSource = dsMain
      TabOrder = 2
      Width = 130
    end
  end
  inherited PnlDtl: TAutoPanel
    Top = 72
    Height = 471
    ExplicitTop = 72
    ExplicitHeight = 471
    inherited PnlTool: TAutoPanel
      Height = 467
      ExplicitHeight = 467
    end
    inherited cxGrid1: TcxGrid
      Height = 467
      ExplicitHeight = 467
      inherited View1: TcxGridDBTableView
        object View1SJ: TcxGridDBColumn
          DataBinding.FieldName = #26102#38388
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1MLMC: TcxGridDBColumn
          DataBinding.FieldName = #38754#26009#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 180
        end
        object View1KZ: TcxGridDBColumn
          DataBinding.FieldName = #20811#37325
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1MF: TcxGridDBColumn
          DataBinding.FieldName = #38376#24133
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1COLOR: TcxGridDBColumn
          Caption = #39068#33394'/'#22383#24067
          DataBinding.FieldName = #39068#33394#25110#22383#24067
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1ZJ: TcxGridDBColumn
          DataBinding.FieldName = #21161#21058
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1TSGY: TcxGridDBColumn
          DataBinding.FieldName = #29305#27530#24037#33402
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1SL: TcxGridDBColumn
          DataBinding.FieldName = #25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1JQ: TcxGridDBColumn
          DataBinding.FieldName = #20132#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 220
        end
      end
    end
  end
  inherited PnlQs: TAutoPanel
    inherited cxLblState: TcxLabel
      Style.IsFontAssigned = True
    end
  end
  inherited attGrpBox: TAutoGrpBox
    inherited cxListView1: TcxListView
      Style.IsFontAssigned = True
    end
  end
  inherited cdsMain: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'SELECT * FROM '#22791#26009#30003#35831#34920' WHERE ID=0')
  end
  inherited cdsDtl: TADOQuery
    CursorType = ctStatic
    SQL.Strings = (
      'SELECT * FROM '#22791#26009#30003#35831#34920#26126#32454' WHERE ID=0')
  end
end
