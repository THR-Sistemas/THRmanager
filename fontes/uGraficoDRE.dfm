object fGraficoDRE: TfGraficoDRE
  Left = 193
  Top = 110
  Width = 1088
  Height = 563
  Caption = '[F00059] - Gr'#225'fico do Demonstrativo de Resultados'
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
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 14
  object pnlBotoes: TAdvDockPanel
    Left = 0
    Top = 0
    Width = 1080
    Height = 13
    MinimumSize = 3
    LockHeight = False
    Persistence.Location = plRegistry
    Persistence.Enabled = False
    ToolBarStyler = fMain.AdvToolBarOfficeStyler1
    UseRunTimeHeight = False
    Version = '3.1.9.0'
  end
  object Panel1: TPanel
    Left = 0
    Top = 13
    Width = 1080
    Height = 516
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 1080
      Height = 516
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object Panel3: TPanel
        Left = 0
        Top = 476
        Width = 1080
        Height = 40
        Align = alBottom
        TabOrder = 0
        DesignSize = (
          1080
          40)
        object cb3D: TCheckBox
          Left = 822
          Top = 13
          Width = 37
          Height = 17
          Anchors = [akTop, akRight]
          Caption = '3D'
          Checked = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 3552822
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          State = cbChecked
          TabOrder = 0
          OnClick = cb3DClick
        end
        object AdvGlowButton1: TAdvGlowButton
          Left = 981
          Top = 9
          Width = 90
          Height = 24
          Hint = 'Pesquisar Clientes'
          Anchors = [akTop, akRight]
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
        object AdvGlowButton2: TAdvGlowButton
          Left = 885
          Top = 9
          Width = 90
          Height = 24
          Hint = 'Pesquisar Clientes'
          Anchors = [akTop, akRight]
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
          TabOrder = 2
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
      end
      object chDRE: TChart
        Left = 0
        Top = 0
        Width = 1080
        Height = 476
        AnimatedZoom = True
        BackWall.Brush.Color = clWhite
        BackWall.Brush.Style = bsClear
        LeftWall.Color = clSilver
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = 4276545
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Title.Text.Strings = (
          'Gr'#225'fico DRE'
          ''
          '')
        BottomAxis.LabelsAngle = 90
        BottomAxis.LabelsFont.Charset = DEFAULT_CHARSET
        BottomAxis.LabelsFont.Color = clBlack
        BottomAxis.LabelsFont.Height = -9
        BottomAxis.LabelsFont.Name = 'Arial'
        BottomAxis.LabelsFont.Style = []
        BottomAxis.LabelsMultiLine = True
        Chart3DPercent = 20
        Legend.LegendStyle = lsSeries
        Legend.Visible = False
        View3DOptions.Elevation = 346
        View3DOptions.HorizOffset = -3
        View3DOptions.VertOffset = -3
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object BarSeries1: TBarSeries
          ColorEachPoint = True
          Marks.ArrowLength = 20
          Marks.BackColor = clWhite
          Marks.Style = smsValue
          Marks.Visible = True
          PercentFormat = '##0.00 %'
          SeriesColor = 3355630
          Title = 'Horas'
          ValueFormat = '#,##0.0'
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Bar'
          YValues.Multiplier = 1.000000000000000000
          YValues.Order = loNone
        end
      end
    end
  end
end
