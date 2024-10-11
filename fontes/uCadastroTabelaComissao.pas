unit uCadastroTabelaComissao;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, JvExMask, JvToolEdit, JvDBControls, ComCtrls,
  ImgList, Grids, DBGrids, JvExDBGrids, JvDBGrid, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel;

type
  TfCadastroTabelaComissao = class(TForm)
    Panel1: TPanel;
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    RxSpeedButton2: TAdvToolBarButton;
    RxSpeedButton3: TAdvToolBarButton;
    RxSpeedButton4: TAdvToolBarButton;
    RxSpeedButton5: TAdvToolBarButton;
    AdvToolBar2: TAdvToolBar;
    btNovo: TAdvGlowButton;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    gbCadastro: TGroupBox;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    GroupBox1: TGroupBox;
    RxLabel1: TLabel;
    RxLabel3: TLabel;
    dbCodigo: TDBEdit;
    dbDescricao: TDBEdit;
    ImageList1: TImageList;
    TabSheet3: TTabSheet;
    gbProjetos: TGroupBox;
    AdvToolBar3: TAdvToolBar;
    btExcluirColaborador: TAdvGlowButton;
    btIncluirColaborador: TAdvGlowButton;
    dbgColaborador: TJvDBGrid;
    dbcAtiva: TDBCheckBox;
    TabSheet4: TTabSheet;
    pnlColaborador: TJvCaptionPanel;
    Label1: TLabel;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar4: TAdvToolBar;
    btOkColaborador: TAdvGlowButton;
    btSairColaborador: TAdvGlowButton;
    lcbColaborador: TJvDBLookupCombo;
    edtColaborador: TEdit;
    GroupBox2: TGroupBox;
    AdvToolBar5: TAdvToolBar;
    btExcluirFaixa: TAdvGlowButton;
    btIncluirFaixa: TAdvGlowButton;
    dbgFaixa: TJvDBGrid;
    btEditarFaixa: TAdvGlowButton;
    pnlFaixa: TJvCaptionPanel;
    Label2: TLabel;
    AdvDockPanel2: TAdvDockPanel;
    AdvToolBar6: TAdvToolBar;
    btOkFaixa: TAdvGlowButton;
    btSairFaixa: TAdvGlowButton;
    dbFaixaInicial: TDBEdit;
    Label3: TLabel;
    dbFaixaFinal: TDBEdit;
    Label4: TLabel;
    dbValorComissao: TDBEdit;
    btSalvarFaixa: TAdvGlowButton;
    btNovoFaixa: TAdvGlowButton;
    DBCheckBox1: TDBCheckBox;
    procedure btNovoClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure RxSpeedButton2Click(Sender: TObject);
    procedure RxSpeedButton3Click(Sender: TObject);
    procedure RxSpeedButton4Click(Sender: TObject);
    procedure RxSpeedButton5Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure VerificaCampos(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbCodigoChange(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure dbTelefoneExit(Sender: TObject);
    procedure gbProjetosExit(Sender: TObject);
    procedure gbCadastroExit(Sender: TObject);
    procedure btIncluirColaboradorClick(Sender: TObject);
    procedure btEditarFaixaClick(Sender: TObject);
    procedure btExcluirColaboradorClick(Sender: TObject);
    procedure edtColaboradorExit(Sender: TObject);
    procedure lcbColaboradorChange(Sender: TObject);
    procedure btOkColaboradorClick(Sender: TObject);
    procedure btSairColaboradorClick(Sender: TObject);
    procedure btSairFaixaClick(Sender: TObject);
    procedure btIncluirFaixaClick(Sender: TObject);
    procedure btOkFaixaClick(Sender: TObject);
    procedure VerificaCamposFaixa;
    procedure btSalvarFaixaClick(Sender: TObject);
    procedure btNovoFaixaClick(Sender: TObject);
    procedure dbgFaixaDblClick(Sender: TObject);
    procedure btExcluirFaixaClick(Sender: TObject);
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroTabelaComissao: TfCadastroTabelaComissao;

implementation

uses uDM, uMain, uFuncCustom, uVisaoTabelaComissao, udmTabelaComissao, uCadastroProjeto;

{$R *.dfm}

procedure TfCadastroTabelaComissao.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmTabelaComissao.qTabelaComissao.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmTabelaComissao.qTabelaComissao.Append;
        dmTabelaComissao.qTabelaComissaoCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmTabelaComissao do
        begin
          qTabelaComissao.Cancel;

          qTabelaComissao.Append;
          dmTabelaComissao.qTabelaComissaoCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmTabelaComissao.qTabelaComissao.Append;
        dmTabelaComissao.qTabelaComissaoCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;

  dbDescricao.SetFocus;
end;

procedure TfCadastroTabelaComissao.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmTabelaComissao.qTabelaComissao.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmTabelaComissao.qTabelaComissao.Post;

      campo:= inttostr( dmTabelaComissao.qTabelaComissaoIDCRMTABELA.Value );

      if FormAtivo( FVIsaoTabelaComissao ) then
         FVIsaoTabelaComissao.sbAtualizarClick( sender );

      dmTabelaComissao.qTabelaComissao.Locate('IDCRMTABELA', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmTabelaComissao.qTabelaComissao, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroTabelaComissao.btCancelarClick(Sender: TObject);
begin
  if dmTabelaComissao.qTabelaComissao.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmTabelaComissao.qTabelaComissao, Self );

        dmTabelaComissao.qTabelaComissao.Cancel;
    end;
  end;
end;

procedure TfCadastroTabelaComissao.btSairClick(Sender: TObject);
begin
  if dmTabelaComissao.qTabelaComissao.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080602.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroTabelaComissao.Close;
      end
      else
      begin
        dmTabelaComissao.qTabelaComissao.Cancel;
        fCadastroTabelaComissao.Close;
      end;
    end;
  end
  else
    fCadastroTabelaComissao.Close;
end;

procedure TfCadastroTabelaComissao.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmTabelaComissao.qTabelaComissao.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080602.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmTabelaComissao.qTabelaComissao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTabelaComissao.qTabelaComissao, fCadastroTabelaComissao );
          dmTabelaComissao.qTabelaComissao.Cancel;
          dmTabelaComissao.qTabelaComissao.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmTabelaComissao.qTabelaComissao, fCadastroTabelaComissao );
        dmTabelaComissao.qTabelaComissao.Cancel;
        dmTabelaComissao.qTabelaComissao.First;
      end;
    end
    else
    begin
     dmTabelaComissao.qTabelaComissao.First;
    end;
  end;
