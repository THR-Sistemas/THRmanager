unit uCadastroCliente;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, JvExMask, JvToolEdit, JvDBControls, ComCtrls,
  ImgList, Grids, DBGrids, JvExDBGrids, JvDBGrid, Menus, JvExStdCtrls,
  JvCombobox, JvDBCombobox;

type
  TfCadastroCliente = class(TForm)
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
    Label1: TLabel;
    Label2: TLabel;
    dbCodigo: TDBEdit;
    dbNome: TDBEdit;
    dbCPFCNPJ: TDBEdit;
    dbTelefone: TDBEdit;
    ImageList1: TImageList;
    cbTipoPessoa: TComboBox;
    Label7: TLabel;
    TabSheet3: TTabSheet;
    Label8: TLabel;
    dbRGIE: TDBEdit;
    gbProjetos: TGroupBox;
    AdvToolBar3: TAdvToolBar;
    btExcluirProjeto: TAdvGlowButton;
    btIncluirProjeto: TAdvGlowButton;
    btEditarProjeto: TAdvGlowButton;
    dbProjeto: TJvDBGrid;
    lbValorProjeto: TLabel;
    dbcflagrepasse: TDBCheckBox;
    GroupBox2: TGroupBox;
    rbPagar: TRadioButton;
    rbReceber: TRadioButton;
    rbAmbos: TRadioButton;
    Label3: TLabel;
    Label4: TLabel;
    dbCidade: TDBEdit;
    cbEstado: TComboBox;
    GroupBox3: TGroupBox;
    rbProspeccao: TRadioButton;
    rbNormal: TRadioButton;
    ppProjeto: TPopupMenu;
    ClonarProjeto1: TMenuItem;
    Label5: TLabel;
    dbContato: TDBEdit;
    TabSheet4: TTabSheet;
    gbContatos: TGroupBox;
    AdvToolBar4: TAdvToolBar;
    btExcluirContato: TAdvGlowButton;
    btIncluirContato: TAdvGlowButton;
    btEditarContato: TAdvGlowButton;
    dbgContato: TJvDBGrid;
    btClonar: TAdvGlowButton;
    Label6: TLabel;
    dbNomeAgenda: TDBEdit;
    dbcPermiteDespesas: TDBCheckBox;
    rbFinalizados: TRadioButton;
    rbNaoFinalizados: TRadioButton;
    tbTodos: TRadioButton;
    DBCheckBox1: TDBCheckBox;
    GroupBox4: TGroupBox;
    Label9: TLabel;
    cbTipoPagamento: TJvDBComboBox;
    Label10: TLabel;
    dbCodContaCaixa: TDBEdit;
    lcbContaCaixa: TJvDBLookupCombo;
    TabSheet5: TTabSheet;
    gbDestinatarios: TGroupBox;
    AdvToolBar5: TAdvToolBar;
    sbExcluiMalaDireta: TAdvGlowButton;
    sbNovoMalaDireta: TAdvGlowButton;
    sbEditaMalaDireta: TAdvGlowButton;
    dbgMalaDireta: TJvDBGrid;
    Label11: TLabel;
    dbEmail: TDBEdit;
    dbeRepasse: TDBEdit;
    Label12: TLabel;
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
    procedure cbTipoPessoaChange(Sender: TObject);
    procedure gbProjetosExit(Sender: TObject);
    procedure gbCadastroExit(Sender: TObject);
    procedure btIncluirProjetoClick(Sender: TObject);
    procedure btEditarProjetoClick(Sender: TObject);
    procedure btExcluirProjetoClick(Sender: TObject);
    procedure dbProjetoDblClick(Sender: TObject);
    procedure dbProjetoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure ChecaTipoCliente;
    procedure rbPagarClick(Sender: TObject);
    procedure rbReceberClick(Sender: TObject);
    procedure rbAmbosClick(Sender: TObject);
    procedure rbReceberEnter(Sender: TObject);
    procedure rbPagarEnter(Sender: TObject);
    procedure rbAmbosEnter(Sender: TObject);
    procedure rbNormalEnter(Sender: TObject);
    procedure rbProspeccaoEnter(Sender: TObject);
    procedure rbNormalClick(Sender: TObject);
    procedure rbProspeccaoClick(Sender: TObject);
    procedure ChecaEstado;
    procedure VerificaPrivilegioCadastro;
    procedure ClonarProjeto1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    function CPFCNPJExistente: Boolean;
    procedure gbContatosExit(Sender: TObject);
    procedure btIncluirContatoClick(Sender: TObject);
    procedure btEditarContatoClick(Sender: TObject);
    procedure btExcluirContatoClick(Sender: TObject);
    procedure dbgContatoDblClick(Sender: TObject);
    procedure btClonarClick(Sender: TObject);
    procedure dbNomeExit(Sender: TObject);
    procedure dbcPermiteDespesasExit(Sender: TObject);
    procedure rbFinalizadosClick(Sender: TObject);
    procedure rbNaoFinalizadosClick(Sender: TObject);
    procedure tbTodosClick(Sender: TObject);
    procedure cbTipoPagamentoChange(Sender: TObject);
    procedure gbDestinatariosExit(Sender: TObject);
    procedure sbExcluiMalaDiretaClick(Sender: TObject);
    procedure sbEditaMalaDiretaClick(Sender: TObject);
    procedure sbNovoMalaDiretaClick(Sender: TObject);
    procedure dbgMalaDiretaDblClick(Sender: TObject);
    procedure dbgMalaDiretaDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
  public
    erro : string;
    CadastroExterno : Boolean;
    FormChamou: string;
    { Public declarations }
  end;

