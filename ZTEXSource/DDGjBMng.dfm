inherited FrmDDGJBMng: TFrmDDGJBMng
  Caption = #35746#21333#24037#20215#34920#31649#29702
  ClientWidth = 1085
  ExplicitWidth = 1101
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Width = 817
    ExplicitWidth = 817
    inherited PnlTool: TAutoPanel
      Width = 813
      ExplicitWidth = 813
      inherited AddBtn: TBitBtn
        Left = 40
        ExplicitLeft = 40
      end
    end
    inherited cxGrid1: TcxGrid
      Width = 813
      ExplicitWidth = 813
    end
  end
  inherited AutoPanel1: TAutoPanel
    inherited Splitter1: TSplitter
      Visible = False
    end
    inherited AutoPanel2: TAutoPanel
      inherited cxDateEdit1: TcxDateEdit
        ExplicitHeight = 20
      end
      inherited cxDateEdit2: TcxDateEdit
        ExplicitHeight = 20
      end
    end
    inherited Vst: TVirtualStringTree
      Columns = <
        item
          Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
          Position = 0
          Width = 252
          WideText = #21517#31216
        end>
    end
    inherited cxDBImage1: TcxDBImage
      Visible = True
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      'Select '#35746#21333#21495','#24207#21495','#20135#21697#21517#31216','#20135#21697#35268#26684','#24037#24207','#24037#20215','#19994#21153#21592#21517#31216','#26368#26032#20462#25913#26085#26399' From '#24037#20215#34920
      'Order By '#35746#21333#21495','#24207#21495' ')
  end
end
