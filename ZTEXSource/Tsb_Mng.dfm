inherited FrmTSBMng: TFrmTSBMng
  Caption = #36864#31246#34920#31649#29702
  ClientWidth = 1097
  ExplicitWidth = 1113
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Width = 829
    ExplicitWidth = 829
    inherited PnlTool: TAutoPanel
      Width = 825
      ExplicitWidth = 825
      inherited AddBtn: TBitBtn
        Caption = #26032#30331#35760
      end
    end
    inherited cxGrid1: TcxGrid
      Width = 825
      ExplicitWidth = 825
      inherited View1: TcxGridDBTableView
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849'0'#26465
            Kind = skCount
            Column = View1DBColumn
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #25253#21333#37329#39069
            Column = View1BDJE
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #25253#20851#37329#39069
            Column = View1BGJE
          end
          item
            Kind = skSum
            FieldName = #25253#20851#25968#37327
            Column = View1BGSL
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #21457#31080#37329#39069
            Column = View1FPJE
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #36864#31246#37329#39069
            Column = View1TSJE
          end>
        object View1DBColumn: TcxGridDBColumn
          DataBinding.FieldName = #21457#31080#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn1: TcxGridDBColumn
          DataBinding.FieldName = #30331#35760#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn2: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn3: TcxGridDBColumn
          DataBinding.FieldName = #25253#20851#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1FPJE: TcxGridDBColumn
          DataBinding.FieldName = #21457#31080#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1BGJE: TcxGridDBColumn
          DataBinding.FieldName = #25253#20851#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn6: TcxGridDBColumn
          DataBinding.FieldName = #25253#20851#21697#21517
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1BGSL: TcxGridDBColumn
          DataBinding.FieldName = #25253#20851#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn8: TcxGridDBColumn
          DataBinding.FieldName = #36864#31246#27604#20363
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1TSJE: TcxGridDBColumn
          DataBinding.FieldName = #36864#31246#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn10: TcxGridDBColumn
          DataBinding.FieldName = #36864#31246#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn11: TcxGridDBColumn
          DataBinding.FieldName = #25253#21333#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1BDJE: TcxGridDBColumn
          DataBinding.FieldName = #25253#21333#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn13: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#35746#21333#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn14: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#31616#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn15: TcxGridDBColumn
          DataBinding.FieldName = #21457#31080#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn16: TcxGridDBColumn
          DataBinding.FieldName = #37096#38376#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DBColumn17: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1QR: TcxGridDBColumn
          DataBinding.FieldName = #36864#31246#30830#35748
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Glyph.Data = {
            46050000424D46050000000000003600000028000000240000000C0000000100
            18000000000010050000130B0000130B00000000000000000000F0F0F0F0F0F0
            F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
            F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
            F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
            F0F0F0F0F0F0F0F0F01B1B1B0000000000000000000000000000000000000000
            00000000222222F0F0F0F0F0F01B1B1B00000000000000000000000000000000
            00000000000000001B1B1BF0F0F0F0F0F0222222000000000000000000000000
            000000000000000000000000141414F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
            FFFFB7B7B1DEDED8FFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
            F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
            F0F0F0F0F0000000FFFFFF9F9F860202840E0E72D2D2B9FFFFFFFFFFFFFFFFFF
            000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFD
            FDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000B7B7AC02027E0202FF0202F7
            1A1A64CFCFBCFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFF
            FFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000
            4949C90202FF7474FC4848FB0202F41A1A64CACAB4FFFFFF000000F0F0F0F0F0
            F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0
            F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFDFDFDFDFDFDFDFFFFFFFFFFFF
            000000F0F0F0F0F0F00000008282FF5858F5FFFFFDFFFFFF3434FE0202FC0B0B
            62D6D6C9000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFDFDFDFDFDFD
            FDFDFDFDFDFDFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFF
            FFFCFCFEFFFFFF4040FF0202F65353AC000000F0F0F0F0F0F0000000FFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0
            F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2929F26161FF000000F0
            F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            505050F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFF000000F0F0F0F0F0F0000000FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFF000000F0F0F0F0F0F02A2A2A0000000000000000
            00000000000000000000000000000000323232F0F0F0F0F0F000000000000000
            00000000000000000000000000000000000000002A2A2AF0F0F0F0F0F0000000
            000000000000000000000000000000000000000000000000232323F0F0F0F0F0
            F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
            F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
            F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0
            F0F0F0F0F0F0F0F0F0F0}
          Properties.GlyphCount = 3
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
        end
        object View1DBColumn7: TcxGridDBColumn
          DataBinding.FieldName = #21040#36134#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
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
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      'Select * From '#36864#31246#34920'View')
  end
end