var
  fCadastroCliente: TfCadastroCliente;

implementation

uses uDM, uMain, uFuncCustom, uVisaoCliente, udmCliente, uCadastroProjeto,
  udmVisita, uCadastroVisita, uCadastroClienteContato, uCadastroMalaDireta,
  udmForeCast, uCadastroForecast;

{$R *.dfm}

procedure TfCadastroCliente.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qCliente.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmCliente.qCliente.Append;
        dmCliente.qClienteCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmCliente do
        begin
          qCliente.Cancel;

          qCliente.Append;
          dmCliente.qClienteCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmCliente.qCliente.Append;
        dmCliente.qClienteCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;

  dbNome.SetFocus;
end;

procedure TfCadastroCliente.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmCliente.qCliente.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmCliente.qCliente.Post;

      if not CadastroExterno then
      begin
        campo:= inttostr( dmCliente.qClienteIDCRMCLIENTE.Value );

        if FormAtivo( FVIsaoCliente ) then
           FVIsaoCliente.sbAtualizarClick( sender );

        dmCliente.qCliente.Locate('IDCRMCLIENTE', campo, [loCaseInsensitive, loPartialKey]);

        fMain.MudaFonteTiraGrifado( dmCliente.qCliente, Self );
      end
      else
      begin
        if FormChamou = 'fCadastroVisita' then
        begin
          dmVisita.qCliente.Close;
          dmVisita.qCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          dmVisita.qCliente.Open;
          if not (dmVisita.qVisita.State in [dsInsert,dsEdit]) then dmVisita.qVisita.Edit;
          dmVisita.qVisitaIDCRMCLIENTE.Value := dmCliente.qClienteIDCRMCLIENTE.Value;
        end
        else if FormChamou = 'fCadastroForecast' then
        begin
          dmForecast.qCliente.Close;
          dmForecast.qCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
          dmForecast.qCliente.Open;
          if not (dmForecast.qForecast.State in [dsInsert,dsEdit]) then dmForecast.qForecast.Edit;
          dmForecast.qForecastIDCRMCLIENTE.Value := dmCliente.qClienteIDCRMCLIENTE.Value;
        end;

        Close;

        FreeAndNil(dmCliente);
        if FormChamou = 'fCadastroVisita' then
          fCadastroVisita.dbmDescricao.SetFocus
        else if FormChamou = 'fCadastroForecast' then
          fCadastroForecast.dbProduto.SetFocus;
      end;
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroCliente.btCancelarClick(Sender: TObject);
begin
  if dmCliente.qCliente.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      if CadastroExterno then
      begin
        dmCliente.qCliente.Cancel;
        Close;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qCliente, Self );
        dmCliente.qCliente.Cancel;
      end;
    end;
  end;