end;

procedure TfCadastroTabelaComissao.RxSpeedButton3Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmTabelaComissao.qTabelaComissao.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080602.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmTabelaComissao.qTabelaComissao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTabelaComissao.qTabelaComissao, fCadastroTabelaComissao );
          dmTabelaComissao.qTabelaComissao.Cancel;
          dmTabelaComissao.qTabelaComissao.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmTabelaComissao.qTabelaComissao, fCadastroTabelaComissao );
        dmTabelaComissao.qTabelaComissao.Cancel;
        dmTabelaComissao.qTabelaComissao.Prior;
      end;
    end
    else
    begin
     dmTabelaComissao.qTabelaComissao.Prior;
    end;
  end;
end;

procedure TfCadastroTabelaComissao.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmTabelaComissao.qTabelaComissao.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080602.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmTabelaComissao.qTabelaComissao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTabelaComissao.qTabelaComissao, fCadastroTabelaComissao );
          dmTabelaComissao.qTabelaComissao.Cancel;
          dmTabelaComissao.qTabelaComissao.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmTabelaComissao.qTabelaComissao, fCadastroTabelaComissao );
        dmTabelaComissao.qTabelaComissao.Cancel;
        dmTabelaComissao.qTabelaComissao.Next;
      end;
    end
    else
    begin
     dmTabelaComissao.qTabelaComissao.Next;
    end;
  end;
