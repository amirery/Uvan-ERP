inherited FrmHJDMng: TFrmHJDMng
  Caption = #26680#20215#21333#26126#32454' '#31649#29702
  ClientWidth = 1076
  ExplicitWidth = 1092
  PixelsPerInch = 96
  TextHeight = 12
  inherited AutoPanel3: TAutoPanel
    Left = 238
    Width = 838
    ExplicitLeft = 238
    ExplicitWidth = 838
    inherited PnlTool: TAutoPanel
      Width = 834
      ExplicitWidth = 834
    end
    inherited cxGrid1: TcxGrid
      Width = 834
      ExplicitWidth = 834
      inherited View1: TcxGridDBTableView
        OnFocusedRecordChanged = View1FocusedRecordChanged
        object View1SysID: TcxGridDBColumn
          Caption = #26680#20215#21333#21495
          DataBinding.FieldName = 'SysID'
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1GB: TcxGridDBColumn
          DataBinding.FieldName = #22269#21035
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
        object View1CPLB: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#31867#21035
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1BJRQ: TcxGridDBColumn
          DataBinding.FieldName = #25253#20215#26085#26399
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1HX: TcxGridDBColumn
          DataBinding.FieldName = #33457#22411
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1COLOR: TcxGridDBColumn
          DataBinding.FieldName = #39068#33394
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1CPGG: TcxGridDBColumn
          DataBinding.FieldName = #20135#21697#35268#26684
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1BB: TcxGridDBColumn
          DataBinding.FieldName = #24065#21035
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1BJ: TcxGridDBColumn
          DataBinding.FieldName = #25253#20215
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1SJBJ: TcxGridDBColumn
          DataBinding.FieldName = #23454#38469#25253#20215
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1MLYQ: TcxGridDBColumn
          DataBinding.FieldName = #38754#26009#35201#27714
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1BZYQ: TcxGridDBColumn
          DataBinding.FieldName = #21253#35013#35201#27714
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1QSZT: TcxGridDBColumn
          DataBinding.FieldName = #31614#23457#29366#24577
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1BZ: TcxGridDBColumn
          DataBinding.FieldName = #22791#27880
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1TJ: TcxGridDBColumn
          DataBinding.FieldName = #25552#20132
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1YWY: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
        object View1ZDY: TcxGridDBColumn
          DataBinding.FieldName = #19994#21153#21592#21517#31216
          Visible = False
          HeaderAlignmentHorz = taCenter
          HeaderAlignmentVert = vaCenter
          Width = 80
        end
      end
    end
  end
  inherited cxSplitter1: TcxSplitter
    Left = 230
    ExplicitLeft = 230
  end
  inherited AutoPanel1: TAutoPanel
    Width = 230
    ExplicitWidth = 230
    inherited Splitter1: TSplitter
      Width = 226
      ExplicitWidth = 226
    end
    inherited AutoPanel2: TAutoPanel
      Width = 226
      ExplicitWidth = 226
      inherited BmBtn: TSpeedButton
        Top = 4
        ExplicitTop = 4
      end
      inherited Bevel2: TBevel
        Width = 222
        ExplicitWidth = 222
      end
      inherited Label1: TLabel
        Left = 108
        ExplicitLeft = 108
      end
      inherited cxDateEdit1: TcxDateEdit
        ExplicitWidth = 102
        ExplicitHeight = 20
        Width = 102
      end
      inherited cxDateEdit2: TcxDateEdit
        Left = 120
        ExplicitLeft = 120
        ExplicitWidth = 102
        ExplicitHeight = 20
        Width = 102
      end
    end
    inherited Vst: TVirtualStringTree
      Width = 226
      ExplicitWidth = 226
      Columns = <
        item
          Options = [coAllowClick, coDraggable, coEnabled, coParentBidiMode, coParentColor, coResizable, coShowDropMark, coVisible, coAutoSpring]
          Position = 0
          Width = 222
          WideText = #21517#31216
        end>
    end
    inherited cxDBImage1: TcxDBImage
      DataBinding.DataField = #21442#32771#22270#29255
      DataBinding.DataSource = dsPic
      Properties.Caption = '<'#21442#32771#22270#29255'>'
      Visible = True
      ExplicitWidth = 226
      Width = 226
    end
    inherited PnlTimeCount: TAutoPanel
      Width = 226
      ExplicitWidth = 226
    end
  end
  inherited ClassTimer1: TTimer
    Left = 56
    Top = 176
  end
  inherited BllLst: TADOQuery
    SQL.Strings = (
      
        'Select SysID,'#23458#25143#31616#31216','#20135#21697#31867#21035','#25253#20215#26085#26399','#33457#22411','#39068#33394','#20135#21697#35268#26684','#24065#21035','#25253#20215','#23454#38469#25253#20215','#38754#26009#35201#27714','#21253#35013#35201#27714','#22791#27880','#25552 +
        #20132','#22269#21035','#19994#21153#21592','#19994#21153#21592#21517#31216','#31614#23457#29366#24577
      '  From '#26680#20215#21333#26126#32454' '
      'WHere 1=2')
  end
  object cdsPic: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = BllLstAfterOpen
    Parameters = <>
    SQL.Strings = (
      'Select '#21442#32771#22270#29255' from '#26680#20215#21333#26126#32454' WHere SysID='#39#39)
    Left = 105
    Top = 408
  end
  object dsPic: TDataSource
    DataSet = cdsPic
    Left = 154
    Top = 408
  end
end