end;

procedure TfCadastroCliente.btSairClick(Sender: TObject);
begin
  if dmCliente.qCliente.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080202.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroCliente.Close;
      end
      else
      begin
        dmCliente.qCliente.Cancel;
        fCadastroCliente.Close;
      end;
    end;
  end
  else
    fCadastroCliente.Close;
end;

procedure TfCadastroCliente.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qCliente.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080202.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCliente.qCliente.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCliente.qCliente, fCadastroCliente );
          dmCliente.qCliente.Cancel;
          dmCliente.qCliente.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qCliente, fCadastroCliente );
        dmCliente.qCliente.Cancel;
        dmCliente.qCliente.First;
      end;
    end
    else
    begin
     dmCliente.qCliente.First;
    end;
  end;
end;

procedure TfCadastroCliente.RxSpeedButton3Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qCliente.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080202.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCliente.qCliente.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCliente.qCliente, fCadastroCliente );
          dmCliente.qCliente.Cancel;
          dmCliente.qCliente.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qCliente, fCadastroCliente );
        dmCliente.qCliente.Cancel;
        dmCliente.qCliente.Prior;
      end;
    end
    else
    begin
     dmCliente.qCliente.Prior;
    end;
  end;
end;

procedure TfCadastroCliente.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qCliente.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080202.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCliente.qCliente.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCliente.qCliente, fCadastroCliente );
          dmCliente.qCliente.Cancel;
          dmCliente.qCliente.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qCliente, fCadastroCliente );
        dmCliente.qCliente.Cancel;
        dmCliente.qCliente.Next;
      end;
    end
    else
    begin
     dmCliente.qCliente.Next;
    end;
  end;
end;

procedure TfCadastroCliente.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qCliente.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080202.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCliente.qCliente.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCliente.qCliente, fCadastroCliente );
          dmCliente.qCliente.Cancel;
          dmCliente.qCliente.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qCliente, fCadastroCliente );
        dmCliente.qCliente.Cancel;
        dmCliente.qCliente.Last;
      end;
    end
    else
    begin
     dmCliente.qCliente.Last;
    end;
  end;
end;

procedure TfCadastroCliente.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';

  if not CadastroExterno then
  begin
    if dmCliente.qCliente.State in [dsEdit, dsInsert] then
    begin
      if fMain.A080202.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
          btSalvarClick( sender )
        else
        begin
          dmCliente.qCliente.Cancel;
        end;
      end;
    end;
  end;
  
  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroCliente );
    fCadastroCliente := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroCliente.VerificaCampos(Sender: TObject);
var
  sCNPJ: string;
begin
  If dbNome.Text = '' then
    Erro := Erro + 'Nome' + Chr(10);

