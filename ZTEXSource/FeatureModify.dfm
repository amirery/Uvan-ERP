object FeatureModifyForm: TFeatureModifyForm
  Left = 503
  Top = 370
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = #25554#20837
  ClientHeight = 142
  ClientWidth = 167
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #23435#20307
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 12
  object btnOk: TButton
    Left = 8
    Top = 112
    Width = 75
    Height = 22
    Caption = #30830#35748'(&O)'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object btnCancel: TButton
    Left = 88
    Top = 112
    Width = 75
    Height = 22
    Caption = #21462#28040'(&X)'
    ModalResult = 2
    TabOrder = 2
  end
  object gpPanel: TPanel
    Left = 0
    Top = 0
    Width = 167
    Height = 105
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object rbShiftCol: TRadioButton
      Left = 16
      Top = 24
      Width = 113
      Height = 17
      Caption = #21333#20803#26684#21491#31227
      Checked = True
      TabOrder = 1
      TabStop = True
    end
    object rbShiftRw: TRadioButton
      Left = 16
      Top = 44
      Width = 113
      Height = 17
      Caption = #21333#20803#26684#19979#31227
      TabOrder = 2
    end
    object rbRw: TRadioButton
      Left = 16
      Top = 68
      Width = 113
      Height = 17
      Caption = #25972#34892
      TabOrder = 3
    end
    object rbCol: TRadioButton
      Left = 16
      Top = 88
      Width = 113
      Height = 17
      Caption = #25972#21015
      TabOrder = 4
    end
    object cxLB: TcxLabelBevel
      Left = 8
      Top = 4
      Width = 153
      Height = 12
      CaptionText = #25554#20837
    end
  end
end
