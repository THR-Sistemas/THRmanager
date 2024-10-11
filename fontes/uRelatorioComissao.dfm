object fRelatorioComissao: TfRelatorioComissao
  Left = 292
  Top = 164
  Width = 1097
  Height = 629
  Caption = '[F00039] - Relat'#243'rio de Comiss'#227'o'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 14
  object pnlBotoes: TAdvDockPanel
    Left = 0
    Top = 0
    Width = 1089
    Height = 118
    MinimumSize = 3
    LockHeight = False
    Persistence.Location = plRegistry
    Persistence.Enabled = False
    ToolBarStyler = fMain.AdvToolBarOfficeStyler1
    UseRunTimeHeight = False
    Version = '3.1.9.0'
    object AdvToolBar1: TAdvToolBar
      Left = 3
      Top = 1
      Width = 774
      Height = 103
      AllowFloating = True
      Caption = 'Untitled'
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWindowText
      CaptionFont.Height = -11
      CaptionFont.Name = 'MS Sans Serif'
      CaptionFont.Style = []
      CompactImageIndex = -1
      TextAutoOptionMenu = 'Add or Remove Buttons'
      TextOptionMenu = 'Options'
      ToolBarStyler = fMain.AdvToolBarOfficeStyler1
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object AdvToolBarContainer1: TAdvToolBarContainer
        Left = 2
        Top = 2
        Width = 758
        Height = 99
        Color.Color = clWhite
        Color.ColorTo = clBtnFace
        Color.Direction = gdHorizontal
        LineColor = clSilver
        Line3D = True
        object Label2: TLabel
          Left = 98
          Top = 29
          Width = 6
          Height = 14
          Caption = #224
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          Transparent = True
        end
        object Label3: TLabel
          Left = 10
          Top = 11
          Width = 43
          Height = 14
          Caption = 'Per'#237'odo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label1: TLabel
          Left = 199
          Top = 11
          Width = 39
          Height = 14
          Caption = 'Cliente'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label5: TLabel
          Left = 162
          Top = 51
          Width = 68
          Height = 14
          Caption = 'Colaborador'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object lbTipoLote: TLabel
          Left = 376
          Top = 51
          Width = 114
          Height = 14
          Cursor = crHandPoint
          Caption = 'Lotes N'#227'o Liberados'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 230
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
          OnDblClick = lbTipoLoteDblClick
        end
        object Label11: TLabel
          Left = 523
          Top = 11
          Width = 24
          Height = 14
          Caption = 'Filial'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label12: TLabel
          Left = 10
          Top = 51
          Width = 129
          Height = 14
          Caption = 'Tipo Comissionamento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object dtInicio: TJvDateEdit
          Left = 10
          Top = 25
          Width = 84
          Height = 22
          TabOrder = 0
          OnChange = dtInicioChange
        end
        object dtFim: TJvDateEdit
          Left = 108
          Top = 25
          Width = 84
          Height = 22
          TabOrder = 1
          OnChange = dtFimChange
        end
        object edtCliente: TEdit
          Left = 199
          Top = 25
          Width = 290
          Height = 22
          CharCase = ecUpperCase
          ReadOnly = True
          TabOrder = 2
          OnKeyDown = edtClienteKeyDown
        end
        object btPesquisaCliente: TAdvGlowButton
          Left = 491
          Top = 24
          Width = 25
          Height = 24
          Hint = 'Pesquisar Clientes'
          FocusType = ftHot
          NotesFont.Charset = DEFAULT_CHARSET
          NotesFont.Color = clWindowText
          NotesFont.Height = -11
          NotesFont.Name = 'Tahoma'
          NotesFont.Style = []
          Picture.Data = {
            424DF60600000000000036000000280000001800000018000000010018000000
            0000C0060000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641E
            C8641EC8641EC8641EC8641EC8641EC8641EC8641EC8641EC8641EC8641EC864
            1EC8641EC8641EC8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFC8641ED16D27D5712BD5712BD5712BD5712BD5712BD5712BD5712BD5712B
            D5712BD5712BD5712BD5712BD5712BD16D27C8641EFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFC8641EDE8A4FDF8648D5722CD5722CD5722CD5722CD5722CD5
            722CD5722CD5722CD5722CD5722CD5722CD5722CD5722CD5722CD16E28C8641E
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A64DF8749D6732DD6732DD673
            2DD6732DD6732DD6732DD6732DD6732DCB6822C8641ED6732DD6732DD6732DD6
            732DD6732DC8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A64E08749
            D7732DD7732DD7732DD7732DD7732DD7732DD7732DCC6822C8641EF2DAC8FFFF
            FFD7732DD7732DD7732DD7732DC8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8
            641EE89A64E08749D7742ED5722CCD6923C96620C96620CD6923CC6822C8641E
            F2DAC8FFFFFFF5DDCBD7742ED7742ED7742ED7742EC8641EFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFC8641EE89A64E0884AD5722CC9651FCE7436EDCCB5FAF0EAFA
            F0EAEDCCB5F3DDCEFFFFFFF5DDCCD8752FD8752FD8752FD8752FD8752FC8641E
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A64E1894BCE6A24D17E43FBF4
            EFFFFFFFFFFFFFFFFFFFFFFFFFFCF4F0F7E3D4DA7731DA7731DA7731DA7731DA
            7731DA7731C8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A64E2894B
            C9651FEECEB8FFFFFFF5D9C5DF8545DF8545F5D9C5FFFFFFF4D4BEDB7731DB77
            31DB7731DB7731DB7731DB7731C8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8
            641EE89A64E2894BC9651FFCF6F2FFFFFFE08648DC7832DC7832E08648FFFFFF
            FDF9F5DC7832DC7832DC7832DC7832DC7832DC7832C8641EFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFC8641EE89A64E38A4CCF6B25FCF6F2FFFFFFDF8545DC7832DC
            7832DF8545FFFFFFFDF9F5DD7A34DD7A34DD7A34DD7A34DD7A34DD7A34C8641E
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A64E38B4DDB7731EECDB6FFFF
            FFF6DECCE3955DE3955DF6DECCFFFFFFF5D5BFDE7B35DE7B35DE7B35DE7B35DE
            7B35DE7B35C8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EE89A64E48B4D
            DF7C36E28D52FCF5F0FFFFFFFFFFFFFFFFFFFFFFFFFDF6F1E49257DF7C36DF7C
            36DF7C36DF7C36DF7C36DF7C36C8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8
            641EE89A64E48B4DDF7C36DF7C36E28A4BF4D2BAFCF1EAFCF1EAF4D2BAE28A4B
            DF7C36DF7C36DF7C36DF7C36DF7C36DF7C36DF7C36C8641EFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFC8641EE89A64E48C4EE07D37E07D37E07D37E07D37E07D37E0
            7D37E07D37E07D37E07D37E07D37E07D37E07D37E07D37E07D37E07D37C8641E
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EDE8A4FE89A64E58C4EE58C4EE58C
            4EE58C4EE58C4EE58C4EE58C4EE58C4EE58C4EE58C4EE58C4EE58C4EE58C4EE5
            8C4ED97630C8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC8641EDE8A4F
            E89A64E89A64E89A64E89A64E89A64E89A64E89A64E89A64E89A64E89A64E89A
            64E89A64E89A64DE8A4FC8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFC8641EC8641EC8641EC8641EC8641EC8641EC8641EC8641EC8641E
            C8641EC8641EC8641EC8641EC8641EC8641EFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          TabOrder = 3
          OnClick = btPesquisaClienteClick
          Appearance.BorderColor = 13421257
          Appearance.BorderColorHot = 10079963
          Appearance.BorderColorDown = 4548219
          Appearance.BorderColorChecked = 4548219
          Appearance.Color = 15987697
          Appearance.ColorTo = 16119283
          Appearance.ColorChecked = 11918331
          Appearance.ColorCheckedTo = 7915518
          Appearance.ColorDisabled = 15921906
          Appearance.ColorDisabledTo = 15921906
          Appearance.ColorDown = 7778289
          Appearance.ColorDownTo = 4296947
          Appearance.ColorHot = 15465983
          Appearance.ColorHotTo = 11332863
          Appearance.ColorMirror = 15657703
          Appearance.ColorMirrorTo = 16316406
          Appearance.ColorMirrorHot = 5888767
          Appearance.ColorMirrorHotTo = 10807807
          Appearance.ColorMirrorDown = 946929
          Appearance.ColorMirrorDownTo = 5021693
          Appearance.ColorMirrorChecked = 10480637
          Appearance.ColorMirrorCheckedTo = 5682430
          Appearance.ColorMirrorDisabled = 11974326
          Appearance.ColorMirrorDisabledTo = 15921906
          Appearance.GradientHot = ggVertical
          Appearance.GradientMirrorHot = ggVertical
          Appearance.GradientDown = ggVertical
          Appearance.GradientMirrorDown = ggVertical
          Appearance.GradientChecked = ggVertical
        end
        object lcbColaborador: TJvDBLookupCombo
          Left = 162
          Top = 65
          Width = 206
          Height = 22
          DropDownWidth = 300
          FieldsDelimiter = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          LookupField = 'IDCRMCOLABORADOR'
          LookupDisplay = 'NOME'
          LookupSource = dmRelatorioComissao.dsColaborador2
          ParentFont = False
          TabOrder = 4
        end
        object lcbLote: TJvDBLookupCombo
          Left = 376
          Top = 65
          Width = 164
          Height = 22
          DropDownWidth = 500
          FieldsDelimiter = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          LookupField = 'IDCRMLOTECOMISSAO'
          LookupDisplay = 'DESCRICAO'
          LookupSource = dmRelatorioComissao.dsLote
          ParentFont = False
          TabOrder = 5
          OnChange = lcbLoteChange
        end
        object btInvalidaLote: TAdvGlowButton
          Left = 543
          Top = 64
          Width = 25
          Height = 24
          Hint = 'Pesquisar Clientes'
          FocusType = ftHot
          NotesFont.Charset = DEFAULT_CHARSET
          NotesFont.Color = clWindowText
          NotesFont.Height = -11
          NotesFont.Name = 'Tahoma'
          NotesFont.Style = []
          Picture.Data = {
            424D360300000000000036000000280000001000000010000000010018000000
            000000030000C40E0000C40E00000000000000000000CBCCD3787DB2676CAE68
            6BA76768A06769A06769A36769A5686BA7686CA9696DAB696EAE676EB17076AF
            B4B5C1FFFFFF5B66E28587FF8788FF8687FF8686FF8686FF8687FF8687FF8687
            FF8687FF8687FF8787FF8789FF888BFF5460E4B9BAC57173FF706EF16C6CF26D
            6DF36C6CF46D6DF46D6DF26D6DF26D6DF26D6CF36C6CF46D6DF36C6CF2716FF2
            6F72FF7378AF5A5BEF5353E65454E75050E84949DF4B4BE25353E95454E75353
            E84848E14646D94F4FE75454E85454E65557F8696FAE4142E23B3BDB3838DC3D
            3DCFFFFFFF5151B32F2FD43E3EE22B2BD47373D4FFFFFF3232BF3838DD3D3CDB
            3B3DED686DAD292AD72222D11B1BD0FFFFFFFFFFFFFFFFFF3C3CAA0909BF5C5C
            CAFFFFFFFFFFFFFFFFFF1515C72121D12224E2666AAA1819CE1010C70909C64A
            4AC3FFFFFFFFFFFFFFFFFF5E5EA6FFFFFFFFFFFFFFFFFF4242C30606C21010C5
            1013D76468A91415C20B0BBB0A0ABB0000BA4343BCFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF3737B90000B50C0CBC0B0BB90C0DCB6366A71012B90707AE0707AF06
            05B10000A56D6DB2FFFFFFFFFFFFFFFFFF4C4E9A0000A00808B30707AF0707AD
            0709BF6265A50C0DAE0302A20303A40000984A4AABFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF2C2D8E00009A0302A50302A10404B36264A30A0EB10105A60000A251
            52B0FFFFFFFFFFFFFFFFFF6263AFFFFFFFFFFFFFFFFFFF3132910000A10104A5
            0206B66164A30913BF0004B20000AEFFFFFFFFFFFFFFFFFF3032B10000AA3C3F
            B8FFFFFFFFFFFFFFFFFF0000AE0005B20007C26163A3525FDD2430C81825C62A
            34C8FFFFFF525AC70B17BF1B28C90F1BC55962C7FFFFFF1926BF1624C71826C5
            2938D9686BA68F9CF28691E7838FE77E89E6737FE27582E47C88E57B87E57884
            E46F7BE46C79E3707DE4717EE3717EE2727FF16B6DA99FAAFEACB2EBA2AAECA1
            A9EBA0A9EC9EA7EA9DA5EB9BA4EB99A2EA97A1EA96A0EA949EE9929CE99AA4EA
            8791FA8384AC747FCFB5BEFCC0C8FCBCC3FCBBC2FCBAC0FCB8BFFBB7BDFBB5BB
            FAB4BBFAB3B9F9B1B7F8B2B9F9A7AEFC6669C3DBDBE1}
          TabOrder = 6
          OnClick = btInvalidaLoteClick
          Appearance.BorderColor = 13421257
          Appearance.BorderColorHot = 10079963
          Appearance.BorderColorDown = 4548219
          Appearance.BorderColorChecked = 4548219
          Appearance.Color = 15987697
          Appearance.ColorTo = 16119283
          Appearance.ColorChecked = 11918331
          Appearance.ColorCheckedTo = 7915518
          Appearance.ColorDisabled = 15921906
          Appearance.ColorDisabledTo = 15921906
          Appearance.ColorDown = 7778289
          Appearance.ColorDownTo = 4296947
          Appearance.ColorHot = 15465983
          Appearance.ColorHotTo = 11332863
          Appearance.ColorMirror = 15657703
          Appearance.ColorMirrorTo = 16316406
          Appearance.ColorMirrorHot = 5888767
          Appearance.ColorMirrorHotTo = 10807807
          Appearance.ColorMirrorDown = 946929
          Appearance.ColorMirrorDownTo = 5021693
          Appearance.ColorMirrorChecked = 10480637
          Appearance.ColorMirrorCheckedTo = 5682430
          Appearance.ColorMirrorDisabled = 11974326
          Appearance.ColorMirrorDisabledTo = 15921906
          Appearance.GradientHot = ggVertical
          Appearance.GradientMirrorHot = ggVertical
          Appearance.GradientDown = ggVertical
          Appearance.GradientMirrorDown = ggVertical
          Appearance.GradientChecked = ggVertical
        end
        object lcbFilial: TJvDBLookupCombo
          Left = 523
          Top = 25
          Width = 222
          Height = 22
          DropDownWidth = 500
          FieldsDelimiter = '|'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          LookupField = 'IDCRMFILIAL'
          LookupDisplay = 'NOME'
          LookupSource = dmRelatorioComissao.dsFilial
          ParentFont = False
          TabOrder = 7
          OnChange = lcbFilialChange
        end
        object cbTipoComissao: TComboBox
          Left = 10
          Top = 65
          Width = 143
          Height = 22
          Style = csDropDownList
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ItemHeight = 14
          ItemIndex = 1
          ParentFont = False
          TabOrder = 8
          Text = 'QUINZENAL'
          Items.Strings = (
            'MENSAL'
            'QUINZENAL')
        end
        object btPesquisar: TAdvGlowButton
          Left = 575
          Top = 64
          Width = 84
          Height = 24
          Caption = 'Pesquisar'
          FocusType = ftHot
          NotesFont.Charset = DEFAULT_CHARSET
          NotesFont.Color = clWindowText
          NotesFont.Height = -11
          NotesFont.Name = 'Tahoma'
          NotesFont.Style = []
          Picture.Data = {
            424D360300000000000036000000280000001000000010000000010018000000
            000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFC8C1D2C7BCD0C7BFA47F
            5AAD7135AD7135AD7135AD7135AD7135A6815DFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFE7D3BEEDD8B8F6DFB4FEEEC8B07437FDBC28FCB81DFCB81DFDC033B07437
            DBC0A5FFFFFFFFFFFFFFFFFFFFFFFFE0C5A6FCE2A8FBDD9EFCDEA0FDECC9B579
            3BF8B62AF6AC14F8BA35B5793BCEA77FFFFFFFFFFFFFFFFFFFFFFFFFD8B690F8
            D795F6D087F1CE8DE1C096EEDFCFB97D3EF1B339F3B943EEA824F1B339C2894C
            FFFFFFFFFFFFFFFFFFE7D0B8DEB37AEFC275ECC27DD4AC82EFE0D1FFFFFFBF83
            43F0BD5CBF8343ECB148E8A83BD29A4ADDBD9BFFFFFFFFFFFFD7AE81E5B872E8
            B66AD8A76BEAD4BCFFFFFFFFFFFFC58947C58947D5A97AD09750E3A84EE1AB58
            CF9F69FFFFFFFFFFFFCE9555E8B86EE6B46ACE9555FFFFFFFFFFFFFFFFFFD7AA
            78E7CCAEFFFFFFCB8F4CE5B061E7B466CB8F4CFFFFFFFFFFFFD19551E9B86FE6
            B46CD19551FFFFFFEACFB1DDB07DFFFFFFFFFFFFFFFFFFD39A5AE7B874EABC77
            D39A5AFFFFFFFFFFFFDEAE74E9B972E8B570DFA961E2B683D79B55D79B55FFFF
            FFFFFFFFF1DBC1E4B679ECC187ECC488E4BA8AFFFFFFFFFFFFEDCDA7E7B36BED
            BC76F1C67EDDA159F7D38ADDA159FFFFFFF7E8D7E8C091F3D39FF2D09EEDC792
            F2DBC0FFFFFFFFFFFFFFFFFFE6AF6BF7CE84F2C27AF9D48AF7CE84E2A65DF8E9
            D6F2D5ACF8DFB3F9DEB6FBE6BCEFCDA2FFFFFFFFFFFFFFFFFFFFFFFFEFC898E7
            AB61FDD88EF9CC82FCD58AE7AB61FEF4E1FDEBCCFDEACAFEEECFF5DBB9FFFFFF
            FFFFFFFFFFFFFFFFFFF6DBB9EAAE64FFE094FED98DFED98DFFDD91EAAE64FFF6
            E3FDEED4FAE9CEF9E6CDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2C58CEDB166ED
            B166EDB166EDB166EDB166F2C58CFCF3E7FCF1E3FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          TabOrder = 9
          OnClick = btPesquisarClick
          Appearance.BorderColor = 13421257
          Appearance.BorderColorHot = 10079963
          Appearance.BorderColorDown = 4548219
          Appearance.BorderColorChecked = 4548219
          Appearance.Color = 15987697
          Appearance.ColorTo = 16119283
          Appearance.ColorChecked = 11918331
          Appearance.ColorCheckedTo = 7915518
          Appearance.ColorDisabled = 15921906
          Appearance.ColorDisabledTo = 15921906
          Appearance.ColorDown = 7778289
          Appearance.ColorDownTo = 4296947
          Appearance.ColorHot = 15465983
          Appearance.ColorHotTo = 11332863
          Appearance.ColorMirror = 15657703
          Appearance.ColorMirrorTo = 16316406
          Appearance.ColorMirrorHot = 5888767
          Appearance.ColorMirrorHotTo = 10807807
          Appearance.ColorMirrorDown = 946929
          Appearance.ColorMirrorDownTo = 5021693
          Appearance.ColorMirrorChecked = 10480637
          Appearance.ColorMirrorCheckedTo = 5682430
          Appearance.ColorMirrorDisabled = 11974326
          Appearance.ColorMirrorDisabledTo = 15921906
          Appearance.GradientHot = ggVertical
          Appearance.GradientMirrorHot = ggVertical
          Appearance.GradientDown = ggVertical
          Appearance.GradientMirrorDown = ggVertical
          Appearance.GradientChecked = ggVertical
        end
        object btComissoes: TAdvGlowButton
          Left = 665
          Top = 64
          Width = 84
          Height = 24
          Caption = 'Comiss'#245'es'
          FocusType = ftHot
          NotesFont.Charset = DEFAULT_CHARSET
          NotesFont.Color = clWindowText
          NotesFont.Height = -11
          NotesFont.Name = 'Tahoma'
          NotesFont.Style = []
          Picture.Data = {
            424D360300000000000036000000280000001000000010000000010018000000
            000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFF83947548683049683149683149683148673047662F46662D4766
            2D47662F486730496831496831496831486830839475486730709C524A71314B
            72324A7132517B36629741849E77849E7769974E527B364A71324B72324A7131
            709C5248673047662F779F5B658F4465904568934880B65ACBE8B61E3D25203F
            2799B98781B85B689348659045658F44779F5B47662F46652E7FA36643692C44
            692E537E375A893A1F3E1C3B5B32314B2E3850375D8C3D537E3744692E43692C
            7FA36646652E45652D89A9725E883E60894173A55179AE53C7E2B0A4BF96607E
            5B25442A76A95374A6526089415E883E89A97245652D44652C92B07D40652742
            662A507B34517D351B331F40583A68825B789B60558236507B3442662A406527
            92B07D44652C44642C9CB68958833A5B853E6D9B4A70A04E2E4E2F526F516783
            6450764273A64F6C9A495B853E58833A9CB68944642C43642BA5BC953A5E213E
            6126456A2B4F7B33527F33152D1A142C1A41672B4F7A32456A2B3E61263A5E21
            A5BC9543642B42632AAEC29E4C772E4F79324F793261913D64953E65973F6597
            3F64963E61913D4F79324F79324C772EAEC29E42632A44642BBBCCAEB8C9ABB9
            CAADB9C9ADB9CBADC1D6B2C1D6B2C1D6B2C1D6B2B9CBADB9C9ADB9CAADB8C9AB
            BBCCAE44642B80976F44642B4262294262294162294162294161284161284161
            2841612841622941622942622942622944642B80976FFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          TabOrder = 10
          OnClick = btComissoesClick
          Appearance.BorderColor = 13421257
          Appearance.BorderColorHot = 10079963
          Appearance.BorderColorDown = 4548219
          Appearance.BorderColorChecked = 4548219
          Appearance.Color = 15987697
          Appearance.ColorTo = 16119283
          Appearance.ColorChecked = 11918331
          Appearance.ColorCheckedTo = 7915518
          Appearance.ColorDisabled = 15921906
          Appearance.ColorDisabledTo = 15921906
          Appearance.ColorDown = 7778289
          Appearance.ColorDownTo = 4296947
          Appearance.ColorHot = 15465983
          Appearance.ColorHotTo = 11332863
          Appearance.ColorMirror = 15657703
          Appearance.ColorMirrorTo = 16316406
          Appearance.ColorMirrorHot = 5888767
          Appearance.ColorMirrorHotTo = 10807807
          Appearance.ColorMirrorDown = 946929
          Appearance.ColorMirrorDownTo = 5021693
          Appearance.ColorMirrorChecked = 10480637
          Appearance.ColorMirrorCheckedTo = 5682430
          Appearance.ColorMirrorDisabled = 11974326
          Appearance.ColorMirrorDisabledTo = 15921906
          Appearance.GradientHot = ggVertical
          Appearance.GradientMirrorHot = ggVertical
          Appearance.GradientDown = ggVertical
          Appearance.GradientMirrorDown = ggVertical
          Appearance.GradientChecked = ggVertical
        end
      end
    end
  end
  object pnlBotoesInferior: TPanel
    Left = 0
    Top = 555
    Width = 1089
    Height = 40
    Align = alBottom
    TabOrder = 1
    object btRelatorio: TAdvGlowButton
      Left = 12
      Top = 9
      Width = 134
      Height = 24
      Caption = 'Relat'#243'rio Anal'#237'tico'
      FocusType = ftHot
      NotesFont.Charset = DEFAULT_CHARSET
      NotesFont.Color = clWindowText
      NotesFont.Height = -11
      NotesFont.Name = 'Tahoma'
      NotesFont.Style = []
      Picture.Data = {
        424D360300000000000036000000280000001000000010000000010018000000
        000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF9A9A9A9999999898989797979696969595959494
        94949494939393929292919191919191FFFFFFFFFFFFFFFFFFFFFFFF9C9C9CDD
        DDDDDBDBDBD9D9D9D8D8D8D6D6D6D4D4D4D2D2D2D1D1D1CFCFCFCDCDCD919191
        FFFFFFFFFFFFFFFFFF6969697D7D7DC8C8C8C6C6C6C5C5C5C3C3C3C2C2C2C0C0
        C0BFBFBFBDBDBDBCBCBCBBBBBB777777656565FFFFFF6A6A6AA0A0A07E7E7E7D
        7D7D7C7C7C7C7C7C7C7C7C7B7B7B7A7A7A7A7A7A797979787878787878787878
        9393936565656A6A6AA1A1A1A1A1A19F9F9F9F9F9F9D9D9D9C9C9C9B9B9B9A9A
        9A9999999898989797979696969595959494946565656B6B6BB8B8B8B6B6B6B5
        B5B5B4B4B4B2B2B2B1B1B1AFAFAFAEAEAEADADADABABABAAAAAAA9A9A9A8A8A8
        A6A6A66565656C6C6CD6D6D6D4D4D4D2D2D2D1D1D1CFCFCFCDCDCDCCCCCCCACA
        CAC8C8C8C6C6C67B7B7BC3C3C37A7A7AC0C0C06666666C6C6CD8D8D8D7D7D7D5
        D5D5D3D3D3D2D2D2D0D0D0CECECECDCDCDCBCBCBC9C9C9C7C7C7C6C6C6C4C4C4
        C2C2C26767676C6C6CDADADA8383838282828181818181818181818080807F7F
        7F7F7F7F7E7E7E7D7D7D7C7C7C7C7C7CC5C5C5676767FFFFFF6C6C6CBDBDBDA7
        A7A7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9E9E9EAFAFAF
        686868FFFFFFFFFFFFFFFFFFBFBFBFA8A8A8FFFFFFF5F5F5F2F2F2F0F0F0EFEF
        EFEDEDEDEBEBEBFFFFFF9F9F9FB2B2B2FFFFFFFFFFFFFFFFFFFFFFFFC0C0C0AA
        AAAAFFFFFFF7F7F7F5F5F5F3F3F3F2F2F2F0F0F0EEEEEEFFFFFFA1A1A1B4B4B4
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFABABABFFFFFFF9F9F9F7F7F7F6F6F6F5F5
        F5F2F2F2F0F0F0FFFFFFA3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAC
        ACACFFFFFFFCFCFCFAFAFAF9F9F9F7F7F7F5F5F5F3F3F3FFFFFFA4A4A4FFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFADADADACACACABABABABABABABABABA9A9
        A9A8A8A8A8A8A8A7A7A7A6A6A6FFFFFFFFFFFFFFFFFF}
      TabOrder = 0
      OnClick = btRelatorioClick
      Appearance.BorderColor = 14727579
      Appearance.BorderColorHot = 10079963
      Appearance.BorderColorDown = 4548219
      Appearance.BorderColorChecked = 4548219
      Appearance.Color = 15653832
      Appearance.ColorTo = 16178633
      Appearance.ColorChecked = 11918331
      Appearance.ColorCheckedTo = 7915518
      Appearance.ColorDisabled = 15921906
      Appearance.ColorDisabledTo = 15921906
      Appearance.ColorDown = 7778289
      Appearance.ColorDownTo = 4296947
      Appearance.ColorHot = 15465983
      Appearance.ColorHotTo = 11332863
      Appearance.ColorMirror = 15586496
      Appearance.ColorMirrorTo = 16245200
      Appearance.ColorMirrorHot = 5888767
      Appearance.ColorMirrorHotTo = 10807807
      Appearance.ColorMirrorDown = 946929
      Appearance.ColorMirrorDownTo = 5021693
      Appearance.ColorMirrorChecked = 10480637
      Appearance.ColorMirrorCheckedTo = 5682430
      Appearance.ColorMirrorDisabled = 11974326
      Appearance.ColorMirrorDisabledTo = 15921906
      Appearance.GradientHot = ggVertical
      Appearance.GradientMirrorHot = ggVertical
      Appearance.GradientDown = ggVertical
      Appearance.GradientMirrorDown = ggVertical
      Appearance.GradientChecked = ggVertical
    end
    object btEnviaEmailSupervisor: TAdvGlowButton
      Left = 564
      Top = 9
      Width = 170
      Height = 24
      Caption = 'Enviar Email Supervisor'
      FocusType = ftHot
      NotesFont.Charset = DEFAULT_CHARSET
      NotesFont.Color = clWindowText
      NotesFont.Height = -11
      NotesFont.Name = 'Tahoma'
      NotesFont.Style = []
      Picture.Data = {
        424D360300000000000036000000280000001000000010000000010018000000
        000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFF0D850D58BC58FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0099000D850D60BF60
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0D850D0D85
        0D0D850D0D850D0D850D88D28A0D850D8FD28FFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF009900AAE1AD5CC56355C15B4EBD533CB6414DBB50
        0D850D9FD99FD4A77EC0936DBF926CBF926CBF926CBF926CBF926C009900A8E1
        AD52C25A4ABE5142BA483AB64037B43C55BE580D850DEBBE92F0DBCDF9DDC1F0
        DCCEF9DDC1F0DCCEF9DDC1009900B1E5B697DB9C97DB9C97DB9C97DB9C5AC25F
        0099009FD99FEBBE92FBEEE1FDEEDFFEF3E8FEF4E9FEF4E9F6E4D20099000D9E
        0D0D9E0D0D9E0D00990097DB9C0099009FD99FFFFFFFEBBE92E9CEB2F0DDC8FE
        F6EEFFF6ECEED7BFE1C19FE1C19FEED7BFFFF6ECFEF6EE009900009900489629
        FFFFFFFFFFFFEBBE92FFF2E3EDD0B2E6C9ACE8CDB2EAD2B9FDF5EEFDF6EEEAD2
        B9E8CDB2E6C9AC0099005FBB56BF926CFFFFFFFFFFFFEBBE92FFF2E3F6DFC6E2
        C09BF0DDC9FFF4E9FFF3E6FFF4EAFFF7EFF0DDC9E2BF9AF5DDC2FEF0E1BF926C
        FFFFFFFFFFFFEBBE92F5E2CDE1BF9BF7E7D6FFF0E1FFF1E4FFF4E9FFF5EBFFF6
        ECFFF5ECF7E7D8DFBC96F3DEC8BF926CFFFFFFFFFFFFEBBE92E8CEB3FBECDCFF
        ECD9FFF0E1FFF3E7FFF5EAFFF5ECFFF6EDFFF6EDFFF5EBFAEDDFE6C9ACBF926C
        FFFFFFFFFFFFEBBE92F6EDEAFFE8D1F6EBE5FFEEDDF6EFEEFFF1E2F6F0F0FFF1
        E3F6F0F0FFF1E3F6EFEFFFF1E2C49770FFFFFFFFFFFFEBBE92EBBE92EBBE92EB
        BE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92E8BB90
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      TabOrder = 2
      Visible = False
      OnClick = btEnviaEmailSupervisorClick
      Appearance.BorderColor = 14727579
      Appearance.BorderColorHot = 10079963
      Appearance.BorderColorDown = 4548219
      Appearance.BorderColorChecked = 4548219
      Appearance.Color = 15653832
      Appearance.ColorTo = 16178633
      Appearance.ColorChecked = 11918331
      Appearance.ColorCheckedTo = 7915518
      Appearance.ColorDisabled = 15921906
      Appearance.ColorDisabledTo = 15921906
      Appearance.ColorDown = 7778289
      Appearance.ColorDownTo = 4296947
      Appearance.ColorHot = 15465983
      Appearance.ColorHotTo = 11332863
      Appearance.ColorMirror = 15586496
      Appearance.ColorMirrorTo = 16245200
      Appearance.ColorMirrorHot = 5888767
      Appearance.ColorMirrorHotTo = 10807807
      Appearance.ColorMirrorDown = 946929
      Appearance.ColorMirrorDownTo = 5021693
      Appearance.ColorMirrorChecked = 10480637
      Appearance.ColorMirrorCheckedTo = 5682430
      Appearance.ColorMirrorDisabled = 11974326
      Appearance.ColorMirrorDisabledTo = 15921906
      Appearance.GradientHot = ggVertical
      Appearance.GradientMirrorHot = ggVertical
      Appearance.GradientDown = ggVertical
      Appearance.GradientMirrorDown = ggVertical
      Appearance.GradientChecked = ggVertical
      Enabled = False
    end
    object btEnviaEmailColaborador: TAdvGlowButton
      Left = 742
      Top = 9
      Width = 200
      Height = 24
      Caption = 'Enviar Comiss'#245'es Colaboradores'
      FocusType = ftHot
      NotesFont.Charset = DEFAULT_CHARSET
      NotesFont.Color = clWindowText
      NotesFont.Height = -11
      NotesFont.Name = 'Tahoma'
      NotesFont.Style = []
      Picture.Data = {
        424D360300000000000036000000280000001000000010000000010018000000
        000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFF0D850D58BC58FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0099000D850D60BF60
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0D850D0D85
        0D0D850D0D850D0D850D88D28A0D850D8FD28FFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF009900AAE1AD5CC56355C15B4EBD533CB6414DBB50
        0D850D9FD99FD4A77EC0936DBF926CBF926CBF926CBF926CBF926C009900A8E1
        AD52C25A4ABE5142BA483AB64037B43C55BE580D850DEBBE92F0DBCDF9DDC1F0
        DCCEF9DDC1F0DCCEF9DDC1009900B1E5B697DB9C97DB9C97DB9C97DB9C5AC25F
        0099009FD99FEBBE92FBEEE1FDEEDFFEF3E8FEF4E9FEF4E9F6E4D20099000D9E
        0D0D9E0D0D9E0D00990097DB9C0099009FD99FFFFFFFEBBE92E9CEB2F0DDC8FE
        F6EEFFF6ECEED7BFE1C19FE1C19FEED7BFFFF6ECFEF6EE009900009900489629
        FFFFFFFFFFFFEBBE92FFF2E3EDD0B2E6C9ACE8CDB2EAD2B9FDF5EEFDF6EEEAD2
        B9E8CDB2E6C9AC0099005FBB56BF926CFFFFFFFFFFFFEBBE92FFF2E3F6DFC6E2
        C09BF0DDC9FFF4E9FFF3E6FFF4EAFFF7EFF0DDC9E2BF9AF5DDC2FEF0E1BF926C
        FFFFFFFFFFFFEBBE92F5E2CDE1BF9BF7E7D6FFF0E1FFF1E4FFF4E9FFF5EBFFF6
        ECFFF5ECF7E7D8DFBC96F3DEC8BF926CFFFFFFFFFFFFEBBE92E8CEB3FBECDCFF
        ECD9FFF0E1FFF3E7FFF5EAFFF5ECFFF6EDFFF6EDFFF5EBFAEDDFE6C9ACBF926C
        FFFFFFFFFFFFEBBE92F6EDEAFFE8D1F6EBE5FFEEDDF6EFEEFFF1E2F6F0F0FFF1
        E3F6F0F0FFF1E3F6EFEFFFF1E2C49770FFFFFFFFFFFFEBBE92EBBE92EBBE92EB
        BE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92E8BB90
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      TabOrder = 3
      Visible = False
      OnClick = btEnviaEmailColaboradorClick
      Appearance.BorderColor = 14727579
      Appearance.BorderColorHot = 10079963
      Appearance.BorderColorDown = 4548219
      Appearance.BorderColorChecked = 4548219
      Appearance.Color = 15653832
      Appearance.ColorTo = 16178633
      Appearance.ColorChecked = 11918331
      Appearance.ColorCheckedTo = 7915518
      Appearance.ColorDisabled = 15921906
      Appearance.ColorDisabledTo = 15921906
      Appearance.ColorDown = 7778289
      Appearance.ColorDownTo = 4296947
      Appearance.ColorHot = 15465983
      Appearance.ColorHotTo = 11332863
      Appearance.ColorMirror = 15586496
      Appearance.ColorMirrorTo = 16245200
      Appearance.ColorMirrorHot = 5888767
      Appearance.ColorMirrorHotTo = 10807807
      Appearance.ColorMirrorDown = 946929
      Appearance.ColorMirrorDownTo = 5021693
      Appearance.ColorMirrorChecked = 10480637
      Appearance.ColorMirrorCheckedTo = 5682430
      Appearance.ColorMirrorDisabled = 11974326
      Appearance.ColorMirrorDisabledTo = 15921906
      Appearance.GradientHot = ggVertical
      Appearance.GradientMirrorHot = ggVertical
      Appearance.GradientDown = ggVertical
      Appearance.GradientMirrorDown = ggVertical
      Appearance.GradientChecked = ggVertical
      Enabled = False
    end
    object btRelatorioSintetico: TAdvGlowButton
      Left = 154
      Top = 9
      Width = 132
      Height = 24
      Caption = 'Relat'#243'rio Sint'#233'tico'
      FocusType = ftHot
      NotesFont.Charset = DEFAULT_CHARSET
      NotesFont.Color = clWindowText
      NotesFont.Height = -11
      NotesFont.Name = 'Tahoma'
      NotesFont.Style = []
      Picture.Data = {
        424D360300000000000036000000280000001000000010000000010018000000
        000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF9A9A9A9999999898989797979696969595959494
        94949494939393929292919191919191FFFFFFFFFFFFFFFFFFFFFFFF9C9C9CDD
        DDDDDBDBDBD9D9D9D8D8D8D6D6D6D4D4D4D2D2D2D1D1D1CFCFCFCDCDCD919191
        FFFFFFFFFFFFFFFFFF6969697D7D7DC8C8C8C6C6C6C5C5C5C3C3C3C2C2C2C0C0
        C0BFBFBFBDBDBDBCBCBCBBBBBB777777656565FFFFFF6A6A6AA0A0A07E7E7E7D
        7D7D7C7C7C7C7C7C7C7C7C7B7B7B7A7A7A7A7A7A797979787878787878787878
        9393936565656A6A6AA1A1A1A1A1A19F9F9F9F9F9F9D9D9D9C9C9C9B9B9B9A9A
        9A9999999898989797979696969595959494946565656B6B6BB8B8B8B6B6B6B5
        B5B5B4B4B4B2B2B2B1B1B1AFAFAFAEAEAEADADADABABABAAAAAAA9A9A9A8A8A8
        A6A6A66565656C6C6CD6D6D6D4D4D4D2D2D2D1D1D1CFCFCFCDCDCDCCCCCCCACA
        CAC8C8C8C6C6C67B7B7BC3C3C37A7A7AC0C0C06666666C6C6CD8D8D8D7D7D7D5
        D5D5D3D3D3D2D2D2D0D0D0CECECECDCDCDCBCBCBC9C9C9C7C7C7C6C6C6C4C4C4
        C2C2C26767676C6C6CDADADA8383838282828181818181818181818080807F7F
        7F7F7F7F7E7E7E7D7D7D7C7C7C7C7C7CC5C5C5676767FFFFFF6C6C6CBDBDBDA7
        A7A7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9E9E9EAFAFAF
        686868FFFFFFFFFFFFFFFFFFBFBFBFA8A8A8FFFFFFF5F5F5F2F2F2F0F0F0EFEF
        EFEDEDEDEBEBEBFFFFFF9F9F9FB2B2B2FFFFFFFFFFFFFFFFFFFFFFFFC0C0C0AA
        AAAAFFFFFFF7F7F7F5F5F5F3F3F3F2F2F2F0F0F0EEEEEEFFFFFFA1A1A1B4B4B4
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFABABABFFFFFFF9F9F9F7F7F7F6F6F6F5F5
        F5F2F2F2F0F0F0FFFFFFA3A3A3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAC
        ACACFFFFFFFCFCFCFAFAFAF9F9F9F7F7F7F5F5F5F3F3F3FFFFFFA4A4A4FFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFADADADACACACABABABABABABABABABA9A9
        A9A8A8A8A8A8A8A7A7A7A6A6A6FFFFFFFFFFFFFFFFFF}
      TabOrder = 1
      OnClick = btRelatorioSinteticoClick
      Appearance.BorderColor = 14727579
      Appearance.BorderColorHot = 10079963
      Appearance.BorderColorDown = 4548219
      Appearance.BorderColorChecked = 4548219
      Appearance.Color = 15653832
      Appearance.ColorTo = 16178633
      Appearance.ColorChecked = 11918331
      Appearance.ColorCheckedTo = 7915518
      Appearance.ColorDisabled = 15921906
      Appearance.ColorDisabledTo = 15921906
      Appearance.ColorDown = 7778289
      Appearance.ColorDownTo = 4296947
      Appearance.ColorHot = 15465983
      Appearance.ColorHotTo = 11332863
      Appearance.ColorMirror = 15586496
      Appearance.ColorMirrorTo = 16245200
      Appearance.ColorMirrorHot = 5888767
      Appearance.ColorMirrorHotTo = 10807807
      Appearance.ColorMirrorDown = 946929
      Appearance.ColorMirrorDownTo = 5021693
      Appearance.ColorMirrorChecked = 10480637
      Appearance.ColorMirrorCheckedTo = 5682430
      Appearance.ColorMirrorDisabled = 11974326
      Appearance.ColorMirrorDisabledTo = 15921906
      Appearance.GradientHot = ggVertical
      Appearance.GradientMirrorHot = ggVertical
      Appearance.GradientDown = ggVertical
      Appearance.GradientMirrorDown = ggVertical
      Appearance.GradientChecked = ggVertical
    end
    object btGerarComissao: TAdvGlowButton
      Left = 425
      Top = 9
      Width = 132
      Height = 24
      Caption = 'Gerar Comiss'#245'es'
      FocusType = ftHot
      NotesFont.Charset = DEFAULT_CHARSET
      NotesFont.Color = clWindowText
      NotesFont.Height = -11
      NotesFont.Name = 'Tahoma'
      NotesFont.Style = []
      Picture.Data = {
        424D360300000000000036000000280000001000000010000000010018000000
        000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FF57AE65FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3FA15155AC62FFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FF3FA1513C8B4455AC62FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3FA15157A46143914B55AC62FFFFFF
        FFFFFFFFFFFF3FA1513FA1513FA1513FA1513FA1513FA1513FA1513FA1513FA1
        513FA1516BB97A76C38541924B55AC62FFFFFFFFFFFF41A65575C8866EC27E6C
        C07C6ABE7A68BC7867B97665B87463B67262B6725EBC734CB26468BC7842924B
        55AC62FFFFFF44AA589CE6A97EDA8D78D68874D4846FD0806BCD7C67C97861C4
        7459BE6D46B35C3EAE5553B86871C28144924C55AC6246AE5B9DE8A982E08F7E
        DE8B7BDC8877D98572D6816ED37D69CF7963CB745AC46D56C0685DC26F85D595
        4D9E5855AC6245AF5CAAECB79DE9AA9CE8A99CE8A99BE8A99AE7A899E6A798E6
        A591E3A07EDB8C76D78589DC9851A55D96C69CFFFFFF45B05D46AF5C46AE5C45
        AC5A44AA5943A85743A65542A35341A15148A5588DDB9A9AE5A755AC6297C89E
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FF3FA15174C28357AE6598CBA1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3FA1513FA05099CDA2FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FF3FA15198CEA2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF57AE65FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      TabOrder = 4
      Visible = False
      OnClick = btGerarComissaoClick
      Appearance.BorderColor = 14727579
      Appearance.BorderColorHot = 10079963
      Appearance.BorderColorDown = 4548219
      Appearance.BorderColorChecked = 4548219
      Appearance.Color = 15653832
      Appearance.ColorTo = 16178633
      Appearance.ColorChecked = 11918331
      Appearance.ColorCheckedTo = 7915518
      Appearance.ColorDisabled = 15921906
      Appearance.ColorDisabledTo = 15921906
      Appearance.ColorDown = 7778289
      Appearance.ColorDownTo = 4296947
      Appearance.ColorHot = 15465983
      Appearance.ColorHotTo = 11332863
      Appearance.ColorMirror = 15586496
      Appearance.ColorMirrorTo = 16245200
      Appearance.ColorMirrorHot = 5888767
      Appearance.ColorMirrorHotTo = 10807807
      Appearance.ColorMirrorDown = 946929
      Appearance.ColorMirrorDownTo = 5021693
      Appearance.ColorMirrorChecked = 10480637
      Appearance.ColorMirrorCheckedTo = 5682430
      Appearance.ColorMirrorDisabled = 11974326
      Appearance.ColorMirrorDisabledTo = 15921906
      Appearance.GradientHot = ggVertical
      Appearance.GradientMirrorHot = ggVertical
      Appearance.GradientDown = ggVertical
      Appearance.GradientMirrorDown = ggVertical
      Appearance.GradientChecked = ggVertical
      Enabled = False
    end
    object btRelatorioGeral: TAdvGlowButton
      Left = 293
      Top = 9
      Width = 124
      Height = 24
      Hint = 'Enviar Email Todos'
      Caption = 'Relat'#243'rio Geral'
      FocusType = ftHot
      NotesFont.Charset = DEFAULT_CHARSET
      NotesFont.Color = clWindowText
      NotesFont.Height = -11
      NotesFont.Name = 'Tahoma'
      NotesFont.Style = []
      Picture.Data = {
        424D360300000000000036000000280000001000000010000000010018000000
        000000030000C40E0000C40E00000000000000000000FFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFF0D850D58BC58FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0099000D850D60BF60
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0D850D0D85
        0D0D850D0D850D0D850D88D28A0D850D8FD28FFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFF009900AAE1AD5CC56355C15B4EBD533CB6414DBB50
        0D850D9FD99FD4A77EC0936DBF926CBF926CBF926CBF926CBF926C009900A8E1
        AD52C25A4ABE5142BA483AB64037B43C55BE580D850DEBBE92F0DBCDF9DDC1F0
        DCCEF9DDC1F0DCCEF9DDC1009900B1E5B697DB9C97DB9C97DB9C97DB9C5AC25F
        0099009FD99FEBBE92FBEEE1FDEEDFFEF3E8FEF4E9FEF4E9F6E4D20099000D9E
        0D0D9E0D0D9E0D00990097DB9C0099009FD99FFFFFFFEBBE92E9CEB2F0DDC8FE
        F6EEFFF6ECEED7BFE1C19FE1C19FEED7BFFFF6ECFEF6EE009900009900489629
        FFFFFFFFFFFFEBBE92FFF2E3EDD0B2E6C9ACE8CDB2EAD2B9FDF5EEFDF6EEEAD2
        B9E8CDB2E6C9AC0099005FBB56BF926CFFFFFFFFFFFFEBBE92FFF2E3F6DFC6E2
        C09BF0DDC9FFF4E9FFF3E6FFF4EAFFF7EFF0DDC9E2BF9AF5DDC2FEF0E1BF926C
        FFFFFFFFFFFFEBBE92F5E2CDE1BF9BF7E7D6FFF0E1FFF1E4FFF4E9FFF5EBFFF6
        ECFFF5ECF7E7D8DFBC96F3DEC8BF926CFFFFFFFFFFFFEBBE92E8CEB3FBECDCFF
        ECD9FFF0E1FFF3E7FFF5EAFFF5ECFFF6EDFFF6EDFFF5EBFAEDDFE6C9ACBF926C
        FFFFFFFFFFFFEBBE92F6EDEAFFE8D1F6EBE5FFEEDDF6EFEEFFF1E2F6F0F0FFF1
        E3F6F0F0FFF1E3F6EFEFFFF1E2C49770FFFFFFFFFFFFEBBE92EBBE92EBBE92EB
        BE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92EBBE92E8BB90
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      TabOrder = 5
      OnClick = btRelatorioGeralClick
      Appearance.BorderColor = 14727579
      Appearance.BorderColorHot = 10079963
      Appearance.BorderColorDown = 4548219
      Appearance.BorderColorChecked = 4548219
      Appearance.Color = 15653832
      Appearance.ColorTo = 16178633
      Appearance.ColorChecked = 11918331
      Appearance.ColorCheckedTo = 7915518
      Appearance.ColorDisabled = 15921906
      Appearance.ColorDisabledTo = 15921906
      Appearance.ColorDown = 7778289
      Appearance.ColorDownTo = 4296947
      Appearance.ColorHot = 15465983
      Appearance.ColorHotTo = 11332863
      Appearance.ColorMirror = 15586496
      Appearance.ColorMirrorTo = 16245200
      Appearance.ColorMirrorHot = 5888767
      Appearance.ColorMirrorHotTo = 10807807
      Appearance.ColorMirrorDown = 946929
      Appearance.ColorMirrorDownTo = 5021693
      Appearance.ColorMirrorChecked = 10480637
      Appearance.ColorMirrorCheckedTo = 5682430
      Appearance.ColorMirrorDisabled = 11974326
      Appearance.ColorMirrorDisabledTo = 15921906
      Appearance.GradientHot = ggVertical
      Appearance.GradientMirrorHot = ggVertical
      Appearance.GradientDown = ggVertical
      Appearance.GradientMirrorDown = ggVertical
      Appearance.GradientChecked = ggVertical
    end
  end
  object pnlPrincipal: TPanel
    Left = 0
    Top = 118
    Width = 1089
    Height = 437
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object JvNetscapeSplitter1: TJvNetscapeSplitter
      Left = 0
      Top = 142
      Width = 1089
      Height = 10
      Cursor = crVSplit
      Align = alTop
      Maximized = False
      Minimized = False
      ButtonCursor = crVSplit
    end
    object Panel3: TPanel
      Left = 0
      Top = 152
      Width = 1089
      Height = 285
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object jvsDetalhes: TJvNetscapeSplitter
        Left = 0
        Top = 191
        Width = 1089
        Height = 10
        Cursor = crVSplit
        Align = alBottom
        Visible = False
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
      end
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 1089
        Height = 23
        Align = alTop
        BevelOuter = bvNone
        BorderWidth = 2
        TabOrder = 0
        object Shape1: TShape
          Left = 2
          Top = 2
          Width = 1085
          Height = 19
          Align = alClient
          Brush.Color = 13497306
          Pen.Color = 6974058
          Shape = stRoundRect
        end
        object Label6: TLabel
          Left = 2
          Top = 2
          Width = 1085
          Height = 19
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'Horas(s)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5855577
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
      end
      object Panel5: TPanel
        Left = 0
        Top = 150
        Width = 1089
        Height = 41
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 1
        object Shape2: TShape
          Left = 5
          Top = 10
          Width = 97
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label7: TLabel
          Left = 12
          Top = 3
          Width = 32
          Height = 14
          Caption = 'Horas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbTotalHoras: TLabel
          Left = 7
          Top = 17
          Width = 93
          Height = 14
          Alignment = taCenter
          AutoSize = False
          Caption = '00:00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Shape4: TShape
          Left = 457
          Top = 10
          Width = 229
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label10: TLabel
          Left = 464
          Top = 3
          Width = 36
          Height = 14
          Caption = 'Tabela'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbTabela: TLabel
          Left = 459
          Top = 17
          Width = 225
          Height = 14
          Alignment = taCenter
          AutoSize = False
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Shape9: TShape
          Left = 306
          Top = 10
          Width = 144
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label21: TLabel
          Left = 313
          Top = 3
          Width = 88
          Height = 14
          Caption = 'Valor Comiss'#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbValorComissao: TLabel
          Left = 308
          Top = 17
          Width = 140
          Height = 14
          Alignment = taCenter
          AutoSize = False
          Caption = '0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Shape5: TShape
          Left = 109
          Top = 10
          Width = 190
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label8: TLabel
          Left = 116
          Top = 3
          Width = 27
          Height = 14
          Caption = 'Faixa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbFaixa: TLabel
          Left = 111
          Top = 17
          Width = 186
          Height = 14
          Alignment = taCenter
          AutoSize = False
          Caption = '-'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Panel1: TPanel
          Left = 938
          Top = 0
          Width = 151
          Height = 41
          Align = alRight
          Alignment = taRightJustify
          BevelOuter = bvNone
          TabOrder = 0
          DesignSize = (
            151
            41)
          object lbTotalItem: TLabel
            Left = 6
            Top = 17
            Width = 139
            Height = 14
            Alignment = taRightJustify
            Anchors = [akTop, akRight]
            AutoSize = False
            Caption = '0 Item(ns) listado(s)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4934475
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
          end
        end
      end
      object pnlDetalhes: TPanel
        Left = 0
        Top = 201
        Width = 1089
        Height = 84
        Align = alBottom
        BevelOuter = bvNone
        BorderWidth = 2
        Caption = 'pnlDetalhes'
        TabOrder = 2
        Visible = False
        object memDetalhes: TMemo
          Left = 2
          Top = 2
          Width = 1085
          Height = 80
          Align = alClient
          ReadOnly = True
          ScrollBars = ssBoth
          TabOrder = 0
          WordWrap = False
        end
      end
      object PageControl1: TPageControl
        Left = 0
        Top = 23
        Width = 1089
        Height = 127
        ActivePage = TabSheet2
        Align = alClient
        Images = ImageList1
        TabOrder = 3
        object TabSheet1: TTabSheet
          Caption = 'Rats'
          ImageIndex = 2
          object dbComissao: TJvDBGrid
            Left = 0
            Top = 0
            Width = 1081
            Height = 98
            Align = alClient
            DataSource = dmRelatorioComissao.dsComissao
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clNavy
            TitleFont.Height = -11
            TitleFont.Name = 'Arial'
            TitleFont.Style = [fsBold]
            OnDrawColumnCell = dbComissaoDrawColumnCell
            AlternateRowColor = 16776176
            AlternateRowFontColor = clInfoText
            SelectColumnsDialogStrings.Caption = 'Select columns'
            SelectColumnsDialogStrings.OK = '&OK'
            SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
            EditControls = <>
            RowsHeight = 18
            TitleRowHeight = 18
            Columns = <
              item
                Expanded = False
                FieldName = 'DATA'
                Width = 79
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IDCRMRAT'
                Width = 74
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NOMECLIENTE'
                Width = 408
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'HORAINICIO'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'INTERVALO'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'HORAFIM'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'HORARIOTRANSLADO'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'HORAS'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IDCRMFILIAL'
                Width = 75
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'FILIAL'
                Width = 300
                Visible = True
              end>
          end
        end
        object TabSheet2: TTabSheet
          Caption = 'Rats Agregados'
          ImageIndex = 1
          object dbComissaoAgregado: TJvDBGrid
            Left = 0
            Top = 0
            Width = 1081
            Height = 98
            Align = alClient
            DataSource = dmRelatorioComissao.dsComissaoAgregado
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clNavy
            TitleFont.Height = -11
            TitleFont.Name = 'Arial'
            TitleFont.Style = [fsBold]
            OnDrawColumnCell = dbComissaoAgregadoDrawColumnCell
            AlternateRowColor = 16776176
            AlternateRowFontColor = clInfoText
            SelectColumnsDialogStrings.Caption = 'Select columns'
            SelectColumnsDialogStrings.OK = '&OK'
            SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
            EditControls = <>
            RowsHeight = 18
            TitleRowHeight = 18
            Columns = <
              item
                Expanded = False
                FieldName = 'NOMECOLABORADOR'
                Width = 234
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'DATA'
                Width = 79
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IDCRMRAT'
                Width = 74
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NOMECLIENTE'
                Width = 408
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'HORAINICIO'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'INTERVALO'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'HORAFIM'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'HORARIOTRANSLADO'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'HORAS'
                Width = 100
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IDCRMFILIAL'
                Width = 75
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'FILIAL'
                Width = 300
                Visible = True
              end>
          end
        end
      end
    end
    object Panel6: TPanel
      Left = 0
      Top = 0
      Width = 1089
      Height = 142
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object dbColaborador: TJvDBGrid
        Left = 0
        Top = 23
        Width = 1089
        Height = 100
        Align = alClient
        DataSource = dmRelatorioComissao.dsColaborador
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        PopupMenu = PopupMenu1
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clNavy
        TitleFont.Height = -11
        TitleFont.Name = 'Arial'
        TitleFont.Style = [fsBold]
        AlternateRowColor = 16776176
        AlternateRowFontColor = clInfoText
        SelectColumnsDialogStrings.Caption = 'Select columns'
        SelectColumnsDialogStrings.OK = '&OK'
        SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
        EditControls = <>
        RowsHeight = 18
        TitleRowHeight = 18
        Columns = <
          item
            Expanded = False
            FieldName = 'IDCRMCOLABORADOR'
            Width = 103
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOMECOLABORADOR'
            Width = 368
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOMEFILIAL'
            Width = 451
            Visible = True
          end>
      end
      object Panel7: TPanel
        Left = 0
        Top = 0
        Width = 1089
        Height = 23
        Align = alTop
        BevelOuter = bvNone
        BorderWidth = 2
        TabOrder = 1
        object Shape3: TShape
          Left = 2
          Top = 2
          Width = 1085
          Height = 19
          Align = alClient
          Brush.Color = 15917019
          Pen.Color = 6974058
          Shape = stRoundRect
        end
        object Label9: TLabel
          Left = 2
          Top = 2
          Width = 1085
          Height = 19
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'Colaboradores(s)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5855577
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
      end
      object Panel8: TPanel
        Left = 0
        Top = 123
        Width = 1089
        Height = 19
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 2
        DesignSize = (
          1089
          19)
        object lbTotalColaborador: TLabel
          Left = 917
          Top = 7
          Width = 167
          Height = 14
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          AutoSize = False
          Caption = '0 Colaborador(es) listado(s)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4934475
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
    end
  end
  object pnlProgressoEnvio: TJvCaptionPanel
    Left = 270
    Top = 148
    Width = 521
    Height = 122
    Buttons = []
    Caption = 'Processando o envio de emails'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Arial'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 3
    Visible = False
    object Label4: TLabel
      Left = 10
      Top = 33
      Width = 50
      Height = 14
      Caption = 'Progresso'
    end
    object lbPosicao: TLabel
      Left = 475
      Top = 33
      Width = 30
      Height = 14
      Alignment = taRightJustify
      Caption = '1 de 1'
    end
    object AdvDockPanel1: TAdvDockPanel
      Left = 1
      Top = 74
      Width = 513
      Height = 41
      Align = daBottom
      MinimumSize = 3
      LockHeight = False
      Persistence.Location = plRegistry
      Persistence.Enabled = False
      ToolBarStyler = fMain.AdvToolBarOfficeStyler1
      UseRunTimeHeight = False
      Version = '3.1.9.0'
      object AdvToolBar2: TAdvToolBar
        Left = 3
        Top = 1
        Width = 99
        Height = 26
        AllowFloating = True
        Caption = 'Untitled'
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = clWindowText
        CaptionFont.Height = -11
        CaptionFont.Name = 'MS Sans Serif'
        CaptionFont.Style = []
        CaptionAlignment = taCenter
        CompactImageIndex = -1
        TextAutoOptionMenu = 'Add or Remove Buttons'
        TextOptionMenu = 'Options'
        ToolBarStyler = fMain.AdvToolBarOfficeStyler1
        ParentOptionPicture = True
        ParentShowHint = False
        ToolBarIndex = -1
        object btCancelar: TAdvGlowButton
          Left = 2
          Top = 2
          Width = 83
          Height = 22
          Caption = '&Cancelar'
          FocusType = ftHot
          NotesFont.Charset = DEFAULT_CHARSET
          NotesFont.Color = clWindowText
          NotesFont.Height = -11
          NotesFont.Name = 'Tahoma'
          NotesFont.Style = []
          Picture.Data = {
            89504E470D0A1A0A0000000D494844520000001200000012080600000056CE8E
            570000000473424954080808087C086488000000097048597300000B1200000B
            1201D2DD7EFC0000001874455874536F6674776172650041646F626520466972
            65776F726B734FB31F4E0000024170725657789CEDD5CF6BD4401407F097759B
            64C64C76FF84E2D9B8DB0DF450704190FE051E0A15DAD5ED94626D96DD085B7F
            F4222288885E84DCFB7778F028B9FA1788E0AD672FC6570C5DED4526D16421DF
            076F6116663EF3E665924F3F3E9CD1842619479A664992699D11A5E7A3344D92
            54EB340C53A28443EB240C13221D869A88784A2549F76993DE5146EF39DF72BE
            E67C4ED9CEE94EB67BBA9BD1631E3FCDF319E709A7A6EF14D0F5AAF688FC4B0F
            0F68462FB92F6F385F71BEC8FBF4E4B7DE9DE4FDDBE71CD256A5FBAB38E0C3AF
            D3A7117DE47BF695F38CC6F4A56ABEEEFAE1C3870F1F3E7CF8F0E1C3870F1F3E
            7CF8F0E1C387BFF4BE65D7E8DBAEEA28E515DA4279DF76BACA751C5775BD5A7C
            AF2B1C8BC3117EA706DFF385EB0829847345F9E62750D6B77DF6A594BE94AE90
            5DE367A0AC7F95E145981F40595FF9C26ED9AD96E5F0AF92AA62DFEA48773112
            BE326D4049DF56FEC25F11B26A9F9414EE45B06F15F4EF3AB4FD6DFBB3B1EFF9
            6DD9CE43B6CD9FBFF9C6FCE1247E70F3DAAD71746F6F75CB74BEAD2E78DE806F
            7CFF0683603AD6C1ECF8281ECD83A399E9FC3F0EA0C0FB278EA677A2E870F8AB
            FCCD03E305CE3790872AF0FE3DBE3D8AF78683FE5A3FE8AF076BEBE62BF02B88
            7BC0BD5745BE3F713CD9E8F5268FA68737A2E97E6F5C60095A713DA59453E8FB
            BB7A298AACC1619BDEBB7FEC170EF8F097C5970DAFBFB1BE6C78FDF0E1C3875F
            AF2F1B5E7F637DD9F0FAE1C3870FBF5E5F36BCFEC6FAB2E1F5C387BF34BEBCFC
            C7FF0820408000010204C852213F01CFEC38300D3D5D4B000000486D6B4246FA
            DECAFE0000000400000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000029A433A1000037436D6B5453789CED7D5B77DBC6922E273B8E
            2D5996E36456E6615EB4D699B3CE53B27127F8288A22A598921892B265BF7881
            20117362CBDEBA25DE5CFCEFA7AABA716B3440002245298699A849346EFD55F5
            57D5D5D5C0D1CBE6CDEC557F309D35E6AFFA47D3993A6FF7F72245FFB7E3E94C
            3727A65ED7ECF95977CF9B29F337AC787DD8F266AA3D3F381C52D9DF1F78B3BA
            36EF0F4EA750DDECC0193CFA37EF75BB37B3660FFEECED0E2F67B58DDAA8E6D6
            DED57AB549ED1CBE4D6B1FE687C74750B30935E750A3D67E86DA69ED2FD8E3C3
            BCDF3A19E129778FE9CCBB70C3FAC49E375B877893CD23B8730F0AD8ECCC9B83
            7DDA69D0A6BAC10115CD2E6D6CBEA462EF989F60BF4DBFFB43DAA9DDA45FED3E
            15C76CE3A007E858F3E690550ED9D98703769123763E561CEEE25D1EE35D29F3
            D6893A9DD95068789AD6894E451B366A5068ACD0B198E742E6BF64C8D4766ABB
            B0F50A7EFF0CDF3E40E9D42EA1667C9798A9B7C44C5D15664F39669DDA05E0F2
            B9F61EEAAE6A934C6C0C86CD24031B458A8DEBC6B05132B0716D868DAE154647
            35183C0E83C761F0D80C1E9BC163CF07BDB77095D17C30E065EF0450331DD8C0
            BFE403F0050770AFF60994EB13C008AA054A17DD330A269C98D0D4CC2C349D1C
            680A9A9685A6A069CE727B27416859120807BD26AB19B0320AE9130E6993FAE3
            B4E672409F73400700A607BAB853EBC3B76BD8365ED86BA558AA9EB1DC7EABBB
            25FBAD53B4DFA661B4C5313A80ED17A46E5DA83D5F55BF2D60070A60A3AC069B
            E7096C6EA93F4BB694EB47682BD1C34A6B8FD8B78AE8CF9AFB964FE92D42E73D
            E906C3E77B8E4FA4867EA1168D80E4B371D2EE2907697784D3107ADD143C8987
            8A93BE749C9E4B710A7BE54344495D3A4ADB5294388B17C768ED762D0B219321
            643284CC5BE9D101944EEDA6F6E5417A466ADC6737194C2683C96130390C26B9
            479E84692380E91318B7AB3B741A335D70D72869D914068DC2A05118340A8346
            61D0283168B63834BBC02E1760DD9BF0F71A41E2003DE100E563209469041FCB
            600051FD42806C2303201ADB45201ADFD233D218421A43C86008190C21830DF8
            50ACB1111F3683862BB0A10886FEB87908EAF51728D9351BF865232925AA6C20
            D50687521B650D9E45280B0D9F4B83A935F281B9CDC1DC0385FB402198DF8370
            C3170EE8771CD0D700E3550CC6FA98E158F74333F20E9BE588E2A1B10EAB2DEE
            B0A53D51CDCE876093C71F9AA5F0DA8874E28FF0FD53ED5376408BA3A6EAB907
            37AA6214E7395361B0118122705E56B4A11C726F915978DC4157C785B1CB2640
            5FDF6C97213759927BA164B917DA4A95AD2C40BF01AF4D71AF184086C9005247
            826EF9D1528561E466111BAAC562DD220312C1C9E24694946A25BD52D4AD80D8
            CA76D03ED48EA8839E67AA99DA58AE9EAD83D4A2183D0D307A4F3EBC0B083841
            D8F4713C06918BBA3832A4560B5D345573393C680273C2634D3879E1C1081005
            4EF3D9CD9C0AD607BDD22613F8D24CEA553666BE46ED91AF81B49FEDF30BB851
            A324A652C0ADEE16572B83C7971DAE57FAD858366E928ED9F4A3CDDCDC1447B2
            4706E06AF10C9A80A467E4B09E9E5142017D7EE340921FB77C1C11BE81EFC121
            C13157CEFFD26BFABE9CFFA55F18E2320EB2DCB3A3999274985DADB8BE06EEB1
            A9319C5987CF07B43AC9EDDF05206A9E74F0BA4756E30BD986382FF661FB1F0B
            22683643ABC1D0225319514AE5B603578361C5A0C136D8DCE8D29804C1C2B92C
            444BCB40CBE4C357306F2C02D26078591C308B236671DD643D1ABF8C3C614609
            BDE5FE0119FF7C60161BE8C6C7B934DE2A19FECFD3C39368E6503D5D93A99EC5
            91E440A6E118F4711FC7DC4AF924E8CB383DECD6FE28D28B730199CF1B942349
            9D198DCE68E9C69AC892FAB00F643FCA9A8C47D311F519B24D890838D132C4D0
            B824E079019D7DA776C4BF4D6A17793A7E118055739227242337EB4BF216ADC4
            147CD38FC824C7C0F9B03B20D7FB3D77C1DF9329BF90CEB7939D20F55462B4C9
            AC4B8236A59E3699F4BCE36067A5D8E587CA8F1A770388D2154D0CB5B8D28095
            96312609DDEE12EEE3CAF42C6A4542DF11FB33F98EF6A4009E8F636478BEDCF9
            E49CE13E6539794405BA6900969819F31D07EB449213834153F40971127E4053
            820E8FC867F39B231DEFE530C438B0CA0826B80EC34DE39E8DAB09C3BD31F702
            9983BFC08600EC0C3D9BC36733FC5C9E6AE472045D5BB4C8F8A5EF7F4926CDF4
            832FBE0BD9EB73ABD3EFFB0EF920397A9489E247B91BCE23DA531AFD2C9AA9AD
            97CC8AC8A5C3DCCBF41C216CC8B5D818C55C4C43A6C696211784C927494C3E4B
            02653C6ECD0C799FECF660D0E7769CFF467BAE7A0C69D55B08F46644E7F3C1EA
            948495FC9C45B0EA82F3EE3B49FE8092483CE1BAAB39063AB8B5CDD16E33B449
            9909BB5D9224E934A67D218686951BC3A74150E80EB8421FE7E20A61C4185045
            66583B650864F02190C190D45D8624953A958424EBF2525A206F093596D0ED33
            B4F372C16600EF15B9F898117599C7D1F4E70CFCB93FD599DC76EE8FABA929A8
            69DC84A1611B50CE753AB87EE7CF0BAE0F9CEA052E3B0128B8EECF387EAF490D
            273CBC41099E25FC008FE3E8C571F49C25F5F6DBFA9CF29EAEC98643CC11881A
            AF6014244EC52CC6F049E0C6E7C96110E64F03CF3DDF5C3D867A0A3A54416727
            AEB85578489A7E1CC4E1C2313A8D86FC2FFD9388BE2A4C5F852CDAFC18E71BBC
            6BB634044743CC2522EC8FDD753FFE66E60758EEB5EA3265A5D4E3B4E46459EC
            A3CF69F153EDA3D0CD593649365DEA32EC845930E9C05257F27B4AA4F6C95E3E
            3216C7E202AE146271A8E7841EFBA2B32FCC5782B111F395F00BF9A196C29C25
            323D7D5F5599A5CF87A93FD7DF4677548628362662DC7DDE2C62DD33D71A1086
            B218A7DCFE704C7519A6AE2D773E1B7C18D5E061B986C5DC237293FC90513374
            39FD1092100659AC986F682C9F6D7FE29D3AD7F4452E1CE39A39926638091EBC
            D4FEA419F1B420717C2288C346663C377CBEAF89EB36CE6B1E669DE02221198C
            AAC9D5D18AABA353C08A5B526E5464DCC802C265F2A07C668CAF7CD1383552A9
            53C9FAADC54D8A68B7D3410B3DC87F41D775682C994D8966D949ED02C6848D19
            23839C02B3B6A09D524AC4ED6DBEBDCDB607DD970C759DDBE93A6345BF1B1329
            1EB0A1A52C9FEC14F03B275B7D4D3EB818326983EDC69C8BA2211379A42E578E
            9E1FA853A5E3A0B1118B99385217539DE477D445A2D46CF978920C4E3F087C24
            ED4B5E487192774A4B00570E69621A439762DAB0E371284F4A9CF221BA3021E4
            CA8953667DC4056F61048AEB6F3402C2D08706D64D46AC5631F07FE2E0BFA260
            884B6B272E692D2686EA7169DC4E2898E26260B90C79355B2A0525162871E34E
            15F9A54919188586F77CFCA4F344782849067C3A29AAE63DEE10C43C7FA29A48
            70CA8EC7A6521256D304B215D8BBF7943A82A1ED4922294904DF2A1BA352F3CF
            9404A32DDD2A3E23EA8FB6162DF63CF09DFF83A4F3BF08BA67C108EA130D02DE
            0389F0BC91EC89D0E52DDEC8525D5B9A3B8803B988E66A456227524A3EF0BDAD
            41D2635884E07604C1BF6814BA4323D6C218522E4D81ACE9004763B1DF557A09
            3B3A5639749006FA6E5D32194FF3A0B4C1FFE277F41E776DB1892CEE1FF175C5
            98DF22293CE252D06BAD126938F522BE440EB5B5A4460FFCA9D2849BA6B6185D
            2982D3668813E86987A2297F6623261DF92FC1FD8A0FB05CE9C8DF77BEE2A354
            752D909DC0F62B32F18B96932E033233FFBC92005963F198D4CFB51106535980
            CDDBDDD6CDAC1DCD13F6F8486A02E5158DA77E0788D005BD08B8D1E3195FB27D
            4E73ECC3616EB376B659FF6BB3F6B5F789E0DAFD16EDD2EFB3BA036C507B7046
            4527B8DF17707637781AC4987B6A5791871B5C0636D1E5D35D780F6EED0FE073
            FFD911EDCE2B40E1788FAEDF3984EF9D1E3E0EA5CD9E77A2D0BF79A44AF5ABF8
            C350B0EE0DD629B73F8F5AF2147E15FE934894850DAEC8AFBDF0F112242ADFE7
            34C73EE524AA3389AA6A25D222227DCC45DAA480C665105EF382DC41DC7A2ADD
            5A4E502E13945BC9A9889C9E70390D08916964BD2793C931A1F491ACD2696A4D
            3989294C624AEC8636F80DF1A7274438DDBF70B4E634B5A6DC2D69EC96B44A89
            8A28D1D380BFA7345716B7C51B819D65E82555295A732B96D62BB91591DB66CC
            EEE20832EA7C466DA95F779A51574E7206939C5149AE88E49E71C9EDF395729F
            E9596C51F93DE33292ED71BA708F72B26C3059362A591691E51697252ED21EC1
            E8784AD1B049C09F5B5C4EC9FAD305F5E5A4A872BB8C654B8DDC78BBA5C57EE9
            B15F46ECD77024D8F5D0D17048CFC265101E9FFDF2B79FA66C2FD71A9335C6AC
            74B28C5BD8238FCA8D3CE5C2E3D33FFEF6D394EDE5A45567D2AA57D22A23AD36
            21320EF0F0A5126E3F4DD95E4E5A3693965D49AB88B4FC114E9F6C2E7BA697E8
            298735A2A71CD69493D998C96C5CC9AC4C0F7B4D199593440F0BB79FA66C2F27
            AD0993D6A4925699714D2F4C4A08FC8DCDC05245EB4E33EACA49CE6392C3F675
            28805D4680DF4704780D7BF56999C91B9A67661328A1187529760D45196951EC
            945FCC500059B271095841C6ABBAC81214A014C02F048023D0FADBD220FE25BC
            8991A2394E5AFBC71E54C72B1BE29199302FF942EB827A83438D3568C2708012
            426BC8EEA651372C5568AF1EB47734B65D335E6907B596AB4D544BDA9089371E
            B9E324E8EBB985758963938B23F2B40EA80B0562C9EE071A655956BCC19AEDD7
            DA8AAD20A1476B8D403F2D8BD17DB4D60A0FF5BCBA50598F70081E9EC22175F8
            2F29CC8777FBEB5604665B92A427BD9F0C56F7AD412EF720DF79D64D59037A5E
            D78D405952156BE80DB8F134153334FCA4A9D8C81CE9233545C52C2BA9BBA18A
            8D27F89182806A6D4B4CF9C3BBFD75A9C1D3400D3EF354017C6CE5C7C56429DE
            116019AD4C904D78C39A93CA35789C785A7B1EA19A546F8BA3908F29EFEBBDAF
            4B09BEA6B1542980B623FEDD08271128373C694FA4FAA628BA2D6A4DC83BA053
            0DA79EC63B6026AC0C8D4B1E5ACF385415EF285777B9D7B7BF2E85781E732C3A
            B4AE05F75D30AECAA2A048CB53B9028F92096E55175937BCB818E013E59D5FD5
            4EF812F4DF179392D6501CB391E6944A07FFB738CFBA593BE0EA90BF1701E453
            6AD65DE57371F39C675D00F911A67D5ABD40D9A7B44C2AE8AE8B985B537437E1
            2904D4A78E1A757594467DEAC4F00C3385FA2C67E22A6A1AF5254FAC8A77948B
            B9EFF5ED2F232CBADF6EDDCCF6DB91CC8109A9C621251DA3C89BF0F7869ED6C9
            54E207521674773F066B33D8FE3402E20FFFDFEF0D6E66ADBD7DFCF3929CE4FD
            9A474B3ED1413EA247141DD65AF3D6DE2BA8FDBFB559AD4EB5564D858F52D36A
            3FC37717B6E037DC36A677CCD9B0AD0E350A7D4CDAB30E7F55A8C15FD0A4C855
            37C2BBAF0D6B5FD041E757FC8F9A12DB7333B2E76B5A0B08EDE2FB7E837724EC
            1D3ED96B9708F54370E67FC0DE7ACD14EE63401D0B0708E27D68B13D9FD2E3D5
            3E70360A3A24DFFB71EDFF108AFC231C39A06546638A4ECA8E54C28FD01A3C12
            8F3A01D7EC7F998CF8718FE03AD8E92FE18EE3576B52DAF915E5F80C283FFA2A
            15DD0D3FA33F81ADB8E7B308B22DFE501F87E68CA3F88A2D781EC1F788F2CBAE
            F8FB70A6342AF7AFA50A47B1D4F998964B911B030A32E4B6E911057F72AF05FB
            C53871FC461C79D00D4F68F101493BFB0C11A927CEF09CE8199F767D099F36D9
            AFA4EE88F791C430DA430FE14C6C1DE194BF7F899DE55B3EBC9D086D88E377CE
            9F767319E8D137D04B4DE1987D68EBEFD423DEB355CDA4856060527523E86BC1
            7BB4CEE9B8CBE0083D76C4163D75EF12466369FBC7AFF022D053A6D117A95A28
            1EF9FF40027F00526DEABD13F2292E782F3E81233F40AF674F04FB087AF989D0
            B9806D51CC4F61FF63B650905FE569848777224C4CC45D80B31F73CE6EB385B8
            153BE76667A562E78A9D2B76AED8F90ED8B94FD971BF57EC9C9B9DCD8A9D2B76
            AED8B962E715B2F346C0CED7743D9467C5D07919DAAA18BA62E88AA12B86BE03
            868E44A42B86CECDD06AC5D01543570C5D31F40A197A9333F45BEA5B6FE11ABF
            D7B48AA37373B4517174C5D11547571C7D075E7484A32B86CECDD07AC5D01543
            570C5D31F4AD195AA2CD7FB3CC3BF59E70769579577176C5D91567CB393BD4D0
            DB70F6C3CBBCBB2FEC5C65DE55EC5CB173C5CE77C1CE0F27F3EEBEB073957957
            B173C5CE153BAF929D1F66E6DD7D61E82AF3AE62E88AA12B86BE0B867E589977
            F785A1ABCCBB8AA12B86AE187A950CFD5033EFEE0B475799771547571C5D71F4
            5D78D10F2BF3EEBE30749579573174C5D01543DF9EA15BB017F681080F040FD3
            640C1D3EDDF75D6CAFE26CED803C1B35033E6368B5BD14B6CE6630517F1D21FF
            6D3B76749AD4EA4BD3F9CDD8F516E57547F7654F880D5949F4D1A3FB26AD8B0E
            E89977A27BBE3EEDC474A5A8EEF973D4BC073E485DB384D9883CBA865E83760F
            B5CD7EC0DAB6CDB52D6AEF446FF409D737CC2B06AFE541E4ACE982FCD27D5131
            EBB7CA58AB3CD187EE89AA8244BF4E4F34DEAFEF9B27BA15F229307444CAB760
            687C2FFA94FAF3FD676891752B86AE18FAEB61E82A5670FF19FA59C8A7B57126
            473F8FF5FE1DBA5BF652840FB198C180109E525DF4885FF05382B347308A53A0
            B641DC3B21CE36A8BFF89C8D633B073E1EF0B43FCAC7BD6DF8ED81568C61FF38
            67FF375CA90968798425EB9FEF00B50BD231ECD17FC2EFAB0069D4D17F07983D
            A22BEFE0DFD8599FD4C639C7748F6A8EC0E9DFC03D9AC23EEE825E2AF6AFD568
            C8228996D192CDD8DA50BFAEB86E68F452251B640C08036BFD4C32472DF07503
            B78D483BC6012BD9E40178A44568D5457B9E6E498C92ECBE2E46B4049D5ACC56
            C6BD662BB9DE94D1C0ADD8996E17D534B9AFE8919788BE641D3E06EC5F5E0B8B
            46354DC16BA8A29ACB1FC7C8B425AE7B5B708F63F06FAF09EF9D88DCFC372B1F
            D01B95FF09E7406FF69AAE8F7606FB6F590BA9830EE960F146A45563D2BA06F1
            6054FFB07E0C6751C88AA29E36C8CF1D93A5144735ABB1902F60BF64BBDF11D6
            9F60EB79C05DA2D67C4F168879ED9CB3721DB705477CA07D036B2ADCA97CF4B1
            09C75D53CB165F63353A9747578A69DF4F20D18B048AFF14ADC792F4D00DF450
            BD877A3892209147D6CF498FA268AD4F438AC9B398AE7C177DC246095D18835C
            4DD00795CBF767B28D63B07962A4C50E6C18EA025ACD31FCAF9026DD852EAC46
            3671FC8A61BF51EB069EDD65E9DE885E8501F51EA1CCBC1215DA694A24A0AD55
            02DFC37E9F88DF5C3A8A799CEF40AFFDD7EDA5CDBBC78F7BCFFB42F2C87F9036
            9A99570D8F1ED5D8BB38D38FDD4EB9E30B38C3289539D2AE173D4A76B52DE24B
            C63579AEF42CB27FFEABA4B769921A2FC96A537854FE36A55F29AD4DD957D996
            5C6591563D975E298F468968F8578CEB5356CBF21DB12DBDC3C55ABB017B2247
            7D84BFA206A9997B46E522AEDF88EE99C456CC978BEE2DB6F22E7859C6ADC5D8
            F929D45F53547A277AAE5B33B41A30B4513174C5D01543570CFD5532741ABF16
            F5A1F748CE372487E58C6827C18856BF7723DAAD50B274B64FB5298D012FE79D
            1E80D6E90D6F6667DD3D7C55F21B56CCC36D9A69B2ADF8652EE80369E1D2CF89
            B34DCB3CE7535F57977AD655F92049DD2CA6DD9BE116A86577F7A1940732A651
            BAC3FD099C47D3286F321EB9469D7762F91034474C99951341BF6F13477E949A
            8F209B3D790C32F84C73D128912F01AF2667EF372273DF18AB19DFF9BC854C5E
            71993F82F3E3B34D278194BFE7911CFF39A73B9C1577E1E8CF18832E3563D600
            C969247787A2022E9406CDA1467D4E936627F265C03CA4B8CC624C17496593EE
            E89CCF96B3FC8232DEBF4759460AC9C323D43D9AB50E678D149204F6B0F57AFF
            ABEA13321CE3E87F1BCC0F31ECC3DF65F056A1CE23CFCF08465BBE55BF4FA3AD
            D5E01D62978DF1366584602603CE8BECF8B5B7884322EE3ACDD519C4381A9D1F
            19C7A0D90193EC0EA28BD231A1AE419E174AC223E4DD3BC1FD0742D26FB9EFFD
            5E4823FCDFC01DC62DC78FA947FF0B4AA7F62166A5BE411DBB03A9674B335B13
            BEAF75E0A86B9A5598D2ECF132B4211AF3508298877EEF7AE17FD24828DAFAA8
            4C7D595F07B9133FC03DFE427C9EFEB1EEC4C22D92DAA2FE8F72F3E7196F2F71
            13246693EF60415B2DB2731E9F093288813DEAFF2AF57393B2BD304717C73236
            EDE1247CCC5549FC63A4E55169A7E77589F1AEB43324F3BD1A77D4FFB3A499AD
            095BB5B7357CBED1C725684183AFC342B95BC1A85923EB8B6BB446A405A82716
            8D4746A4011E8D50341A87A0077A37B1CE7FF35617B5002FA447AE93FDD32598
            2DF98D60EF1D92E645A96CFBB8C7A57D751E970CC538EE8F792ED105E5959F07
            FD2EB6F5563250292BD6A358239B876F503FAC2764E0E7A6FDBD64908E651E49
            3C87339E53D638ABD909F227CBF260BC4F18F7B84FFC446C17B6FD1DC5842F69
            15F855CE7CFA1F33CEB10C0F2AEBFC32C636EF28633A5B6BF2689EB8B5B8A6B9
            A43F1851C02C69165F60EB9A92F185FADFB0E78B088A719D638A1263DE9FCFBA
            BBE46DEC8435A57BF984505428BB7744111D97F0D5C9DB71F97807FF9AB496CB
            CF5A471F67429E128E85EFC6DB71A8D5EF0067BFD5F9FACE8FD223AF7929AE5D
            48CBB35C15EBA7C952EC7B6CDD613C37DC7FF6C001DDF1A707B0CE309E355DBD
            BD645D2B0DE372A8561AFE5D571A5A890C81C52B0D55E188452B0D718C5874F5
            4E7CFF22AB77EC3B60E56F5356ECC859D87F3EDC319D1FFDBA32339C15137F9D
            4C2CAE04AE98F8EFCAC4C5D77CAF9E89932B7EEFDB4ACA342EFE0E90FE40BEFF
            185AE3AF05896E2B13F3F02892CFE24B2E8FF8362279AE6C05B7029CBBDE15DC
            AB5A0B12C52FCE776E50931C332147F8710F5D78EEC00669DF978CA33CCA2768
            E490EF0BD244D6820B620BECE93BB794FA98A2FB75B2AB0D92BA45B3BA8D98D4
            4734DBD388491DFFF768DFBB99F759D5FABDC5A8AE5717D0B67FA6FB67B3C37E
            5E92BF5AB047CC794516E07D8D3D650DEDE80DB523DAFA32FA8131CF0979161E
            F95818999ED011BE7E38C40AB8921A3D33B64E4CE31CD2801A9C495A5EEED9B7
            242F37625B44FF6C55ABF88AE08CFF8E0620C2796F7778336BEE75A733CFB3E8
            DFBCCD7E35EA8E3DB2E7ED5E20E92714FB7B173EC921F0B1BD848F7D9A5AD36F
            9D8C66CABC3D6C4EB1D86F5331389ACE34F8359CCED479BBDFA25DFA7D5677C0
            8A332CE6C3B3E6CD8C5DF811981F84675A3B87E6BCBC99BDEEC13EB6323FE0E5
            70F016CEA7C0974368C5F0B0359DD5BDB1E12908C0F0ACBD9C13CDF7CF7A37B3
            F6D1109BB0D7ED63D1EB524B7ABB0472F7186FBD87557892DE90FF0624D4F96E
            AFCB8A01367A77778F7EEDB6A818C06926B0670B0FE8E04995F9AFBDDFA63313
            CB01FB79C28A1E1EDF691F62F1EB00F771A0DC673F8778BA5F074D02B6DB2344
            8FF1E63A832E6EEB0E4EB168B1A23B2009EC0D8EF0B0FDBD0136E6F8CD007F75
            07F4EB607884273918321268113DA14AFE4925A5C6CDCFDA748B674774FFC33E
            9D0E8EC4E2ACB54B276F9FC1096AF3E323E366067FA6336B4E85C70A95158A50
            40D9C6FD417DCC391540C7FBC77B580E77BB74B9DE6BBA38DE28541E1DC30147
            C72DBADABCD7392643D6AB39E4E8ED009D1F1E1184BDC32E2B70D7FFA149478F
            88634249473F03758E8950D005A9E3042E9F8856E81B9B70B669D1EA98080A83
            8863C0ED08E03EEC32B8DF00F6DDDD37D0F95E7670C3699FB4A0CBFBCD6B386C
            443DD881BE8F5076BBD4A8A301ED77B447A7691D9248F6BAD849F7F1947B2F71
            FB7E17AF359FBF3A8436BF623BCDE789EB29FC7A38C264CFE6C5FC6F16B31DC7
            AEA8E4BAE2E15127D87076D2A64C6956C4F3A6A97BA91AEB5E5052F7B2E3BDCB
            51153450C35D6A48EEA63C0E2123994A1AA116846DDEE9B76E669D9333BCF5CE
            C91B2A06F04BB7A07CC3CA1885CE3B2D30649D165DB3D37A89558A82FFC3AF03
            EC74AD5778A1930191E0C9609754BAD7DA83CBF6A1CB34E6AFFA478C0AF72245
            FF37200EDD9C987A5DB3454C0F5BDE4CB5E70787432AFBFB036F56D7E6FDC129
            9EBCD9D9C3BBC07F4027D0E46648EC1B34BDF00EFA027330A69157A08C88C031
            BCD183ED7FE130CAA7F0E62ED15873176E589FD8F366EB106FB27974849DB779
            049B9D7973B04F3B0DA8873691CBA16892509ACD9754EC1DF3133063D0EC1377
            36DB044EB34D56A079CC360E80BA1AD6BCC9CC4773C8CE3E1CB08B1CB1F3B1E2
            7017EFF218EF0AF4F64405158342C3D3B44E742ADA2A9275ABADB142C7629E0B
            99FF92214329C0E7E43AFE4CC9C0531AE0E1B29A3BC44CBD2566EAAA307BCA31
            63C6F6332D6AC2C04C163606C36692818D22C5C67563D82819D8B836C346D70A
            A3A31A0C1E87C1E330786C068FCDE0B1E7831EF09B3B9A0F06BC4493AD81791E
            0CF8977C00BEE00086EB00D8F3D6A27B46C18413139A9A9985A693034D41D3B2
            D01434CD596EEF2408816293100E7A4D5633606514D2271CD226F54770D083D4
            0C06A81F80D9A9F57DF3B7B0D74AB1543D63B9FD56774BF65BA768BF4DC3688B
            6374400391311F569CAFAADF16B00305B0515683CDF30436B7D49F255BCAF523
            B495E861A5B547EC5B45F467CD7DCBA7F416A1F39E74C34F8F67F8446AE8176A
            110B3764E1A4DD530ED2EE08A721854E3E3F589CF4A5E3F45C8A53D82B1F224A
            EAD251DA96A2C459BC38466BB76B5908990C21932164DE4A8F0E786CE7CB83F4
            8CD4B8CF6E32984C0693C36072184C728F3C09D34600D3279A71BE3BA731D305
            778D92964D61D0280C1A8541A3306814068D1283668B43B30BECC25E147541E9
            7BEF8307EE3380F23110CA34828F653080A87E2140B69101108DED22108D6FE9
            19690C218D216430840C8690C1067C28D6D8880F9B41C315D85004437FDC8C93
            027FD5D8431C17299A2E25AA6C20D50687521B650D9E45280B0D9F4B83A935F2
            81B9CDC1DCA3D928F6BC4F3FDCF025988B66806294F52A06637DCC70ACFBA119
            7987CD7244F1D05887D51677D8D29EA866E743B0C9E30FCD52786D443A31CBE6
            F8941DD0E2A8A97AEEC18DAA18C579CE54186C44A0089C97156D2887DC5B6416
            1E77D0D57161ECB209D0D737DB65C84D96E45E2859EE85B652652B0BD06FC06B
            6CEA380A90613280D491A05B7EB4546118B959C4866AB158B7C8804470B2B811
            25A55A49AF14752B20B6B21DB44F93D4D841CF33D54C6D2C57CFD6416A518C9E
            0618B1C51A2EA50A7C0852F16331885CD4C59121B55AE8A2A99ACBE141139813
            1E6BC2C90B0F468028709ACF6EE654B03EE8953699C0976652AFB231F3356A2F
            98D7CDF6F905DCA851125329E056778BAB95C1E3CB0ED72B7D6C2C1B3749C76C
            FAD1666E6E8A23D96349878B67D004243D2387F5F48C120AE8F31B0792FCB8E5
            E388F00D7C0F0E098EB972FE975ED3F7E5FC2FFDC210977190E59E1DCD94A4C3
            EC6AC5F535708F4D8DE1CC3A7C3EA0D5496EFF2E0051F3A483D73DB21A5FC836
            C479111FEEF1C782089ACDD06A30B4C854469452B9EDC0D560583168B00D3637
            BA342641B0702E8B6509A5A365F2E12B983716016930BC2C0E98C511B3B86EB2
            1E8D5F469E30A384DE72FF808C7F3E308B0D74E3E35C1A6F950CFFE7E9E14934
            73A89EAEC954CFE2487220D3700CFAB88F636EA57C12F4E5F79449F747915E9C
            0BC87CDEA01C49EACC6874464B37D64496D4877D20FB51D6643C9A8EA8CF906D
            4A44C089962186C62501CF0BE8EC6C35317EC3DCA21C1DBF08C0AA39C9139291
            9BF525798B56620ABEE947649263E07CD81DF0D51FE13B4444ECFCF976B213A4
            9E4A8C36997549D0A6D4D326939E771CECAC14BBFC50F951E370A14CBAA289A1
            16571AB0D232C624A1DB5DC27D5C999E45AD48E83B627F26DFD19E14C0F3718C
            0CCF973B9F9C33DCA72C278FA840370DC0123363BEE3609D4872629A94B9E8D4
            D8FBE5704AD0E111F96C7E73A4E3BD1C8618075619C104D761B869DCB3713561
            B837E65E2073F017D810809DA16773F86C869FCB538D5C8EA06B8B1619BFF4FD
            2FC9A4997EF0C577217B7D6E7530FD9A39E483E4E851268A1FE56E388F68B365
            4A8B666AEB25B32272E930F7323D47081B722D36463117D390A9B165C80561F2
            491293CF9240198F5B3343DE27BB3D18F4B91DE7BFD19EAB1E435AF51602BD19
            D1F97CB03A2561253F6711ACBAE0BCFB4E923FA024124FB8EE6A8E810E6E6D73
            B4DB0C6D5266C26E9724493A8D695F88A161E5C6F0691014BA03AED0C7B9B842
            183106549119D64E1902197C0864302475972149A54E2521C9BABC9416C85B42
            8D2574FB0CEDBC5CB019C0CB965B9ED352A51C8EA63F67E0CFFDA9CEE4B6737F
            5C4D4D414DE3260C0DDB8072AED3C1F53B7F5E707DE0542F70D90940C1757FC6
            F17BCD162AF3F046F451DD45FC008FE3E8C571F49C25F5F6DBFA9CF29EAEC986
            43CC11881AAF6014244EC52CC6F049E0C6E7C96110E64F03CF3DDF5C3D867A0A
            3A54416727AEB85578489A7E1CC4E1C2313A8D86FC2FFD9388BE2A4C5F852CDA
            FC18E71BBC6BB634044743CC2522EC8FDD753FFE66E60758EEB5EA3265A5D4E3
            B4E46459ECA3CF69F153EDA3D0CD593649365DEA32EC845930E9C05257F27B4A
            A4F6C95E3E3216C7E202AE146271A8E7841EFBA2B32FCC5782B111F395F00BF9
            A196C29C25323D7D5F5599A5CF87A93FD7DFA627534A10C5C6448CBBCF9B45AC
            7BE65A03C25016E394DB1F8EA92EC3D4B5E5CE67830FA31A3C2CD7B0987B446E
            921F326A862EA71F4212C2208B15F30D8DE5B3ED4FBC53E79ABEC885635C3347
            D20C27C18397DA9F34239E16248E4F0471D8C88CE786CFF735D9F327701D2E7A
            9B53198CAAC9D5D18AABA353C08A5B526E5464DCC802C265F2A07C668CAF7CD1
            383552A953C9FAADC54D8A68B7D3410B3D48F6F05B7A0C47A6E6996527B50B18
            1336668C0C720ACCDA82764A2911B7B7F9F636DB1E745F32D4756EA7EB8C15FD
            6E4CA478C08696B27C327C80E4792D7CEDAF183269D73E50CE45D190893C5297
            2B47CF0FD4A9D271D0D888C54C1CA98BA94EF23BEA22516AB67C3C4906A71F04
            3E92F6252FA43DB68A9C02792B8634318DA14B316DD8F1389427254EF9105D98
            1072E5C429B33EE282B73002C5F5371A0161E84303EB262356AB18F83F71F0D9
            631A5C5A3B71C95FC732ADB107F60682292E0696CB9057B3A5525062811237EE
            54915F9A9481516878CFC74F3A4F84879264C0A793A26ADEE30E41CCF327AA89
            04A7EC786C2A2561354D205B81BD7BCF9E52414FBA10939244F0ADB2312A35FF
            4C4930DAD2ADE233A2FE686BD162CF03DFF93F483AFF8BA07B168CA03ED120E0
            3DBD9CEA72E13A5975798B37B254D796E60EE2402EA2B95A91D88994920F7C6F
            6B90F4181621B81D41F02F1A85EED088B53086944B53206B3AC0D158EC77955E
            C28E8E550E1DA481BE5B974CC6D33C286DF0BFF81DBDC75D5B6C228BFB477C5D
            31E6B7480A8FB814F45AAB441A4EBD882F91436D2DA9D1037FAA34E1A6A92D46
            578AE0B419E2047AEA3F4E2D1331E9C87F09EE577C80E54A47FEBEF3151FA5AA
            6B818C3D21F1438EE5A4CB80CCCC3FAF2440D6583C26F5736D84C1541660F376
            B775338B3C9E699B3F9EA9CF1FF3C45E16734D2E68F85A1E8F677CC9F639CDB1
            4FB9C73739ECF14D507482FB7D01677783A7418CB9A7761579B8C16560135D3E
            DDF5813FA6E675F0EC8876E715A080CFFD81EB770EE17BA7878F4369B3E79D28
            F46F1EA952FD2AFE3014AC7B8375CAEDCFA3963C855F85FF2412F51F5BC95E3A
            CCF112242ADFE734C73EE524AA3389AA6A25D222227DCC45DAA480C665105EF3
            82DC41DC7A2ADD5A4E502E13945BC9A9889CEEC7B3EEDAD13819BB21FEF48408
            A7FB178ED69CA6D694BB258DDD9256295111257A1AF0F794E6CAE2B67823B0B3
            C1AB1505B9456B6EC5D27A25B72272DB8CD95D1C41469DCFA82DF5EB4E33EACA
            49CE6092332AC91591DC332EB97DBE52EE333D8B2D2ABF675C46B23D4E17EE51
            4E960D26CB4625CB22B2DCE2B2648FC26C518BA3AFD0DEE2724AD69F2EA82F27
            4595DB652C5B6AE4C6DB2D2DF64B8FFD3262BF8623C1AE878E86437A162E83F0
            F8EC97BFFD34657BB9D698AC3166A59365DCC21E79546EE429171E9FFEF1B79F
            A66C2F27AD3A9356BD92561969B5D9AB1B023C7CA984DB4F53B6979396CDA465
            57D22A222D7F84D3279BCB9EE9257ACA618DE8298735E5643666321B57322BD3
            C35ED7D813BFC51E166E3F4DD95E4E5A1326AD4925AD32E39A5E989410F81B9B
            81A58AD69D66D495939CC72487EDEB5000BB8C00BF8F08F01AF6EAD332933734
            CFCC26504231EA52EC1A8A32D2A2D829BF98A100B264E312B0828C5775912528
            4029805F080047A0F5B7A541FC4B78132345739CB4F68F3DA88E5736C4233361
            5EF285D605F506877A8FDED9F199062821B486EC6E1A75C35285F6EA417B4763
            DB35E39576506BB9DA44B5A40D9978E3913B4E82BE9E5B58973836B938224FEB
            80BA502096EC7ED883FFE30DD66CBFD6566C05093D5A6B04FA69598CEEA3B556
            78A8E7D585CA7A8443F0F0140EA9C37F49613EBCDB5FB72230DB92243DE9FD64
            B0BA6F0D72B907F9CEB36ECA1AD0F3BA6E04CA92AA58436FC08DA7A998A1E127
            4DC546E6481FA9292AE6BF7143AE62E3097EA420A05ADB1253FEF06E7F5D6AF0
            345083CF3C55001F5BF97131598A770458462B136413DEB0E6A4720D7FBF4ADC
            E844A926D5DBE228E463CAFB7AEFEB5282AF692C550AA0ED887F37C24904CA0D
            4FDA13A9BE298A6E8B5A13F20EE854C3A9A7F10E98092B43E39287D6330E55C5
            3BCAD55DEEF5EDAF4B219EC71C8B0EAD6BC17D178CABB22828D2F254AEC0A364
            825BD545D60D2F2E06F84479E757B513BE04FDF7C5A4A43514C76CA439A5D2C1
            FF2DCEB36ED60EB83AE4EF4500F9949A7557F95CDC3CE75917407E84699F562F
            50F6292D930ABAEB22E6D614DD4D780A01F5A9A3465D1DA5519F3A313CC34CA1
            3ECB99B88A9A467DC913ABE21DE562EE7B7DFBCB088BEEB75B37B3C86B6C9F91
            0BFBAE764849C7B1D7AE7395F8819405DDDD8FC1DA0CB63F8D80F8C3FF8BBFC2
            B64EB516BDAE165F4D8BAF38C697FC6AC12B6CF11D73366CABD32B6CF163D29E
            75F8AB420DFE9A0B2FF30D5F7A3EAC7D41073DE5C5E09B913D5FD35A406857EA
            CB6B37234FF60A5E78CEF7FE07ECAD0BAF38DF00B43E50606B92B80F4D7871F1
            018D26191BC95E741F79CDBC70E48096198D293A293B32EDB5F29B74241E7502
            AED9FF321905AF79F6A8D35F0A2FF87D0A785D53141C737CD86BD8AF52D1DD08
            5ED82E622BEEF92C82ACFC95EEFF20FD5084571587F81E517ED9157F1FCE9446
            E5F297D53FE7A9F3312D972287AF559621B74D8F28F8937B2DD82FC689E337E2
            C8836E78428B0F48DAD96788483D7186E744CFF8B4EB4BF8B4C97E257547BC8F
            2486E55FF7FC4CC0EF9C3FEDE632F202E8BAD0279EC1F5C6F4CE597C4A06AD6A
            262D040393AA1B415F0BDEA3754EC75D0647C45FE6BD454FDDC3177AA7ED1FBF
            C28B404F99465FA46AA178E46A5E67FD34C2C33B11269EC75E3DBE98B31F73CE
            6EB385B8153BE76667A562E78A9D2B76AED8F90ED8B94FD971BF57EC9C9B9DCD
            8A9D2B76AED8B962E715B2F346C0CED7743D9467C5D07919DAAA18BA62E88AA1
            2B86BE03868E44A42B86CECDD06AC5D01543570C5D31F40A197A9333F45BEA5B
            6FE11ABFD7B48AA37373B4517174C5D11547571C7D075E7484A32B86CECDD07A
            C5D01543570C5D31F4AD195AA2CD7FB3CC3BF59E70769579577176C5D91567CB
            393BD4D0DB70F6C3CBBCBB2FEC5C65DE55EC5CB173C5CE77C1CE0F27F3EEBEB0
            73957957B173C5CE153BAF929D1F66E6DD7D61E82AF3AE62E88AA12B86BE0B86
            7E589977F785A1ABCCBB8AA12B86AE187A950CFD5033EFEE0B47579977154757
            1C5D71F45D78D10F2BF3EEBE30749579573174C5D01543DF9EA15BB017F68108
            0F040FD3640C1D3EDDF75D6CAFE26CED803C1B35033E6368B5BD14B6CE663051
            7F1D21FF6D3B76749AD4EA4BD3F9CDD8F516E57547F7654F880D5949F4D1A3FB
            26AD8B0EE89977A27BBE3EEDC474A5A8EEF973D4BC073E485DB384D9883CBA86
            5E83760FB5CD7EC0DAB6CDB52D6AEF446FF409D737CC2B06AFE541E4ACE982FC
            D27D5131EBB7CA58AB3CD187EE89AA8244BF4E4F34DEAFEF9B27BA15F2293074
            44CAB760687C2FFA94FAF3FD676891752B86AE18FAEB61E82A5670FF19FA59C8
            A7B57126473F8FF5FE1DBA5BF652840FB198C180109E525DF4885FF05382B347
            308A53A0B641DC3B21CE36A8BFF89C8D633B073E1EF0B43FCAC7BD6DF8ED8156
            8C61FF3867FF375CA90968798425EB9FEF00B50BD231ECD17FC2EFAB0069D4D1
            7F07983DA22BEFE0DFD8599FD4C639C7748F6A8EC0E9DFC03D9AC23EEE825E2A
            F6AFD568C8228996D192CDD8DA50BFAEB86E68F452251B640C08036BFD4C3247
            2DF07503B78D483BC6012BD9E40178A44568D5457B9E6E498C92ECBE2E46B404
            9D5ACC56C6BD662BB9DE94D1C0ADD8996E17D534B9AFE8919788BE641D3E06EC
            5F5E0B8B46354DC16BA8A29ACB1FC7C8B425AE7B5B708F63F06FAF09EF9D88DC
            FC372B1FD01B95FF09E7406FF69AAE8F7606FB6F590BA9830EE960F146A45563
            D2BA06F16054FFB07E0C6751C88AA29E36C8CF1D93A5144735ABB1902F60BF64
            BBDF11D69F60EB79C05DA2D67C4F168879ED9CB3721DB705477CA07D036B2ADC
            A97CF4B109C75D53CB165F63353A9747578A69DF4F20D18B048AFF14ADC792F4
            D00DF450BD877A3892209147D6CF498FA268AD4F438AC9B398AE7C177DC24609
            5D18835C4DD00795CBF767B28D63B07962A4C50E6C18EA025ACD31FCAF9026DD
            852EAC463671FC8A61BF51EB069EDD65E9DE885E8501F51EA1CCBC1215DA694A
            24A0AD5502DFC37E9F88DF5C3A8A799CEF40AFFDD7EDA5CDBBC78F7BCFFB42F2
            C87F90369A99570D8F1ED5D8BB38D38FDD4EB9E30B38C3289539D2AE173D4A76
            B52DE24BC63579AEF42CB27FFEABA4B769921A2FC96A537854FE36A55F29AD4D
            D957D9965C6591563D975E298F468968F8578CEB5356CBF21DB12DBDC3C55ABB
            017B22477D84BFA206A9997B46E522AEDF88EE99C456CC978BEE2DB6F22E7859
            C6ADC5D8F929D45F53547A277AAE5B33B41A30B4513174C5D01543570CFD5532
            741ABF16F5A1F748CE372487E58C6827C18856BF7723DAAD50B274B64FB5298D
            012FE79D1E80D6E90D6F6667DD3D7C55F21B56CCC36D9A69B2ADF8652EE80369
            E1D2CF89B34DCB3CE7535F57977AD655F92049DD2CA6DD9BE116A86577F7A194
            0732A651BAC3FD099C47D3286F321EB9469D7762F91034474C99951341BF6F13
            477E949A8F209B3D790C32F84C73D128912F01AF2667EF372273DF18AB19DFF9
            BC854C5E71993F82F3E3B34D278194BFE7911CFF39A73B9C1577E1E8CF18832E
            3563D600C969247787A2022E9406CDA1467D4E936627F265C03CA4B8CC624C17
            496593EEE89CCF96B3FC8232DEBF4759460AC9C323D43D9AB50E678D149204F6
            B0F57AFFABEA13321CE3E87F1BCC0F31ECC3DF65F056A1CE23CFCF08465BBE55
            BF4FA3ADD5E01D62978DF1366584602603CE8BECF8B5B7884322EE3ACDD519C4
            381A9D1F19C7A0D90193EC0EA28BD231A1AE419E174AC223E4DD3BC1FD0742D2
            6FB9EFFD5E4823FCDFC01DC62DC78FA947FF0B4AA7F62166A5BE411DBB03A967
            4B335B13BEAF75E0A86B9A5598D2ECF132B4211AF3508298877EEF7AE17FD248
            28DAFAA84C7D595F07B9133FC03DFE427C9EFEB1EEC4C22D92DAA2FE8F72F3E7
            196F2F7113246693EF60415B2DB2731E9F093288813DEAFF2AF57393B2BD3047
            17C73236EDE1247CCC5549FC63A4E55169A7E77589F1AEB43324F3BD1A77D4FF
            B3A499AD095BB5B7357CBED1C725684183AFC342B95BC1A85923EB8B6BB446A4
            05A827168D4746A4011E8D50341A87A0077A37B1CE7FF35617B5002FA447AE93
            FDD325982DF98D60EF1D92E645A96CFBB8C7A57D751E970CC538EE8F792ED105
            E5959F07FD2EB6F5563250292BD6A358239B876F503FAC2764E0E7A6FDBD6490
            8E651E493C87339E53D638ABD909F227CBF260BC4F18F7B84FFC446C17B6FD1D
            C5842F6915F855CE7CFA1F33CEB10C0F2AEBFC32C636EF28633A5B6BF2689EB8
            B5B8A6B9A43F1851C02C69165F60EB9A92F185FADFB0E78B088A719D638A1263
            DE9FCFBABBE46DEC8435A57BF984505428BB7744111D97F0D5C9DB71F97807FF
            9AB496CBCF5A471F67429E128E85EFC6DB71A8D5EF0067BFD5F9FACE8FD223AF
            7929AE5D48CBB35C15EBA7C952EC7B6CDD613C37DC7FF6C001DDF1A707B0CE30
            9E355DBDBD645D2B0DE372A8561AFE5D571A5A890C81C52B0D55E188452B0D71
            8C5874F54E7CFF22AB77EC3B60E56F5356ECC859D87F3EDC319D1FFDBA32339C
            15137F9D4C2CAE04AE98F8EFCAC4C5D77CAF9E89932B7EEFDB4ACA342EFE0E90
            FE40BEFF185AE3AF05896E2B13F3F02892CFE24B2E8FF8362279AE6C05B7029C
            BBDE15DCAB5A0B12C52FCE776E50931C332147F8710F5D78EEC00669DF978CA3
            3CCA2768E490EF0BD244D6820B620BECE93BB794FA98A2FB75B2AB0D92BA45B3
            BA8D98D44734DBD388491DFFF768DFBB99F759D5FABDC5A8AE5717D0B67FA6FB
            67B3C37E5E92BF5AB047CC794516E07D8D3D650DEDE80DB523DAFA32FA8131CF
            0979161EF95818999ED011BE7E38C40AB8921A3D33B64E4CE31CD2801A9C495A
            5EEED9B7242F37625B44FF6C55ABF88AE08CFF7ABBC39B5973AF3B9D799E45FF
            E66DF6AB5177EC913D6FF702193FA1A8DFBBF0190E8177ED25BCEBD3D49A7EEB
            643453E6ED61738AC57E9B8AC1D174A6C1AFE174A6CEDBFD16EDD2EFB3BA0356
            9C61311F9E356F66ECC28FC0F02030D3DAF9FC68F0F266F6BA07FBD8CAFC8097
            C3C15B389F025F0EA115C3C3D67456F7C686A760D38767EDE59C68BE7FD6BB99
            B58F86D884BD6E1F8B5E975AD2DB85DDE1C731DE7A0FABF024BD21FF0D48A8F3
            DD5E9715036CF4EEEE1EFDDA6D513180D34C60CF161ED0C1932AF35F7BBF4D67
            269603F6F384153D3CBED33EC4E2D701EEE340B9CF7E0EF174BF0E9A046CB747
            881EE3CD75065DDCD61D9C62D16245774012D81B1CE161FB7B036CCCF19B01FE
            EA0EE8D7C1F0084F723064DDBF45C484CAF827959414373F6BD32D9E1DD1FD0F
            FB743A38128BB3D62E9DBC7D0627A8CD8F8F8C9B19FC99CEAC39151E2B545628
            4201651BF707F531E7540011EF1FEF6139DCEDD2E57AAFE9E278A35079740C07
            1C1DB7E86AF35EE7984C58AFE6908BB703447E784410F60EBBACC05DFF874CCF
            88A6913DA2929F29D4CA163F1AE454D83CE9C0A180B843F58C8058BA29D26C03
            703B02B8BB6F00F4EEEE1BE8752F3B7899D33EC39F2704366BECF1B89882CDC2
            A6E379B74BED3962923ADAA3A27548D2D8EB62FFDCC793EEBDC4EDFB5DB8CCE1
            5127D87076D2A6646556C4539749CF558DE93994A4E7765CCD1D55411B31DC85
            BBC77FAF0E01C757ECEAF3796A531E03EF38C058EC3907AAAC116A7623165F4B
            E5D7DA00F64421ED84D78C5D4FCD055AE27AF34EBF7533EB9C9C21549D933754
            0CE097AAFCA26A267C7F137E8F71E8BCD3021BD669D1453BAD9758A528F83FFC
            3AC05ED77A85173C19100B9E0C7649A7FF3FADB78EB1F52A4F53000000BE6D6B
            4253789C5D4ECB0E823010ECCDDFF0130083E011CAC386AD1AA811BC81B10957
            4D9A98CDFEBB2D2007E73293999DCDC82A3558D47C449F5AE01A3DEA66BA894C
            6310EEE92894463F0AA8CE1B8D8E9BEB680FD2D2B6F402820E0C42D2194CAB72
            B0F1B5064770926F641B06AC671FF6642FB6653EC9660A39D812CF5D9357CEC8
            411A14B25C8DF65C4C9B66FA5B7869ED6CCFA3A313FD8354731F31F64809FB51
            896CC4481F82D8A74587D1D0FF741FECF6AB0EE390285389415AF005A7A65F59
            20ED045800000AB56D6B4254FACECAFE007F57BA000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000789CED9D8D91DB38
            0C4653481A492129248DA49014924652486E909B77F3EE0B48C959AF1DDB7833
            9ED5EA87A40812A20090FAF9731886611886611886611886617849BE7FFFFEDB
            EFC78F1FFF1DBB27558E7B97E1D9F9F0E1C36FBFAF5FBFFEAAF7DABE67FD5739
            AA0CC3FB81BCCFE2F6F096FEB9BBB68ED56F277FAE47570D7B3E7EFCD8D6D54A
            FEEEFF6C7FFAF4E9D7DF6FDFBEFDFCF2E5CB7FFAA2F617B5AFF2292A2FCEE518
            E7914EFD5CAEDACFB1DA6FF993769D5B695A5FD5B161CF4ACE9DFE2F3AF97FFE
            FCF9D736F54FFF2DB9940C903932623FE754FEC81499D7FE6C17F46BCE253FB7
            13DA02E51BF6ECE45F32F2F8AFE8E4CF31E4427FB50C9173B515F759E4C735E0
            3EBE3A863E00CA633D31ECD9C9FFACFE4FF977EF0CE879E45E7FAB2D20D7DAB6
            2CFDCC58C9DF7A00E8FB959E75C3D0734DF923D792555DEB3E485FF798C079F8
            5992C776BA21DB89F58CE55F6DC4690CFF5275E2FE73B41F5DCD589C6D1FA75F
            67FB295959DE290FFA6DE65DD7792C97B2AC6DDA207A8631C9EA9A6118866118
            8661784518C7DF9347B0D7A7FFF36F2FEF59F2DDFA1E5CEA6BBA36F5AE7884CB
            E8ED6A07CFE667489DF096F6BEBB96F7F39DFCCFD8F18F7C86799EF775BEC42E
            BD95FCFF86FEF3165CFEF4B361CFC3A68E4D26FD77E9DBC317E46BE9239DCF90
            FA243FCE5DF9034DE76FA48C5C8FFDC8BE2CDB2FEDDFDAA597F2B71FE251DB40
            CADF7E361F733F297D89CE2CB9201B6CBEECE79CF40BD867582023EC7605E751
            E7B40F93F667B71DDA0CF7429E9916F2EEECD9995ECADF75F4A8E381AEFF0375
            68BDE0BE6D3F8E7D7B5D8CD02E7EC87DD0765FF7FF4A3BEB78E76FCC674AF6EB
            F4595D92DEB3EB7F40B6E9032EECAB2999E16F717F4396FCBF933F7DDF3E40C7
            FB589FC0CEDF98F2272DFC00E4D3C9FF28BD57913FCFF6FA9BB2B1BC8BF4C5DB
            17E7FADEE906F489DB09BAC5BA1876FEC694BFCFEBE44F9CCA99F452FE9CD7F9
            C3FE76EC5B4B3F5B417DA53F2DFD77F6EDE5B5D46DD1D591FD7D3C47C863E54B
            8495BF317D88BCA775E5F178E64C7ADEA61E1E55FEC3300CC3300CC350635BEC
            9BFC3C3EBF675C3DF6801963BF1FB67DF1B34DBE8B0BBD157FC3FCC3676767D3
            EAFCE0D609E80EC784E7DCC0F42D425EEBF36B5F673FCCF2A0AF463F9CA3B3AB
            20FF95DDD776307C7CD88ED01BD87F3DC7A748BF50C6EEDB67E773ECB7E32FC7
            681FD891F1490DC774FDDC7E17D77B91F2E7FA6E5EA77D81B6EF5AE6F80FBA79
            449EEB97F3CFECB7F335E888E9FFE758C97FA5FF5776F0F4A5A74F1D1B29ED22
            FBB16330CE1CCB7659E093D8C50B0CFFE75AF2EF7C7EE0B95F252FCF052CCEF4
            7F705C80CBC9B979CEB0E75AF22FD0C9E93B2F788617D6E1CE73F5FC5FE906B7
            393FFF1DAB50CCDCAF35DDBB5CED5BBDE3797CDED90218C3E7F5C48D389DD4CF
            DDF89F6700E4FBBFCBCAB14C7BE43F0CC3300CC3300CE7185FE06B33BEC0E786
            3EB492E3F8029F1BDBDCC617F87AE41AABC9F8025F839DFCC717F8FC5C53FEE3
            0B7C3CAE29FF627C818FC5CAE737BEC061188661188661786E2EB59574EB861C
            617F123F6CC4F75E43E395DF11766BADACD8BD23AEE0FDDC7E65FB90EE29FFB4
            333C335ED707DB1BB6B9C26BF0AC646CF9637FC126B76A4B2B9B9CE56F7F2265
            F2FA3C2EE3CA9E609BC1EA5E28337ACCF2CFF6E8750A9FC1A66CDB2B36BBFADF
            76B4EE9B3C9986D710C3AF870DBE6B375DFF2F6CD3631B5B60FD4FDAF6F9D06E
            7DBDD7E7F29A84ABEF0B9147CADFEB8EB1069AD7C47A749011B85E76DFE43229
            7F3F3B576DC672F5359DFC1D6FE463F61FB39FFE497AEC3FFABE988F914FEEF7
            7A78F78C7BB926D8C721FB8565B97A2EFEA9FCBBFD9DFCD317D4C522D1AFD1ED
            A47FF40DB9DD31FC14D6F3E4C1F14767D7FFED7B2BD28F03B7927FD71E6CFB77
            3C01FD3D7D47DDBDECDA46C6A8905EFA291FF59D81B6EC7A491D70E447BF95FC
            0BAFE34BEC00ACD69CCE7BCD7BD9C9DF65C8EF0BFB9A47957F913132E9C7DBAD
            AFCF71AFA79969756D661797933EBF2EBFD5FEDD7DACAECDEBF29CAE7E9E61EC
            3F0CC3300CC3300CB09A5B75B4BF9B2BF037F8537671ACC3EFECE6D6ADF679CE
            85E70A1DBD3FDE82917F8F7D18B6A1E59C1A58F9E777EDC5B691DA76CC3FDFE5
            B0DFA9F0F744F0FF818FF95ADB93F02D712F963FDFB3F13DBFEA3C11CBCC7EB6
            8C9B8723FDDFD9E6ADFFD9E6BB3EB6D3D9466BFF8CDB2271FEF87AB00172ADBF
            51E86F0939C6C472A62CF888EEADA76ECD595B3B1CEDA76FE63A01297F400FB8
            2D60D7A72DD8378BFC287BCE1BB1DFAF9B53D2EDA7DDFABB40AFC2B5E5DFF59F
            4BE4EF391FE8EEFCD6A0BFC9B8937F3E0F3A9F6EC133E915E70A5F5BFF5F2A7F
            EB6D74B0636DECC3433EE471A4FF53FEB48D4C93F810C7083CB23FE7123C6EA2
            8FD1AF6E21FFC23E3DF7E7DD3CF2BC36C77F3BF9E3C7ABF473FCF7E8FEDC6118
            866118866118867BE078CB8C995CC57FDE8ADDFBEA701D78E7B63F30D78BBC17
            23FF359EDFE0F87AE6C7D18F998363BF5DA6B3B2A1780E5EFAEA6C87F2BCA095
            0FD0C72813D766F9B1FF3A7E1F9FA6CBD3D9A35E016CA0690FC56EE7351A39AF
            B3A9179E57C7CF7EB75C3B14DB3F76FE6E8E97EDBBF6E7923665CC72A5DFD1FD
            BFF35562537E76F9A7FEA35EB9F7550C4F374F28E97C3B2BF953CFE947F4FC34
            7C3FD866ED1FB4FFD0F7B62A3FC7728E97F7577ECF32CF6FC54EFE96D99FCA7F
            A5FF53FE39FFD77E648E61ABE798E7F2EED687DCC9DF6D14488B36F6EC6DC058
            FF5BFFDD4AFE85FD907ECE732EE312DA03799CD1FF906D8334D9B64FDCEDEF15
            7C421EFFAD64FC9EF2F7F82FE7F8D90798FEC16235FEDBC9BFC879FEDDF8EF55
            E43F0CC3300CC3300CC3300CC3300CC3300CC3300CC330BC2EC45016977E0F04
            1FFE2AD6CE3140475CE29FBFE4DC4BCAF0DE10DF724B58FF98B573327FE2B128
            DFA5F2E7BA8E4AEBECB716BA38948E8C273EE2925840E296BC0ECE51ACFB51FD
            1A62A3E0DA71F48E9DF27778890BEC62F72993BFEBEEB85FCA4B7C958F9176CE
            1720DEDC31E78ED54DBC36106B08659F652D32C79BEFFA35F99F3997F31D3F4B
            5E8E45BAA47E8939F2CFB151EFB1AE59AED746B93896EB7F110F4E3FE57E3B3A
            3D4A3C97EFDBDFFEA12DEC7400F1BAC492794E41DE1BC7E967BBFE43FE8E095C
            E1FB4EFDE258CA4BEA97732927E95E4BFF675C7EE2E7327D9B36ED7DD4B3BFB7
            E1EF29B91EDC6E5D4FBBFB72DE1D5E1BCCF7B36A877E8622B7EE7B1F70E6B9E2
            F93239778036941CD52FD02E1C9F7A2D76ED3AFB2BFDC7FFA3F3B24D7BDE5797
            1EFD8FFB4A59B9AF5AF7ADCAEAB5A26025B78C0DEDD2A46C398F85BC12E795ED
            9EB6991CD5AFCF234FCF557A2BE8C155FF3F3BEEFD13F9738EE7DC649A7E1E76
            F1E04EB79B87449DE7372A2E59E7AB1B2B763AD379653BF4F838CB7DA67EE9FF
            DD7C85B7B22BC391DE854EFE397FA3E0DDC07D957B42C69E237406AFE998D778
            EE90E3D5AD738F58C9BF6BAF8C53AC1F56ED9BFC2FD5E7BB754A3D6FEA0C47FD
            BFF03C8BD5BB4C27FFA3B2F34CACF23A0FE4445DB236DC6AAC669D99F2674C98
            EB047A9D2FAF2BD8BD5B7B8E99DF1DBA72F0DD43F44DAE59D771A67EE1E85BBB
            1C7B8F798BBCA3AEF2CD791A096305C87A41BFA7DEF4BBF491DE3BD3EE77EF84
            ABB180C73997AC137AC9737A57BF94FB48AE9CF3ECF35687617833FF00A082FA
            20E0BF25A300000ED76D6B4254FACECAFE007F92810000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000000000789CED9D8D911C
            290C851D881371200EC489381007E2441CC85EE9EA3ED7BB674940CFCFFE58AF
            6A6A67BB69101208D0839E9797C16030180C0683C16030180C0683C1E03FFCFA
            F5EBE5E7CF9F7F7CE23AF7AAE7E273A5AC0065F8F7C1FF51E9F98AFE337CFFFE
            FDE5D3A74F7F7CE23AF7327CF9F2E5DFCF2EBE7DFBF63BEFB0376504F4FB4746
            D4FBB49E959E4FF5BF0236D1FEAEF65FF551FA7695A693D7EDDFF99D5D54F2AC
            E4045D1ABD5EA5CBAE67EDBC7B3E706AE7AB7AEBEC1FE56BDF75B9B46F7B1E9A
            0F7905AAFEAF7965F58EFB9F3F7FFEF77BE82DD2FDF8F1E3F7BD7886BAA82F0B
            443ABD1EE93344FE9E26F288BCB91765AB5E4817D7F579EAA069232F4F471DF4
            7AFC8DCFAAFFC7DFAF5FBFFE7EEE0A3AFB734D65D1F2234D94CF33599F233DF7
            32FBBB0C519EDB089BC7DFD099A689EF8C5B5C733D451A9DF338B47D453EA447
            17C8A9E954EEF8A00BDAB2CA1DD7541FAA672D9FF17DD7FEFACC15ACFC7F5666
            D6FFE97F9DBC81CCFEEA6FA8535677EC1C7A567DD12EE2832FD03EA87E813C56
            7276BA403ECA213FF715559DFDF990CFCBDF19FFEF3117B8C5FEE83CFA23F5EE
            E4A5FE95FD7D1DE2C0B6D83DFE465B207FFEF77E86ACF451DA8B42F3A14E992E
            F0B72E2BED91B95E657F64D4E7BDFC4C6F2B5B5CC52DF6A71D6BBBEFE40D64F6
            577F87EFCDFA287DDDFD8FEA36EE71DDFD24BE23B33F7AD03696E942D3A9CD69
            17C8EFF6C73FF24CFCE519CD37AE21E333EC4F5F517DD09F0175F5EFEA6F19DF
            1C9A1E99E95BFA3D9EA50F746BA5C88BFBF84DC0FF91C6EF21277D2F03F5C687
            64BAD07232F9C95FC743FA87FFEFB2A8FC3A97A9F4E9BA1D0C0683C16030180C
            3A38F797DD7FCDF26FC13DB8842B382DF3347DC5DB9EC263E5C4A558CF647181
            7B6255FEEAD9159FD671988FC2A9CEAEE8B8E26DEF21ABC6B6AB672ACEAAF21F
            555C7AB7FC5BF9B44741E5D63D135EA72B7275F1FC7BB5EB4C56E5D5FCFE09E7
            55A53F29FF563EADD293F386CE29FA1E05E77890857C9C0359E9ACD281C615BB
            671E697FF4E39C5CC57969DC5E63E655FAD3F26FE1D32A3D11A30BC0B3C2F321
            F3CAFEC4ED541695B3D359A503B53F7266F267FEFFCA1E9A13FB579C9773D6CA
            BD561CD96EF9D4F52A9F56D91FEE58F923E5143DFFCC46C8DCFD7FAA03CFAB92
            7F972B5BA11AABE046F47EC5790548AB5C4C977EB7FC5BF9B4CE4FD287A38C68
            0FF4359EDDB5BF8E199EF65407A7F6BF15EA6FE01A9477AF7C536617AEFBDCC1
            D39F947F2B9FD6E929B3B7CE3B1917B4ECCC4601E516B3B43B3A780DFBEBD8C9
            C7F7E2292F884F53CE0B79B2EB55FA93F26FE1D332DECE6503CA295665332777
            AE94E791674767998E3DEF4AFEAE5E83C16030180C0683C10AC4BE88F99C8275
            206B98552CAA4B1373DB1DFEE71ED89135806E1E59E6AE2CF706E76258777B0C
            7F05E21FACBF77D626DDFAF599FB1933AE51D79481F84EACF0516576D71F098F
            5D07A8AFC6B7BAF6AF676348AFFACB9EE719EE69BD9DF78A7BEE97F4CC41A633
            9EE9F4497FF33886C768B3F277F2CA64CCD275D777CBC8F4B883551C49F7E457
            E7719483F038ADEED5D7E749A33E079D2B97A3F140E5EC940F7099F41C51C59F
            E1F3C84763FE5A97AAFC9DF25CC6AACCEAFA8EBCC41B55C613ACECDF9DB7045D
            CCD2F92FF83AEDFFE8CACF3364E73BC9AB3A674239C8529D8DC8F4EF7C47577E
            9597EED77719AB32ABEB3BF2667A3C41C78F91DF8A67ECEC5FE97FE76C11F9FA
            A7CB1779D0FD8ECFD2FE9EC5E2B3F23DAF9DB3845599D5F51D79333D9E201BFF
            955BF4365FEDFBB9DAFF335D55FD5FCBEEECEF1CF4AAFF6BDE5DFFAFE67F5DFF
            D7B2AB32ABEB3BF2DE6AFF808E2D3E86E19F747CE9F82B976935FEABDC6EFF80
            9EE1ABCE9F67BA5ACD597C3CF5314E79C5AC7C4537FE6BFAAACCEAFA8EBCF7B0
            3FF5AED6FF7A2F6B9BDCD73EE43C9ACFFF3D8DCE917D4E9FCDE5BB1881CE85F9
            9E0119FC3EE575E55779AD64ACCAACAEAFD2647A1C0C0683C16030180C2AE8DC
            5C3F5738C047A392CBD71F1F01CFE20259BBFB1ECCD53A82FDD2CF441567ABF6
            63BE673C8B0BCCF6322BB2B880EED9D5FDFF27EB57B515B136BD9E716ED89F7B
            9E0772E875E72277B83CD2546BF4CE2E991EF45CA072A495BE6EE51B4FE0FBEF
            D53E55EC8F98137E638723543FA3F12BAEEB9E79F6EF7BBC51F9C22C8F2C5E9D
            71461D2F58C5FB7638BA2ED6A96713E1D7337DEDC8B8E2024F50F97FEC8F0C7E
            6E25E3685507DE47340EA7E7F8285FFB85736E7C577D546726785E63EBF4932C
            46EDFD85B6C7F915B0C3D1ADB80EF2ABF4B52BE38A0B3CC1CAFF232B7D2FE355
            773842CE52685FCFCAEFE4D17CBB3333210F6D96725C3755398C6DEADF287BC5
            D19D709D99BE7665DCE50277D0E95BFBACFA78AFEB0E47A8EFB5CCFABF8EDF5D
            FFDFB13F673BF52CE76EDFD2BD03DA6F7738BA5DAEB3D2D795FEAFCFDF627FF7
            FFC8EEE33FFAC74F56E9BC3DF9B85AD95FF3CEC6FF1DFBA323BF7665FC3FE1E8
            76B9CE4E5F57C6FF9DB38E15AAF5BF72DE594C80EBDA6F3B8E10F9B09FCE31B3
            67B23970565E9547B57E3E995B5FE1E876B84E4FB753F71D199F1533180C0683
            C1603018BC7FC0E7E8DAEF51B892B7BE5BE31EEFBED7D8C00976657F4F5C146B
            5E3800D6948FA803763C01EB5A627ABAAFB2DB075C018EE1141A4FEC70A58EAF
            056216BE6E247E16F07DACBE0EC76FE87A953318F1D1980D6D4BE30BE8ABE376
            55C6CEFE5D5EBB69B44EBA0FDEE5B8571D41F6BB23B4F7788EEB94ABE90291E6
            6ADFCA74C4F5EC1C0B710B8DB33A07A3BFCF453DD00D7A25D685DF71F9294363
            F1D55901B545C5D1EDA47199B4AECA795247FD2DA12B750C280F4B5C0FFB68AC
            50D31127A5DC2A5ED8A1B2BF5EAFECAFF171DA3D6D123D797C4BF3F2F876C5AB
            65FC89DB5CFD9872C88A9D3401B59FC71F3D8E9BF17B57EAB8FADD31D2FBFB04
            9D3B3DDDB7E5F2781CDAEB1370FB3B6F403EFA9B94C898E906545CD48EFD2B1E
            43B193063D2AEF99C9AB7C98BF47F04A1D4FB843CAE503575DF99615788E312E
            B399EFB5A00F395F459FD0B1A9E20DBDFD56FD71C7FE01F57FCAE32976D228E7
            A8E3A0CA917DCFECBF5B47E504F1F91D77A89C9FEEC7BA021DDBF4E37B2DE283
            6FF4BD1CDC531D64D7955FCB9EEFCED783CAFEF832E5D41D3B6954269F772ADF
            CE77FA87B799933A06D406BAA7C7C767D7ADB69353FE4FA1E30773CCECDE6A8F
            DDEABAEF255A8D5B7E5FCBAF64E9D6AEB7A4F1B22B9D9CD6F1F4B9CC775DD9FF
            37180C0683C16030F8BBA0EB185DCFDC6B1ED9ED498C7590BE2B65A74C5DAB12
            EFCED682EF016F415E8FE7B0EE3B3D4752A1B33F9C00E976ECAFB116D63B3CF7
            16F47982B7206F168F244EEE311BE7B4883D3ADFA550EE56E315019E759FA33C
            B4C7203C26ABFCBFEA334BAB791343A9B8182F17F93496A31C72C729693DB5FE
            2A2F7CCE8E5E905DCB51B94ED09D31718E47B9088DA5773EC3B97BE595E10B3C
            46AAF5F3F38DCEC156FE9F72B232BD6ED9DE6C6FFFD88DD8A7C77CB16DB66F9B
            B60227E27162ECADEDA2D38BCBEE729D60657FECEA6566B1FF158FE8360A3007
            A86C7A929F7341DE5FB2BCAB18B0EE0FD27837B1D6ECB7A32AEE557D8DEEAD52
            AE25F3192BBDB8BF43AE13ACFCBFDB5FE709B7DA9F7E495CFD51F6D77EB16B7F
            FC0679A9CF235FB7FF6A6F077E447955E50FC0AE5EAAFA9E6035FFA39E708CBA
            07E516FB6BB9EE876FB53F3AA41CD5CBAEFDC943C70EB5B9EE77D9C9077FAEFC
            9FCBEB3E3FD34B76CFE53A41B6FEF37D453AB7C8CE5FAB6E1C2B7BD1FE75FFC3
            3DECAFF3BFEADC72A0B39BF771CD93BECCB35D3E3EFFCB64D17D182BBDF8FCCF
            E51A7C4CBC85F5E2E0F530F6FFBB31FCFE6030180CEE856CFDB78A6580B7F4AE
            F98E673A85AED7BAF1B68A9D9E6057D7F72C33CB4FE33FABBD91015D97BE055C
            39FB5081F8D7EE7ECD5BB0A36B4FFF08FB57F969EC4763157EC629E3081DC42D
            3C9E0E77A6BC2EFD8F3371CC7D950FE39E7F2776AA75F0772456B192AC6E1A93
            D176E1F228B272B2BAC2FFB8AE358EEF32A9BD88533B57B88BCAFF6B8C5FCF4B
            D1CF94F3AD38422F07DDC19D68F9E845CFD5A01F97278B39EA773F7F4B3BD278
            3AF2781BF0BA053C96EC7C40B60FDB63B3C4CFBDAE1587A7F956FAE079E2C615
            07BB637FF7FF40DB968E531E77CD3842071C95F271AEC3EEFF5DFBA3173D8FE9
            3207F46C8F42D36536567D65F6F7B9889EADABF252FD28B7D8E9C3CBE1DE0956
            FEDF65CAF65A541CA1EB8434DDFB1FEF617F64A2AD653207DE92FD2B6EF159F6
            CFE67FF842F597BA8F029F547184AE53FC7FD7FF03BBFE0EDF94E93C9BC3EFF8
            7FAD5B26CF3DFC7F66FF8E5B7C86FFF70FF5F773B07AEE50E7291947E8E5E8D9
            C1AA7D7B5AD785CE33ABB3996E37C56AFE1770FB57F3BFCE7766E574F6EFB845
            BF77CFF9DF5BC7BDD73B83F785B1FF606C3F180C0683C16030180C0683C16030
            180C0683C160F0F7E1117BD1D9FBF491C17E13FFACF6BDB3C7D2DF6911606F4C
            F679843E756FA9C3DF695C7189EC4BF37C7DFF08EF00D20FFB379EC953767539
            CD47F7EDF1A9ECAFBF63C2BE23F6D9E93EB72CCF6A6FF0ADF2777BF5D586FA1E
            1087D61BDDB2874CFB04F93DAB6D57E8EAF2C832755FA4F68DACFF38D8AF96E5
            E99F6A6F9E3FBBDA1BB26B7FDECB44FAF8DFDFB1A1F67F6DBC86FDFD7707D43E
            F4C30EEC23AEA07DA9DBCB16D7F5B7453AACEC4FDBA14F3B3CFFACFF739DFC79
            979BEEA1D47D9B01DA9BBE6B897D7EFA8CEEB1D57CB54D9286EF273819435417
            FEAEA1AC6F2BA85B579EFA82CCF68CBDF8865599E4A9EFEF5199F5FD7227F6F7
            BDEE5CE77FAD27E792749C5459B8CF77F48ACC7A2E44F3A53DA8DC577CD3C97E
            713D5FA1BE0079AABE4DBBDCF1E7D9D901CDC7F796AFE4C78F6BFE0174A7EF62
            533D32E6FB7CA5D2B1CF79B44EDA5F7D4FAFEE65D7F994E691BDDB8FF6E0FDF0
            744CE09C53369F716043FFEDCC6A1C66FDB4339623CBE9DCB0B33F7AD5310BFF
            E9ED48EDAFFE5DF79A93E789FDF55C22ED57CBCCDE5DE5F3ACCAFEFC4F3BBE32
            2740BEECE3407E74471BCEFC3ABAABFCAAE77BE5DD7581CAFEEA37016D318B15
            E899515DDF50579D1F56E71B32FB53AE8EE57A5DCFA57A9FD2731F9DFD91C9DB
            D733D0C55D76E71691EEAADCDD7877D29EF4DD3ADA973EDA798AC160F0A1F10F
            88246AA2EB77BD16000004626D6B4254FACECAFE007FA1030000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000000000000000789CEDD7
            6D4C956518C0F1073AE78820708EC01942E7C801147073C8215ED63944C298A3
            8D8D68B5FA90AF10648304B58D406C146CCEE987DADC92BE446FAEC9A4D81223
            6424124E41D4F5BA45AB7C097C599618A072753FDBE3E6073E34A03DD1FE67FB
            EDDCE77A9E0FD7BDEBBEAF73DF9A886833B014171484145BADDEF2888847CA23
            23438B8383AD257EFF4CEFE2FFC3B67ECB968CF2F8F8BD950EC7C04EBB7DB4CE
            E91CAB773A075FB1DBDFAA7238FC151E4F70595191D97962FE4595F97C6F562E
            5F2EB5E1E172202141BED8B851CEEFDF2F1794E39B37CBC1152BE4D5B0B0D62A
            B7FBE1173233CDCE17F3C7B1C9E7EBD9A66AFFBAD52A9D696972A5B5556E0D0E
            CACDFE7EF95DB935342463870E49575696345B2C67B7B9DDAED2AC2CB3F3C6DC
            054435347CF0B2DAEF4D4141F2F9B26532D2D8283FD4D7CB404E8EF47A3CD21B
            1727033E9F7C575B2B3F353549B7DB2D7B6CB6EE1A8FC7F6646EAED9F9636E1E
            7F29395976399DD2A66932E4F7CBB9820239A9D6C209F5FBA4D2AFE8E3BE458B
            64383F5F86D6AE954F0203A53122E2E9CA952B35ADBBDBEC3960762C457E7FCB
            76B5C70F2C5E2C5DAAC63D4B9648AF51F733CAB0E18C11D39FF58685498FAA7F
            8BCDF6E9CEB8386B11F78285CAB12135F55C5D6CAC7CA8EFF38C0CB9D8D929BF
            B5B7CBE8E1C372B5AD4DAE19F4B11E1B55CF7EEEE8903E7546F858D3461A6262
            DC65AB579B3D0FCC4EE6D6E4E4ABAFA9FFFC7655FFF32525F24F3E3794DEBC3C
            F94CD36E34399DFE8A9414B3E781D9C9A8484E1ED3EB7F54D5FFEBE262F9EBEE
            5DB93D3525E3939332AE7F3F48C526EEDC915F2726E4446EAE1C57F56F763A7D
            E5D47FA1B23FB366CD70BDEAFFC70202E482BA037C555727A7AAAB65A8B252CE
            5655C9B0411FEBB1D33B76C897353532E872E967811F77C7C4B89EA7FF2F5496
            1C9FEFED6A75FEFB2824447E513DE092F28732A54C2B629836627F2AA3CA65E5
            4850D091EDEAFCE7CDC9317B1E98BDDC4D2929D2141D2DDF1AF51D57EE3D50FB
            FBF4D86D637D8C287B9DCEA7CAF4FBDFF5EB66CF01B317A89596BEFBA2EAFD07
            972E956BC63E9F34EA3D6DB867C4753795F7C3C38F55C6C75B97E7E5999D3FE6
            2EFCB1ECECAEAD6A0DB4A835707186BD7F9FDEFBDFB3DB4F572524C43E919E6E
            76DE983F91795EEFBEB2C444698E89918EB030F9C66A954BEA5C7859F9DE6291
            A3A1A1B2273AFA9D8AC4C4D842AFD7EC7C31FFAC51EBD6799F5DB5EA0DD5DBFB
            76B95C57D45A18554EED76B9F655C5C7673F97921294EAF3999D27FE5D0F6985
            85218FA6A7A7AE4F4A4ADF9094149293966609CDCF373B2F0000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000FF5D7F031F143A6D952AB7CA000004796D6B4254FACE
            CAFE007FA2360000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000789CED9A896DEB3010055D481A492129248DA4901492
            4652883F36F8633C6C48D9B164F89A070C7490E2B1CB4322B5DF2BA594524A29
            A594524AFDD7F7F7F7FEEBEB6B4A85DF83B21E974CFB12E95F53559FDD6E37E5
            F3F373FFFAFAFA737ECB75A71E55D62D55BE7F797939D863EBF4AFADF4FFFBFB
            FB2F4A75AC7A3FA3FF69FBCFE0FF993E3E3E7EDA0073016DA3AE2B8C76C17585
            D591F815CEBD599A75CC38B3B4FAB3754E19D23FA457503ECA314A73A48A5769
            56FFE7FC91FD5F754BF0451FFF89CFB8882F729CCCF9A3C2885FE29A674B9557
            5DD7B19E99CD45591EF2636CCAF32C5BA69F549C591B48BB54BECFE0FF0EB69B
            F9FFEDEDEDF08E887D78A6F7C74C237D419B20BCD2E29CF647FC9E561DCB37BC
            97915EF77D3E9369D29EBAB22DE71CF8E8FE9F69E6FFEC3B7D9E4C4AF8B0EC58
            ED26C754CA50F733FD54DE23AFF4DFA81D67FFAEF04A1F1FD6F96C0E201E65E4
            FD27EF3D8AD6F83F85CD986FE9E7F96E80EDB161F6EBEC9BF4BD7C37188D15F9
            3E9AFD3FC790F4559625CB3BABEF128FA2ADFC8F2FF16DF6B59E4E7F2FE8E349
            8EB5D9F766F351D683FC7A7BC8F13CD364CCE936E964996EF93BE8AFDACAFFA5
            B251BE03966DFB7B7BF735ED24FDC0FB0469D1A678E614FF673CC624F222CD5E
            BE253DEAFCAF94524A29A59E5397DAE7CD74EF652FF9D694EB2097B0617D1BCD
            BE6BFAF7D45FB5F679B53FAC39D49AC96CCD7A8DD2FF7D6D23BFF347DFFC4B6B
            21AC9BF4F36B28CB39EA47FCE331BBBF94DEE87A96D72CAD51BF26EE6CCD6956
            E6BF8AFDB2DCFB235FD63CF29CF6C233B9CE9E6D24F75E39670D977B3926B077
            B326BCDB3ACB99EB89758FF566D69AFABA5285F73AD6BD4C2B6D57C7F4199057
            5EA31EA7C47A25F74997BDEEA5329FA3EE976C6FA3FECF5A1BB6663FBE6B34F6
            57BCDCC72DE823ACF3AD093F562FEC97635EFFB721F721107B1975CCB5CAB455
            A6D9F31AD9B7FF13419CD1FD91FF47653E477DFE3FC5FF197FF6FE9076E29CBD
            198EF833FFC958137E6ABDFA9C977B02F87A54A7F441B74F5ECFF2CAB0D13E13
            F7B33F739D798FCA7CAEB6F07FDF47299F50A63C2F31D6317E3296D19ED7869F
            522FC21837F88F001BD3BE10736DF77F1F73728FF298FFF97F22F328F5FBDDFF
            B3329FAB63FECFB91D3BF47E92752DF5F1297D83BF88CB3CB655F831BB6718B6
            E4FD3AE761C670E262E7B4357B9DF833F7288F95837F6BF1216D276DCA9ED9C8
            FFA3329FF32EC87E5BD6297D47DFCEBA628FD15845DC4CAFE7D7FDD9FBC19A70
            C296EA9561D483B9A4FB37E7F2D13718CFF7E74679F530DA40DF8B4C1B133FF3
            9E95B9F7B54B6869BD403DBEF4BF524A29A594524A29A594524A5D4D3B111111
            1111111111111111111111111111111111111111111111111111111111111111
            1111111111111111111111111111111111111111111111111111111111111111
            111111111111111111111111111111913BE41F87978E6AD93B8E9C000001536D
            6B4254FACECAFE007FA585000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000789CEDD6E1698360148651077111077110
            17711007711107B1BC810BB7A621FF8A09E781439B4FFBEB4D6CCE5392244992
            24499224499224499224499224491FD1711CE7BEEF4FE739CBB577F7BFBA4FF7
            6F5DD7731CC7739AA6C7CFEC18FD2CF7D4BD7516CBB23C5EC7300C7FBE8774EF
            B263957DB36176ADCDFB3DB57FD537BFFE8DEE5FB6EB7B5639EB9FE57A9D7DFB
            C6D9BFBA5ED3FDCB73BEEF5FFFD7E7797EDA3FD7ECFF7D65DB7AEED7EFDBB6FD
            FACCF7E7BFFDBFAFFA1ED7F7ABF740AED577FB9C45D59F1DD76B922449922449
            922449FAF7060000000000000000000000000000000000000000000000000000
            000000000000000000000000000000F8403F0AF9ACB852DA2A6600002A176D6B
            4254FACECAFE007FD4F000000001000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000789CED7D2BB8EC28D6F692482C1289C42291
            4824161989C422239158241219898D8C8C8C8D2C997F51FB9CEE9E9EE9F9D4FF
            D4885A73E93E557BD709B02EEFBB2E54E6E77D369E00DAB3912DC6D7466087A3
            C302705DC5056B00DF857EC3F3621DE0810A1001B60A1BD09E24C177DD93D9B1
            84C1F1CD7C73FCF1436F00959BDD412BD57133B6BE6C4F1514E0789D40E128E9
            30F061B9AF2B3FF70912A0DC542CA45F8D03AF3781B8735C9DDBDECF985E426C
            3129FC4311F395D20F0F2BD46BDB28EE46794E2238F596645043CC5F3916C8D2
            3E4F0630266CAB34B88F496D2BFEEEEB6E9077EEDB47178F72C5B0F88D99E001
            3C51AA8371090FD114092BAF97B28548937D0CFAA1AEC165A1B71D7F718FB9AE
            7E7E825B292EA335638389362CD6FAB8C5C0C1826D0E9E1D04754FA0F8EFA839
            705CF8D3FD3C2F1B0F2F3FBCFCB7B84EC43A129E934DC29B057029B6152015F6
            C49C2D1CD51E3270C0270F87754B716002BEB4CD5FB7E0DAE6C01FD52FB899FB
            36FC341D3C7E00850BB41E373753EA1B81C7E14EDDD54251D7E1D6EDF3EBA7A8
            94754DE0F77B8F8EFB35C8252E42A64EC98A0B186B3A18096B9B4EC0BC6D8139
            D80FFCE7022AA7758155C57C32A886D9253BD1EF11819BAB1DB85D46E161D792
            29CF0BAA524525485763304D6703C63EBBF8292F746968936698F5D509D1B858
            863ECACA1CA812CB45CBC5F2E3291596D43C0F2CE936F67334C5E1C07FD6359B
            7AE062F03FA4A24A1FF0E0F65C1B3C194F1C4D254F232837E436E03AA7163D09
            9DAAEAFDD38B075941A3F7C283480DB6AB08904CA073369BCE034D8358EAC8F9
            4263589D26C7984ABD13740465BB2ECAF612FCA8CF09332E186A652894CF3FD4
            3C3F9D2D31E924709D4F013D00FD7F78141A128C0BFFDAFD091F5D3C4A74C2A1
            B756679B9A607C492C3CE4B8957DE046F30E516A5DD06F255B5061D1FD018836
            FD18581259BFCD3CE117AA3F10A8596F680080469E17FC303637E181AD1F364A
            46F197475BF085057776299ACF373F2C1CE440778E0A8D066E4DE0C7A6DD136D
            CC05CA6B3E3FF5E8C94CDA6AEF0FB3153D80DD0FDA2577835A88697A46547806
            8110F484241181AF6B50F6389B45B7906DF2F8096A414F99F1D4D7FADE80AB9E
            1C3E7EFE9286E5DCE0D88691BA06E94239FAB5E209860BD6A4023855ADAB4B1C
            0E43C376B46A62EB0F4C0BE8E5E743BC02EF8079AF05A10BE71E8D3BA46D176A
            0B502ED4052097F8E3EF446BF115C2EA77FEA155FF45C2C28033F4DCA8C19491
            95923878EB55C0854ACAFCB973128FA312899E5C84B3080EE8C99F8E2B3B067D
            070473AD184610E31D51281E4B49ADEEF7A658DD9B84C6A80AB9310BCBFAFE2B
            4B8FFAA8E864588C1F5D3B4AC4A38EEF63088878249DA744D1D7B7DE0F109EA2
            13586069D71E20ECA8EBD110406CCC8FFB726EB06D2481A8C65ED739CE84EF7A
            4247CF9EA0513D15C66E6610E46B8444EAF6AC653B0A3CA8FDF81661D3FC3E2C
            B5E2A29E9B6AC6EF6B8730429F5B7028F5E224BF1D00BA87C7A091DBF6CC70FD
            340C6ECB19CB71609458C693F909FA76CFB5F6E818D92E78F5486E8CFB8D6F72
            9F4ABE80CF35ACF1C1E0FF48E01C75A989F1EAEB87978F0B66E0A7160CEDD7D7
            61EC189586895B5A17193A3E3CC74D404AA339F302FD02ACE224D3715D1501A1
            007D3D4885160C6B04D0FE33C6CA18BAE3AFF9E9B2BA74BF51933D7F82012C09
            37C6C706B5DFBBFDECEAE7730DC43E90E3A233F8B6EFDEDC365BA6D16795A897
            0C524C8DD88DAAA8F911AD3F17B7280C8D2677DD2E3743237E427B08825DAFD3
            0AD7E29755D45702B20C3799D2317F6A6B7E8265946347BBBF7216CBC7F91FD0
            E344D82E1B123DF4CB4BB4DCEEEB08C540DD57DDC7B14D1203FB30E5809003E3
            FBEDE8E4BC30CE5C06DAF2787F90F3AE76CF71DF4E5AA20B3E2304C60D83848C
            E04245970999A5299582BA2679D8417D74E53F42FBEA0B59EC6D28C2574970E1
            81C9B1F280F10BB87CBD32972BE8FDE05C32B7F620EDDE29906CDC38B7D6746C
            18051CC1405A2E42BD80A3EF18049565F1858B8D835253DFF481C6836D3E6498
            4981E9FE6CFEF4F2274E0D618664C4A24733B9258D86BC23AB293FE8BCCF2405
            01731F1CDF09035F353D13B2ED591CC74252232D6B227147502DD06512FE22E7
            66ADC108C2E125D6A92DCF93331E37EAD0E4CCC838D44D39991981CF8A198A2C
            1BACE8E45F2A6E3B4882C1FAC6451642C6B1861DD6636CBF7EF8CEEEB1E70DCB
            9D5B838E2F73619F67B8491517450832E52C7A03D231DA1774811B3A926B4CC6
            D3E7CEC106A1CDED1CC899080FE5A38B4729E61CD47B1237CA6FF0CBC56E64A8
            F8A4E8B7F0E1957B4072F550983E10C66BC2778C6BD7BDBEA10B23B80F6B5817
            66799112D645C7F79AC841A9CD42C239C2754D10B0DBDE34503DB95F04D36C92
            90C667578FAED887DD4E9514D523965F6E998747EFA47003700B2C5A851E12FF
            55759B36C893F7C356A69BD3B0B8E530454B91372A7CB7FD185DAF7B9DFC3735
            465CE9D4B6BBFA7A51D815A07A21E182C70709751548803EEEFFF3A675709AB2
            DAF6F554D9A3BB6F33502988F8B45BE05ED536E3D6DAF3E360202D9A642612E1
            2A3DB625C4C0CA6659923CBF5E9283D8B7605F369DA8DFC87C681DB8CCEB0533
            D8A13E808432201950BA10FA71FFD7370715CF8EB30BFDD50EFC2C4E73BE6ABB
            46993D42B58AFC600BA8ED81B39543A7F2F604698E5592290152E9908F404CC5
            DF06D2AE848BFF891D02B7C7A76D623C32134648935271B0B21CC3B946BD1EE5
            E3F8F7581CBA698DE48EB2F54F6DAC4741FDDD10B7F4D27D3AB62A1ABECB1375
            0CC46605D83A1D40CAAB5248992E03F2D9EF8AB036C2F1BCB1C3368E6A90E501
            A763E6474F704F2D0D10FAAD361D4817D2FDFADCCA7F4B9DC94AE6DB55C0CEEC
            163ABA4AC783BE9D8AFDC9763C677A8EE38CE804F120F1FF0831462A716D992D
            3B930D49F28D1400370D3F03DE1EE24FEC2859720DD96465C70ACFC94606CA17
            0DE59909D2FAD1A5FF9672C5D84896101FCBC161ECC7C7DBA1E8A53E18C61000
            2CA195B8AF33FF8B1B44EC5A088BB945F1CAC6AE01D27171F0ECD837701B813F
            B883C88CDE4BAC0690F7C5250EC8A724813B0FE2BC3F1EFD51AC72188D36B370
            50033760BC619986B8E95E3D840784FDC952E7B65F1786F599B3296DA384C73E
            C04433231EC2A30CBC5F270DE749FEC21DC9AD750FCD8B43C1CA2D528D6E1065
            E3AF84B3B2CFF31F737395C0EE4CCFCC3CC8AD2F13B5E01B52297C4C745F31BB
            E9F2C13C75F57D450A44C87A6CC2F1241448D3110E2BEF4E081D5F1532ECBF73
            076301DBAF2DF2724891562EA019B3A588F41AFFCED4D68F278091EF8C998528
            7D0BE06F09B2ED3A5DE8ACA7DB36A746686C77B186BC408CD27AC67B36BA505F
            993F0C01B60D45EB1BD2DD18D068B3A2F6DFB9A383C376A2E64BAB0C2FFB42E9
            224DD2FEB2683BC0D7F1F1FA17E704D0B1A16FBFEB296752026D20C324AC35BF
            2C2094458378FC283FAA3A13B667C055EBB5851746BC349E99EAC02009E8E016
            08F3B5DFB9C345348C81062196B3713F106CE4980790F541AEF50E889F165976
            B4EE733A6D521EAA284707FFB05ADF79DA4771842B773011294E7AFBF6E7E175
            8859F42DC52695A78FE8C022A25910093D274986FDCE1D8338F0B7E8187BBB99
            6D881B4C2F7E84B98F1983C221FE8FC7FBFF2EE342EFAEE0D8D1CC413DA89EF8
            E7BCB15999CB0C7C7A04F4F03A66891B23C2AC7F6F68B932586A81F8C7BC497C
            31D6D869331341287CF9A776106631C50313A5D60D4E4B80889A4CC0CDAB1ADA
            2E9FEBD3EB3FD272D95DC3714253A05E236F16F2FE2E6C8025047A02E2E2818B
            0DAFC4F759D2E37E6988E4948350AE008871101EEB7526372884051CF9553B42
            02A1926C207A46EB78D78E06B381A28B4D9BF7CBF20B2C7C50660C56F5D6A0F6
            6B8291279B4EBAF462CC942FA124454E95B9AA0A480341D769DEFB510B3D8275
            2D1F2F54E65141443993A3A8D267D5EC57EDF0E025595AEFAE5C809FDA61D4A5
            A4E335904FAD6A72A80FCBD1F1A9F8752239E3D642D87A7083CCACD6766CA5AD
            6C3D0B83108F1E15C9B859ECE8C7799F15DCBE357403FD85A6D2110BD76D4583
            817A9E2BFCAA1DEF4D1BB1BE8B3EA84CBF6BC73D8B72720C348D03F9ECEAA7FC
            142F67FD0F9A45C07212FEC07E508618A66E42DF5BA0AE5C675B157BA1AB8792
            671AA3E359DB0376529F57271B86870A7B4665B06D31EFDE018C7B0B02DD77BE
            07034CFFD53B901D37A8262491E7FE78FA63DAF8C3D0309F0B818E9E6EDDF689
            F3ED2611FADA75C540357343E81443D5B16D9CF11F38481883E36566F1EFB9C6
            740C92CE3C504A5AFFF48EB040838FEF90F9C8DCFFE81DA1BB16349D4B7CAE8F
            23600E177D17619F6B11524EE2FFA027977E495521C26BF2570180814C8C9B5A
            D7F54498044E4B95C1A505F7CCA155E3060CA39CCFC4F7FDDD3BB49A67CC12EF
            4C7E61285DE5AFDE21426A76E828D166F2C7F51FA3BFB9F45CB7F342E5057D92
            417548F752A1A4A01106CE0200D567EBF798EE1A4D1FEE0BA83C37870C4F8BB7
            3AC8EDCA5BF76D3675ED76F68EDDC73B338EE6B53DC8FCEE771DE9A7778C6E1E
            E8FBAFFFF8FA8F9704A4A433704BFECE4DA2A4B6A583A8AB7BF32E00740BAE22
            A103F36E749A1A3F13E0EB8D6469F1B062CC4336B3F33DB0CA4509B319A01EAD
            1ED50E852C80A51BD1AE4FC80AB29CF530B968FE7687CB47178F923B1E3DBAEF
            F54D5625A513F6F79BCAAA8872FCA700C0E4C2349D48180D1D3872E4D9D4064B
            EC8D80C978BAED411CF43ACA320DDA1165C02EA9AC01D7DD9F304E3C679DEBE4
            83F8992788A6CAEECD36A3E98725C1C347CC31D6D6B76D7DEEA15E6AAE6EEDD2
            BDD353FD300C437A018BC7ED4C588633FD9CC85583F6844D3B5E05E2FE5E157E
            5863B0BD8E800161011AE876034748057522E1E70D318AF36B4ED74BFD54823F
            2C88D9E772833DEEDC8E86587D364342105736DBBB009046DF17A85CEE33966D
            7B34215D39FFE1BBADD7DC4A346EE914D813354AD373847782DC5E0CAA449FF7
            68A80F828DF48C7AF682BBB6A3DFFD38FF95E01C50EB945D977A9D17F0F3BA31
            B61B78A5E27E1700FCB54A382363BE2581CFBE13AEB763467B64F3971BDDDF03
            1DBABD6F1DF7884077C53089517350AFE3B9129A5F15CC81CE203F0833794232
            C4907B7CBEFF0535B3A7B8877DCB3E787B712861BFB2DBD18261A13F05808ED0
            FE519325F2A7CC6CC1ACF634F482A4CF82786D5749D7868047EDAFA643E81AD2
            F4EC3112EA129208DB126BD751D6FD8C33694A681BDC2CC7FF80FAE3FA891A4B
            BA9A5288F7C5C4F0A215C4C2C8F6C84F0160FAC8E785CAB2BB868F3C21F38D5B
            109EB84E77D9F4B661C4DCF8B6A25A808EC078895C5274769A01D25E5A4AEDDD
            615C2801CA1EC85A995045968FEBFFEE20318A9ADEA305A1688EE0F79DEC7906
            30F75300904C21C8790ECD5103500FCC9E10ED235240D3B12634AF619F391002
            2732C9019EC48BE0B64915AC45C73858C9F84972D5C40A34A813962A799EFD62
            1FCF7F8BCBBCD31A2F23890D78B0DDD1DC3BC632527E1700AA8B01F5E219D6E1
            4F37CFEDA268EF93D598558EF35E08A76B04F40DBB9AA5E3A728E4BEA02CA588
            9F321887FCD729CF4307F73A28D9903B971C51333EBDFE34E129FA2588F9D462
            36EE17423801FD5CA0141FB30070B5F59AC9ECAB653CEABAED53E9B9109082D8
            ECDA2BD36A73F0C4708C84B808DF253C2619747B333F8CA308AC7C4E06297037
            116299D4027FEEE3E93FD461A469E44413B5576C087F921601A1BDF08858979F
            02C05ADA3E3B75F89D29A46B6F03292357E1C8CD539A6EAE6352BD78F4947B5B
            C073587631A4AC393589115FAC1AAC304BE918F5C1188A11B6D59937DA3E9E00
            5470A135878BB8D9B4A46C1A33A553FC22D89DEA4CEEBD885890EA85E79DAB5B
            E1356DF6A1F80E0CBABF51003D22757DF691C670CF982A788D62F6D589BAEEE3
            97E323694D2BB3F940BB5A219009FEB7CFAE7E6AE0D25994DDAC151891A1B4D2
            241E3F358A95A06D0674EA75885D2087258E408EF7DD853A0E346838DB83B898
            A1BB7475EC1733C03BFA0ACE914FA431412F728BBF04BE99050A1BC611CF522A
            35C0C7FBFFCBEC69DC266A2304591E323ABA245A082861AD64E640DF3E277A0A
            9E140684D74C10ACAFB3ACDB0217EB87B6A9BD365A90D1C0387C601BC636DD22
            02E58C580131DF5F800F7A0527100DEE462DA9F7BBD18FFB3FB0FA585E02F20B
            413A3F3108A2073BD8CC682F4B189E564227F5070CFC764F6E121F19CF044653
            F282BCC90CF506C6A4EAB0EFCCDE517B3D6B683799C0174DE5AFC0775851F970
            FC5C76EFCD93CE4F2FFFB62EC5F6DAF1B90AF48D4E33B7CD484B52F0C96C8A4B
            96229B711D0FF2941E895E57DC04B36881BC317774F91EE3A00B68400702A7AC
            D133F065121F36FE4E7C969217B6C1A98B493B79EE8FF33F1F0338745B06835B
            E921910BFAA5B5242C1FCEAE4CADB76596228F057AA6E52549DE8641EA6BDCCC
            171152E46C213375FA38E0DA817913DFEB3F135F9E57C5E9BD2983416243D2F5
            E9F54FF921727ABF8461A2A43553B1CD6ED697A3B3881123C2143CFD3433798F
            DC3622AA15A0D252FDEAD1F4DF834381825104E5BF263EB85B8FBC230A420048
            CDC7BDDF7B76A165E005D76B4FC3D754C96C71288F554803F0CDB5688F0F0CBB
            DD943810BA2C4074B0B5F6C8C3D5824CDB7B7008B41995FC1F892FD82ACB4C22
            8D14645F790C1FEF7F9F6B2C34EE0B47CC96FDD162443E2CC1CF2E6F6B1222FD
            443B867C37965B2E151CB544D643ED17419C9F11E4238969C7E6E96CFFFCAF89
            CF9FA149D6ACD016F208E2F3DE1F44BF71BD5D2BDE1865450995F2965FAB2D2D
            A09983A60BDAB063A91C9BB3E8E7805EF8BFA54CF4129871B1317E11EB104390
            DF4393FF94F89E439339A18E08674E8D11E4F3FDFFFB1A93F548C8043842166B
            68EAE7AB4AC18E235AA42D60FA56816FA7994DCB61203972181117240013EED5
            BA14035A2DBC68F36B68F21F0A1F3F439324B709FB5E96F174C48FF7BF396428
            91381650DD855DDAB69AA3D7775B12A201776C18E9CF3BB58C6495D46E97D786
            F46FCE4BABE88D64F90C481AA6DE842844FAAF85AF9FA1496EFC49CC204DEFE3
            FC5F2800F981BC0E19F01A9C9218EEF035293612482FF6F5CC59CD3187B820B1
            5152E68C6B1F2C6ECBD6FB5848BDAD06CA89F00E9183CACB3F143EFF189A6466
            930401E72636B37FFCFCBD5E457F154A966D8B1214AAE974DEC87BA54397B59B
            BDCC43AC026360BDEED930CA85761E351DC3C2783CE483F35C395902B7DDFF63
            E1FBD7D0E47D31DA303622D7B421D68FF39FEB39EA646C3A27960CFB314822C1
            3C484EB602265D0BC435CFF68F36B639C7211649ED313B2290C91EF8EE597841
            CFD74B2D9779F57F6D7C687F1F9A0C641C0DA2225DF0CFD7FFDBEBB90855B92E
            616BAB676262773234AC8DA6FD9883C06A2DB920510EAACCC2004F64962DD604
            D6C13A4E8A14096447A797CBA54DD9FEA5F1E5F8F7A1490956F8473DB357F87F
            21017236E99B77D14833F3B118BB16FBD27022F11DD7DB8B170C01B9A182A323
            67362A78A5391FF0AE84EF6B7B4890AE3C5790A8F608EDDC421651DF8D4FE7BF
            0F4D560411F9857B4B68F59F5E3CCC467F1589570D1D3CE4B54CC086C7FD3A77
            247CB06F59809C2D515D3C13CAABCDDA21E121E59EB9FBF046CF1E7140107D33
            66A152F8251DBB988D6F15C4BF0F4D8EA3D00672AF44F5F2F1FE0F2BCB4E7CEC
            59CD59FC998E36FD6A1B97720331D131156B34F8FA692758C919FC66835C3ADC
            65AEDEBCF720DC7EB950399AE5D231EDDF8D8FB30AF61F8626378E3851A16170
            65F5C7F1EF86E8F6883520396F73A64DDA799709F54B042DD1DB758AA4751639
            E6DC074264783748875699BED6D826A65F0FA8AF9D2143F2A36C0118674C0E20
            FF303489B17FB77953F702A57D7CFE71D9B3DE6BD0F0EC01D9FACC62AE733A01
            66BA272FD0FC82C00E1DE3BCB34021FE5D25B983DC7A23D73DC44AA473C76033
            977F5720657A3C8D504947F20F439382AEFB30A840E834EDC7FBBF0B03D5DE1E
            FB35B8023567B59578FF638EED54BF47F4DCFB5519F423AF52D41B4343C63F74
            6478C71CF486F84C608CC68138A7F5EBE964677354E23F0F4D367D2C0C025F9D
            9A93201F965C826BD9AC04DEF89E6C74CE846CAF73A08B3A6D2232D7E335B762
            01655C5D085CF20CCB9BDCE47B7861DF4C6FB98B51D37F6C50774B378DECE93F
            0F4DEEA589005E612CD51F5FFE6C6228D4C031873FF1BFEB8306EDF30ECF3393
            1D84DD8C5E37A2DBF63AF01085CBDE83C3C35EBA7573ACCF9A7142B9382AC18D
            E8688047788C1FB059FE0F43936D3502834D7EED7B531F67C0396EE891525896
            1D437D5BF9AB8B179F68074FCE74439B9731235733E8072A9AFB3A3BBD265F18
            874714DBDB82B4269C487C89DDD0E0C1E835824C9189FF3C34C983EFF25C6205
            A6FBC7FBBF861197443F5D664D7B56362A8253E43C879BD9DB65998D302CA021
            ABD80D41B4CBD8BEBCE7F685E4A1F68C4BB8089F6DA49C6D9DC1C6DF8DC3728B
            9DBD4FF76F4393ADA49AFCBC32890A081FF77FD6E12383C3702724B44690CBBF
            4021D27B309E17568411A65957A9D8C26F65AD2CA98A27AA8B4827BABFF760E7
            72FD31CEE2DAE81583239ACDBF0F4D5253961ADD101359BA8FDF7F925A421DD0
            68C47C9678B2B748F3400D36DB597A69571F6C84775113C10C111CE17D827971
            0F1773E0ADECB32160ABB31F7E7923A22D4F18DD0BD591AAF6B7A149A25895F7
            906DD6CB11147FBCFE07F1A8CC79CFF181D1F59F7CEFFC2A306F40A2811B5DDB
            93895E2860500F11CA71EDABC28376B6AD6566B701E9CF76EE279A4F413D4280
            FB1E8C83DD8270E4EF43934A230ABCA8100CD69E9E8FA7FF7195E635B10D52D1
            C3EE17BA80EB81775626ED85290CD4A983D96E40706FEF8DE7B25DDDCC7B33AC
            76B63A0BFA0E18C7FAB586DEC35991E8CD662A6157EFD25F8726270A4A6B306E
            A589A2AF44B878E88FFB7F0B945C2F4893DCCCC9440CE17503CE710F5A965CDA
            8C472BE595B5580B7FEC5AA5543E7A271137F951878171119B84B98EBEB9C98C
            ED02234BE2522EF22F4393BB0756D6DC67C751D7C8ACA8E5E9E3F31F5C0BE210
            EC60B8B73F64DCDB173179B394E5754DDB36C6B5385A585D38C3F85E7085AA77
            51EB1645BEE70D2608EF8C87AD3116667213529A03C14B69FBF1E7D0241047A4
            16CE13D3F0D4DD9C9D8FDBC701D095181E8CAFF068332781C0AEC2F894B79306
            C77BBC1C1401B19A1E1E3B3BD67E46A0F64BEE3337D06B9A1496CC753C0870F6
            B564CA8EE5E8882B43A87F199AA408990C8D52E10F91F74D7AB9C68FE7BF371B
            296E00D28008A9E604F6D4206C45030E471D1B79CD6CBD873A12CC91FF498DDE
            ED926F1FB142EC3C415C8E8C9A5C368F64F0E8FD46A6E0711FE0CFA1C9855189
            5BE2B5313C6BA8EEDD4EC33EDEFF9753257CEB82CED095EF73015475C66C65C1
            F592629A417D41B8EBE6ED169ECDB4FE31E3FD1B30C0417B1FC94BF993CA981B
            14D3BABC746AD107F2C7D064164C493D729E09110FA2505267F3FBC7F35F4C62
            B852B3A3E90DC59EEB106C3FABE290949E2921B0D65BAB8946C2E6086FD6E70B
            776926026B5E94435628744070FC5732D3F7B20EF37B68D27881489747526EB2
            04CD898C6511044362FA7805D489B081AAE93647C1B3A9F71D91AC8D5185D664
            32375CCCD8AB649C53911BC93D5CBB4602A7662ABC30E9911D03DBA300DC0E4F
            500390FAC7352872845ADF9913785191105A163E08A57E47A041651E4E2DF5E3
            F9FF6A59F4DC3797D2BE6E3BFA6E3FD3B92250B7AF78D27D1687B7951A16101D
            2FE04EE4F61800DE573ADD8A26B497D7BE86D93A78220CEAADA5D183103B86C4
            52E714ED8E94B9170C81AE63E49B85D199F5B1F1DC15FDFCFD17456C6D47C2A7
            613D8F0B176808F216C2A842475FE67585B3D7596E5AECABAD46597320F455E9
            B522157A4D1B26CB3ACBDD476EB801CF75ED2EF54458891A83C935586E141C9A
            C1A1F6029B3BDE7DB6D4AB25584F3FBD7E3226F9DDD81CEEB80746726A6AA211
            18A21D8538889B0B7941CAC6E4172AB157100911A1B3138980A9D2104990D211
            98F70493392FB9A775826229F5815AB36C183AEB0C73E1BC0EB92038B20835C0
            C04AF59A3E7EFF69B4819C8190D0F398493C906B9DED0EC2B60D88D9A4E35EA2
            53D7789A5B8BE807B2D6730E80AD474417B8E116C0E32886002B89972245A3B9
            B3486ED686415F9BE15C46B00B5AF9BDD91925D2CC1B8B92C4D23FDEFF3460B5
            04ACAC779DD71E5F7BD937A11C1C12B91022F4DD30AB59ED06F1AE4093667D98
            A5B6C9FFE7C550456AAF6DC8DA763AEF51C81E1D88BF04EFD2DE724EBEAF5B77
            CCF49D7AE02AF6B18A351C088B633FA26A1F9FFFE51894AC94669D37B5B5973F
            4B5FD11A509DD1272C20735A286F540D7C91EAC3935C2D25EAE89492FB688492
            EC7983C1F8C5F3CA5C09634B2F1709CBA75947D4BBDA90FE868D12D17A266322
            0C2AC7282CDFD17FDCFFB779ED459F71289A7907985BF5BCB21C7160E561A037
            58C4BCDDE07E10FFC1FEA4BE52AEA5D02FE6C97B68926885F1CC22A667F8C31A
            113D7708988EF7DDA0FBD597888A843FFAD3E9FFCCB69175124E1D687BDC6717
            0FF3FA3F7471AA9E886DED2CE5A275A25BF759C2F3DA6F74FF06A12BF4801421
            AB6866DAE72E325DECDDB93F8726959C7741E15288B4BE46C3C4BEEBB6BE1155
            65AD82AB0725FD9D64CFCB6C021BB369F8818BDAFE71FE974D7326E73699589B
            77162D26CE1E1659EDBE853328A5AD99473991AC7B63D781CCD6ACC7BF0F4DE6
            DD3BA3A2ADE91C76DEF0FA806E812297CE0801ED62B51DB92904BD3C83D7BECD
            DCF187655FF031B6151DFC9C70E8E8F7E77DF7AB3131F4DD462391DF59588381
            7015A471141A5D97DC738E7F1F9A2C5BC2252A261CA106B140831D44BC66F3C3
            D2B94187D9996673940CBDCB2CA883DE3EBFFE3359CF1CD49517083BE73A2368
            454CACD79D5B01524F648BCA115E47E99A418DCBA966DF7E5921FDCBD0E445E5
            EA18F1086E17B70EF4FC30AF7EC5E02FAB410EDDF2810A964BE56DF78201B110
            3E5EFFDD5759A2718622B5011213A5E23C1808D186468AB2CEEB2A6307B9BD3A
            1A78DB77847CA4CD9E77AD9725FD65685267B0E5D8FA01E6DCE664BF39E7B4FC
            CC95AACBC3769E33C0760D4467998D68E73E3E3FFFF233E989689F59446B9067
            43E32803CAB910C283AAD4958DF4D753C901B786ACD49C7CE80D113251C1FC39
            34A928F1BD3F4F471495513334850D66EB6363B3B6506F700354805961839657
            28A33E1FC7FF40AD74E358348860F04C47A6D99E7095088BC984E361EFE39AC5
            B06C1E5CA45B398263FB3236F3E2550E7F0C4D36662CBA8AF2BCCB00279B17A4
            1185069E43D0D6F134F8693C44F76E04B2EFA123F878FC97D0B30D487A35E7BE
            0F5BAA0AB25FA9CFC1B7E81BB451749CC16D89764ECB435FCCF160A08778E8D1
            FCE27E0D4D62080D730016D714504578BB86C7D8873BE2C0F76357C1178C2A6E
            5C0298D63F99FF8FD7BF76833A4F08F5B1334066BE1F83C2D252CF26C665DBF2
            F5F31D15EFC76D05965B6DD99C43078487EA35661728FC0C4DD6E4D6D94E6903
            BF8E5958D078D0A813A5E6D53DA7340A79C448184F913CE49E307C9A8FE77F1C
            1333F4A5CC1008CC5BFFF642093A7F643191225AD94F242B4B78F769CC923DEF
            7398E54AB8FE80D467A688C80C057EDF695B527A278618BC9A07C647159E23AF
            7691977DDA3EA53F577E701FAF73CFA03F9EFF6BB3DE41F7D74BC372C5B5C4C5
            CE6B409649F07C3E5E78F073B83FFD5CD5F0602C441BE8E4F5CC9201A98CB08E
            FB35AF07E99D5703178FDBFCC95EA313E8F8E7770B8044D319B54D0788E116F8
            58665F383C257C1E0013385FEC9989701250F3318685E3EE8457FEC06C6DDF83
            98938A663F349EFDBCBB3ABDF2CC810F935FA3D4947620FB8F1DFB4DE03B6B9E
            3A70CDD67FB21F0EE21C8D5FD6F9E1736AD88E71775D244687A37D1CFFA215BB
            79AB0DD7D7FB2C621827D5E8B04E87CEFE3DD46FB9F6D6F4D4302C0AF5A8C7FF
            BABBE27E96C64D8B1E83C4FB0A599552B489A534E2362B218F947D407E75876A
            B063749D43D4FAE0F5502EC55928FD78FFD78E8FA0BDD77AB53F371230C65758
            46DCA3BE6F1B038C1BBDB7AF8B337A0E8B818A8030087FB016AE10C16338A852
            A3EA47B1A2671F9B30E0F6130C02A6549755EB1AF8F284BDBB048B9D77AD222F
            34B3DED68F8FF7BFBEEE43BE51605B057B4FB39304BA63C86EAF5D9503B62B95
            7BDB7BADE7BCDED5CE0B4E1121813395813CAEDEC756ED82EC7978E92C21430A
            E69962B22EA0EA086C66D6D7E5C1F8270E84D2C15C20D79FCECFEDE3EB67752C
            10CEBCB7B89A772D2F16F4DF33DBA5F9BAF1ED4EB0EDE258289B630D838ED3E2
            6FF54D1144F09173CA19A261B723FC23307B630DC1C8C0F025B5754457434201
            13A55A8041E9CD5A36BB2CD88FE7FB78FD0B285A2587B1B5D8E77780D1C0E18A
            48620668546232F9FE3C24F7C62A63C0BCE6086E6BF7B3945FF7D79095F0ABD0
            F7BF237B442B42103C9921E2C7FC532FBC67FF03C38F60F83994AD2E5E075D9F
            8FC39F99C643EDCC2B3E99EC33EF832B9505FD35C6EB5DA406719D8784C470A6
            6A270A72AF39B5BC4644C8AC297E3A0CE3E813BA9F9739476DDCEC93783292A5
            F92D3F73069672614722797655B38170613B520F0F02ABE7E3F8F7C4839C1720
            CC419F5C2617FAB9930AFF3F8D23C407EC6E09DBED30DA65658DBDB493647E6F
            9271E5B6ADAF210021C7B2505E48293EBE6FB5EBC8912EAEC4BC0891D4B63D48
            79BB1937B453B42D4D02BD0AE13FDEFFF43879A363B6CE1199DFA77113847CDC
            2308DE3522F932D0910B876CB56D2397FD5589D1CA0EBBECFD65FCCEA4CE5686
            CEC862174D901483A4CD9805F76A41CC633706BE5A1F0AE45D3E0B34BD6762F6
            0AC415FDF1F5730932575273154B6703ED36DE08E6E70D277338711F1B7AF154
            545B94529B5B77C400CD29498B9739F83578A58EDC576AFDDA0D2394216E4E2B
            7A5092C4DA9413E209C14B1067E2B2C1DE54458C2C07C201C1F9C7EB3FB3A57B
            E95E527FA844DDA53DB40452A5755E7AC3AE63AF92A7B3CC07A526440EBC0489
            27693734F85315CB4ABD1CDF948FED2648A5E655A91B47E0BB1C5B11FB82E163
            7208C3CDA6818A3CFA928BA11ED7BF7E1EFE89347DDA85189EED68A2B0CE3BAF
            FCF26C70415AF0B4259258D45A163B74AE513F8413B1F7F71D0E9EF37999EF6B
            312BC6B37536C21D5BABA9CCD6E8860CE144F5996334BFC69CDAF3D0DD2A6484
            954223217DDEFF653EC773616D68A1B9FFEA4733635EE71EE697387539F3BCB5
            951BE2B888DF82CF55E9798787423B660B225990693DD644A70B3DCAE21C82C1
            3491ED8A26A18E92DED77CBE43FD93D233BBC4F79A675DD87EFCFE9B57676A06
            68534958550E939122314135461E7F723406D7127BFCE1DCEB41E497E96C6A9F
            77B854F0CEE196DD74363C1DEF2F4EC1A0208D5CFBA4F5F3AB52A574C7FB0E98
            617C0CC669A8CCCD3E89542E9A576F3E3EFF788C95CFAFBC59BCE6C87BE7B7B7
            006D2C074AB27B67677DC9767E29EA5D0F17D1E673213F77F8E8F7589B8981E6
            E8981E479746B0A56C21378E86559CD67C436EE11666EFB3853A2E406D7125AE
            C1E88794B17FDCFFD3520617753F072E968F3AAFE86142EBBCD6BACCCC0F4523
            471C8367277958AB44E5FF75875357BAE499C78A44298C983231D7D1B5198956
            B588616757ACE0508EB3B2718DBDE7ABCFC892CF0B03CD1673941F3F7FC2B695
            40E5672229AAEDAAE7A9735CD654F2E2F47BDE01EAAB663367F7896F02D1FECF
            1D5E10773A5EEBBC220095DD7BB918AA6423B3151821CF8674E07DA92C6EC679
            57464B76088FC2845894123496837C3CFB8D422B04A0E8AEC23888693D8F2D3B
            B408B35809351C6C3D2F786CEAF38E779596E5F71D6EB35DEC200A19E02B53DB
            D3BC2C7BD59E00AF2FD094E25600A1FBBB2B3C3C0DD8CC08A4AEC06F201E9FE2
            DEE7E8D487654E70F95E4FFFFE16BCD9F98E4F760B7152B620A3137748014633
            FBDD81DF3D6FFD8F3BFC607E6B9252CF037743DFCFEDB29475C2A6E3196BA16A
            4598137CFB8971CFA98ED41404824B562CCF0BE0CF2A3FDEFFFE786BE1DC7D51
            9078C155B9E913069C2F4DDBFCDE03C4C2E1813D9D0BA4D5B070FDBECAE63DE7
            8A90081ECE5E78FA4216CB8FF717DEDA4B78ABA7D340F05B90F2CE4999BED459
            425D1654AAA6E29E9007998FE7FFFAD14B7105C92E02E1BD8050D6DB771BFFBC
            C3D341475CF49A57C2CF8B81D8E239F9E30ECF32531EB397E5415CE893595C9C
            DF793DC7A8F0476AF7BECCE9C7F5D5A2C24DEE401AE28C74D482B6847603447F
            BEFC830E7ACE2BB2D9CC420EC4BA5CB79FACFCBCC3D5AC85F7D9EB36CBDB6B99
            364CFEB8CAA6DA52DF5F72FD6E9D6C7C5541CFAF103C110AA2B9CB7CA6B22182
            B83BBA12C138995F31DC67E973DE8DF9C6439F87FFBFE4200B3EEA5642897EE6
            2CB6B9AE19A0CB985FFF266699E4D56A70F12F57D9D48DCA776100F94F20BC9A
            B0480C1233C9DBFBFEBE01496098C8F275D8F915BBF5B831EACDA4C9FBB708C8
            CFF7FF7FE52B5FF9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA57
            BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA
            57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9
            CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5F
            F9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B5FF9CA57BEF295AF7CE52B
            5FF9CA57BEF295AF7CE52B5FF9CA57BEF21580FF07DD9A19997729A6F7000032
            1369545874584D4C3A636F6D2E61646F62652E786D7000000000003C3F787061
            636B657420626567696E3D22EFBBBF222069643D2257354D304D704365686948
            7A7265537A4E54637A6B633964223F3E0A3C783A786D706D65746120786D6C6E
            733A783D2261646F62653A6E733A6D6574612F2220783A786D70746B3D224164
            6F626520584D5020436F726520342E312D633033342034362E3237323937362C
            20536174204A616E20323720323030372032323A33373A333720202020202020
            20223E0A2020203C7264663A52444620786D6C6E733A7264663D22687474703A
            2F2F7777772E77332E6F72672F313939392F30322F32322D7264662D73796E74
            61782D6E7323223E0A2020202020203C7264663A4465736372697074696F6E20
            7264663A61626F75743D22220A202020202020202020202020786D6C6E733A78
            61703D22687474703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F
            223E0A2020202020202020203C7861703A43726561746F72546F6F6C3E41646F
            62652046697265776F726B73204353333C2F7861703A43726561746F72546F6F
            6C3E0A2020202020202020203C7861703A437265617465446174653E32303130
            2D30362D31365431333A31383A33335A3C2F7861703A43726561746544617465
            3E0A2020202020202020203C7861703A4D6F64696679446174653E323031302D
            30362D31365431333A31393A31335A3C2F7861703A4D6F64696679446174653E
            0A2020202020203C2F7264663A4465736372697074696F6E3E0A202020202020
            3C7264663A4465736372697074696F6E207264663A61626F75743D22220A2020
            20202020202020202020786D6C6E733A64633D22687474703A2F2F7075726C2E
            6F72672F64632F656C656D656E74732F312E312F223E0A202020202020202020
            3C64633A666F726D61743E696D6167652F706E673C2F64633A666F726D61743E
            0A2020202020203C2F7264663A4465736372697074696F6E3E0A2020203C2F72
            64663A5244463E0A3C2F783A786D706D6574613E0A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020200A20202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020200A2020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020200A202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020200A20202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            0A20202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020200A2020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020200A202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020200A20202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020200A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020200A20202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020200A2020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020200A202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020200A20202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            0A20202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020200A2020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020200A202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020200A20202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020200A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020200A20202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020200A2020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020200A202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020200A20202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            0A20202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020200A2020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020200A202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020200A20202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020200A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020200A20202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020202020200A2020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20200A2020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020200A202020202020202020202020202020202020202020202020
            202020200A3C3F787061636B657420656E643D2277223F3EDCF3B5F10000037C
            49444154388D75944B485C571880BF73EF75E6CEC399F1FA883A5190B12D1213
            8B6209CD284220495D14DA4516D9144A28A4B485749742E32264EDA28B604329
            3449A1A40DC145176952B52321926ACCA3C5A6C9986646EB03667C4C66EEDCB9
            F79E2E1CC518FBC3819F73FEFFFBCFFF38474829D94DDE3B72446374D4BB2714
            7A032194C57CFE2FA5B3D3FC299128ED662F76823E3879D2E31B19E9F064B3C7
            75297B3C1E4F8B00615956CA14E2B61589FCE0B4B74F7D3D3C9CFF5FD047F178
            AD9E4E7F195C59F9B4A9A686D77B7AA83B7000012C3F7AC4934482678B8BE422
            914B667DFD17431313E957401FC6E355E174FA5AF5FC7C5F777B3B1DA74F53B9
            6F1F4EB18804345D27FFF831F70707B93B39C95263E374AEA1E1DD8B77EEA4B6
            40750303E2C4952B97EBE6E64E745755D17AEA14B66591191BA3984E839478A3
            5122BDBD788341924343FCBEB0C06234FAEB6C73F33BD746472D21A5E493B6B6
            3E2393197973698996781CD5E7239748E09A260A200007105E2FC1781CD77549
            8D8D71BFAA8AE5EAEAE35F5DB870559DBA754BDB93CD9E69CE643A1B6D9B5226
            43716606C5B6D1011DA80054C0711C0AB3B358990C1ECBA264DBACFAFD7AF5D4
            D48F9AB1BE5EA95BD65B914281407737CDE7CEA19926C2B6518440948B290157
            4AD0344C552575F62CE17BF7F059567BFDEA6A831628165FAB70DD463F106C6A
            227AF4E8AE73B55DB28033384810F0DA7644B5ED66CDDD0826BD80EABA988E83
            745DA49420C4CB0429511585178E83E238E8E5FA49905A46D7FFAE595F9F5784
            A8751F3E647A6000259FA7C2B6113B529352E278BD145C974032490E286A5A36
            AF69CFB57F03815C74757522E3F777B43D7D8A71FE3C95E5226BE5889B201B28
            02F9721727749D9CC7F3E08F486441F96D7CDC5ED1F5EF939595BC0042E50EA9
            DB2094F5CD7D1F60024F4221D63C9ECB53D7AF9714806F0F1D4AA40381EF1286
            41B1DC6E1B7037532AEB4EF99612B81D0EF33C18BC7163EFDE6169181B794B29
            E93D7830FC712CF6CB45C3901BB3BCFB5A04792912919FC56277FBBBBAA29BFE
            2F3DDAC35D5D35B1B5B5332DF9FCE7FB733962850261DB4600EBAA4AD2E7E341
            20C06C30F8CD3FA1D0C0CF9393735BA9EFFC46EA8E1DAB389C4AEDAF35CDF723
            A5529FCF7162805254D567D98A8AF165AFF7EA9F86313D3D3E6E6EF77B05B475
            D0DFAFBEBDB4A4B7E672AD02B4A4DF3F336D18C5B59B37EDDDECFF03A83BA00D
            3A3980600000000049454E44AE426082}
          TabOrder = 0
          OnClick = btCancelarClick
          Appearance.BorderColor = 13421257
          Appearance.BorderColorHot = 10079963
          Appearance.BorderColorDown = 4548219
          Appearance.BorderColorChecked = 4548219
          Appearance.Color = 15987697
          Appearance.ColorTo = 16119283
          Appearance.ColorChecked = 11918331
          Appearance.ColorCheckedTo = 7915518
          Appearance.ColorDisabled = 15921906
          Appearance.ColorDisabledTo = 15921906
          Appearance.ColorDown = 7778289
          Appearance.ColorDownTo = 4296947
          Appearance.ColorHot = 15465983
          Appearance.ColorHotTo = 11332863
          Appearance.ColorMirror = 15657703
          Appearance.ColorMirrorTo = 16316406
          Appearance.ColorMirrorHot = 5888767
          Appearance.ColorMirrorHotTo = 10807807
          Appearance.ColorMirrorDown = 946929
          Appearance.ColorMirrorDownTo = 5021693
          Appearance.ColorMirrorChecked = 10480637
          Appearance.ColorMirrorCheckedTo = 5682430
          Appearance.ColorMirrorDisabled = 11974326
          Appearance.ColorMirrorDisabledTo = 15921906
          Appearance.GradientHot = ggVertical
          Appearance.GradientMirrorHot = ggVertical
          Appearance.GradientDown = ggVertical
          Appearance.GradientMirrorDown = ggVertical
          Appearance.GradientChecked = ggVertical
        end
      end
    end
    object pbEnvio: TProgressBar
      Left = 10
      Top = 51
      Width = 495
      Height = 11
      TabOrder = 1
    end
  end
  object PopupMenu1: TPopupMenu
    Images = ImageList1
    Left = 896
    Top = 56
    object EnviarEmailSupervisor1: TMenuItem
      Caption = 'Enviar Email Supervisor'
      Hint = 'Enviar Email'
      ImageIndex = 0
      OnClick = EnviarEmailSupervisor1Click
    end
    object EnviarEmailColaborador1: TMenuItem
      Caption = 'Enviar Email Colaborador'
      ImageIndex = 0
      OnClick = EnviarEmailColaborador1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object GerarComisso1: TMenuItem
      Caption = 'Gerar Comiss'#227'o'
      OnClick = GerarComisso1Click
    end
  end
  object ImageList1: TImageList
    Left = 928
    Top = 56
    Bitmap = {
      494C010103000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BF957100C0987600C098
      7A00BD957700BB927600B8907400B68D7200B48B7000B1886E000000000042AD
      520042AD52000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000D85
      0D0058BC580000000000000000000000000000000000C89F7F00FDF5F000FDF4
      ED00FDF2EB00FDF1E900FDF0E700FDEFE40000000000000000000000000042AD
      520042AD52000000000000000000000000000000000000000000909090005959
      5900585858005858580058585800585858005858580058585800585858005858
      5800585858006969690000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000099
      00000D850D0060BF6000000000000000000000000000CEAA8900FEF5F000FEF4
      ED00FEF3EB00FEF1E800FEF0E600FEEEE3000000000042AD520042AD520042AD
      520042AD520042AD520042AD52000000000000000000000000003B3B3B008F8F
      8F00A3A3A300A3A3A300A3A3A300A3A3A300A3A3A300A3A3A300A3A3A300A3A3
      A300A3A3A3004242420000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000D850D000D850D000D850D000D850D000D85
      0D0088D28A000D850D008FD28F000000000000000000D0AB8900FEF6F100FEF5
      EF00FEF4ED00FEF3EB00FEF1E800FEF0E6000000000042AD520042AD520042AD
      520042AD520042AD520042AD52000000000000000000000000003E3E3E00EBEB
      EB00000000000000000000000000000000000000000000000000000000000000
      0000000000006060600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000990000AAE1AD005CC5630055C15B004EBD
      53003CB641004DBB50000D850D009FD99F0000000000D2AD8A00FEF6F100FEF6
      F000FEF5EF00FEF4ED00FEF3EB00FEF1E80000000000000000000000000042AD
      520042AD520000000000000000000000000000000000000000003F3F3F00DDDD
      DD00E6E6E600D6D6D600D6D6D600D6D6D600D6D6D600F7F7F700EDEDED00D7D7
      D700FCFCFC005D5D5D0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000D4A77E00C0936D00BF926C00BF92
      6C00BF926C00BF926C00BF926C0000990000A8E1AD0052C25A004ABE510042BA
      48003AB6400037B43C0055BE58000D850D0000000000D3AE8B00FEF6F100FEF6
      F000FEF6F000FEF5EF00FEF4ED00FEF3EB00FEF1E800FEF0E6000000000042AD
      520042AD520000000000A87D64000000000000000000000000003F3F3F00E4E4
      E400A2A2A20065656500656565006565650065656500E1E1E100BFBFBF006969
      6900F4F4F4006161610000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBBE9200F0DBCD00F9DDC100F0DC
      CE00F9DDC100F0DCCE00F9DDC10000990000B1E5B60097DB9C0097DB9C0097DB
      9C0097DB9C005AC25F00009900009FD99F0000000000D5B08C00FEF6F100FEF6
      F000FEF6F000FEF6F000FEF5EF00FEF4ED00FEF3EB00FEF1E800000000000000
      00000000000000000000AD8369000000000000000000000000003F3F3F00E3E3
      E300AEAEAE0079797900797979007979790079797900E5E5E500C7C7C7007D7D
      7D00F5F5F5006161610000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBBE9200FBEEE100FDEEDF00FEF3
      E800FEF4E900FEF4E900F6E4D200009900000D9E0D000D9E0D000D9E0D000099
      000097DB9C00009900009FD99F000000000000000000D7B18C00FEF6F100FEF6
      F000FEF6F000FEF6F000FEF6F000FEF5EF00FEF4ED00FEF3EB00FEF1E800FEF0
      E600FEEEE300FDF0E600AE856A000000000000000000000000003F3F3F00E3E3
      E300ABABAB0074747400747474007474740074747400E4E4E400C5C5C5007777
      7700F5F5F5006161610000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBBE9200E9CEB200F0DDC800FEF6
      EE00FFF6EC00EED7BF00E1C19F00E1C19F00EED7BF00FFF6EC00FEF6EE000099
      00000099000048962900000000000000000000000000D9B28D00FEF6F100FEF6
      F000FEF6F000FEF6F000FEF6F000FEF6F000FEF5EF00FEF4ED00FEF3EB00FEF1
      E800FEF0E600FDF1E800B1876B000000000000000000000000003F3F3F00E4E4
      E400A4A4A40068686800686868006868680068686800E1E1E100C1C1C1006B6B
      6B00F5F5F5006161610000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBBE9200FFF2E300EDD0B200E6C9
      AC00E8CDB200EAD2B900FDF5EE00FDF6EE00EAD2B900E8CDB200E6C9AC000099
      00005FBB5600BF926C00000000000000000000000000DAB48E00FEF6F100FEF6
      F000FEF6F000FEF6F000FEF6F000FEF6F000FEF6F000FEF5EF00FEF4ED00FEF3
      EB00FEF1E800FDF2EA00B2886D000000000000000000000000003F3F3F00E0E0
      E000D5D5D500B9B9B900B9B9B900B9B9B900B9B9B900F2F2F200E2E2E200BABA
      BA00FAFAFA005F5F5F0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBBE9200FFF2E300F6DFC600E2C0
      9B00F0DDC900FFF4E900FFF3E600FFF4EA00FFF7EF00F0DDC900E2BF9A00F5DD
      C200FEF0E100BF926C00000000000000000000000000DCB58F00FEF6F100FEF6
      F000FEF6F000FEF6F000FEF6F000FEF6F000FEF6F000FEF6F000FEF5EF00FEF4
      ED00FEF3EB00FDF3EC00B58B6E000000000000000000000000003F3F3F00DBDB
      DB00000000000000000000000000000000000000000000000000000000000000
      0000000000005C5C5C0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBBE9200F5E2CD00E1BF9B00F7E7
      D600FFF0E100FFF1E400FFF4E900FFF5EB00FFF6EC00FFF5EC00F7E7D800DFBC
      9600F3DEC800BF926C00000000000000000000000000DDB78F00FEF6F100FEF6
      F000FEF6F000FEF6F000FEF6F000FEF6F000FEF6F000FEF6F000FEF6F000FEF5
      EF00FEF4ED00FDF4EE00B78D70000000000000000000000000003F3F3F00DBDB
      DB0000000000ACACAC006161610061616100616161006161610077777700F7F7
      F700000000005D5D5D0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBBE9200E8CEB300FBECDC00FFEC
      D900FFF0E100FFF3E700FFF5EA00FFF5EC00FFF6ED00FFF6ED00FFF5EB00FAED
      DF00E6C9AC00BF926C00000000000000000000000000DEB89000FEF6F100F5E3
      BF00F4DFBA00F2D9B300F0D1AA00EECAA100ECC39900EBBF9400EBBF9400EBBF
      9400EBBF9400FDF5EF00B99071000000000000000000000000003F3F3F00E3E3
      E30000000000DDDDDD00B6B6B600B6B6B600B6B6B600B6B6B600C1C1C1000000
      0000000000005F5F5F0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBBE9200F6EDEA00FFE8D100F6EB
      E500FFEEDD00F6EFEE00FFF1E200F6F0F000FFF1E300F6F0F000FFF1E300F6EF
      EF00FFF1E200C4977000000000000000000000000000DFB99100FEF6F100F2DD
      AF00F0D7A800EECF9E00EBC59200E9BB8600E6B27C00E5AD7500E5AD7500E5AD
      7500E5AD7500FDF6F100BC92730000000000000000000000000039393900C5C5
      C500E4E4E400E9E9E900ECECEC00ECECEC00ECECEC00ECECEC00EBEBEB00E5E5
      E500E4E4E4005353530000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBBE9200EBBE9200EBBE9200EBBE
      9200EBBE9200EBBE9200EBBE9200EBBE9200EBBE9200EBBE9200EBBE9200EBBE
      9200EBBE9200E8BB9000000000000000000000000000DCB48600FDF7F200FEF7
      F100FDF7F200FDF7F200FDF7F200FDF7F200FDF7F100FDF7F100FDF7F100FDF7
      F100FDF7F100FCF6F200BA8F6C00000000000000000000000000717171004B4B
      4B004C4C4C004D4D4D004D4D4D004D4D4D004D4D4D004D4D4D004D4D4D004D4D
      4D004C4C4C004F4F4F0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DBAE7D00DAAE8000DAB0
      8300D8AE8200D6AC8100D4AB8000D2A97F00D0A77E00CEA57D00CCA27C00C8A0
      7A00C69D7900C0967200BB8F6D00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00FFFF8027FFFF0000FFE780E7C0030000
      FFE38081C0030000FE018081CFFB0000FE0080E7C003000000008025C0030000
      0000803DC003000000018001C003000000038001C003000000038001C0030000
      00038001CFFB000000038001C80B000000038001C81B000000038001C0030000
      00038001C0030000FFFF8001FFFF000000000000000000000000000000000000
      000000000000}
  end
end