//  if (not rbProspeccao.Checked) and (Trim(StringReplace(StringReplace(StringReplace(dbCPFCNPJ.Text, '.', '', [rfReplaceAll]), '-', '', [rfReplaceAll]), '/', '', [rfReplaceAll])) = '') then
//    Erro := Erro + 'CPF/CNPJ' + Chr(10);

  if (cbTipoPagamento.Text = 'Depósito') and (Trim(lcbContaCaixa.Text) = '') then
    Erro := Erro + 'Conta Caixa' + Chr(10);

  sCNPJ := StringReplace(StringReplace(StringReplace(dbCPFCNPJ.Text, '.','',[rfReplaceAll]),'-','',[rfReplaceAll]),'/','',[rfReplaceAll]);
  sCNPJ := Trim(sCNPJ);
  if (sCNPJ <> '') and (rbProspeccao.Checked) and (CPFCNPJExistente) then
  begin
    Application.MessageBox(PChar('Atenção, CPF/CPNJ já cadastrado!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;

procedure TfCadastroCliente.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroCliente.FormShow(Sender: TObject);
begin           
  if fMain.A080201.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A080202.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);

  dmCliente.qClienteAfterScroll(Nil);

  VerificaPrivilegioCadastro;
end;

procedure TfCadastroCliente.FormKeyPress(Sender: TObject; var Key: Char);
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
     self.Close;
end;

procedure TfCadastroCliente.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     Application.HelpJump(HelpAcesso)
  else if Key = VK_F2 then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end
  else if (Key = VK_F3) and (TabSheet3.TabVisible) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F4 then
  begin
    pgcPrincipal.ActivePageIndex := 2;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F5 then
  begin
    pgcPrincipal.ActivePageIndex := 3;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroCliente.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmCliente.qCliente, Self );
end;

procedure TfCadastroCliente.FormPaint(Sender: TObject);
begin
  if Tag = 0 then
    fCadastroCliente.Top := fCadastroCliente.Top - 75;

  Tag := 1;
end;

procedure TfCadastroCliente.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbNome.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbProjetos.SetFocus
  else if pgcPrincipal.ActivePageIndex = 2 then
    gbContatos.SetFocus
  else if pgcPrincipal.ActivePageIndex = 3 then
    gbDestinatarios.SetFocus
  else if pgcPrincipal.ActivePageIndex = 4 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroCliente.cbTipoPessoaChange(Sender: TObject);
begin
  if not (dmCliente.qCliente.State in [dsEdit, dsInsert]) then
    dmCliente.qCliente.Edit;

  if cbTipoPessoa.ItemIndex = 0 then
    dmCliente.qClienteTIPOPESSOA.Value := 'F'
  else
    dmCliente.qClienteTIPOPESSOA.Value := 'J';
end;

procedure TfCadastroCliente.gbProjetosExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 2;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroCliente.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroCliente.btIncluirProjetoClick(Sender: TObject);
begin
  if dmCliente.qCliente.State <> dsBrowse then
    btSalvarClick(Nil);

  if fCadastroProjeto = nil then
  begin
    dmCliente.qProjeto.Append;
    Application.CreateForm(TfCadastroProjeto, fCadastroProjeto);
    fMain.AdicionaMenu( fCadastroProjeto );
    fCadastroProjeto.ShowModal;
  end
  else
    fCadastroProjeto.ShowModal;
end;

procedure TfCadastroCliente.btEditarProjetoClick(Sender: TObject);
begin
  if fCadastroProjeto = nil then
  begin
    Application.CreateForm(TfCadastroProjeto, fCadastroProjeto);
    fMain.AdicionaMenu( fCadastroProjeto );
    fCadastroProjeto.ShowModal;
  end
  else
    fCadastroProjeto.ShowModal;
end;

procedure TfCadastroCliente.btExcluirProjetoClick(Sender: TObject);
begin
  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
  begin
    VerificaRelacionamentoExclusao('CRMRAT', ['CODCOLIGADA', 'IDCRMPROJETO'], [IntToStr(fMain.Empresa), dmCliente.qVisaoProjetoIDCRMPROJETO.AsString], [False, False]);

    try
      with dmCliente do
      begin
        qProjeto.Delete;

        qVisaoProjeto.Close;
        qVisaoProjeto.ParamByName('CODCOLIGADA').Value := qClienteCODCOLIGADA.Value;
        qVisaoProjeto.ParamByName('IDCRMCLIENTE').Value := qClienteIDCRMCLIENTE.Value;
        qVisaoProjeto.Open;
      end;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
  end;
end;

procedure TfCadastroCliente.dbProjetoDblClick(Sender: TObject);
begin
  btEditarProjetoClick(Nil);
