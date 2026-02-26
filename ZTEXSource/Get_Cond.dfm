object FrmGetCond: TFrmGetCond
  Left = 134
  Top = 221
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #33258#23450#20041#26597#35810#26465#20214
  ClientHeight = 256
  ClientWidth = 504
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object AutoPanel1: TAutoPanel
    Left = 0
    Top = 0
    Width = 504
    Height = 33
    Align = alTop
    BevelInner = bvLowered
    Caption = #23450#20041#22797#21512#26597#35810#26465#20214
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #23435#20307
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object MPnl: TAutoPanel
    Left = 0
    Top = 33
    Width = 504
    Height = 183
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    object HeaderControl1: THeaderControl
      Left = 2
      Top = 2
      Width = 500
      Height = 17
      FullDrag = False
      HotTrack = True
      Sections = <
        item
          Alignment = taCenter
          AllowClick = False
          ImageIndex = -1
          Width = 70
        end
        item
          Alignment = taCenter
          ImageIndex = -1
          Text = #26597#35810#23545#35937
          Width = 100
        end
        item
          Alignment = taCenter
          ImageIndex = -1
          Text = #27604#36739#31526
          Width = 60
        end
        item
          Alignment = taCenter
          ImageIndex = -1
          Text = #26597#35810#20540
          Width = 200
        end
        item
          Alignment = taCenter
          ImageIndex = -1
          Text = #36923#36753#26465#20214
          Width = 70
        end>
      Style = hsFlat
    end
    object AutoPanel3: TAutoPanel
      Left = 2
      Top = 19
      Width = 500
      Height = 27
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 1
      object Label1: TLabel
        Left = 23
        Top = 8
        Width = 42
        Height = 12
        Caption = #26465#20214#19968':'
      end
      object Fld1: TcxMRUEdit
        Tag = 1
        Left = 69
        Top = 3
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        Properties.OnChange = Fld1PropertiesChange
        TabOrder = 0
        Width = 101
      end
      object BJ1: TcxComboBox
        Tag = 1
        Left = 169
        Top = 3
        Properties.DropDownListStyle = lsFixedList
        Properties.DropDownSizeable = True
        Properties.Items.Strings = (
          #31561#20110
          #19981#31561#20110
          #22823#20110
          #22823#20110#31561#20110
          #23567#20110
          #23567#20110#31561#20110
          #30456#20284#20110)
        Properties.OnChange = BJ1PropertiesChange
        Properties.OnCloseUp = BJ1PropertiesCloseUp
        Properties.OnValidate = BJ1PropertiesValidate
        TabOrder = 1
        Width = 61
      end
      object Txt1: TcxMRUEdit
        Tag = 1
        Left = 229
        Top = 3
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        TabOrder = 2
        Width = 201
      end
      object Lj1: TcxMRUEdit
        Tag = 2
        Left = 429
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.LookupItems.Strings = (
          #24182#19988
          #25110#32773)
        Properties.ShowEllipsis = False
        Properties.OnValidate = Lj1PropertiesValidate
        TabOrder = 3
        Width = 70
      end
    end
    object AutoPanel4: TAutoPanel
      Left = 2
      Top = 46
      Width = 500
      Height = 27
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 2
      object Fld2: TcxMRUEdit
        Tag = 2
        Left = 69
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        Properties.OnChange = Fld1PropertiesChange
        TabOrder = 0
        Width = 101
      end
      object BJ2: TcxComboBox
        Tag = 2
        Left = 169
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsFixedList
        Properties.DropDownSizeable = True
        Properties.Items.Strings = (
          #31561#20110
          #19981#31561#20110
          #22823#20110
          #22823#20110#31561#20110
          #23567#20110
          #23567#20110#31561#20110
          #30456#20284#20110)
        Properties.OnChange = BJ1PropertiesChange
        Properties.OnValidate = BJ1PropertiesValidate
        TabOrder = 1
        Width = 61
      end
      object Txt2: TcxMRUEdit
        Tag = 2
        Left = 229
        Top = 3
        Enabled = False
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        TabOrder = 2
        Width = 201
      end
      object Lj2: TcxMRUEdit
        Tag = 3
        Left = 429
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.LookupItems.Strings = (
          #24182#19988
          #25110#32773)
        Properties.ShowEllipsis = False
        Properties.OnValidate = Lj1PropertiesValidate
        TabOrder = 3
        Width = 70
      end
      object Chk2: TCheckBox
        Left = 7
        Top = 5
        Width = 60
        Height = 17
        Cursor = crHandPoint
        Caption = #26465#20214#20108':'
        Enabled = False
        TabOrder = 4
        OnClick = Chk2Click
      end
    end
    object AutoPanel5: TAutoPanel
      Left = 2
      Top = 73
      Width = 500
      Height = 27
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 3
      object Fld3: TcxMRUEdit
        Tag = 3
        Left = 69
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        Properties.OnChange = Fld1PropertiesChange
        TabOrder = 0
        Width = 101
      end
      object BJ3: TcxComboBox
        Tag = 3
        Left = 169
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsFixedList
        Properties.DropDownSizeable = True
        Properties.Items.Strings = (
          #31561#20110
          #19981#31561#20110
          #22823#20110
          #22823#20110#31561#20110
          #23567#20110
          #23567#20110#31561#20110
          #30456#20284#20110)
        Properties.OnChange = BJ1PropertiesChange
        Properties.OnCloseUp = BJ1PropertiesCloseUp
        Properties.OnValidate = BJ1PropertiesValidate
        TabOrder = 1
        Width = 61
      end
      object Txt3: TcxMRUEdit
        Tag = 3
        Left = 229
        Top = 3
        Enabled = False
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        TabOrder = 2
        Width = 201
      end
      object Lj3: TcxMRUEdit
        Tag = 4
        Left = 429
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.LookupItems.Strings = (
          #24182#19988
          #25110#32773)
        Properties.ShowEllipsis = False
        TabOrder = 3
        Width = 70
      end
      object Chk3: TCheckBox
        Left = 7
        Top = 5
        Width = 60
        Height = 17
        Cursor = crHandPoint
        Caption = #26465#20214#19977':'
        Enabled = False
        TabOrder = 4
        OnClick = Chk2Click
      end
    end
    object AutoPanel6: TAutoPanel
      Left = 2
      Top = 100
      Width = 500
      Height = 27
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 4
      object Fld4: TcxMRUEdit
        Tag = 4
        Left = 69
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        Properties.OnChange = Fld1PropertiesChange
        TabOrder = 0
        Width = 101
      end
      object BJ4: TcxComboBox
        Tag = 4
        Left = 169
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsFixedList
        Properties.DropDownSizeable = True
        Properties.Items.Strings = (
          #31561#20110
          #19981#31561#20110
          #22823#20110
          #22823#20110#31561#20110
          #23567#20110
          #23567#20110#31561#20110
          #30456#20284#20110)
        Properties.OnChange = BJ1PropertiesChange
        TabOrder = 1
        Width = 61
      end
      object Txt4: TcxMRUEdit
        Tag = 4
        Left = 229
        Top = 3
        Enabled = False
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        TabOrder = 2
        Width = 201
      end
      object Lj4: TcxMRUEdit
        Tag = 5
        Left = 429
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.LookupItems.Strings = (
          #24182#19988
          #25110#32773)
        Properties.ShowEllipsis = False
        TabOrder = 3
        Width = 70
      end
      object Chk4: TCheckBox
        Left = 7
        Top = 5
        Width = 60
        Height = 17
        Cursor = crHandPoint
        Caption = #26465#20214#22235':'
        Enabled = False
        TabOrder = 4
        OnClick = Chk2Click
      end
    end
    object AutoPanel7: TAutoPanel
      Left = 2
      Top = 127
      Width = 500
      Height = 27
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 5
      object Fld5: TcxMRUEdit
        Tag = 5
        Left = 69
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        Properties.OnChange = Fld1PropertiesChange
        TabOrder = 0
        Width = 101
      end
      object BJ5: TcxComboBox
        Tag = 5
        Left = 169
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsFixedList
        Properties.DropDownSizeable = True
        Properties.Items.Strings = (
          #31561#20110
          #19981#31561#20110
          #22823#20110
          #22823#20110#31561#20110
          #23567#20110
          #23567#20110#31561#20110
          #30456#20284#20110)
        Properties.OnChange = BJ1PropertiesChange
        TabOrder = 1
        Width = 61
      end
      object Txt5: TcxMRUEdit
        Tag = 5
        Left = 229
        Top = 3
        Enabled = False
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        TabOrder = 2
        Width = 201
      end
      object Lj5: TcxMRUEdit
        Tag = 6
        Left = 429
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.LookupItems.Strings = (
          #24182#19988
          #25110#32773)
        Properties.ShowEllipsis = False
        TabOrder = 3
        Width = 70
      end
      object Chk5: TCheckBox
        Left = 7
        Top = 5
        Width = 60
        Height = 17
        Cursor = crHandPoint
        Caption = #26465#20214#20116':'
        Enabled = False
        TabOrder = 4
        OnClick = Chk2Click
      end
    end
    object AutoPanel8: TAutoPanel
      Left = 2
      Top = 154
      Width = 500
      Height = 27
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 6
      object Fld6: TcxMRUEdit
        Tag = 6
        Left = 69
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        Properties.OnChange = Fld1PropertiesChange
        TabOrder = 0
        Width = 101
      end
      object BJ6: TcxComboBox
        Tag = 6
        Left = 169
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsFixedList
        Properties.DropDownSizeable = True
        Properties.Items.Strings = (
          #31561#20110
          #19981#31561#20110
          #22823#20110
          #22823#20110#31561#20110
          #23567#20110
          #23567#20110#31561#20110
          #30456#20284#20110)
        TabOrder = 1
        Width = 61
      end
      object Txt6: TcxMRUEdit
        Tag = 6
        Left = 229
        Top = 3
        Enabled = False
        Properties.DropDownSizeable = True
        Properties.ShowEllipsis = False
        TabOrder = 2
        Width = 201
      end
      object Lj6: TcxMRUEdit
        Tag = 7
        Left = 429
        Top = 3
        Enabled = False
        Properties.DropDownListStyle = lsEditFixedList
        Properties.DropDownSizeable = True
        Properties.LookupItems.Strings = (
          #24182#19988
          #25110#32773)
        Properties.ShowEllipsis = False
        TabOrder = 3
        Visible = False
        Width = 70
      end
      object Chk6: TCheckBox
        Left = 7
        Top = 5
        Width = 60
        Height = 17
        Cursor = crHandPoint
        Caption = #26465#20214#20845':'
        Enabled = False
        TabOrder = 4
        OnClick = Chk2Click
      end
    end
  end
  object OkBtn: TBitBtn
    Left = 112
    Top = 224
    Width = 89
    Height = 25
    Cursor = crHandPoint
    Caption = #30830#35748'(&O)'
    TabOrder = 2
    OnClick = OkBtnClick
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      3333333333333333333333330000333333333333333333333333F33333333333
      00003333344333333333333333388F3333333333000033334224333333333333
      338338F3333333330000333422224333333333333833338F3333333300003342
      222224333333333383333338F3333333000034222A22224333333338F338F333
      8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
      33333338F83338F338F33333000033A33333A222433333338333338F338F3333
      0000333333333A222433333333333338F338F33300003333333333A222433333
      333333338F338F33000033333333333A222433333333333338F338F300003333
      33333333A222433333333333338F338F00003333333333333A22433333333333
      3338F38F000033333333333333A223333333333333338F830000333333333333
      333A333333333333333338330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
  object BitBtn2: TBitBtn
    Left = 303
    Top = 224
    Width = 89
    Height = 25
    Cursor = crHandPoint
    Caption = #21462#28040'(&C)'
    TabOrder = 3
    Kind = bkCancel
  end
  object Qry: TADOQuery
    Connection = SvData.ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select Top 0 * From '#22806#38144#21512#21516)
    Left = 24
    Top = 8
  end
end