end;

procedure TfCadastroTabelaComissao.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmTabelaComissao.qTabelaComissao.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080602.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmTabelaComissao.qTabelaComissao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTabelaComissao.qTabelaComissao, fCadastroTabelaComissao );
          dmTabelaComissao.qTabelaComissao.Cancel;
          dmTabelaComissao.qTabelaComissao.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmTabelaComissao.qTabelaComissao, fCadastroTabelaComissao );
        dmTabelaComissao.qTabelaComissao.Cancel;
        dmTabelaComissao.qTabelaComissao.Last;
      end;
    end
    else
    begin
     dmTabelaComissao.qTabelaComissao.Last;
    end;
  end;
end;

procedure TfCadastroTabelaComissao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmTabelaComissao.qTabelaComissao.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080602.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
      begin
        dmTabelaComissao.qTabelaComissao.Cancel;
      end;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroTabelaComissao );
    fCadastroTabelaComissao := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroTabelaComissao.VerificaCampos(Sender: TObject);
begin
  If dbDescricao.Text = '' then
    Erro := Erro + 'Nome' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroTabelaComissao.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroTabelaComissao.FormShow(Sender: TObject);
begin           
  if fMain.A080601.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A080602.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);

//  dmTabelaComissao.qTabelaComissaoAfterScroll(Nil);
end;

procedure TfCadastroTabelaComissao.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

  if key = #27 then
  begin
    if pnlColaborador.Visible then
      btSairColaboradorClick(Nil)
    else if pnlFaixa.Visible then
      btSairFaixaClick(Nil)
    else
      self.Close;
  end
end;

procedure TfCadastroTabelaComissao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  procedure ChecaMudancaAba;
  begin
    if pnlColaborador.Visible then
      btSairColaboradorClick(Nil)
    else if pnlFaixa.Visible then
      btSairFaixaClick(Nil);
  end;
begin

  if Key = VK_F1 then
     Application.HelpJump(HelpAcesso)
  else if Key = VK_F2 then
  begin
    ChecaMudancaAba;

    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F3 then
  begin
    ChecaMudancaAba;

    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F4 then
  begin
    ChecaMudancaAba;

    pgcPrincipal.ActivePageIndex := 2;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F5 then
  begin
    ChecaMudancaAba;

    pgcPrincipal.ActivePageIndex := 3;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroTabelaComissao.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmTabelaComissao.qTabelaComissao, Self );
end;

procedure TfCadastroTabelaComissao.FormPaint(Sender: TObject);
begin
  if Tag = 0 then
    fCadastroTabelaComissao.Top := fCadastroTabelaComissao.Top - 75;

  Tag := 1;
end;

procedure TfCadastroTabelaComissao.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbDescricao.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    dbgColaborador.SetFocus
  else if pgcPrincipal.ActivePageIndex = 2 then
    dbgFaixa.SetFocus
  else if pgcPrincipal.ActivePageIndex = 3 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroTabelaComissao.dbTelefoneExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroTabelaComissao.gbProjetosExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 2;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroTabelaComissao.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroTabelaComissao.btIncluirColaboradorClick(Sender: TObject);
begin
  if dmTabelaComissao.qTabelaComissao.State in [dsInsert] then
    btSalvarClick(Nil)
  else
    VerificaCampos(Nil);

  lcbColaborador.KeyValue := -1;
  edtColaborador.Clear;

  pnlColaborador.Top := Round(fCadastroTabelaComissao.Height / 2) - Round(pnlColaborador.Height / 2);
  pnlColaborador.Left := Round(fCadastroTabelaComissao.Width / 2) - Round(pnlColaborador.Width / 2);
  pnlColaborador.Visible := true;
  edtColaborador.SetFocus;

  Panel2.Enabled := false;
  pgcPrincipal.Enabled := false;
end;