end;

procedure TfCadastroCliente.dbProjetoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmCliente.qVisaoProjeto.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'FINALIZADO' then
  begin
    if dmCliente.qVisaoProjetoFINALIZADO.Value = 'S' then
    begin
      dbProjeto.Canvas.FillRect(Rect);
      ImageList1.Draw(dbProjeto.Canvas, Rect.Left + 21 , Rect.Top + 1, 7);
    end
    else
    begin
      dbProjeto.Canvas.FillRect(Rect);
      ImageList1.Draw(dbProjeto.Canvas, Rect.Left + 21 , Rect.Top + 1, 6);
    end;
  end;
end;

procedure TfCadastroCliente.ChecaTipoCliente;
begin
  TabSheet3.TabVisible := ((rbReceber.Checked) or (rbAmbos.Checked)) and (not rbProspeccao.Checked);

  if rbProspeccao.Checked then
    dbCPFCNPJ.Color := clInfoBk
  else
    dbCPFCNPJ.Color := clWindow;
end;

procedure TfCadastroCliente.rbPagarClick(Sender: TObject);
begin
  ChecaTipoCliente;
end;

procedure TfCadastroCliente.rbReceberClick(Sender: TObject);
begin
  ChecaTipoCliente;
end;

procedure TfCadastroCliente.rbAmbosClick(Sender: TObject);
begin
  ChecaTipoCliente;
end;

procedure TfCadastroCliente.rbReceberEnter(Sender: TObject);
begin
  if dmCliente.qCliente.State = dsBrowse then
    dmCliente.qCliente.Edit;
end;

procedure TfCadastroCliente.rbPagarEnter(Sender: TObject);
begin
  if dmCliente.qCliente.State = dsBrowse then
    dmCliente.qCliente.Edit;
end;

procedure TfCadastroCliente.rbAmbosEnter(Sender: TObject);
begin
  if dmCliente.qCliente.State = dsBrowse then
    dmCliente.qCliente.Edit;
end;

procedure TfCadastroCliente.rbNormalEnter(Sender: TObject);
begin
  if dmCliente.qCliente.State = dsBrowse then
    dmCliente.qCliente.Edit;
end;

procedure TfCadastroCliente.rbProspeccaoEnter(Sender: TObject);
begin
  if dmCliente.qCliente.State = dsBrowse then
    dmCliente.qCliente.Edit;
end;

procedure TfCadastroCliente.rbNormalClick(Sender: TObject);
begin
  ChecaTipoCliente;
end;

procedure TfCadastroCliente.rbProspeccaoClick(Sender: TObject);
begin
  ChecaTipoCliente;
end;

procedure TfCadastroCliente.ChecaEstado;
var i : Integer;
begin
  cbEstado.ItemIndex := 0;

  if Trim(dmCliente.qClienteESTADO.Value) <> '' then
    for i := 1 to Pred(cbEstado.Items.Count) do
    begin
      if dmCliente.qClienteESTADO.Value = cbEstado.Items.Strings[i] then
      begin
        cbEstado.ItemIndex := i;
        Break;
      end;
    end;
end;

procedure TfCadastroCliente.VerificaPrivilegioCadastro;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT * FROM CRMPERFIL WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 '    AND CODPERFIL = (SELECT CODPERFIL FROM CRMACESSO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND UPPER(CODUSUARIO) = ' + QuotedStr(UpperCase(fMain.Usuario)) + ')');
    QAux.Open;

    if QAux.FieldByName('CLIENTEFORNECEDOR').AsString = 'P' then
    begin
      rbNormal.Enabled := False;
      rbProspeccao.Enabled := True;
    end
    else if QAux.FieldByName('CLIENTEFORNECEDOR').AsString = 'N' then
    begin
      rbNormal.Enabled := True;
      rbProspeccao.Enabled := False;
    end
    else if QAux.FieldByName('CLIENTEFORNECEDOR').AsString = 'T' then
    begin
      rbNormal.Enabled := True;
      rbProspeccao.Enabled := True;
    end;
  end;
