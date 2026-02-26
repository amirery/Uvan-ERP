inherited FrmKHTrackMng: TFrmKHTrackMng
  Caption = #23458#25143#36164#26009#31649#29702'('#21806#21069')'
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    inherited PnlTool: TAutoPanel
      inherited AddBtn: TBitBtn
        Left = 40
        ExplicitLeft = 40
      end
      inherited EdtBtn: TBitBtn
        Left = 195
        ExplicitLeft = 195
      end
      inherited DelBtn: TBitBtn
        Left = 508
        ExplicitLeft = 508
      end
      object SetBtn: TBitBtn
        Left = 352
        Top = 7
        Width = 100
        Height = 31
        Cursor = crHandPoint
        Caption = #25171#21360
        TabOrder = 4
        OnClick = SetBtnClick
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000C40E0000C40E00000000000000000000FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00D57C4412E5AA79FCE3AA78FFD2753D51FFFFFF00FFFF
          FF00196B3788196B37F2196B37FF196B37F2196B3788FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00D680474BE7B287FFE2A36EE6D4784106FFFFFF00196B
          3784288C53FF64BA8DFF95D2B2FF64BA8DFF288C53FF196B378CFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00D9844B81E9B891FFDA8D51A4FFFFFF00FFFFFF001B6C
          39F762BA8BFF60BA87FFFFFFFFFF60B987FF67BC8FFF196B37F7FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00E0995FB1EAB992FFD884496CFFFFFF00FFFFFF00317B
          4CFF9CD4B6FFFFFFFFFFFFFFFFFFFFFFFFFF95D2B2FF196B37FFFFFFFF00FFFF
          FF00FFFFFF00FFFFFF00E3A572CCE8B890FFDA884D33FFFFFF00FFFFFF004487
          5DF790D3B1FF92D6B1FFFFFFFFFF65BC8CFF67BC8FFF196B37F7717171707171
          71E071717170FFFFFF00E6AE81DEE7B388F3FFFFFF00FFFFFF00FFFFFF00518F
          688061AB81FF95D4B4FFBAE6D0FF6ABB8FFF2D8F57FF1A6B378D717171E2FFFF
          FF00717171E0FFFFFF00E6AE80D5E7AE80DBFFFFFF00FFFFFF00FFFFFF00FFFF
          FF0059946F7C58946EF24F8E66FF408459F23A784886D4784025717171707171
          71E2828282B19F9F9F12E3A674B1E6AE80D2FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00D8844A06D881482DD67F4636D57C442BFFFFFF00FFFF
          FF009F9F9F7E9F9F9FCFD1996B74E3B894F9D9945B2FFFFFFF00FFFFFF00FFFF
          FF00FFFFFF00DA8A4F36DA884D56D9854B46D883493AD6804731FFFFFF00FFFF
          FF00FFFFFF009E9E9E80878787E7767372FCE1B088DFE29E6795E09A6191E096
          5987E09A619FE0965A97DC8C516EDA894F51DA864C2DD9844A11FFFFFF00FFFF
          FF00FFFFFF00717171027E7E7EC6818181ECD2996B86E7B285CEEBBB95F5E9B6
          8CE5E29F6AA6DE925671DD905438DC8D5208FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00717171039D9D9D819F9F9FCF9F9F9F12FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9F7E9F9F9FCF9F9F9F12FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF009F9F9F7E828282B17171
          71E071717170FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00717171E2FFFF
          FF00717171E0FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00717171707171
          71E071717170FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      end
    end
    inherited cxGrid1: TcxGrid
      inherited View1: TcxGridDBTableView
        object View1RQ: TcxGridDBColumn
          Caption = #30331#35760#26085#26399
          DataBinding.FieldName = #26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1KHGB: TcxGridDBColumn
          Caption = #22269#23478
          DataBinding.FieldName = #23458#25143#22269#21035
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1KHJC: TcxGridDBColumn
          DataBinding.FieldName = #23458#25143#31616#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1KHDZ: TcxGridDBColumn
          Caption = #23458#25143#22320#22336
          DataBinding.FieldName = #22320#22336
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1LXR: TcxGridDBColumn
          DataBinding.FieldName = #32852#31995#20154
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1LXFS: TcxGridDBColumn
          Caption = #32852#31995#30005#35805
          DataBinding.FieldName = #32852#31995#26041#24335
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1MAIL: TcxGridDBColumn
          DataBinding.FieldName = #37038#31665
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1CGCP: TcxGridDBColumn
          Caption = #37319#36141#25110#35810#20215#20135#21697
          DataBinding.FieldName = #37319#36141#20135#21697
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 120
        end
        object View1LY: TcxGridDBColumn
          Caption = #23458#25143#26469#28304
          DataBinding.FieldName = #26469#28304
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CJZD: TcxGridDBColumn
          Caption = #26159#21542#19979#21333
          DataBinding.FieldName = #25104#20132#29366#24577
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1KHDJ: TcxGridDBColumn
          Caption = #23458#25143#31867#22411
          DataBinding.FieldName = #23458#25143#31561#32423
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XDLJJE: TcxGridDBColumn
          DataBinding.FieldName = #19979#21333#32047#35745#37329#39069
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1XDZQ: TcxGridDBColumn
          DataBinding.FieldName = #19979#21333#21608#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1KJQK: TcxGridDBColumn
          DataBinding.FieldName = #36319#36827#24773#20917
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1KFR: TcxGridDBColumn
          Caption = #19994#21153#21592
          DataBinding.FieldName = #24320#21457#20154
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1DEPT: TcxGridDBColumn
          Caption = #37096#38376
          DataBinding.FieldName = #37096#38376#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1ZDY: TcxGridDBColumn
          Caption = #21046#21333#21592
          DataBinding.FieldName = #19994#21153#21592#21517#31216
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1MEMO: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1uuid: TcxGridDBColumn
          DataBinding.FieldName = 'uuid'
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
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
      
        'Select '#26085#26399','#23458#25143#22269#21035','#23458#25143#31616#31216','#22320#22336','#32852#31995#20154','#32852#31995#26041#24335','#37038#31665','#37319#36141#20135#21697','#26469#28304','#25104#20132#29366#24577','#23458#25143#31561#32423','#19979#21333#32047#35745#37329#39069','#19979#21333#21608#26399 +
        ','#36319#36827#24773#20917','#24320#21457#20154','#37096#38376#21517#31216','#19994#21153#21592#21517#31216','#22791#27880',uuid'
      'From '#23458#25143#36319#36394#34920
      'Where '
      '(1=1)'
      ' and (Convert(varchar(8),'#26085#26399',112)>='#39'20180725'#39')'
      ' and (Convert(varchar(8),'#26085#26399',112)<='#39'20180825'#39')'
      ''
      'ORDER BY Convert(varchar(8),'#26085#26399',112) DESC ')
  end
end
