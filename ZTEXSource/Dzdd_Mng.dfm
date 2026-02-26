inherited FrmDzddMng: TFrmDzddMng
  Caption = #23450#21046#35746#21333#21015#34920
  ClientWidth = 1088
  ExplicitWidth = 1104
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Width = 820
    ExplicitWidth = 820
    inherited PnlTool: TAutoPanel
      Width = 816
      ExplicitWidth = 816
    end
    inherited cxGrid1: TcxGrid
      Width = 816
      ExplicitWidth = 816
      inherited View1: TcxGridDBTableView
        object View1DBColumn: TcxGridDBColumn
          DataBinding.FieldName = #23450#21046#35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DBColumn1: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DBColumn2: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DBColumn3: TcxGridDBColumn
          DataBinding.FieldName = #19979#21333#20154
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DBColumn4: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DBColumn5: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#23610#23544
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DBColumn7: TcxGridDBColumn
          DataBinding.FieldName = #19979#21333#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DBColumn8: TcxGridDBColumn
          DataBinding.FieldName = #21457#36135#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DBColumn9: TcxGridDBColumn
          DataBinding.FieldName = #37096#38376#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DBColumn10: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DBColumn12: TcxGridDBColumn
          DataBinding.FieldName = #25171#21360
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1DBColumn13: TcxGridDBColumn
          DataBinding.FieldName = #25552#20132
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
        object View1OK: TcxGridDBColumn
          DataBinding.FieldName = #23457#25209'OK'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 70
        end
      end
    end
  end
  inherited AutoPanel1: TAutoPanel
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
    inherited PnlTimeCount: TAutoPanel
      inherited chkDtlMx: TcxCheckBox
        Style.IsFontAssigned = True
      end
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      
        'Select '#23450#21046#35746#21333#21495','#26085#26399','#23458#25143#35746#21333#21495','#19979#21333#20154','#20135#21697#21517#31216','#20135#21697#23610#23544','#24635#25968#37327','#19979#21333#26085#26399','#21457#36135#26085#26399','#37096#38376#21517#31216','#19994#21153#21592#21517#31216','#20351#29992#20154 +
        #21592','#25171#21360','#25552#20132','#23457#25209'OK'
      'From '#23450#21046#35746#21333
      'Where 1<>1')
  end
end