procedure TfCadastroTabelaComissao.btEditarFaixaClick(Sender: TObject);
begin
  dmTabelaComissao.qFaixa.Edit;

  pnlFaixa.Top := Round(fCadastroTabelaComissao.Height / 2) - Round(pnlFaixa.Height / 2);
  pnlFaixa.Left := Round(fCadastroTabelaComissao.Width / 2) - Round(pnlFaixa.Width / 2);
  pnlFaixa.Visible := true;
  dbFaixaInicial.SetFocus;

  Panel2.Enabled := false;
  pgcPrincipal.Enabled := false;
end;

procedure TfCadastroTabelaComissao.btExcluirColaboradorClick(Sender: TObject);
begin
  if dmTabelaComissao.qVisaoTabelaColaborador.IsEmpty then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
  begin
    try
      with dmTabelaComissao do
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' DELETE FROM CRMTABELACOLABORADOR WHERE CODCOLIGADA = ' + qVisaoTabelaColaboradorCODCOLIGADA.AsString +
                     '    AND IDCRMTABELA = ' + qVisaoTabelaColaboradorIDCRMTABELA.AsString +
                     '    AND IDCRMCOLABORADOR = ' + qVisaoTabelaColaboradorIDCRMCOLABORADOR.AsString);
        qAux.ExecSQL;

        qVisaoTabelaColaborador.Close;
        qVisaoTabelaColaborador.ParamByName('CODCOLIGADA').Value := qTabelaComissaoCODCOLIGADA.Value;
        qVisaoTabelaColaborador.ParamByName('IDCRMTABELA').Value := qTabelaComissaoIDCRMTABELA.Value;
        qVisaoTabelaColaborador.Open;
      end;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
  end;
end;

procedure TfCadastroTabelaComissao.edtColaboradorExit(Sender: TObject);
begin
  if Trim(edtColaborador.Text) <> '' then
    lcbColaborador.KeyValue := StrToInt(edtColaborador.Text)
  else
    lcbColaborador.KeyValue := -1;

  if lcbColaborador.Text = '' then
    edtColaborador.Clear;
end;

procedure TfCadastroTabelaComissao.lcbColaboradorChange(Sender: TObject);
begin
  if lcbColaborador.Text <> '' then
    edtColaborador.Text := IntToStr(lcbColaborador.KeyValue)
  else
    edtColaborador.Clear;
end;

procedure TfCadastroTabelaComissao.btOkColaboradorClick(Sender: TObject);
  function ExisteColaboradorOutraTabelaAtiva(Colaborador: Integer): Boolean;
  begin
    with dmTabelaComissao do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('SELECT * FROM CRMTABELA A, CRMTABELACOLABORADOR B WHERE A.CODCOLIGADA = B.CODCOLIGADA AND A.IDCRMTABELA = B.IDCRMTABELA AND A.ATIVA = ''S'' AND B.IDCRMCOLABORADOR = ' + IntToStr(Colaborador));
      qAux.Open;

      Result := not qAux.IsEmpty;
    end;
  end;
