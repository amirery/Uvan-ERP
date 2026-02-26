inherited FrmMLJHEdt: TFrmMLJHEdt
  Caption = #38754#26009#35745#21010
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel1: TAutoPanel
    inherited TtlLbl: TcxLabel
      Left = 323
      Caption = #35746#21333#38754#26009#36319#36394#21333
      Style.IsFontAssigned = True
      ExplicitLeft = 323
      ExplicitWidth = 158
    end
  end
  inherited AutoPanel3: TAutoPanel
    Height = 84
    ExplicitHeight = 84
    object topPnl: TAutoPanel
      Left = 1
      Top = 52
      Width = 797
      Height = 31
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 2
      object Label2: TLabel
        Left = 13
        Top = 10
        Width = 36
        Height = 12
        Caption = #35746#21333#21495
      end
      object Label3: TLabel
        Left = 216
        Top = 10
        Width = 48
        Height = 12
        Caption = #21046#21333#26085#26399
      end
      object DDHBox: TcxDBTextEdit
        Left = 55
        Top = 6
        DataBinding.DataField = #35746#21333#21495
        DataBinding.DataSource = dsMain
        TabOrder = 0
        Width = 137
      end
      object RQBox: TcxDBDateEdit
        Left = 272
        Top = 6
        DataBinding.DataField = #26085#26399
        DataBinding.DataSource = dsMain
        TabOrder = 1
        Width = 134
      end
    end
  end
  inherited cxSpreadBook: TcxSpreadSheetBook
    Top = 119
    Height = 290
    PopupMenu = pmSheetPopup
    ExplicitTop = 119
    ExplicitHeight = 290
  end
  inherited cdsMain: TADOQuery
    SQL.Strings = (
      'Select * From '#38754#26009#35745#21010' Where ID=0')
  end
  inherited pmSheetPopup: TPopupMenu
    object N1: TMenuItem [8]
      Caption = '-'
    end
    object SaveAsDefaMnu: TMenuItem [9]
      Caption = #20445#23384#20026#40664#35748#26684#24335
      OnClick = SaveAsDefaMnuClick
    end
    object LDExcelL1: TMenuItem [11]
      Caption = #20174'Excel'#23548#20837'(&L)'
      OnClick = LDExcelL1Click
    end
  end
end
