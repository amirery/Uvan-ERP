inherited FrmFHJHMng: TFrmFHJHMng
  Caption = #35746#20179#35745#21010#31649#29702
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    inherited PnlTool: TAutoPanel
      inherited EdtBtn: TBitBtn
        Left = 205
        ExplicitLeft = 205
      end
      inherited DelBtn: TBitBtn
        Left = 352
        ExplicitLeft = 352
      end
      inherited ExtBtn: TBitBtn
        TabOrder = 4
      end
      object BtnDC: TBitBtn
        Left = 498
        Top = 7
        Width = 100
        Height = 31
        Cursor = crHandPoint
        Caption = #35746#33329
        TabOrder = 3
        OnClick = BtnDCClick
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
          FF00FFFFFF00262626033F3F3F304A4A4ADF646464F46B6B6BF76B6B6BF95757
          575E575757436B6B6BF26B6B6BF7646464F44A4A4ADF3F3F3F30FFFFFF00FFFF
          FF00FFFFFF00292929294D4D4DD78D8D8DEFAAAAAAEDAEAEAEFF979797FF7171
          71FF787878FF979797FFAEAEAEFFAAAAAAED8D8D8DEF4D4D4DD74DA156BF4191
          49E235803BC7355437F7656765FED3D3CEFF616161FF424242FF464646FF5151
          51FF515151FF464646FF414241FF4C5C4DF0C4C4C4FF646764FB58B162E466B4
          70FF72BF7DFF486E4DFF818281FFD3D3CEFF808080FF444444FFBDBDBDFFCECE
          CEFFC2C2C2FFADADADFF424643FF73BD7EFFC4C4C4FF7F817FFF61BE6D2E58B1
          625B4DA156BC46704BFD767876FFD3D3CEFF636363FF4C4C4CFF656565FF9292
          92FF797979FF656565FF4B4C4BFF556A57F3C4C4C4FF727372F5FFFFFF00FFFF
          FF00FFFFFF00838383F3979797FF919191FFE8E8E8FFDDDDDDFFC1C1C1FF8181
          81FF979797FFDADADAFFDDDDDDFFC4C4C4FF919191FF4C4C4C8AFFFFFF00FFFF
          FF00FFFFFF008B8B8BF3E9E9E9FFB2B2B2FF848484FF9E9E9EFF808080FF7979
          79FFE3E3E3FF8C8C8CFF9E9E9EFF848484F16A6A6A753E3E3E0BFFFFFF00397F
          B548387EB0C38D8F91FEF6F6F6FFEFEFEFFF747474FF767676FF777777FF7878
          78FFEFEFEFFFF4F4F4FF8A8B8DFF2A4177D4253E7948FFFFFF003884BB483984
          BAFD5796C2FF3E80B3FEDCDEE0FFEDEDEDFFEFEFEFFFEFEFEFFFEFEFEFFFEFEF
          EFFFEFEFEFFFDFE1E3FF2D4B81FF3A5F90FF253E79FD253E7948367FBBC75395
          C6FF7AAFD3FF5797C4FF4387BAFFCDCFD0FFEEEEEEFFEFEFEFFFEFEFEFFFEFEF
          EFFFD9DADBFF386497FF44709FFF5C8CB1FF3C6494FF26417AC7327ABA06347E
          BAF15293C6FF79AED3FF5597C4FF4287BAFFCACBCCFFEDEDEDFFEFEFEFFFD9DB
          DCFF3D76A6FF4D80AEFF6B9ABDFF4775A2FF2D548BF12A4C8406FFFFFF003177
          B806337ABAF15091C6FF76ADD3FF5495C6FF4189BCFFD2D4D5FFD2D4D5FF4183
          B4FF558DBBFF77A5C7FF5084B2FF33689EF131609606FFFFFF00FFFFFF00FFFF
          FF002F74B5063179B8F14D90C4FF73ABD3FF5294C6FF3B83BAFF3C85B9FF5695
          C2FF7DACCFFF5591BCFF3879ACF13673A706FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF002E71B5063076B7F04B8DC3FF70AAD2FF71AAD2FF74ACD2FF7AAF
          D3FF5697C4FF3982B7F0397FB506FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF002C6EB3062E73B5F0488BC2FF6AA6D0FF6EA9D1FF5193
          C6FF3782BBF03884BB06FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF002B6DB2062D70B3E52E73B5F73077B7F7327A
          BAE5347EBA06FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      end
    end
    inherited cxGrid1: TcxGrid
      inherited View1: TcxGridDBTableView
        DataController.Summary.FooterSummaryItems = <
          item
            Format = #20849' 0 '#26465
            Kind = skCount
            FieldName = #30003#35831#21333#21495
            Column = View1JHH
          end
          item
            Format = '0'
            Kind = skSum
            FieldName = #21512#35745#25968#37327
            Column = View1HJSL
          end
          item
            Format = '0.00'
            Kind = skSum
            FieldName = #21512#35745#37329#39069
            Column = View1HJJE
          end>
        object View1FPH: TcxGridDBColumn
          DataBinding.FieldName = #21457#31080#21495
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1LX: TcxGridDBColumn
          Caption = #31867#22411
          DataBinding.FieldName = #38144#21806#31867#22411
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1JHH: TcxGridDBColumn
          DataBinding.FieldName = #35745#21010#21495
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1RQ: TcxGridDBColumn
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1DDH: TcxGridDBColumn
          DataBinding.FieldName = #35746#21333#21495
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1MFJC: TcxGridDBColumn
          DataBinding.FieldName = #20080#26041#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1SPMS: TcxGridDBColumn
          DataBinding.FieldName = #21830#21697#25551#36848
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 180
        end
        object View1ZT: TcxGridDBColumn
          DataBinding.FieldName = #35746#20179#29366#24577
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YJRQ: TcxGridDBColumn
          DataBinding.FieldName = #39044#35745#21457#36135#26085#26399
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YWY: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1HJSL: TcxGridDBColumn
          DataBinding.FieldName = #21512#35745#25968#37327
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 89
        end
        object View1BB: TcxGridDBColumn
          DataBinding.FieldName = #24065#21035
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 50
        end
        object View1YHZT: TcxGridDBColumn
          DataBinding.FieldName = #39564#36135#29366#24577
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YHRQ: TcxGridDBColumn
          DataBinding.FieldName = #39564#36135#26085#26399
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YHR: TcxGridDBColumn
          DataBinding.FieldName = #39564#36135#20154
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1HJJE: TcxGridDBColumn
          DataBinding.FieldName = #21512#35745#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 100
        end
        object View1TJ: TcxGridDBColumn
          DataBinding.FieldName = #25552#20132
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 40
        end
        object View1QSZT: TcxGridDBColumn
          DataBinding.FieldName = #31614#23457#29366#24577
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1TT: TcxGridDBColumn
          DataBinding.FieldName = #25152#23646#20844#21496
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ZDY: TcxGridDBColumn
          DataBinding.FieldName = #21046#21333#21592#21517#31216
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1WC: TcxGridDBColumn
          DataBinding.FieldName = #23436#25104
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Glyph.Data = {
            36090000424D3609000000000000360000002800000030000000100000000100
            1800000000000009000000000000000000000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF0000FF0000FF0000FF0000FF
            0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FFFFFFFFFFFFFF0000
            FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF00
            00FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FF0000FF0000FF0000FF
            0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFF4080FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFF4080FFFF000040
            80FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFF4080FFFF0000FF0000FF00004080FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFF4080FFFF0000FF0000FF0000FF
            0000FF00004080FFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFF0000FF0000FF0000FFFFFFFF0000FF0000FF00004080FFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFF0000FF0000FFFFFFFFFFFFFF
            FFFFFF0000FF0000FF00004080FFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF0000FF00004080
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFF0000FF0000FF0000FFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FF00
            00FFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF0000FFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFF0000
            FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF00
            00FF0000FF0000FFFFFFFFFFFFFF0000FF0000FF0000FF0000FF0000FF0000FF
            0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FFFFFFFFFFFFFF0000
            FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF00
            00FF0000FF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          Properties.GlyphCount = 3
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1XX: TcxGridDBColumn
          DataBinding.FieldName = #35013#31665#31665#22411
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1YDZ: TcxGridDBColumn
          DataBinding.FieldName = #28322#30701#35013
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
        object View1FPZY: TcxGridDBColumn
          Caption = #20998#25209#35013#36816
          DataBinding.FieldName = #26159#21542#20998#25209#35013#36816
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          HeaderGlyphAlignmentHorz = taCenter
          Width = 80
        end
      end
    end
  end
  inherited AutoPanel1: TAutoPanel
    inherited PnlTimeCount: TAutoPanel
      inherited chkDtlMx: TcxCheckBox
        Style.IsFontAssigned = True
      end
    end
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      
        'SELECT '#21457#31080#21495','#38144#21806#31867#22411','#35745#21010#21495','#26085#26399','#35746#21333#21495','#20080#26041#21517#31216','#21830#21697#25551#36848','#35746#20179#29366#24577','#39044#35745#21457#36135#26085#26399','#31614#23457#29366#24577','#39564#36135#29366#24577','#39564#36135#26085#26399',' +
        #39564#36135#20154','
      
        '      '#35746#20179#29366#24577','#39044#35745#21457#36135#26085#26399','#35746#20179#26085#26399', '#21512#35745#25968#37327','#24065#21035','#21512#35745#37329#39069','#35013#31665#31665#22411','#28322#30701#35013','#26159#21542#20998#25209#35013#36816','#19994#21153#21592','#25552#20132','#25152#23646#20844#21496 +
        ','#21046#21333#21592#21517#31216','#23436#25104',ID'
      'FROM '#21457#36135#35745#21010
      'WHERE ID=0')
  end
end
