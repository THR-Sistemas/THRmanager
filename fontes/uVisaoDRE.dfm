object fVisaoDRE: TfVisaoDRE
  Left = 219
  Top = 147
  Width = 1112
  Height = 563
  Caption = '[F00056] - Vis'#227'o de Demonstra'#231#227'o de Resultados'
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
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 14
  object AdvDockPanel1: TAdvDockPanel
    Left = 0
    Top = 0
    Width = 1104
    Height = 97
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
      Width = 1051
      Height = 82
      AllowFloating = False
      AutoArrangeButtons = False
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
      object AdvToolBarContainer2: TAdvToolBarContainer
        Left = 106
        Top = 2
        Width = 834
        Height = 78
        Color.Color = clWhite
        Color.ColorTo = clBtnFace
        Color.Direction = gdHorizontal
        LineColor = clSilver
        Line3D = True
        object Label3: TLabel
          Left = 357
          Top = 23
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
        object Label6: TLabel
          Left = 522
          Top = 23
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
        object btPesquisar: TAdvGlowButton
          Left = 745
          Top = 36
          Width = 80
          Height = 24
          Hint = 'Pesquisar'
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
          TabOrder = 2
          OnClick = btPesquisarClick
          Appearance.ColorChecked = 16111818
          Appearance.ColorCheckedTo = 16367008
          Appearance.ColorDisabled = 15921906
          Appearance.ColorDisabledTo = 15921906
          Appearance.ColorDown = 16111818
          Appearance.ColorDownTo = 16367008
          Appearance.ColorHot = 16117985
          Appearance.ColorHotTo = 16372402
          Appearance.ColorMirrorHot = 16107693
          Appearance.ColorMirrorHotTo = 16775412
          Appearance.ColorMirrorDown = 16102556
          Appearance.ColorMirrorDownTo = 16768988
          Appearance.ColorMirrorChecked = 16102556
          Appearance.ColorMirrorCheckedTo = 16768988
          Appearance.ColorMirrorDisabled = 11974326
          Appearance.ColorMirrorDisabledTo = 15921906
        end
        object edFiltroColaborador: TEdit
          Left = 357
          Top = 37
          Width = 133
          Height = 22
          TabStop = False
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5197647
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
          Text = 'Todos'
          OnKeyDown = edFiltroColaboradorKeyDown
        end
        object btFiltroColaborador: TAdvGlowButton
          Left = 491
          Top = 36
          Width = 25
          Height = 24
          Hint = 'Filtro de Colaborador'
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
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD0D0D0BBBBBBB9B9B9B9B9B9B9B9B9B9B9
            B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9BB
            BBBBCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD1D1D1DCDCDCF4F4F4F4F4F4
            F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4F4
            F4F4F4F4F4F4F4F4F4F4DEDEDED0D0D0FFFFFFFFFFFFFFFFFFFFFFFFBCBCBCF2
            F2F2E4E4E48A8A8A818181818181818181818181818181818181818181818181
            8181818181818181818181818A8A8AE4E4E4F4F4F4BBBBBBFFFFFFFFFFFFFFFF
            FFFFFFFFBABABAF2F2F28B8B8B11111111111111111111111111111111111111
            11111111111111111111111111111111111111111111118A8A8AF4F4F4BABABA
            FFFFFFFFFFFFFFFFFFFFFFFFBABABAF2F2F28282821111111111111111111111
            1111111114212511111111111111111111111111111111111111111111111181
            8181F4F4F4B9B9B9FFFFFFFFFFFFFFFFFFFFFFFFBABABAF2F2F2828282111111
            1111111111111111110C303B086A8A1111111111111111111111111111111111
            11111111111111818181F4F4F4B9B9B9FFFFFFFFFFFFFFFFFFFFFFFFBABABAF2
            F2F282828211111111111111111111161702A0D4066D8E121212121212121212
            111212111111111111111111111111818181F4F4F4B9B9B9FFFFFFFFFFFFFFFF
            FFFFFFFFBABABAF2F2F2838383121212141414151616105B7400BEFC0C89B219
            1919191A19191919181E200F6682161616141414121212818181F4F4F4B9B9B9
            FFFFFFFFFFFFFFFFFFFFFFFFBABABAF2F2F28686861819191A1B1B1C1D1D0A8F
            BA00BEFC04B9F41D404B2021212127290D8FBA0798C71D1D1D1B1B1B19191984
            8484F4F4F4B9B9B9FFFFFFFFFFFFFFFFFFFFFFFFBABABAF2F2F28989891F201F
            2122222324240994C200BEFC00BEFC01B6F00E83A90C99C700BEFC0899C82425
            242223221F2020878888F4F4F4B9B9B9FFFFFFFFFFFFFFFFFFFFFFFFBABABAF2
            F2F28C8D8D2526262829282A2C2B18688100BDFB00BEFC00BEFC00BEFC00BEFC
            00BEFC0A9BCA2A2C2B282A292627268A8B8AF4F4F4B9B9B9FFFFFFFFFFFFFFFF
            FFFFFFFFBABABAF2F2F28F8F8F2B2D2C2E302F303232313737128FB700BEFC00
            BEFC00BEFC00BEFC00BEFC0C9DCC3133322E30302C2D2D8D8E8EF4F4F4B9B9B9
            FFFFFFFFFFFFFFFFFFFFFFFFBABABAF2F2F2929392313332343635373938393C
            3B38444609ADE200BEFC00BEFC00BEFC00BEFC0D9FCD373A3934373631333290
            9190F4F4F4B9B9B9FFFFFFFFFFFFFFFFFFFFFFFFBABABAF2F2F2939594353837
            393C3B3D403E3B46480E99C500BEFC00BEFC00BEFC00BEFC00BEFC0FA0CF3D40
            3F3A3D3C363938929493F4F4F4B9B9B9FFFFFFFFFFFFFFFFFFFFFFFFBABABAF2
            F2F29697973A3C3B3E41404245442F63722585A32687A52787A52787A52787A5
            2586A42C768C4346443F42403B3D3C959595F4F4F4B9B9B9FFFFFFFFFFFFFFFF
            FFFFFFFFBABABAF2F2F29799983D403E4145434649484A4E4D4E525052565454
            58565458565256544F53514B4F4D474A494246443E4140969796F4F4F4B9B9B9
            FFFFFFFFFFFFFFFFFFFFFFFFBABABAF2F2F29FA1A03F4240434745494C4B4D51
            50525655575B595A5F5D5B5F5E575C5A5357564E52514A4D4C4448464043419E
            9F9EF4F4F4BABABAFFFFFFFFFFFFFFFFFFFFFFFFBCBCBCF2F2F2E7E7E7A1A2A1
            9C9E9D9EA1A0A2A4A3A4A6A5A6A9A8A9ABAAA9ABAAA7A9A8A4A6A5A2A4A39FA1
            A09D9E9EA1A2A1E7E7E7F4F4F4BBBBBBFFFFFFFFFFFFFFFFFFFFFFFFD2D2D2DB
            DBDBF2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2
            F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2F2DCDCDCD1D1D1FFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFD2D2D2BBBBBBBABABABABABABABABABABABABABABABABABABA
            BABABABABABABABABABABABABABABABABABABABABABABABBBBBBD1D1D1FFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          TabOrder = 1
          OnClick = btFiltroColaboradorClick
          Appearance.ColorChecked = 16111818
          Appearance.ColorCheckedTo = 16367008
          Appearance.ColorDisabled = 15921906
          Appearance.ColorDisabledTo = 15921906
          Appearance.ColorDown = 16111818
          Appearance.ColorDownTo = 16367008
          Appearance.ColorHot = 16117985
          Appearance.ColorHotTo = 16372402
          Appearance.ColorMirrorHot = 16107693
          Appearance.ColorMirrorHotTo = 16775412
          Appearance.ColorMirrorDown = 16102556
          Appearance.ColorMirrorDownTo = 16768988
          Appearance.ColorMirrorChecked = 16102556
          Appearance.ColorMirrorCheckedTo = 16768988
          Appearance.ColorMirrorDisabled = 11974326
          Appearance.ColorMirrorDisabledTo = 15921906
        end
        object lcbFilial: TJvDBLookupCombo
          Left = 522
          Top = 37
          Width = 217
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
          LookupSource = dmDRE.dsFilial2
          ParentFont = False
          TabOrder = 3
          OnChange = lcbFilialChange
        end
        object Panel7: TPanel
          Left = 9
          Top = 14
          Width = 340
          Height = 54
          BevelInner = bvLowered
          Color = 12894397
          TabOrder = 4
          object Panel8: TPanel
            Left = 2
            Top = 21
            Width = 336
            Height = 31
            Align = alBottom
            BevelOuter = bvNone
            Color = clGradientActiveCaption
            TabOrder = 0
            object pnl01: TPanel
              Left = 0
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Jan'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4194304
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              OnClick = pnl01Click
            end
            object pnl02: TPanel
              Left = 28
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Fev'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4194304
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              OnClick = pnl02Click
            end
            object pnl03: TPanel
              Left = 56
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Mar'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4194304
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              OnClick = pnl03Click
            end
            object pnl04: TPanel
              Left = 84
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Abr'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4194304
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 3
              OnClick = pnl04Click
            end
            object pnl05: TPanel
              Left = 112
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Mai'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 13056
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 4
              OnClick = pnl05Click
            end
            object pnl06: TPanel
              Left = 140
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Jun'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 13056
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 5
              OnClick = pnl06Click
            end
            object pnl07: TPanel
              Left = 168
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Jul'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4194304
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 6
              OnClick = pnl07Click
            end
            object pnl08: TPanel
              Left = 196
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Ago'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4194304
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 7
              OnClick = pnl08Click
            end
            object pnl09: TPanel
              Left = 224
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Set'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 13056
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 8
              OnClick = pnl09Click
            end
            object pnl10: TPanel
              Left = 252
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Out'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4194304
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 9
              OnClick = pnl10Click
            end
            object pnl11: TPanel
              Left = 280
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Nov'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4194304
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 10
              OnClick = pnl11Click
            end
            object pnl12: TPanel
              Left = 308
              Top = 5
              Width = 28
              Height = 26
              Caption = 'Dez'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4194304
              Font.Height = -11
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 11
              OnClick = pnl12Click
            end
          end
          object Panel13: TPanel
            Left = 2
            Top = 2
            Width = 336
            Height = 22
            Align = alTop
            BevelOuter = bvNone
            Color = clGradientActiveCaption
            TabOrder = 1
            object BitBtn1: TBitBtn
              Left = 0
              Top = 0
              Width = 23
              Height = 22
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 8404992
              Font.Height = -19
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              OnClick = BitBtn1Click
              Glyph.Data = {
                F6000000424DF600000000000000360000002800000008000000080000000100
                180000000000C0000000C30E0000C30E00000000000000000000FFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFF2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2DFFFFFFFFFFFF2D2D2D
                2D2D2D2D2D2D2D2D2D2D2D2D2D2D2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            end
            object BitBtn2: TBitBtn
              Left = 313
              Top = 0
              Width = 23
              Height = 22
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 8404992
              Font.Height = -16
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              OnClick = BitBtn2Click
              Glyph.Data = {
                F6000000424DF600000000000000360000002800000008000000080000000100
                180000000000C0000000C30E0000C30E00000000000000000000FFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2D2D2D2D2D
                2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2D2D2D2D2D2DFFFFFFFFFFFFFF
                FFFFFFFFFF2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2D2DFFFFFFFFFFFF2D2D2D
                2D2D2D2D2D2D2D2D2D2D2D2D2D2D2DFFFFFFFFFFFFFFFFFFFFFFFF2D2D2D2D2D
                2DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2D2D2D2D2D2DFFFFFFFFFFFFFF
                FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            end
            object pnlAno: TPanel
              Left = 22
              Top = 0
              Width = 291
              Height = 22
              Caption = 'Ano'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 9522711
              Font.Height = -19
              Font.Name = 'Arial'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 2
              object Panel9: TPanel
                Left = 152
                Top = 24
                Width = 185
                Height = 41
                Caption = 'Panel9'
                TabOrder = 0
              end
            end
          end
          object Panel10: TPanel
            Left = 2
            Top = 24
            Width = 336
            Height = 2
            Align = alTop
            TabOrder = 2
          end
        end
      end
      object AdvToolBarContainer1: TAdvToolBarContainer
        Left = 940
        Top = 2
        Width = 97
        Height = 78
        Color.Color = clWhite
        Color.ColorTo = clBtnFace
        Color.Direction = gdHorizontal
        LineColor = clSilver
        Line3D = True
        object btRelatorio: TAdvGlowButton
          Left = 9
          Top = 14
          Width = 79
          Height = 24
          Caption = 'Relat'#243'rio'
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
          Spacing = 3
          TabOrder = 0
          OnClick = btRelatorioClick
          Appearance.ColorChecked = 16111818
          Appearance.ColorCheckedTo = 16367008
          Appearance.ColorDisabled = 15921906
          Appearance.ColorDisabledTo = 15921906
          Appearance.ColorDown = 16111818
          Appearance.ColorDownTo = 16367008
          Appearance.ColorHot = 16117985
          Appearance.ColorHotTo = 16372402
          Appearance.ColorMirrorHot = 16107693
          Appearance.ColorMirrorHotTo = 16775412
          Appearance.ColorMirrorDown = 16102556
          Appearance.ColorMirrorDownTo = 16768988
          Appearance.ColorMirrorChecked = 16102556
          Appearance.ColorMirrorCheckedTo = 16768988
          Appearance.ColorMirrorDisabled = 11974326
          Appearance.ColorMirrorDisabledTo = 15921906
        end
        object btGrafico: TAdvGlowButton
          Left = 9
          Top = 44
          Width = 79
          Height = 24
          Caption = 'Gr'#225'fico'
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
            FFFFFFFFFFFFFFFFFF4852560000000000000000000000000000000000000000
            00000000000000000000000000000000000000FFFFFFFFFFFF747D8048525648
            5256485256485256485256485256485256485256485256485256485256485256
            000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF39
            624E39624E39624E39624E39624EFFFFFF6C4E316C4E316C4E316C4E316C4E31
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF39624EA9CCBB88B9A189BAA239624EFFFF
            FF6C4E31CBB8A7B99C81BA9E836C4E31FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF39
            624EA7CCBA85B89F87B8A039624EFFFFFF6C4E31CAB7A5B79A7FB99C816C4E31
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF39624EA6CBB983B69D84B79E39624EFFFF
            FF6C4E31CAB7A5B79A7FB99C816C4E31FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF39
            624EA4C9B780B59B83B69D39624EFFFFFF6C4E31CAB6A5B4967BB5987D6C4E31
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF39624EA4C9B776AF9479B09539624EFFFF
            FF6C4E31CAB6A5B4967BB5987D6C4E31FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF39
            624EA4C9B774AD9276AF9439624EFFFFFF6C4E31DCCFC4CAB6A5CAB6A56C4E31
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF39624EA4C9B774AD9274AD9239624EFFFF
            FF6C4E316C4E316C4E316C4E316C4E31FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF39
            624EA4C9B774AD9274AD9239624EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF39624EC3DCD0A4C9B7A4C9B739624EFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF39
            624E39624E39624E39624E39624EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          Spacing = 3
          TabOrder = 1
          OnClick = btGraficoClick
          Appearance.ColorChecked = 16111818
          Appearance.ColorCheckedTo = 16367008
          Appearance.ColorDisabled = 15921906
          Appearance.ColorDisabledTo = 15921906
          Appearance.ColorDown = 16111818
          Appearance.ColorDownTo = 16367008
          Appearance.ColorHot = 16117985
          Appearance.ColorHotTo = 16372402
          Appearance.ColorMirrorHot = 16107693
          Appearance.ColorMirrorHotTo = 16775412
          Appearance.ColorMirrorDown = 16102556
          Appearance.ColorMirrorDownTo = 16768988
          Appearance.ColorMirrorChecked = 16102556
          Appearance.ColorMirrorCheckedTo = 16768988
          Appearance.ColorMirrorDisabled = 11974326
          Appearance.ColorMirrorDisabledTo = 15921906
        end
      end
      object AdvToolBarContainer3: TAdvToolBarContainer
        Left = 9
        Top = 2
        Width = 97
        Height = 78
        Color.Color = clWhite
        Color.ColorTo = clBtnFace
        Color.Direction = gdHorizontal
        LineColor = clSilver
        Line3D = True
        object btFinalizar: TAdvGlowButton
          Left = 9
          Top = 14
          Width = 79
          Height = 24
          Caption = 'Finalizar'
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
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FC4A29FC4A2FFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFF9FC4A237833D347D3A9FC4A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FC4A2408E4754A35C4F9F57337D399FC4
            A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FC4A249
            9A515BAC6477CA8274C87E51A059347E3A9FC4A2FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFF9FC4A251A65A63B56D7ECE897BCC8776CA8176C98152A2
            5A357F3B9FC4A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FC4A259B0636BBD7684
            D2907AC98560B26A63B46D78C98378CB8253A35C36803C9FC4A2FFFFFFFFFFFF
            FFFFFFFFFFFF9FC4A26CBD7679C98680CE8D53A75C9FC4A29FC4A25CAD677CCC
            8679CB8554A45D37813D9FC4A2FFFFFFFFFFFFFFFFFFFFFFFF9FC4A26CBD756D
            C0799FC4A2FFFFFFFFFFFF9FC4A25EAE687DCD897CCD8756A55F38823E9FC4A2
            FFFFFFFFFFFFFFFFFFFFFFFF9FC4A29FC4A2FFFFFFFFFFFFFFFFFFFFFFFF9FC4
            A25FAF697FCE8A7ECE8957A66039833F9FC4A2FFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FC4A260B06A81CF8D7FCF8B58A761
            3985409FC4A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFF9FC4A262B26C82D18F7AC88557A6609FC4A2FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FC4A263B36D5FAF69
            A5CBA9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFF9FC4A29FC4A2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
          Spacing = 3
          TabOrder = 0
          OnClick = btFinalizarClick
          Appearance.ColorChecked = 16111818
          Appearance.ColorCheckedTo = 16367008
          Appearance.ColorDisabled = 15921906
          Appearance.ColorDisabledTo = 15921906
          Appearance.ColorDown = 16111818
          Appearance.ColorDownTo = 16367008
          Appearance.ColorHot = 16117985
          Appearance.ColorHotTo = 16372402
          Appearance.ColorMirrorHot = 16107693
          Appearance.ColorMirrorHotTo = 16775412
          Appearance.ColorMirrorDown = 16102556
          Appearance.ColorMirrorDownTo = 16768988
          Appearance.ColorMirrorChecked = 16102556
          Appearance.ColorMirrorCheckedTo = 16768988
          Appearance.ColorMirrorDisabled = 11974326
          Appearance.ColorMirrorDisabledTo = 15921906
          Enabled = False
        end
        object btReabrir: TAdvGlowButton
          Left = 9
          Top = 44
          Width = 79
          Height = 24
          Caption = 'Reabrir'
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
          Spacing = 3
          TabOrder = 1
          OnClick = btReabrirClick
          Appearance.ColorChecked = 16111818
          Appearance.ColorCheckedTo = 16367008
          Appearance.ColorDisabled = 15921906
          Appearance.ColorDisabledTo = 15921906
          Appearance.ColorDown = 16111818
          Appearance.ColorDownTo = 16367008
          Appearance.ColorHot = 16117985
          Appearance.ColorHotTo = 16372402
          Appearance.ColorMirrorHot = 16107693
          Appearance.ColorMirrorHotTo = 16775412
          Appearance.ColorMirrorDown = 16102556
          Appearance.ColorMirrorDownTo = 16768988
          Appearance.ColorMirrorChecked = 16102556
          Appearance.ColorMirrorCheckedTo = 16768988
          Appearance.ColorMirrorDisabled = 11974326
          Appearance.ColorMirrorDisabledTo = 15921906
          Enabled = False
        end
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 118
    Width = 1104
    Height = 411
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 1104
      Height = 411
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object Panel3: TPanel
        Left = 0
        Top = 140
        Width = 1104
        Height = 23
        Align = alTop
        BevelOuter = bvNone
        BorderWidth = 2
        TabOrder = 0
        object Shape1: TShape
          Left = 2
          Top = 2
          Width = 1100
          Height = 19
          Align = alClient
          Brush.Color = 14937823
          Pen.Color = 6974058
          Shape = stRoundRect
        end
        object Label4: TLabel
          Left = 2
          Top = 2
          Width = 1100
          Height = 19
          Align = alClient
          Alignment = taCenter
          AutoSize = False
          Caption = 'Resultado(s)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5855577
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 367
        Width = 1104
        Height = 44
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 1
        DesignSize = (
          1104
          44)
        object lbTotalResultado: TLabel
          Left = 933
          Top = 17
          Width = 168
          Height = 14
          Alignment = taRightJustify
          Anchors = [akTop, akRight]
          AutoSize = False
          Caption = '0 Resultado(s) listado(s)'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4934475
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
        end
        object Shape2: TShape
          Left = 823
          Top = 11
          Width = 109
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label7: TLabel
          Left = 829
          Top = 4
          Width = 93
          Height = 14
          Caption = '(=) Lucro L'#237'quido'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbTotalLucro: TLabel
          Left = 825
          Top = 18
          Width = 105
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
        object Label10: TLabel
          Left = 50
          Top = 17
          Width = 21
          Height = 14
          Alignment = taRightJustify
          Caption = '0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Shape4: TShape
          Left = 5
          Top = 11
          Width = 99
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label11: TLabel
          Left = 11
          Top = 4
          Width = 87
          Height = 14
          Caption = '(+) Faturamento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbTotalFaturamento: TLabel
          Left = 7
          Top = 18
          Width = 95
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
        object Label1: TLabel
          Left = 254
          Top = 17
          Width = 21
          Height = 14
          Alignment = taRightJustify
          Caption = '0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Shape3: TShape
          Left = 212
          Top = 11
          Width = 94
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label2: TLabel
          Left = 218
          Top = 4
          Width = 70
          Height = 14
          Caption = '(+) Impostos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbTotalImposto: TLabel
          Left = 214
          Top = 18
          Width = 90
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
        object Label9: TLabel
          Left = 355
          Top = 17
          Width = 21
          Height = 14
          Alignment = taRightJustify
          Caption = '0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Shape6: TShape
          Left = 313
          Top = 11
          Width = 94
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label13: TLabel
          Left = 319
          Top = 4
          Width = 59
          Height = 14
          Caption = '(-) Sal'#225'rios'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbTotalSalario: TLabel
          Left = 315
          Top = 18
          Width = 90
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
        object Label15: TLabel
          Left = 557
          Top = 17
          Width = 21
          Height = 14
          Alignment = taRightJustify
          Caption = '0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Shape7: TShape
          Left = 515
          Top = 11
          Width = 94
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label16: TLabel
          Left = 521
          Top = 4
          Width = 78
          Height = 14
          Caption = '(-) 13'#186' Sal'#225'rios'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbTotal13Salario: TLabel
          Left = 517
          Top = 18
          Width = 90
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
        object Shape8: TShape
          Left = 616
          Top = 11
          Width = 94
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label19: TLabel
          Left = 622
          Top = 4
          Width = 49
          Height = 14
          Caption = '(-) F'#233'rias'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbTotalFerias: TLabel
          Left = 618
          Top = 18
          Width = 90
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
        object Label5: TLabel
          Left = 456
          Top = 17
          Width = 21
          Height = 14
          Alignment = taRightJustify
          Caption = '0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Shape9: TShape
          Left = 414
          Top = 11
          Width = 94
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label21: TLabel
          Left = 420
          Top = 4
          Width = 79
          Height = 14
          Caption = '(-) Comiss'#245'es'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbTotalComissao: TLabel
          Left = 416
          Top = 18
          Width = 90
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
        object Shape11: TShape
          Left = 717
          Top = 11
          Width = 99
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label25: TLabel
          Left = 723
          Top = 4
          Width = 87
          Height = 14
          Caption = '(-) Custos Adm.'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbTotalAdm: TLabel
          Left = 719
          Top = 18
          Width = 95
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
        object Label8: TLabel
          Left = 153
          Top = 17
          Width = 21
          Height = 14
          Alignment = taRightJustify
          Caption = '0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Shape10: TShape
          Left = 111
          Top = 11
          Width = 94
          Height = 25
          Brush.Color = clBtnFace
          Pen.Color = 6250335
          Shape = stRoundRect
        end
        object Label14: TLabel
          Left = 117
          Top = 4
          Width = 74
          Height = 14
          Caption = '(-) Descontos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 5592405
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbTotalDesconto: TLabel
          Left = 113
          Top = 18
          Width = 90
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
      object dbgDRE: TJvDBGrid
        Tag = 21
        Left = 0
        Top = 163
        Width = 1104
        Height = 204
        Align = alClient
        DataSource = dmDRE.dsDRE
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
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
            FieldName = 'ANO'
            Title.Caption = 'Ano'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'NOMEMES'
            Title.Caption = 'M'#234's'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'IDCRMCOLABORADOR'
            Title.Caption = 'C'#243'digo'
            Width = 45
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOMECOLABORADOR'
            Title.Caption = 'Nome Colaborador'
            Width = 230
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TIPOPESSOA'
            Title.Caption = 'Tipo'
            Width = 30
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SALARIOFIXO'
            Title.Caption = 'Sal'#225'rio Fixo'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'COMISSAO'
            Title.Caption = 'Comiss'#227'o'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DECIMOTERCEIROSALARIO'
            Title.Caption = '13'#186' Sal'#225'rio'
            Width = 80
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'FERIAS'
            Title.Caption = 'Provis'#227'o F'#233'rias'
            Width = 95
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'QTDHORAS'
            Title.Caption = 'Horas Faturadas'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'VALORMEDIOHORA'
            Title.Caption = 'Valor M'#233'dio Hora'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'VALORHORAS'
            Title.Caption = 'Valor Faturamento'
            Width = 110
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'VALORIMPOSTO'
            Title.Caption = 'Valor Imposto'
            Width = 90
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CUSTOADM'
            Title.Caption = 'Custo Adm.'
            Width = 95
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LUCROLIQUIDO'
            Title.Caption = 'Lucro L'#237'quido'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CUSTOHORA'
            Title.Caption = 'Custo Hora'
            Width = 82
            Visible = True
          end>
      end
      object pnlFilial2: TPanel
        Left = 0
        Top = 0
        Width = 1104
        Height = 140
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 3
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 1104
          Height = 23
          Align = alTop
          BevelOuter = bvNone
          BorderWidth = 2
          TabOrder = 0
          object Shape5: TShape
            Left = 2
            Top = 2
            Width = 1100
            Height = 19
            Align = alClient
            Brush.Color = 14875130
            Pen.Color = 6974058
            Shape = stRoundRect
          end
          object Label12: TLabel
            Left = 2
            Top = 2
            Width = 1100
            Height = 19
            Align = alClient
            Alignment = taCenter
            AutoSize = False
            Caption = 'Filial(is)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 5855577
            Font.Height = -15
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
          end
        end
        object Panel6: TPanel
          Left = 0
          Top = 121
          Width = 1104
          Height = 19
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 1
          DesignSize = (
            1104
            19)
          object lbTotalFilial: TLabel
            Left = 912
            Top = 3
            Width = 189
            Height = 14
            Alignment = taRightJustify
            Anchors = [akTop, akRight]
            AutoSize = False
            Caption = '0 Filial(is) listada(s)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4934475
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
          end
        end
        object dbgFilial2: TJvDBGrid
          Tag = 10
          Left = 0
          Top = 23
          Width = 1104
          Height = 98
          Align = alClient
          DataSource = dmDRE.dsFilial
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          TabOrder = 2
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
              FieldName = 'IDCRMFILIAL'
              Width = 74
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NOME'
              Width = 477
              Visible = True
            end>
        end
      end
    end
  end
  object Panel12: TPanel
    Left = 0
    Top = 97
    Width = 1104
    Height = 21
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    object cbDREAnual: TCheckBox
      Left = 6
      Top = 4
      Width = 127
      Height = 17
      Caption = 'Carregar DRE Anual'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6776679
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = cbDREAnualClick
    end
    object Panel11: TPanel
      Left = 536
      Top = 0
      Width = 568
      Height = 21
      Align = alRight
      Alignment = taLeftJustify
      BevelOuter = bvNone
      TabOrder = 1
      DesignSize = (
        568
        21)
      object lbStatus: TLabel
        Left = 89
        Top = 4
        Width = 476
        Height = 14
        Alignment = taRightJustify
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'Demonstrativo Finalizado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4230212
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
  end
end
