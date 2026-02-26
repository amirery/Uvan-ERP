object SvData: TSvData
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 318
  Width = 472
  object ADOC: TADOConnection
    CommandTimeout = 0
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=ztex884821;Persist Security Info=Tr' +
      'ue;User ID=sa;Initial Catalog=ZTEX;Data Source=115.239.172.254;E' +
      'xtended Properties="ArithAbort=True";Use Procedure for Prepare=1' +
      ';Auto Translate=True;Packet Size=4096;Workstation ID=PGT;Use Enc' +
      'ryption for Data=False;Tag with column collation when possible=F' +
      'alse'
    ConnectionTimeout = 30
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    AfterConnect = ADOCAfterConnect
    BeforeConnect = ADOCBeforeConnect
    OnInfoMessage = ADOCInfoMessage
    OnLogin = ADOCLogin
    Left = 32
    Top = 16
  end
  object GsMc: TADOQuery
    Connection = ADOC
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select '#20013#25991#21517#31216' as '#20844#21496#20013#25991#21517#31216','#33521#25991#21517#31216' as '#20844#21496#33521#25991#21517#31216',* '
      'From '#20844#21496#21517#31216
      'ORDER BY '#40664#35748' DESC')
    Left = 80
    Top = 16
  end
  object cxStyle: TcxStyleRepository
    Left = 128
    Top = 16
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 15451300
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
    end
    object cxStyle2: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 16247513
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle3: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clWhite
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle4: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 16247513
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle5: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 14811135
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
      TextColor = clBlack
    end
    object cxStyle6: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clMoneyGreen
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      TextColor = clNavy
    end
    object cxStyle7: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 14872561
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
    end
    object cxStyle8: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 4707838
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle9: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 12937777
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      TextColor = clBlue
    end
    object cxStyle10: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 15451300
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
    end
    object cxStyle11: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 4707838
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle12: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = 15451300
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
    end
    object cxStyle13: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 14811135
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      TextColor = clNavy
    end
    object cxStyle14: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 12937777
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
      TextColor = clWhite
    end
    object cxStyleBlodSelected: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = 'Khmer UI'
      Font.Style = [fsBold]
    end
    object GridTableViewStyleSheetDevExpress: TcxGridTableViewStyleSheet
      Caption = 'DevExpress'
      Styles.Background = cxStyle1
      Styles.Content = cxStyle2
      Styles.ContentEven = cxStyle3
      Styles.ContentOdd = cxStyle4
      Styles.FilterBox = cxStyle5
      Styles.Inactive = cxStyle10
      Styles.IncSearch = cxStyle11
      Styles.Selection = cxStyle14
      Styles.Footer = cxStyle6
      Styles.Group = cxStyle7
      Styles.GroupByBox = cxStyle8
      Styles.Header = cxStyle9
      Styles.Indicator = cxStyle12
      Styles.Preview = cxStyle13
      BuiltIn = True
    end
  end
  object siDisp1: TsiLangDispatcher
    ActiveLanguage = 1
    NumOfLanguages = 2
    LangNames.Strings = (
      'CHINESE'
      'ENGLISH')
    Language = 'CHINESE'
    UseDefaultLanguage = True
    Left = 84
    Top = 124
  end
  object siLang1: TsiLang
    Version = '6.1.0.1'
    StringsTypes.Strings = (
      'TIB_STRINGLIST'
      'TSTRINGLIST')
    AutoSkipEmpties = True
    NumOfLanguages = 2
    LangDelim = 1
    LangNames.Strings = (
      'CHINESE'
      'ENGLISH')
    Language = 'CHINESE'
    ExcludedProperties.Strings = (
      'Category'
      'SecondaryShortCuts'
      'HelpKeyword'
      'InitialDir'
      'HelpKeyword'
      'ActivePage'
      'ImeName'
      'DefaultExt'
      'FileName'
      'FieldName'
      'PickList'
      'DisplayFormat'
      'EditMask'
      'KeyList'
      'LookupDisplayFields'
      'DropDownSpecRow'
      'TableName'
      'DatabaseName'
      'IndexName'
      'MasterFields')
    Left = 132
    Top = 124
    TranslationData = {
      737443617074696F6E730D0A477269645461626C65566965775374796C655368
      65657444657645787072657373014465764578707265737301010D0A73744869
      6E74730D0A7374446973706C61794C6162656C730D0A7374466F6E74730D0A54
      46726D4D61696E01CBCECCE5015461686F6D61010D0A53746174757342617201
      CEA2C8EDD1C5BADA015461686F6D61010D0A73744D756C74694C696E65730D0A
      7374446C677343617074696F6E730D0A5761726E696E67015761726E696E6701
      010D0A4572726F72014572726F7201010D0A496E666F726D6174696F6E01496E
      666F726D6174696F6E01010D0A436F6E6669726D01436F6E6669726D01010D0A
      596573012659657301010D0A4E6F01264E6F01010D0A4F4B014F4B01010D0A43
      616E63656C0143616E63656C01010D0A41626F7274012641626F727401010D0A
      52657472790126526574727901010D0A49676E6F7265012649676E6F72650101
      0D0A416C6C0126416C6C01010D0A4E6F20546F20416C6C014E266F20746F2041
      6C6C01010D0A59657320546F20416C6C0159657320746F2026416C6C01010D0A
      48656C70012648656C7001010D0A7374537472696E67730D0A4944535F313101
      C3BBD3D0C5E4D6C3CAFDBEDDBFE2B5C4C1ACBDD3D7D6B7FBB4AE2CC7EBC5E4D6
      C3014E6F74205365742054686520436F6E6E656374696F6E20537472696E672C
      20506C65617365205365742021010D0A4944535F313201B2BBC4DCC1AABDD3B5
      BDCAFDBEDDBFE22CC7EBBCECB2E9210143616E277420436F6E6E656374205468
      652044617461426173652021010D0A4944535F313301C7EBCAE4C8EBB2D9D7F7
      D4B1C3FBB3C62101506C65617365204970757574205468652055736572204E61
      6D652021010D0A4944535F333201B2D9D7F7D4B15B0155736572204E616D6520
      5B010D0A4944535F3333015DB2BBB4E6D4DA2C28C7EBD7A2D2E2B4F3D0A1D0B4
      292CC7EBD6D8D0C2CAE4C8EB21015D204E6F7420457869737420284361736520
      53696E736974697665292C506C6561736520496E70757420416761696E202101
      0D0A4944535F333501B4EDCEF33AC4FACAE4C8EBB5C4C3DCC2EBB2BBD5FDC8B7
      2CC7EBD6D8D0C2CAE4C8EB2101496E76616C696420557365722050617373776F
      72642C506C6561736520496E70757420416761696E2021010D0A4944535F3434
      01B4EDCEF33A20B4F2BFAACAFDBEDDBFE2BBF2B5C7C2BCCAA7B0DC2101457272
      6F72204F70656E204461746142617365204F72205461626C652021010D0A4944
      535F343501B2BBC4DCC1ACBDD3B5BDB7FECEF1C6F7212CB3CCD0F2B2BBC4DCBC
      CCD0F8210143616E277420436F6E6E656374207468652044617461426173652C
      2050726F6772616D2057696C6C2042652041626F72742021010D0A4944535F34
      3601B2BBC4DCC1AABDD3B7FECEF1C6F72CC7EBBCECB2E9210143616E27742043
      6F6E6E656374207468652044617461426173652C506C6561736520436865636B
      2049742021010D0A4944535F343701B4EDCEF3C8E7CFC23A014572726F72203A
      010D0A73744F74686572537472696E67730D0A41444F432E436F6E6E65637469
      6F6E537472696E670150726F76696465723D53514C4F4C4544422E313B506173
      73776F72643D7A7465783838343832313B506572736973742053656375726974
      7920496E666F3D547275653B557365722049443D73613B496E697469616C2043
      6174616C6F673D5A5445583B4461746120536F757263653D3131352E3233392E
      3137322E3235343B5573652050726F63656475726520666F7220507265706172
      653D313B4175746F205472616E736C6174653D547275653B5061636B65742053
      697A653D343039363B576F726B73746174696F6E2049443D5047543B55736520
      456E6372797074696F6E20666F7220446174613D46616C73653B546167207769
      746820636F6C756D6E20636F6C6C6174696F6E207768656E20706F737369626C
      653D46616C736501010D0A41444F432E44656661756C74446174616261736501
      01010D0A41444F432E50726F76696465720153514C4F4C4544422E3101010D0A
      73744C6F63616C65730D0A43757272656E637920537472696E6701A3A401010D
      0A54686F7573616E6420536570617261746F72012C01010D0A446563696D616C
      20536570617261746F72012E01010D0A4461746520536570617261746F72012D
      01010D0A53686F7274204461746520466F726D61740179792D4D2D6401010D0A
      4C6F6E67204461746520466F726D6174017979797927C4EA274D27D4C2276427
      C8D52701010D0A54696D6520536570617261746F72013A01010D0A54696D6520
      414D20537472696E6701414D01010D0A54696D6520504D20537472696E670150
      4D01010D0A53686F72742054696D6520466F726D617401683A6D6D01010D0A4C
      6F6E672054696D6520466F726D617401683A6D6D3A737301010D0A53686F7274
      204D6F6E7468204E616D657301D2BBD4C22CB6FED4C22CC8FDD4C22CCBC4D4C2
      2CCEE5D4C22CC1F9D4C22CC6DFD4C22CB0CBD4C22CBEC5D4C22CCAAED4C22CCA
      AED2BBD4C22CCAAEB6FED4C201010D0A4C6F6E67204D6F6E7468204E616D6573
      01D2BBD4C22CB6FED4C22CC8FDD4C22CCBC4D4C22CCEE5D4C22CC1F9D4C22CC6
      DFD4C22CB0CBD4C22CBEC5D4C22CCAAED4C22CCAAED2BBD4C22CCAAEB6FED4C2
      01010D0A53686F727420446179204E616D657301D0C7C6DAC8D52CD0C7C6DAD2
      BB2CD0C7C6DAB6FE2CD0C7C6DAC8FD2CD0C7C6DACBC42CD0C7C6DACEE52CD0C7
      C6DAC1F901010D0A4C6F6E6720446179204E616D657301D0C7C6DAC8D52CD0C7
      C6DAD2BB2CD0C7C6DAB6FE2CD0C7C6DAC8FD2CD0C7C6DACBC42CD0C7C6DACEE5
      2CD0C7C6DAC1F901010D0A7374436F6C6C656374696F6E730D0A737443686172
      536574730D0A5446726D4D61696E014742323331325F4348415253455401414E
      53495F43484152534554010D0A5374617475734261720144454641554C545F43
      4841525345540144454641554C545F43484152534554010D0A}
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 40
    Top = 72
    PixelsPerInch = 96
    object styleSelected: TcxStyle
      AssignedValues = [svColor, svFont]
      Color = clBlue
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = [fsBold]
    end
    object styleNormal: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #23435#20307
      Font.Style = []
    end
    object StyleReadOnly: TcxStyle
      AssignedValues = [svColor]
      Color = clGradientActiveCaption
    end
  end
  object LookAndFeelController: TcxLookAndFeelController
    Kind = lfFlat
    NativeStyle = True
    Left = 128
    Top = 64
  end
  object ADOC2: TADOConnection
    CommandTimeout = 0
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=ztex884821;Persist Security Info=Tr' +
      'ue;User ID=sa;Initial Catalog=ZTEX;Data Source=115.239.172.254;U' +
      'se Procedure for Prepare=1;Auto Translate=True;Packet Size=4096;' +
      'Workstation ID=PGT;Use Encryption for Data=False;Tag with column' +
      ' collation when possible=False'
    ConnectionTimeout = 0
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    AfterConnect = ADOCAfterConnect
    OnInfoMessage = ADOCInfoMessage
    OnLogin = ADOCLogin
    Left = 248
    Top = 16
  end
end
