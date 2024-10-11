object fSelecionaFiltro: TfSelecionaFiltro
  Left = 542
  Top = 224
  Width = 353
  Height = 391
  BorderIcons = [biSystemMenu]
  Caption = ' [F00015] - Filtros'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 14
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 239
    Height = 357
    Align = alClient
    TabOrder = 0
    object dbgFil: TDBGrid
      Left = 1
      Top = 1
      Width = 237
      Height = 355
      Align = alClient
      DataSource = dtsFil
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      PopupMenu = pmFiltro
      TabOrder = 0
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = [fsBold]
      OnDblClick = dbgFilDblClick
      OnExit = dbgFilExit
      OnKeyPress = dbgFilKeyPress
      Columns = <
        item
          Expanded = False
          FieldName = 'DESCRICAO'
          Width = 188
          Visible = True
        end>
    end
  end
  object Panel2: TPanel
    Left = 239
    Top = 0
    Width = 106
    Height = 357
    Align = alRight
    Color = clWhite
    TabOrder = 1
    object AdvToolBar1: TAdvToolBar
      Left = 5
      Top = 3
      Width = 103
      Height = 29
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
      ParentStyler = False
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object btnNovo: TAdvGlowButton
        Left = 9
        Top = 2
        Width = 80
        Height = 25
        Caption = '&Novo'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        TabOrder = 0
        OnClick = btnNovoClick
        Appearance.BorderColor = 9224369
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 13627626
        Appearance.ColorTo = 13627626
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 13627626
        Appearance.ColorMirrorTo = 9224369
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
    object AdvToolBar2: TAdvToolBar
      Left = 5
      Top = 34
      Width = 103
      Height = 29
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
      ParentStyler = False
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object btnEditar: TAdvGlowButton
        Left = 9
        Top = 2
        Width = 80
        Height = 25
        Caption = '&Editar'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        TabOrder = 0
        OnClick = btnEditarClick
        Appearance.BorderColor = 9224369
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 13627626
        Appearance.ColorTo = 13627626
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 13627626
        Appearance.ColorMirrorTo = 9224369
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
    object AdvToolBar3: TAdvToolBar
      Left = 5
      Top = 65
      Width = 103
      Height = 29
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
      ParentStyler = False
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object btnRenomear: TAdvGlowButton
        Left = 9
        Top = 2
        Width = 80
        Height = 25
        Caption = '&Renomear'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        TabOrder = 0
        OnClick = btnRenomearClick
        Appearance.BorderColor = 9224369
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 13627626
        Appearance.ColorTo = 13627626
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 13627626
        Appearance.ColorMirrorTo = 9224369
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
    object AdvToolBar4: TAdvToolBar
      Left = 5
      Top = 96
      Width = 103
      Height = 29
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
      ParentStyler = False
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object btnExcluir: TAdvGlowButton
        Left = 9
        Top = 2
        Width = 80
        Height = 25
        Caption = 'E&xcluir'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        TabOrder = 0
        OnClick = btnExcluirClick
        Appearance.BorderColor = 9224369
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 13627626
        Appearance.ColorTo = 13627626
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 13627626
        Appearance.ColorMirrorTo = 9224369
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
    object AdvToolBar5: TAdvToolBar
      Left = 5
      Top = 140
      Width = 103
      Height = 29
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
      ParentStyler = False
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object btnVerFiltro: TAdvGlowButton
        Left = 9
        Top = 2
        Width = 80
        Height = 25
        Caption = '&Ver Filtro'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        TabOrder = 0
        OnClick = btnOKClick
        Appearance.BorderColor = 9224369
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 13627626
        Appearance.ColorTo = 13627626
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 13627626
        Appearance.ColorMirrorTo = 9224369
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
    object AdvToolBar6: TAdvToolBar
      Left = 5
      Top = 171
      Width = 103
      Height = 29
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
      ParentStyler = False
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object btnCopiarFiltro: TAdvGlowButton
        Left = 9
        Top = 2
        Width = 80
        Height = 25
        Caption = '&Copiar Filtro'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        TabOrder = 0
        OnClick = btnCopiarFiltroClick
        Appearance.BorderColor = 9224369
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 13627626
        Appearance.ColorTo = 13627626
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 13627626
        Appearance.ColorMirrorTo = 9224369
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
    object AdvToolBar7: TAdvToolBar
      Left = 5
      Top = 214
      Width = 103
      Height = 29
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
      ParentStyler = False
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object btnAjuda: TAdvGlowButton
        Left = 9
        Top = 2
        Width = 80
        Height = 25
        Caption = '&Ajuda'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        TabOrder = 0
        OnClick = btnAjudaClick
        Appearance.BorderColor = 9224369
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 13627626
        Appearance.ColorTo = 13627626
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 13627626
        Appearance.ColorMirrorTo = 9224369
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
    object AdvToolBar8: TAdvToolBar
      Left = 5
      Top = 257
      Width = 103
      Height = 29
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
      ParentStyler = False
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object btnTodos: TAdvGlowButton
        Left = 9
        Top = 2
        Width = 80
        Height = 25
        Caption = '&Todos'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        TabOrder = 0
        OnClick = btnTodosClick
        Appearance.BorderColor = 9224369
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 13627626
        Appearance.ColorTo = 13627626
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 13627626
        Appearance.ColorMirrorTo = 9224369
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
    object AdvToolBar9: TAdvToolBar
      Left = 5
      Top = 288
      Width = 103
      Height = 29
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
      ParentStyler = False
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object btnFechar: TAdvGlowButton
        Left = 9
        Top = 2
        Width = 80
        Height = 25
        Caption = '&Fechar'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        TabOrder = 0
        OnClick = btnFecharClick
        Appearance.BorderColor = 9224369
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 13627626
        Appearance.ColorTo = 13627626
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 13627626
        Appearance.ColorMirrorTo = 9224369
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
    object AdvToolBar10: TAdvToolBar
      Left = 5
      Top = 319
      Width = 103
      Height = 29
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
      ParentStyler = False
      ParentOptionPicture = True
      ParentShowHint = False
      ToolBarIndex = -1
      object btnOK: TAdvGlowButton
        Left = 9
        Top = 2
        Width = 80
        Height = 25
        Caption = '&OK'
        FocusType = ftHot
        NotesFont.Charset = DEFAULT_CHARSET
        NotesFont.Color = clWindowText
        NotesFont.Height = -11
        NotesFont.Name = 'Tahoma'
        NotesFont.Style = []
        TabOrder = 0
        OnClick = btnOKClick
        Appearance.BorderColor = 9224369
        Appearance.BorderColorHot = 10079963
        Appearance.BorderColorDown = 4548219
        Appearance.BorderColorChecked = 4548219
        Appearance.Color = 13627626
        Appearance.ColorTo = 13627626
        Appearance.ColorChecked = 11918331
        Appearance.ColorCheckedTo = 7915518
        Appearance.ColorDisabled = 15921906
        Appearance.ColorDisabledTo = 15921906
        Appearance.ColorDown = 7778289
        Appearance.ColorDownTo = 4296947
        Appearance.ColorHot = 15465983
        Appearance.ColorHotTo = 11332863
        Appearance.ColorMirror = 13627626
        Appearance.ColorMirrorTo = 9224369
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
  object qFil: TQuery
    AfterInsert = qFilAfterInsert
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT CODCOLIGADA, DESCRICAO,  ID FROM GFILTROS'
      'WHERE CODAPLICACAO = '#39'R'#39' AND'
      'TABELA = :V_TABELA AND'
      'CODCOLIGADA = :V_CODCOLIGADA AND'
      '(CODUSUARIO =:V_CODUSUARIO OR CODUSUARIO IS NULL)'
      'ORDER BY DESCRICAO')
    Left = 128
    Top = 72
    ParamData = <
      item
        DataType = ftString
        Name = 'V_TABELA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'V_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'V_CODUSUARIO'
        ParamType = ptInput
      end>
    object qFilCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.GFILTROS.CODCOLIGADA'
    end
    object qFilDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.GFILTROS.DESCRICAO'
      FixedChar = True
      Size = 50
    end
    object qFilID: TIntegerField
      FieldName = 'ID'
      Origin = 'BD.GFILTROS.ID'
    end
  end
  object dtsFil: TDataSource
    DataSet = qFil
    Left = 168
    Top = 72
  end
  object qCondicao: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM GCONDICAO'
      'WHERE IDFILTRO = :V_IDFILTRO AND'
      'CODCOLIGADA = :V_CODCOLIGADA'
      'ORDER BY ID')
    Left = 128
    Top = 108
    ParamData = <
      item
        DataType = ftString
        Name = 'V_IDFILTRO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'V_CODCOLIGADA'
        ParamType = ptInput
      end>
  end
  object QUlt: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT ISNULL( MAX(ID), 0 ) ULTIMO FROM GFILTROS'
      'WHERE CODCOLIGADA = :V_CODCOLIGADA '
      '')
    Left = 128
    Top = 144
    ParamData = <
      item
        DataType = ftString
        Name = 'V_CODCOLIGADA'
        ParamType = ptInput
      end>
    object QUltULTIMO: TIntegerField
      FieldName = 'ULTIMO'
    end
  end
  object QUltOrd: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT ISNULL( MAX(ORDEM), 0 ) ULTIMO FROM GCONDICAO'
      'WHERE IDFILTRO = :V_IDFILTRO AND'
      'CODCOLIGADA = :V_CODCOLIGADA '
      '')
    Left = 176
    Top = 112
    ParamData = <
      item
        DataType = ftString
        Name = 'V_IDFILTRO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'V_CODCOLIGADA'
        ParamType = ptInput
      end>
    object QUltOrdULTIMO: TIntegerField
      FieldName = 'ULTIMO'
    end
  end
  object pmFiltro: TPopupMenu
    OnPopup = pmFiltroPopup
    Left = 104
    Top = 176
    object Global1: TMenuItem
      Caption = 'Global'
      OnClick = Global1Click
    end
    object Particular1: TMenuItem
      Caption = 'Particular'
      OnClick = Particular1Click
    end
  end
end