end;

procedure TfCadastroCliente.ClonarProjeto1Click(Sender: TObject);
var CodigoProjetoOrigem, CodigoProjetoDestino : Integer;
begin
  if dmCliente.qVisaoProjeto.IsEmpty then
    Abort;

  if Application.MessageBox('Confirma a clonagem do Projeto selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    with dmCliente do
    begin
      CodigoProjetoOrigem := qVisaoProjetoIDCRMPROJETO.Value;

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('SELECT MAX(IDCRMPROJETO) + 1 IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(qVisaoProjetoCODCOLIGADA.Value));
      qAux.Open;

      CodigoProjetoDestino := qAux.FieldByName('IDCRMPROJETO').AsInteger;

      { PROJETO }
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('INSERT INTO CRMPROJETO ( ' +
                   '        IDCRMPROJETO, ' +
                   '        CODCOLIGADA, ' +
                   '        IDCRMFILIAL, ' +
                   '        IDCRMCLIENTE, ' +
                   '        NOME, ' +
                   '        VALORHORA, ' +
                   '        VALORKM, ' +
                   '        VALORESTACIONAMENTO, ' +
                   '        VALORALIMENTACAO, ' +
                   '        QTDHORASPROJETO, ' +
                   '        KMDESLOCAMENTO, ' +
                   '        PEDAGIODESLOCAMENTO, ' +
                   '        IDCRMCOLABORADOR, ' +
                   '        USUARIOCRIACAO, ' +
                   '        DATACRIACAO, ' +
                   '        USUARIOALTERACAO, ' +
                   '        DATAALTERACAO, ' +
                   '        FINALIZADO, ' +
                   '        IDCRMPRODUTO, ' +
                   '        FLAGNF, ' +
                   '        IDCRMCOLABORADORREPASSE, ' +
                   '        VALORHORAREPASSE, ' +
                   '        IDCRMFILIALCOBRANCA, ' +
                   '        PERMITEDESPESAS, ' +
                   '        FLAGNAOREPASSADESPESA, ' +
                   '        FLAGDESCONSIDERACARTEIRA, ' +
                   '        QTDHORASTRANSLADO, ' +
                   '        HORARIOTRANSLADO, ' +
                   '        FLAGENVIARATEMAIL, ' +
                   '        EMAILRESPONSAVEL, ' +
                   '        VALORDIARIO, ' +
                   '        FLAGPROJETODIARIO, ' +
                   '        FLAGVALORDIARIORATEADO, ' +
                   '        OUTROS, ' +
                   '        DESCONTOHORACOMISSAO, ' +
                   '        OBSERVACAO, ' +
                   '        PORCENTAGEMGERENCIAL, ' +
                   '        VALORHORACOMISSAO, ' +
                   '        FLAGGLOBAL, ' +
                   '        MODELOFATURAMENTO, ' +
                   '        FLAGRATINTERNO ' +
                   ') ' +
                   ' SELECT ' + IntToStr(CodigoProjetoDestino) + ', ' +
                   '        CODCOLIGADA, ' +
                   '        IDCRMFILIAL, ' +
                   '        ' + IntToStr(qVisaoProjetoIDCRMCLIENTE.Value) + ', ' +
                   '        NOME, ' +
                   '        VALORHORA, ' +
                   '        VALORKM, ' +
                   '        VALORESTACIONAMENTO, ' +
                   '        VALORALIMENTACAO, ' +
                   '        QTDHORASPROJETO, ' +
                   '        KMDESLOCAMENTO, ' +
                   '        PEDAGIODESLOCAMENTO, ' +
                   '        IDCRMCOLABORADOR, ' +
                            QuotedStr(fMain.Usuario) + ', ' +
                            QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ', ' +
                            QuotedStr(fMain.Usuario) + ', ' +
                            QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ', ' +
                   '        ''N'', ' +
                   '        IDCRMPRODUTO, ' +
                   '        FLAGNF, ' +
                   '        IDCRMCOLABORADORREPASSE, ' +
                   '        VALORHORAREPASSE, ' +
                   '        IDCRMFILIALCOBRANCA, ' +
                   '        PERMITEDESPESAS, ' +
                   '        FLAGNAOREPASSADESPESA, ' +
                   '        FLAGDESCONSIDERACARTEIRA, ' +
                   '        QTDHORASTRANSLADO, ' +
                   '        HORARIOTRANSLADO, ' +
                   '        FLAGENVIARATEMAIL, ' +
                   '        EMAILRESPONSAVEL, ' +
                   '        VALORDIARIO, ' +
                   '        FLAGPROJETODIARIO, ' +
                   '        FLAGVALORDIARIORATEADO, ' +
                   '        OUTROS, ' +
                   '        DESCONTOHORACOMISSAO, ' +
                   '        OBSERVACAO, ' +
                   '        PORCENTAGEMGERENCIAL, ' +
                   '        VALORHORACOMISSAO, ' +
                   '        FLAGGLOBAL, ' +
                   '        MODELOFATURAMENTO, ' +
                   '        FLAGRATINTERNO ' +
                   '   FROM CRMPROJETO ' +
                   '  WHERE CODCOLIGADA = ' + IntToStr(qVisaoProjetoCODCOLIGADA.Value) +
                   '    AND IDCRMPROJETO = ' + IntToStr(CodigoProjetoOrigem));
      qAux.ExecSQL;

      qVisaoProjeto.Close;
      qVisaoProjeto.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qVisaoProjeto.ParamByName('IDCRMCLIENTE').Value := qClienteIDCRMCLIENTE.Value;

      if not qCliente.IsEmpty then
        qVisaoProjeto.Open;

      qVisaoProjetoAfterScroll(Nil);

      Application.MessageBox('Processo de clonagem finalizado!', 'CRMi', MB_ICONINFORMATION);
    end;
  end;
end;

procedure TfCadastroCliente.FormCreate(Sender: TObject);
begin
  CadastroExterno := False;
  FormChamou := '';
end;

function TfCadastroCliente.CPFCNPJExistente: Boolean;
begin
  with dmCliente do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMCLIENTE WHERE IDCRMCLIENTE <> ' + dbCodigo.Text + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND CNPJCPF = ' + QuotedStr(dbCPFCNPJ.Text));
    qAux.Open;

    Result := not qAux.IsEmpty;
  end;
end;

procedure TfCadastroCliente.gbContatosExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 3;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroCliente.btIncluirContatoClick(Sender: TObject);
var campo: string;
begin
  if dmCliente.qCliente.State <> dsBrowse then
  begin
    erro := '';
    VerificaCampos( sender);

    try
      dmCliente.qCliente.Post;

      fMain.MudaFonteTiraGrifado( dmCliente.qCliente, Self );

      dmVisita.qCliente.Close;
      dmVisita.qCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      dmVisita.qCliente.Open;

      dmVisita.qVisitaIDCRMCLIENTE.Value := dmCliente.qClienteIDCRMCLIENTE.Value;
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;

  Application.CreateForm(TfCadastroClienteContato, fCadastroClienteContato);
  dmCliente.qContato.Insert;
  fCadastroClienteContato.ShowModal;
end;

procedure TfCadastroCliente.btEditarContatoClick(Sender: TObject);
begin
  if dmCliente.qContato.IsEmpty then
    Exit;

  Application.CreateForm(TfCadastroClienteContato, fCadastroClienteContato);
  dmCliente.qContato.Edit;
  fCadastroClienteContato.ShowModal;
end;

procedure TfCadastroCliente.btExcluirContatoClick(Sender: TObject);
begin
  if dmCliente.qContato.IsEmpty then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
  begin
    try
      with dmCliente do
      begin
        qContato.Delete;

        qContato.Close;
        qContato.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
        qContato.ParamByName('IDCRMCLIENTE').Value := qClienteIDCRMCLIENTE.Value;
        qContato.Open;
      end;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
  end;
end;

procedure TfCadastroCliente.dbgContatoDblClick(Sender: TObject);
begin
  btEditarContatoClick(Nil);
end;

procedure TfCadastroCliente.btClonarClick(Sender: TObject);
begin
  ClonarProjeto1Click(Nil);
end;

procedure TfCadastroCliente.dbNomeExit(Sender: TObject);
begin
  if (Trim(dmCliente.qClienteNOMEAGENDA.AsString) = '') and (dmCliente.qCliente.State <> dsBrowse) then
    dmCliente.qClienteNOMEAGENDA.Value := dmCliente.qClienteNOME.Value;
end;

procedure TfCadastroCliente.dbcPermiteDespesasExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroCliente.rbFinalizadosClick(Sender: TObject);
begin
  dmCliente.qClienteAfterScroll(Nil);
end;

procedure TfCadastroCliente.rbNaoFinalizadosClick(Sender: TObject);
begin
  dmCliente.qClienteAfterScroll(Nil);
end;

procedure TfCadastroCliente.tbTodosClick(Sender: TObject);
begin
  dmCliente.qClienteAfterScroll(Nil);
end;

procedure TfCadastroCliente.cbTipoPagamentoChange(Sender: TObject);
begin
  dmCliente.qClienteFORMAPAGAMENTOChange(Nil);
end;

procedure TfCadastroCliente.gbDestinatariosExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 4;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroCliente.sbExcluiMalaDiretaClick(Sender: TObject);
begin
  if dmCliente.qMalaDireta.IsEmpty then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
  begin
    try
      with dmCliente do
      begin
        qMalaDireta.Delete;

        qMalaDireta.Close;
        qMalaDireta.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
        qMalaDireta.ParamByName('IDCRMCLIENTE').Value := qClienteIDCRMCLIENTE.Value;
        qMalaDireta.Open;
      end;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
  end;
end;

procedure TfCadastroCliente.sbEditaMalaDiretaClick(Sender: TObject);
begin
  if dmCliente.qMalaDireta.IsEmpty then
    Exit;

  Application.CreateForm(TfCadastroMalaDireta, fCadastroMalaDireta);
  dmCliente.qMalaDireta.Edit;
  fCadastroMalaDireta.ShowModal;
end;

procedure TfCadastroCliente.sbNovoMalaDiretaClick(Sender: TObject);
var campo: string;
begin
  if dmCliente.qCliente.State <> dsBrowse then
  begin
    erro := '';
    VerificaCampos( sender);

    try
      dmCliente.qCliente.Post;

      fMain.MudaFonteTiraGrifado( dmCliente.qCliente, Self );

      dmVisita.qCliente.Close;
      dmVisita.qCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      dmVisita.qCliente.Open;

      dmVisita.qVisitaIDCRMCLIENTE.Value := dmCliente.qClienteIDCRMCLIENTE.Value;
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;

  Application.CreateForm(TfCadastroMalaDireta, fCadastroMalaDireta);
  dmCliente.qMalaDireta.Insert;
  fCadastroMalaDireta.ShowModal;
end;

procedure TfCadastroCliente.dbgMalaDiretaDblClick(Sender: TObject);
begin
  sbEditaMalaDiretaClick(Nil);
end;

procedure TfCadastroCliente.dbgMalaDiretaDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmCliente.qMalaDireta.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'ATIVO' then
  begin
    if dmCliente.qMalaDiretaATIVO.Value = 'S' then
    begin
      dbgMalaDireta.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgMalaDireta.Canvas, Rect.Left + 8 , Rect.Top + 1, 7);
    end
    else
    begin
      dbgMalaDireta.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgMalaDireta.Canvas, Rect.Left + 8 , Rect.Top + 1, 6);
    end;
  end;
end;

end.







