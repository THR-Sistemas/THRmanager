object fRelatorioPosicaoProjeto: TfRelatorioPosicaoProjeto
  Left = 193
  Top = 110
  Width = 1007
  Height = 629
  Caption = '[F00047] - Relat'#243'rio de Posi'#231#227'o de Projeto'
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
    Width = 999
    Height = 123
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
      Width = 663
      Height = 108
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
        Width = 647
        Height = 104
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
          Cursor = crHandPoint
          Caption = 'Per'#237'odo'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
          OnDblClick = Label3DblClick
        end
        object Label1: TLabel
          Left = 10
          Top = 59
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
          Left = 293
          Top = 59
          Width = 40
          Height = 14
          Caption = 'Projeto'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label11: TLabel
          Left = 199
          Top = 11
          Width = 46
          Height = 14
          Cursor = crHandPoint
          Caption = 'Situa'#231#227'o'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Label12: TLabel
          Left = 311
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
        object dtInicio: TJvDateEdit
          Left = 10
          Top = 25
          Width = 84
          Height = 22
          TabOrder = 0
        end
        object dtFim: TJvDateEdit
          Left = 108
          Top = 25
          Width = 84
          Height = 22
          TabOrder = 1
        end
        object edtCliente: TEdit
          Left = 10
          Top = 73
          Width = 250
          Height = 22
          CharCase = ecUpperCase
          ReadOnly = True
          TabOrder = 3
          OnKeyDown = edtClienteKeyDown
        end
        object btPesquisaCliente: TAdvGlowButton
          Left = 262
          Top = 72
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
          TabOrder = 4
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
        object edtProjeto: TEdit
          Left = 293
          Top = 73
          Width = 212
          Height = 22
          CharCase = ecUpperCase
          ReadOnly = True
          TabOrder = 5
          OnKeyDown = edtProjetoKeyDown
        end
        object btPesquisaProjeto: TAdvGlowButton
          Left = 507
          Top = 72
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
          TabOrder = 6
          OnClick = btPesquisaProjetoClick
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
        object cbStatusProjeto: TComboBox
          Left = 199
          Top = 25
          Width = 104
          Height = 22
          Style = csDropDownList
          ItemHeight = 14
          ItemIndex = 0
          MaxLength = 10
          TabOrder = 2
          Text = 'Todos'
          Items.Strings = (
            'Todos'
            'Em Aberto'
            'Finalizados')
        end
        object lcbFilial: TJvDBLookupCombo
          Left = 311
          Top = 25
          Width = 322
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
          LookupSource = dmRelatorioPosicaoProjeto.dsFilial
          ParentFont = False
          TabOrder = 7
        end
      end
    end
    object btPesquisar: TAdvGlowButton
      Left = 681
      Top = 23
      Width = 93
      Height = 24
      Hint = 'Pesquisar informa'#231#245'es de faturamento'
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
      TabOrder = 1
      OnClick = btPesquisarClick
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
  object pnlBotoesInferior: TPanel
    Left = 0
    Top = 555
    Width = 999
    Height = 40
    Align = alBottom
    TabOrder = 1
    object btRelatorio: TAdvGlowButton
      Left = 12
      Top = 8
      Width = 116
      Height = 24
      Hint = 'Pesquisar Clientes'
      Caption = 'Relat'#243'rio Total'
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
    object AdvGlowButton1: TAdvGlowButton
      Left = 135
      Top = 8
      Width = 148
      Height = 24
      Hint = 'Pesquisar Clientes'
      Caption = 'Relat'#243'rio Colaborador'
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
      OnClick = AdvGlowButton1Click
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
    Top = 123
    Width = 999
    Height = 432
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object JvNetscapeSplitter1: TJvNetscapeSplitter
      Left = 0
      Top = 166
      Width = 999
      Height = 10
      Cursor = crVSplit
      Align = alTop
      Maximized = False
      Minimized = False
      ButtonCursor = crVSplit
    end
    object Panel3: TPanel
      Left = 0
      Top = 176
      Width = 999
      Height = 256
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 999
        Height = 23
        Align = alTop
        BevelOuter = bvNone
        BorderWidth = 2
        TabOrder = 0
        object Shape1: TShape
          Left = 2
          Top = 2
          Width = 995
          Height = 19
          Align = alClient
          Brush.Color = 13562585
          Pen.Color = 6974058
          Shape = stRoundRect
        end
        object Label6: TLabel
          Left = 2
          Top = 2
          Width = 995
          Height = 19
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'Projeto(s)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5855577
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
      end
      object pgcProjeto: TPageControl
        Left = 0
        Top = 23
        Width = 999
        Height = 192
        ActivePage = TabSheet1
        Align = alClient
        Images = ImageList1
        TabOrder = 1
        object TabSheet1: TTabSheet
          Caption = 'Total [F2]'
          ImageIndex = 10
          object dbProjeto: TJvDBGrid
            Tag = 17
            Left = 0
            Top = 0
            Width = 991
            Height = 163
            Align = alClient
            DataSource = dmRelatorioPosicaoProjeto.dsPosicaoProjeto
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
            OnDrawColumnCell = dbProjetoDrawColumnCell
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
                FieldName = 'IDCRMPROJETO'
                Width = 50
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NOMEPROJETO'
                Width = 274
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'QTDHORASPROJETO'
                Width = 115
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'QTDHORASUTILIZADAS'
                Width = 115
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'QTDHORASUTILIZADASGERAL'
                Width = 115
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'SALDOHORAS'
                Width = 115
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'DESPESAS'
                Width = 115
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'FINALIZADO'
                Visible = True
              end>
          end
        end
        object TabSheet2: TTabSheet
          Caption = 'Colaborador [F3]'
          ImageIndex = 8
          object dbProjetoUsuario: TJvDBGrid
            Tag = 17
            Left = 0
            Top = 0
            Width = 991
            Height = 208
            Align = alClient
            DataSource = dmRelatorioPosicaoProjeto.dsPosicaoProjetoColaborador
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
                Width = 218
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IDCRMPROJETO'
                Width = 50
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'NOMEPROJETO'
                Width = 318
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'QTDHORASPROJETO'
                Width = 115
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'QTDHORASUTILIZADAS'
                Width = 115
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'DESPESAS'
                Width = 115
                Visible = True
              end>
          end
        end
      end
      object Panel1: TPanel
        Left = 0
        Top = 215
        Width = 999
        Height = 41
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 2
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 747
          Height = 41
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object Shape2: TShape
            Left = 127
            Top = 10
            Width = 88
            Height = 25
            Brush.Color = clBtnFace
            Pen.Color = 6250335
            Shape = stRoundRect
          end
          object Label7: TLabel
            Left = 134
            Top = 3
            Width = 62
            Height = 14
            Caption = 'Total Horas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 5592405
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lbQtdHorasProjeto: TLabel
            Left = 129
            Top = 17
            Width = 84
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
          object Shape5: TShape
            Left = 222
            Top = 10
            Width = 132
            Height = 25
            Brush.Color = clBtnFace
            Pen.Color = 6250335
            Shape = stRoundRect
          end
          object Label8: TLabel
            Left = 229
            Top = 3
            Width = 117
            Height = 14
            Caption = 'Total Horas Utilizadas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 5592405
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lbQtdHorasUtilizadas: TLabel
            Left = 224
            Top = 17
            Width = 128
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
          object Shape6: TShape
            Left = 361
            Top = 10
            Width = 99
            Height = 25
            Brush.Color = clBtnFace
            Shape = stRoundRect
          end
          object Label10: TLabel
            Left = 368
            Top = 3
            Width = 65
            Height = 14
            Caption = 'Saldo Horas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lbQtdHorasSaldo: TLabel
            Left = 363
            Top = 17
            Width = 95
            Height = 14
            Alignment = taCenter
            AutoSize = False
            Caption = '00:00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Shape4: TShape
            Left = 9
            Top = 10
            Width = 111
            Height = 25
            Brush.Color = clBtnFace
            Pen.Color = 6250335
            Shape = stRoundRect
          end
          object Label4: TLabel
            Left = 16
            Top = 3
            Width = 85
            Height = 14
            Caption = 'Total Despesas'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 5592405
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object lbTotalDespesas: TLabel
            Left = 11
            Top = 17
            Width = 107
            Height = 14
            Alignment = taCenter
            AutoSize = False
            Caption = '0,00'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 5592405
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
        object Panel9: TPanel
          Left = 747
          Top = 0
          Width = 252
          Height = 41
          Align = alRight
          BevelOuter = bvNone
          TabOrder = 1
          DesignSize = (
            252
            41)
          object lbTotalProjetos: TLabel
            Left = 8
            Top = 17
            Width = 237
            Height = 14
            Alignment = taRightJustify
            Anchors = [akTop, akRight]
            AutoSize = False
            Caption = '0 Projeto(s) listado(s)'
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
    end
    object Panel6: TPanel
      Left = 0
      Top = 0
      Width = 999
      Height = 166
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object dbCliente: TJvDBGrid
        Tag = 10
        Left = 0
        Top = 23
        Width = 999
        Height = 124
        Align = alClient
        DataSource = dmRelatorioPosicaoProjeto.dsCliente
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
            FieldName = 'IDCRMCLIENTE'
            Width = 103
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOMECLIENTE'
            Width = 725
            Visible = True
          end>
      end
      object Panel7: TPanel
        Left = 0
        Top = 0
        Width = 999
        Height = 23
        Align = alTop
        BevelOuter = bvNone
        BorderWidth = 2
        TabOrder = 1
        object Shape3: TShape
          Left = 2
          Top = 2
          Width = 995
          Height = 19
          Align = alClient
          Brush.Color = 15917019
          Pen.Color = 6974058
          Shape = stRoundRect
        end
        object Label9: TLabel
          Left = 2
          Top = 2
          Width = 995
          Height = 19
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'Cliente(s)'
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
        Top = 147
        Width = 999
        Height = 19
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 2
        DesignSize = (
          999
          19)
        object lbTotalCliente: TLabel
          Left = 825
          Top = 4
          Width = 167
          Height = 14
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          AutoSize = False
          Caption = '0 Cliente(s) listado(s)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4934475
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object cbProjetoFechado: TCheckBox
          Left = 7
          Top = 4
          Width = 180
          Height = 17
          Caption = 'Somente Projetos Fechados'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4079166
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = cbProjetoFechadoClick
        end
        object cbIgnoraData: TCheckBox
          Left = 199
          Top = 4
          Width = 94
          Height = 17
          Caption = 'Ignorar Datas'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4079166
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          OnClick = cbIgnoraDataClick
        end
      end
    end
  end
  object ImageList1: TImageList
    Left = 960
    Top = 16
    Bitmap = {
      494C01010B000E00040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000004000000001002000000000000040
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000EDF3
      F600CEE0E90099C2D7008EBBD3007CB0CB007CB0CB008EBBD2009AC2D600D0E1
      E900EEF3F600000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF8A8F
      91FF82888BFF82898CFF82898CFF82898CFF82898CFF82898CFF82898CFF8289
      8CFF7F8487FF909191FFFFFFFFFFFFFFFFFF0000000055555500515151005252
      5200525252005252520052525200525252005252520052525200525252005252
      5200525252005050500049494900AAAAAA000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000509BC100017AB800007A
      BA000080C1000080C1000080C1000080C1000080C1000080C1000080C100007F
      C000007DBE00017DBD0055A4CD0000000000FFFFFFFFFFFFFFFF7F99A6FF467C
      99FF467E9CFF467E9CFF467E9CFF467E9CFF467E9CFF467E9CFF477F9CFF4880
      9DFF487D99FF445F6DFFC0C0C0FFFFFFFFFF81818100FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF004B4B4B000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000077B3D3000079B700007D
      BD000080C2000080C2000080C2000080C2000080C2000080C2000080C2000080
      C200007EBF00007CBD0077B9DC0000000000FFFFFFFFFFFFFFFF6390A7FF6A9E
      B9FF80AAC0FF7EA8BEFF7DA7BDFF7CA6BCFF7AA5BBFF7AA4BAFF6B9DB7FF4B8E
      B1FF4A8FB3FF4C7A93FFBDBEBFFFFFFFFFFFADADAD00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF004F4F4F000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FEFEFF002F8DBE00007E
      BE000081C4000081C5000081C5000082C6000082C6000082C6000082C6000081
      C500007FC000228EC700FDFEFE0000000000FFFFFFFFFFFFFFFF6490A7FFAFC5
      D0FFEEEDECFFE6E6E6FFE0E0E0FFDDDDDDFFDADADAFFDADADAFFD3D8DAFF7EA9
      C0FF4A8EB2FF4C7A92FFBEBFBFFFFFFFFFFFAAAAAA00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00DBFFFF00003A900000000000903A0000FFFFDB00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00505050000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B7D6E600007C
      BD00007FC0000081C5000081C5000082C6000082C6000082C6000082C6000081
      C4000080C100ABD5EA000000000000000000FFFFFFFFFFFFFFFF6692A8FFAFC4
      CFFFF0EFEEFFE2E2E2FFD7D7D7FFD5D5D5FFD3D3D3FFD3D3D3FFE1E0E0FFDAE0
      E4FF76A6BFFF4D7B93FFBEBFBFFFFFFFFFFFACACAC00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00DBFFFF00003A900000000000903A0000FFFFDB00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00515151000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D7EAF3001987C0001083BF0089AEC8007DA7C3000983C200158BC900D2E8
      F40000000000000000000000000000000000FFFFFFFFFFFFFFFF6893AAFFB3C8
      D3FFF3F1F1FFE8E8E8FFE1E1E1FFDEDEDEFFDBDBDBFFD9D9D9FFDFDFDFFFE4E2
      E2FFB6C7CFFF547F94FFBDBFBFFFFFFFFFFFADADAD00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00DBFFFF00003A900000000000903A0000FFFFDB00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00515151000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F9FCFD00ABD1E800ADC0D300A7BBCF00A5CCE200F4F9FC000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFF6A95ABFFB4C9
      D3FFF2F1F1FFE3E3E3FFD8D8D8FFD7D7D7FFD5D5D5FFD4D4D4FFD3D3D3FFD9D8
      D7FFBDCBD2FF588196FFBDBFBFFFFFFFFFFFAEAEAE00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00DBFFFF00003A900000000000903A0000FFFFDB00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00525252000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000CFDBE600B7D6F100B6D5F100D1DCE500000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFF6C97ADFFB2C7
      D1FFF0EFEEFFE5E5E5FFDCDCDCFFDCDCDCFFDCDCDCFFD9D9D9FFD6D6D6FFDCDB
      DBFFC1CED5FF5A8398FFBDBFBFFFFFFFFFFFB0B0B000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00DBFFFF00003A900000000000903A0000FFFFDB00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00525252000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000C1D9EF00BFDBF400C0DCF400C3D6E700000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFF6E99AFFFB3C8
      D2FFF0EFEEFFE6E6E6FFDFDFDFFFE0E0E0FFE7E7E7FFE9E9E9FFE5E5E5FFE6E5
      E4FFC4D2D9FF5C8599FFBDBFBFFFFFFFFFFFB1B1B100FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00DBFFFF00003A900000000000903A0000FFFFDB00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00525252000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000CAE0F400C2DCF300D4E7F700D5E8F800CCE2F500E1EEF9000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFF709BB0FFB6CA
      D5FFF1F0F0FFE1E1E1FFD7D7D7FFD9D9D9FFDADADAFFDADADAFFDADADAFFE2E1
      E1FFC8D6DCFF5E879BFFBDBFBFFFFFFFFFFFB2B2B200FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00DBFFFF00003A900000000000903A0000FFFFDB00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00525252000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BAD6F000CAE0F400DAEAF800DCEBF800D5E6F700C3DAF0000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFF729CB2FFB6CB
      D5FFF1F0EFFFE2E2E2FFD8D8D8FFD9D9D9FFD9D9D9FFDADADAFFDADADAFFE6E5
      E5FFCEDBE2FF60899DFFBEBFBFFFFFFFFFFFB5B5B500FFFFFF00FFFFFF003A90
      DB0000000000000000000000000000000000000000000000000000000000DB90
      3A00FFFFFF00FFFFFF00FFFFFF00525252000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000089A5C900CCE1F400DCEBF700E1EDF800D8E8F7007C94BA000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFF749FB4FFB4C9
      D3FFEFEEEEFFE3E3E3FFD8D8D8FFD9D9D9FFD9D9D9FFDADADAFFDADADAFFE8E7
      E6FFD2DFE5FF638B9FFFBDBEBFFFFFFFFFFFB5B5B500FFFFFF00FFFFFF003A90
      DB0000000000000000000000000000000000000000000000000000000000DB90
      3A00FFFFFF00FFFFFF00FFFFFF00535353000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000708BB400C9DFF400DBEAF700DFECF800D2E3F400405B8E000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFF759FB4FFAFC7
      D2FFE0E3E4FFB1B2B2FFA1A1A0FFA2A2A2FFA2A2A2FFA2A2A2FFA1A1A1FFC1C2
      C2FFC7D8E0FF658DA1FFC4C5C5FFFFFFFFFFB7B7B700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000003147760028406F0028437A002D4B88002D4C8900586E9B000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFA5B8C1FF83A4
      B5FF88A4B1FF828689FF8F8F8FFF8F8F8FFF8F8F8FFF8F8F8FFF8D8D8DFF808A
      8FFF87A7B6FF9BAEB7FFFFFFFFFFFFFFFFFFB9B9B900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00545454000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000AAB3C700284073002A467E002F4E8D0038559100D3D9E5000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFC1C2C2FF9D9D9DFF989898FF999999FF989898FFA4A4A4FFCCCD
      CDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBABABA00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FEFEFE00FDFDFD00FCFC
      FC00FAFAFA00F9F9F900FFFFFF00555555000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F5F6F800F7F8FA0000000000000000000000
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFD6D6D6FFCBCBCBFFCBCBCBFFCBCBCBFFDFDFDFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF95959500C2C2C200C2C2C200C1C1
      C100C1C1C100C1C1C100C1C1C100C1C1C100C2C2C200C2C2C200C2C2C200C2C2
      C200C4C4C400CACACA008F8F8F00A0A0A0000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D3D3D300CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CFCFCF00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000055555500515151005252
      5200525252005252520052525200525252005252520052525200525252005252
      5200525252005050500049494900AAAAAA000000000055555500515151005252
      5200525252005252520052525200525252005252520052525200525252005252
      5200525252005050500049494900AAAAAA0000000000AF855C00A5734000A370
      3C00A3703B00A4703C00A5703C00A4703B00A3703B00A2703A00A2703A00A270
      3A00A3703B00A5734000AB7F5000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000081818100FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF004B4B4B0081818100FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF004B4B4B0000000000A5734000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000A5734000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000ADADAD00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF004F4F4F00ADADAD00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF004F4F4F0000000000A3703C00000000000000
      000000000000A6D6CB0000886300DFEFEC0000000000FFFDFF00FDFCFD00FDFC
      FD00FEFEFF0000000000A3703C00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000AAAAAA00FFFFFF00FFFFFF00A6EB
      FF0041803A00408000004080000040800000408000004080000040800000E2C2
      3A00FFFFFF00FFFFFF00FFFFFF0050505000AAAAAA00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BEFFFF00277FFF00277FFF009C95FF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005050500000000000A3703C00000000000000
      000080C5B20000895E00008C6200008F6600DEECE800FFFCFF00FCF9F900F9F7
      F700F9F9FA0000000000A3703B0000000000D7D7D700CACACA00CACACA00CACA
      CA00CACACA00CACACA00CACACA00CACACA00CACACA00CACACA00CACACA00CACA
      CA00CACACA00CACACA00CACACA00D7D7D700ACACAC00FFFFFF00FFFFFF00A6EB
      FF0041803A00408000004080000040800000408000004080000040800000E2C2
      3A00FFFFFF00FFFFFF00FFFFFF0051515100ACACAC00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BEFFFF00277FFF00277FFF009C95FF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005151510000000000A5713D000000000056B8
      9800008E5C0000926300019463000091610001936400DCEAE500FFFBFD00FAF7
      F700F7F7F70000000000A3703B0000000000C6C6C600FCFCFC00FCFCFC00FCFC
      FC00FCFCFC00FCFCFC00FCFCFC00FCFCFC00FCFCFC00FCFCFC00FCFCFC00FCFC
      FC00FCFCFC00FCFCFC00FCFCFC00C6C6C600ADADAD00FFFFFF00FFFFFF00A6EB
      FF0041803A0040800000C4AD0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0051515100ADADAD00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BEFFFF00277FFF00277FFF009C95FF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005151510000000000A6723D0000000000008F
      560000945E000899660055B7940000945D0000945E0003986200A1D3C000FFF8
      FB00F8F5F600FEFFFF00A3703C0000000000C2C2C200F7F7F7005F5F5F005F5F
      5F00F7F7F7005F5F5F005F5F5F00F7F7F7005F5F5F005F5F5F00F7F7F700F7F7
      F700F7F7F700F7F7F700F7F7F700C2C2C200AEAEAE00FFFFFF00FFFFFF00A6EB
      FF0041803A0040800000C4AD0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0052525200AEAEAE00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BEFFFF00277FFF00277FFF009C95FF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005252520000000000A7723E00000000000092
      510000995D00DAE7E100FFFBFF0059B994000096570000985B0000945600A1D2
      BE00FFF6FB0000000000A4713C0000000000BDBDBD00F0F0F000727272007272
      7200F0F0F0007272720072727200F0F0F0007272720072727200F0F0F000F0F0
      F000F0F0F000F0F0F000F0F0F000BDBDBD00B0B0B000FFFFFF00FFFFFF00A6EB
      FF0041803A00408000004080000040800000408000004080000086800000FFFF
      B600FFFFFF00FFFFFF00FFFFFF0052525200B0B0B000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BEFFFF00277FFF00277FFF009C95FF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005252520000000000A6723D00000000000097
      5000D0E2D900FBF1F400F7F0F100FFF4F8008FCCB20000995400009B5A000097
      54009DD3BD0000000000A5713D0000000000B6B6B600E9E9E900868686008686
      8600E9E9E9008686860086868600E9E9E9008686860086868600E9E9E900E9E9
      E900E9E9E900E9E9E900E9E9E900B6B6B600B1B1B100FFFFFF00FFFFFF00A6EB
      FF0041803A00408000004080000040800000408000004080000086800000FFFF
      B600FFFFFF00FFFFFF00FFFFFF0052525200B1B1B100FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BEFFFF00277FFF00277FFF009C95FF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005252520000000000A5713C0000000000F6EE
      F100F2ECED00EDEAEA00ECE9E900F0EBEB00FCEFF3009ED1BA00009C5100009E
      5600009A4D0000000000A6723E0000000000B0B0B000E3E3E300969696009696
      9600E3E3E3009696960096969600E3E3E3009696960096969600E3E3E300E3E3
      E300E3E3E300E3E3E300E3E3E300B0B0B000B2B2B200FFFFFF00FFFFFF00A6EB
      FF0041803A0040800000C4AD0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0052525200B2B2B200FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BEFFFF00277FFF00277FFF009C95FF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005252520000000000A4713C00FCFFFF00E9E7
      E700E8E6E500E7E6E500E7E6E500E8E6E500ECE8E800F8EBF0009BD1B700009F
      4D00009E4B0000000000A7723E0000000000A2A2A200DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDEDE00DEDE
      DE00DEDEDE00DEDEDE00DEDEDE00A2A2A200B5B5B500FFFFFF00FFFFFF00A6EB
      FF0041803A0040800000C4AD0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0052525200B5B5B500FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BEFFFF00277FFF00277FFF009C95FF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005252520000000000A4713C00FCFFFF00E5E3
      E300E5E2E100E5E3E200E5E3E200E5E3E200E6E3E200EAE4E500F5E8EC0095CE
      B000009D3E0000000000A6723D0000000000ABABAB008C8C8C008C8C8C008C8C
      8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C
      8C008C8C8C008C8C8C008C8C8C00ABABAB00B5B5B500FFFFFF00FFFFFF00A6EB
      FF0041803A00408000004080000040800000408000004080000040800000FFD6
      6600FFFFFF00FFFFFF00FFFFFF0053535300B5B5B500FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BEFFFF00277FFF00277FFF009C95FF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005353530000000000A4713D00FEFFFF00E1E1
      E100E1E0E000E2E0E000E2E0E000E2E0E000E2E0E000E2E0E100E6E2E200ECE3
      E600EEE4E90000000000A5723D00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B7B7B700FFFFFF00FFFFFF00A6EB
      FF0041803A00408000004080000040800000408000004080000040800000FFD6
      6600FFFFFF00FFFFFF00FFFFFF0054545400B7B7B700FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00BEFFFF00277FFF00277FFF009C95FF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540000000000A674400000000000F5F8
      FE00F5F8FD00F5F8FD00F5F8FD00F5F8FD00F5F8FD00F5F8FD00F5F8FD00F6F8
      FE00F7F9FF0000000000A6744000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000B9B9B900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0054545400B9B9B900FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF005454540000000000BD987200A6744000A472
      3D00A4723D00A4723D00A4723D00A4723D00A4723D00A4723D00A4723D00A472
      3D00A4723D00A6744000AE825300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BABABA00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FDFDFD00F9F9F90055555500BABABA00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FEFEFE00FDFDFD00F9F9F900555555000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000095959500C2C2C200C2C2C200C1C1
      C100C1C1C100C1C1C100C1C1C100C1C1C100C2C2C200C2C2C200C2C2C200C2C2
      C200C4C4C400CACACA008F8F8F00A0A0A00095959500C2C2C200C2C2C200C1C1
      C100C1C1C100C1C1C100C1C1C100C1C1C100C2C2C200C2C2C200C2C2C200C2C2
      C200C4C4C400CACACA008F8F8F00A0A0A0000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000D3D3D300CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CFCFCF000000000000000000D3D3D300CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CFCFCF000000000000000000D3D3D300CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCCCC00CCCC
      CC00CCCCCC00CCCCCC00CFCFCF000000000000000000AF855C00A5734000A370
      3C00A3703B00A4703C00A5703C00A4703B00A3703B00A2703A00A2703A00A270
      3A00A3703B00A5734000AB7F50000000000000000000AF855C00A5734000A370
      3C00A3703B00A4703C00A5703C00A4703B00A3703B00A2703A00A2703A00A270
      3A00A3703B00A5734000AB7F50000000000000000000AF855C00A5734000A370
      3C00A3703B00A4703C00A5703C00A4703B00A3703B00A2703A00A2703A00A270
      3A00A3703B00A5734000AB7F50000000000000000000AF855C00A5734000A370
      3C00A3703B00A4703C00A5703C00A4703B00A3703B00A2703A00A2703A00A270
      3A00A3703B00A5734000AB7F50000000000000000000A5734000FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A57340000000000000000000A5734000FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A57340000000000000000000A5734000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000A57340000000000000000000A5734000FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A57340000000000000000000A3703C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A3703C000000000000000000A3703C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A3703C000000000000000000A3703C00000000000000
      000000000000A6D6CB0000886300DFEFEC0000000000FFFDFF00FDFCFD00FDFC
      FD00FEFEFF0000000000A3703C000000000000000000A3703C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A3703C000000000000000000A3703C00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000A3703B000000000000000000A3703C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A3703B000000000000000000A3703C00000000000000
      000080C5B20000895E00008C6200008F6600DEECE800FFFCFF00FCF9F900F9F7
      F700F9F9FA0000000000A3703B000000000000000000A3703C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A3703B000000000000000000A5713D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A3703B000000000000000000A5713D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A3703B000000000000000000A5713D000000000056B8
      9800008E5C0000926300019463000091610001936400DCEAE500FFFBFD00FAF7
      F700F7F7F70000000000A3703B000000000000000000A5713D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A3703B000000000000000000A6723D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A3703C000000000000000000A6723D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A3703C000000000000000000A6723D0000000000008F
      560000945E000899660055B7940000945D0000945E0003986200A1D3C000FFF8
      FB00F8F5F600FEFFFF00A3703C000000000000000000A6723D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A3703C000000000000000000A7723E00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A4713C000000000000000000A7723E00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A4713C000000000000000000A7723E00000000000092
      510000995D00DAE7E100FFFBFF0059B994000096570000985B0000945600A1D2
      BE00FFF6FB0000000000A4713C000000000000000000A7723E00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A4713C000000000000000000A6723D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A5713D000000000000000000A6723D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A5713D000000000000000000A6723D00000000000097
      5000D0E2D900FBF1F400F7F0F100FFF4F8008FCCB20000995400009B5A000097
      54009DD3BD0000000000A5713D000000000000000000A6723D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A5713D000000000000000000A5713C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A6723E000000000000000000A5713C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A6723E000000000000000000A5713C0000000000F6EE
      F100F2ECED00EDEAEA00ECE9E900F0EBEB00FCEFF3009ED1BA00009C5100009E
      5600009A4D0000000000A6723E000000000000000000A5713C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A6723E000000000000000000A4713C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A7723E000000000000000000A4713C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A7723E000000000000000000A4713C00FCFFFF00E9E7
      E700E8E6E500E7E6E500E7E6E500E8E6E500ECE8E800F8EBF0009BD1B700009F
      4D00009E4B0000000000A7723E000000000000000000A4713C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A7723E000000000000000000A4713C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A6723D000000000000000000A4713C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A6723D000000000000000000A4713C00FCFFFF00E5E3
      E300E5E2E100E5E3E200E5E3E200E5E3E200E6E3E200EAE4E500F5E8EC0095CE
      B000009D3E0000000000A6723D000000000000000000A4713C00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A6723D000000000000000000A4713D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A5723D000000000000000000A4713D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A5723D000000000000000000A4713D00FEFFFF00E1E1
      E100E1E0E000E2E0E000E2E0E000E2E0E000E2E0E000E2E0E100E6E2E200ECE3
      E600EEE4E90000000000A5723D000000000000000000A4713D00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A5723D000000000000000000A6744000FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A67440000000000000000000A6744000FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A67440000000000000000000A674400000000000F5F8
      FE00F5F8FD00F5F8FD00F5F8FD00F5F8FD00F5F8FD00F5F8FD00F5F8FD00F6F8
      FE00F7F9FF0000000000A67440000000000000000000A6744000FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFCFF00FCFC
      FF00FCFCFF00FCFCFF00A67440000000000000000000BD987200A6744000A472
      3D00A4723D00A4723D00A4723D00A4723D00A4723D00A4723D00A4723D00A472
      3D00A4723D00A6744000AE8253000000000000000000BD987200A6744000A472
      3D00A4723D00A4723D00A4723D00A4723D00A4723D00A4723D00A4723D00A472
      3D00A4723D00A6744000AE8253000000000000000000BD987200A6744000A472
      3D00A4723D00A4723D00A4723D00A4723D00A4723D00A4723D00A4723D00A472
      3D00A4723D00A6744000AE8253000000000000000000BD987200A6744000A472
      3D00A4723D00A4723D00A4723D00A4723D00A4723D00A4723D00A4723D00A472
      3D00A4723D00A6744000AE825300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000400000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000E0070000800000008001000000000000
      80010000000000008001000000000000C003000000000000F00F000000000000
      F81F000000000000FC3F000000000000FC3F000000000000F81F000000000000
      F81F000000000000F81F000000000000F81F000000000000F81F000000000000
      F81F000000000000FE7F0000000000008001FFFF800080008001FFFF00000000
      BFFDFFFF00000000B885FFFF00000000B005000000000000A005000000000000
      A001000000000000A005000000000000A005000000000000A005000000000000
      800500000000000080050000000000008005FFFF00000000A005FFFF00000000
      8001FFFF00000000FFFFFFFF00000000FFFF8001800180018001800180018001
      80018001BFFD800180018001B8858001A0058001B005800180018001A0058001
      80018001A001800180018001A005800180018001A005800180018001A0058001
      80018001800580018001800180058001800180018005800180018001A0058001
      8001800180018001FFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
end