begin
  if lcbColaborador.Text = '' then
  begin
    Application.MessageBox(PChar('Atenção, favor informar o Colaborador!'), 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dmTabelaComissao.qVisaoTabelaColaborador.Locate('CODCOLIGADA;IDCRMTABELA;IDCRMCOLABORADOR', VarArrayOf([dmTabelaComissao.qTabelaComissaoCODCOLIGADA.Value, dmTabelaComissao.qTabelaComissaoIDCRMTABELA.Value, lcbColaborador.KeyValue]), []) then
  begin
    Application.MessageBox('Atenção, Colaborador já cadastrado nesta Tabela de Comissão!', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if ExisteColaboradorOutraTabelaAtiva(lcbColaborador.KeyValue) then
  begin
    Application.MessageBox('Atenção, Colaborador já cadastrado em outra Tabela de Comissão!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  with dmTabelaComissao do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' INSERT INTO CRMTABELACOLABORADOR(IDCRMTABELA, IDCRMCOLABORADOR, CODCOLIGADA) ' +
            '                     VALUES(' + IntToStr(qTabelaComissaoIDCRMTABELA.Value) + ', ' + IntToStr(lcbColaborador.KeyValue) + ', ' + IntToStr(fMain.Empresa) + ')');
    qAux.ExecSQL;

    dsTabelaComissaoDataChange(Nil, Nil);
  end;

  edtColaborador.Clear;
  lcbColaborador.KeyValue := -1;
end;

procedure TfCadastroTabelaComissao.btSairColaboradorClick(Sender: TObject);
begin
  pnlColaborador.Visible := False;

  Panel2.Enabled := True;
  pgcPrincipal.Enabled := True;
end;

procedure TfCadastroTabelaComissao.btSairFaixaClick(Sender: TObject);
begin
  if dmTabelaComissao.qFaixa.State in [dsInsert] then
  begin
    if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      btSalvarFaixaClick(Nil);
      dmTabelaComissao.qFaixa.Append;
    end
    else
    begin
      dmTabelaComissao.qFaixa.Cancel;

      pnlFaixa.Visible := False;
      Panel2.Enabled := True;
      pgcPrincipal.Enabled := True;
    end;
  end
  else
  begin
    pnlFaixa.Visible := False;
    Panel2.Enabled := True;
    pgcPrincipal.Enabled := True;
  end;
end;

procedure TfCadastroTabelaComissao.btIncluirFaixaClick(Sender: TObject);
begin
  if dmTabelaComissao.qTabelaComissao.State in [dsInsert] then
    btSalvarClick(Nil)
  else
    VerificaCampos(Nil);

  dmTabelaComissao.qFaixa.Append;

  pnlFaixa.Top := Round(fCadastroTabelaComissao.Height / 2) - Round(pnlFaixa.Height / 2);
  pnlFaixa.Left := Round(fCadastroTabelaComissao.Width / 2) - Round(pnlFaixa.Width / 2);
  pnlFaixa.Visible := true;
  dbFaixaInicial.SetFocus;

  Panel2.Enabled := false;
  pgcPrincipal.Enabled := false;
end;

procedure TfCadastroTabelaComissao.btOkFaixaClick(Sender: TObject);
var campo : Integer;
begin
  VerificaCamposFaixa;

  with dmTabelaComissao do
  begin
    campo := qFaixa.FieldByName('IDCRMTABELAFAIXA').AsInteger;

    qFaixa.Post;
    
    qFaixa.Close;
    qFaixa.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFaixa.ParamByName('IDCRMTABELA').Value := qTabelaComissaoIDCRMTABELA.Value;
    qFaixa.Open;

    qFaixa.Locate('CODCOLIGADA;IDCRMTABELAFAIXA', VarArrayOf([fMain.Empresa, campo]), []);
  end;

  btSairFaixaClick(Nil);
end;

procedure TfCadastroTabelaComissao.VerificaCamposFaixa;
  function ExisteFaixa: Boolean;
  begin
    with dmTabelaComissao do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      if dmTabelaComissao.qFaixa.State = dsInsert then
        qAux.SQL.Add(' SELECT * FROM CRMTABELAFAIXA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMTABELA = ' + IntToStr(qTabelaComissaoIDCRMTABELA.Value) +
                     ' AND (( FAIXAINICIAL BETWEEN ' + StringReplace(StringReplace(FloatToStr(qFaixaFAIXAINICIAL.Value), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])  + ' AND ' + StringReplace(StringReplace(FloatToStr(qFaixaFAIXAFINAL.Value), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ') OR ' +
                     '      ( FAIXAFINAL BETWEEN ' + StringReplace(StringReplace(FloatToStr(qFaixaFAIXAINICIAL.Value), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])  + ' AND ' + StringReplace(StringReplace(FloatToStr(qFaixaFAIXAFINAL.Value), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + '))' )
      else
        qAux.SQL.Add(' SELECT * FROM CRMTABELAFAIXA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMTABELA = ' + IntToStr(qTabelaComissaoIDCRMTABELA.Value) + ' AND IDCRMTABELAFAIXA <> ' + IntToStr(qFaixaIDCRMTABELAFAIXA.Value) +
                     ' AND (( FAIXAINICIAL BETWEEN ' + StringReplace(StringReplace(FloatToStr(qFaixaFAIXAINICIAL.Value), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])  + ' AND ' + StringReplace(StringReplace(FloatToStr(qFaixaFAIXAFINAL.Value), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ') OR ' +
                     '      ( FAIXAFINAL BETWEEN ' + StringReplace(StringReplace(FloatToStr(qFaixaFAIXAINICIAL.Value), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])  + ' AND ' + StringReplace(StringReplace(FloatToStr(qFaixaFAIXAFINAL.Value), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + '))' );

      qAux.Open;

      Result := not qAux.IsEmpty;
    end;
  end;
begin
  if {(dmTabelaComissao.qFaixa.State = dsInsert) and }(ExisteFaixa) then
  begin
    Application.MessageBox('Já existe Faixa de Horas cadastrados entre os valores informados !', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if dmTabelaComissao.qFaixaFAIXAFINAL.Value = 0 then
  begin
    Application.MessageBox('Faixa Final deve ser maior que 0(zero) !', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if (dmTabelaComissao.qFaixaFAIXAINICIAL.Value = dmTabelaComissao.qFaixaFAIXAFINAL.Value) then
  begin
    Application.MessageBox('Aviso: Faixa Final deve ser maior que Faixa Inicial !', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if dmTabelaComissao.qFaixaVALORCOMISSAO.Value = 0 then
  begin
    Application.MessageBox('Valor de Comissão deve ser maior que 0(zero) !', 'CRMi', MB_ICONWARNING);
    Abort;
  end;
end;

procedure TfCadastroTabelaComissao.btSalvarFaixaClick(Sender: TObject);
var campo : Integer;
begin
  VerificaCamposFaixa;

  with dmTabelaComissao do
  begin
    campo := qFaixa.FieldByName('IDCRMTABELAFAIXA').AsInteger;

    qFaixa.Post;

    qFaixa.Close;
    qFaixa.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFaixa.ParamByName('IDCRMTABELA').Value := qTabelaComissaoIDCRMTABELA.Value;
    qFaixa.Open;

    qFaixa.Locate('CODCOLIGADA;IDCRMTABELAFAIXA', VarArrayOf([fMain.Empresa, campo]), []);
  end;
end;

procedure TfCadastroTabelaComissao.btNovoFaixaClick(Sender: TObject);
begin
  if dmTabelaComissao.qFaixa.State in [dsInsert, dsEdit] then
  begin
    if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      btSalvarFaixaClick(Nil);
      dmTabelaComissao.qFaixa.Append;
    end
    else
    begin
      dmTabelaComissao.qFaixa.Cancel;
      dmTabelaComissao.qFaixa.Append;
    end;
  end
  else
    dmTabelaComissao.qFaixa.Append;

  dbFaixaInicial.SetFocus;
end;

procedure TfCadastroTabelaComissao.dbgFaixaDblClick(Sender: TObject);
begin
  btEditarFaixaClick(Nil);
end;

procedure TfCadastroTabelaComissao.btExcluirFaixaClick(Sender: TObject);
begin
  if dmTabelaComissao.qFaixa.IsEmpty then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
  begin
    try
      with dmTabelaComissao do
      begin
        qFaixa.Delete;

        qFaixa.Close;
        qFaixa.ParamByName('CODCOLIGADA').Value := qTabelaComissaoCODCOLIGADA.Value;
        qFaixa.ParamByName('IDCRMTABELA').Value := qTabelaComissaoIDCRMTABELA.Value;
        qFaixa.Open;
      end;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
  end;
end;

end.







