unit uCadastroRat;

interface
                            
uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, JvExMask, JvToolEdit, JvDBControls, ComCtrls,
  ImgList, Grids, DBGrids, JvExDBGrids, JvDBGrid, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel;

type
  TfCadastroRat = class(TForm)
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
    RxLabel3: TLabel;
    dbCodigo: TDBEdit;
    ImageList1: TImageList;
    TabSheet3: TTabSheet;
    gbTarefas: TGroupBox;
    AdvToolBar3: TAdvToolBar;
    btExcluiTarefa: TAdvGlowButton;
    btIncluiTarefa: TAdvGlowButton;
    btEditaTarefa: TAdvGlowButton;
    dbCotacao: TJvDBGrid;
    Label1: TLabel;
    dtData: TJvDBDateEdit;
    Label2: TLabel;
    dbColaborador: TDBEdit;
    lcbColaborador: TJvDBLookupCombo;
    Label3: TLabel;
    cbTipoRat: TComboBox;
    Label4: TLabel;
    dbCliente: TDBEdit;
    lcbCliente: TJvDBLookupCombo;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dbProjeto: TDBEdit;
    lcbProjeto: TJvDBLookupCombo;
    GroupBox3: TGroupBox;
    Label9: TLabel;
    dbDeslocamento: TDBEdit;
    Label10: TLabel;
    dbPedagio: TDBEdit;
    Label11: TLabel;
    dbAlimentacao: TDBEdit;
    Label12: TLabel;
    dbHotel: TDBEdit;
    Label13: TLabel;
    dbOutrasDespesas: TDBEdit;
    Label14: TLabel;
    dbObs: TDBEdit;
    edHoraInicio: TEdit;
    edMinutoInicio: TEdit;
    edHoraIntervalo: TEdit;
    edMinutoIntervalo: TEdit;
    edHoraTermino: TEdit;
    edMinutoTermino: TEdit;
    btAumentaHoraInicio: TAdvGlowButton;
    btDiminuiHoraInicio: TAdvGlowButton;
    btDiminuiMinutoInicio: TAdvGlowButton;
    btAumentaMinutoInicio: TAdvGlowButton;
    btDiminuiMinutoIntervalo: TAdvGlowButton;
    btAumentaMinutoIntervalo: TAdvGlowButton;
    btDiminuiHoraIntervalo: TAdvGlowButton;
    btAumentaHoraIntervalo: TAdvGlowButton;
    btAumentaHoraFim: TAdvGlowButton;
    btDiminuiHoraFim: TAdvGlowButton;
    btAumentaMinutoFim: TAdvGlowButton;
    btDiminuiMinutoFim: TAdvGlowButton;
    Label15: TLabel;
    edTotalHoras: TEdit;
    Label16: TLabel;
    dbEstacionamento: TDBEdit;
    dtInicio: TJvDBDateEdit;
    dtFim: TJvDBDateEdit;
    pnlLancamentoTarefa: TJvCaptionPanel;
    Label23: TLabel;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar4: TAdvToolBar;
    btOkLancamento: TAdvGlowButton;
    btCancelLancamento: TAdvGlowButton;
    dbmTarefa: TDBMemo;
    dbmTarefaLista: TDBMemo;
    btNovoLancamento: TAdvGlowButton;
    GroupBox4: TGroupBox;
    Label21: TLabel;
    Label22: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    edTranslado: TEdit;
    Label24: TLabel;
    pnlAvisoEnvioEmail: TPanel;
    btDesconsideraTranslado: TAdvGlowButton;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    lbStatusProjeto: TLabel;
    GroupBox5: TGroupBox;
    Label25: TLabel;
    Label27: TLabel;
    dbCodColaborador: TDBEdit;
    JvDBLookupCombo1: TJvDBLookupCombo;
    JvDBLookupCombo2: TJvDBLookupCombo;
    DBCODCOLABORADORCOM: TDBEdit;
    Label26: TLabel;
    lcbFilial: TJvDBLookupCombo;
    Label28: TLabel;
    dbNumeroChamado: TDBEdit;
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
    procedure gbTarefasExit(Sender: TObject);
    procedure gbCadastroExit(Sender: TObject);
    procedure btExcluiTarefaClick(Sender: TObject);
    procedure dbCotacaoDblClick(Sender: TObject);
    procedure btEditaTarefaClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btAumentaHoraInicioClick(Sender: TObject);
    procedure btDiminuiHoraInicioClick(Sender: TObject);
    procedure btAumentaMinutoInicioClick(Sender: TObject);
    procedure btDiminuiMinutoInicioClick(Sender: TObject);
    procedure ChecaTipoRat;
    procedure cbTipoRatChange(Sender: TObject);
    procedure dtDataChange(Sender: TObject);
    procedure btAumentaHoraIntervaloClick(Sender: TObject);
    procedure btAumentaHoraFimClick(Sender: TObject);
    procedure btDiminuiHoraIntervaloClick(Sender: TObject);
    procedure btDiminuiHoraFimClick(Sender: TObject);
    procedure btAumentaMinutoIntervaloClick(Sender: TObject);
    procedure btAumentaMinutoFimClick(Sender: TObject);
    procedure btDiminuiMinutoIntervaloClick(Sender: TObject);
    procedure btDiminuiMinutoFimClick(Sender: TObject);
    procedure ContabilizaHoras;
    procedure lcbProjetoChange(Sender: TObject);
    procedure dtInicioChange(Sender: TObject);
    procedure dtFimChange(Sender: TObject);
    procedure btIncluiTarefaClick(Sender: TObject);
    procedure btOkLancamentoClick(Sender: TObject);
    procedure btCancelLancamentoClick(Sender: TObject);
    procedure pnlLancamentoTarefaButtonClick(Sender: TObject;
      Button: TJvCapBtnStyle);
    procedure dbmTarefaKeyPress(Sender: TObject; var Key: Char);
    procedure btNovoLancamentoClick(Sender: TObject);
    procedure ExcluiRatSemServico;
    procedure ChecaMudancaoUsuario;
    procedure dbDeslocamentoExit(Sender: TObject);
    procedure dbPedagioExit(Sender: TObject);
    procedure dbAlimentacaoExit(Sender: TObject);
    procedure dbHotelExit(Sender: TObject);
    procedure dbEstacionamentoExit(Sender: TObject);
    procedure dbOutrasDespesasExit(Sender: TObject);
    procedure btDesconsideraTransladoClick(Sender: TObject);
    function RetornaDeslocamentoProjeto: Real;
    function RetornaOutrosProjeto: Real;
    function RetornaObsProjeto: String;
    function RetornaPedagioProjeto: Real;
    function RetornaDeslocamentoDiario: Real;
    function RetornaPedagioDiario: Real;
    function ClientePermiteDespesasMultiplas: Boolean;
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure AdvGlowButton2Click(Sender: TObject);
    function HorasExcedidasProjeto: Boolean;
    procedure AtualizaSaldoProjeto;
    procedure edHoraInicioKeyPress(Sender: TObject; var Key: Char);
    procedure edHoraInicioExit(Sender: TObject);
    procedure edMinutoInicioExit(Sender: TObject);
    procedure edHoraIntervaloExit(Sender: TObject);
    procedure edMinutoIntervaloExit(Sender: TObject);
    procedure edHoraTerminoExit(Sender: TObject);
    procedure edMinutoTerminoExit(Sender: TObject);
    procedure edMinutoInicioKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    erro : string;
    HoraInicio, MinutoInicio, HoraIntervalo, MinutoIntervalo, HoraTermino, MinutoTermino : Integer;
    TotalHoras, TotalMinutos : Real;
    { Public declarations }
  end;

var
  fCadastroRat: TfCadastroRat;

implementation

uses uDM, uMain, uFuncCustom, udmRat, uVisaoRat, DateUtils;

{$R *.dfm}

procedure TfCadastroRat.btNovoClick(Sender: TObject);
var campo : string;
begin
  dtInicio.OnChange := Nil;
  dtFim.OnChange := Nil;

  erro := '';

  if erro = '' then
  begin
    if dmRat.qRat.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        if (dmRat.qRatTIPO.AsString = 'I') and (not RatInterno(dmRat.qRatIDCRMCLIENTE.AsInteger, dmRat.qRatIDCRMPROJETO.AsInteger)) then
        begin
          Application.MessageBox('Atenção, rat iterno não permitido para este Projeto!', 'CRMi', MB_ICONWARNING);
          Exit;
        end;
        
        btSalvarClick( sender );
        dmRat.qRat.Append;
        ChecaMudancaoUsuario;
      end
      else
        with dmRat do
        begin
          qRat.Cancel;

          qRat.Append;

          ChecaMudancaoUsuario;
        end;
    end
    else
    begin
        dmRat.qRat.Append;
        ChecaMudancaoUsuario;
    end;
  end;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);

  cbTipoRat.ItemIndex := 1;

  HoraInicio := 0;
  MinutoInicio := 0;

  HoraIntervalo := 0;
  MinutoIntervalo := 0;

  HoraTermino := 0;
  MinutoTermino := 0;

//  edHoraInicio.Text := FormatFloat('00', HoraInicio);
//  edMinutoInicio.Text := FormatFloat('00', MinutoInicio);
//  edHoraIntervalo.Text := FormatFloat('00', HoraIntervalo);
//  edMinutoIntervalo.Text := FormatFloat('00', MinutoIntervalo);
//  edHoraTermino.Text := FormatFloat('00', HoraTermino);
//  edMinutoTermino.Text := FormatFloat('00', MinutoTermino);

  ChecaTipoRat;

  if dtData.CanFocus then
    dtData.SetFocus;

  ContabilizaHoras;
  dtInicio.OnChange := dtInicioChange;
  dtFim.OnChange := dtFimChange;
end;

procedure TfCadastroRat.btSalvarClick(Sender: TObject);
var campo, campoCliente: string;
begin
  if ((dbDeslocamento.Focused) or (dbPedagio.Focused)) and (dtData.CanFocus) then
    dtData.SetFocus;

  dtInicio.OnChange := Nil;
  dtFim.OnChange := Nil;

  erro := '';
  VerificaCampos( sender);

  if ( dmRat.qRat.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    if FormAtivo( fVisaoRat ) then
    begin
      if dtData.Date < fVisaoRat.dtInicio.Date then
        fVisaoRat.dtInicio.Date := dtData.Date;

      if dtData.Date > fVisaoRat.dtFim.Date then
        fVisaoRat.dtFim.Date := dtData.Date;
    end;

    try
      with dmRat do
      begin
        if cbTipoRat.ItemIndex = 0 then
          qRatTIPO.Value := 'E'
        else
          qRatTIPO.Value := 'I';

        qRatHORAINICIO.Value := StrToDateTime(FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' ' + edHoraInicio.Text + ':' + edMinutoInicio.Text + ':00');
        qRatINTERVALO.Value := StrToDateTime(FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' ' + edHoraIntervalo.Text + ':' + edMinutoIntervalo.Text + ':00');
        qRatHORAFIM.Value := StrToDateTime(FormatDateTime('DD/MM/YYYY', dtFim.Date) + ' ' + edHoraTermino.Text + ':' + edMinutoTermino.Text + ':00');

        qRatQTDHORAS.Value := TotalHoras + qRatQTDHORASTRANSLADO.Value;
        qRatHORARIOTRANSLADO.Value := StrToDateTime(FormatDateTime('DD/MM/YYYY', 0) + ' ' + edTranslado.Text);

        if RatForadeVigencia(dmRat.qRatDATA.Value) then
        begin
          Application.MessageBox('Atenção, Rat fora da Vigência parametrizada!', 'CRMi', MB_ICONWARNING);
          Exit;
        end;

        if (dmRat.qRatTIPO.AsString = 'I') and (not RatInterno(dmRat.qRatIDCRMCLIENTE.AsInteger, dmRat.qRatIDCRMPROJETO.AsInteger)) then
        begin
          Application.MessageBox('Atenção, rat iterno não permitido para este Projeto!', 'CRMi', MB_ICONWARNING);
          Exit;
        end;

        campo:= inttostr( qRatIDCRMRAT.Value );
        campoCliente := IntToStr(qRatIDCRMCLIENTE.Value);

        qRat.Post;
      end;

      if FormAtivo( fVisaoRat ) then
      begin
        fVisaoRat.edtProjeto.Clear;

        dmRat.qRatScroll := False;

        fVisaoRat.btPesquisarClick(Nil);

        dmRat.qRatScroll := True;
      end;

      if not dmRat.qVisaoRat.IsEmpty then
      begin
        dmRat.qCliente.Locate('IDCRMCLIENTE;CODCOLIGADA', VarArrayOf([campoCliente, fMain.Empresa]), [loCaseInsensitive, loPartialKey]);
        dmRat.qVisaoRat.Locate('IDCRMRAT;CODCOLIGADA', VarArrayOf([campo, fMain.Empresa]), [loCaseInsensitive, loPartialKey]);
      end;

      AtualizaSaldoProjeto;

      fMain.MudaFonteTiraGrifado( dmRat.qRat, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;

  dtInicio.OnChange := dtInicioChange;
  dtFim.OnChange := dtFimChange;
end;

procedure TfCadastroRat.btCancelarClick(Sender: TObject);
begin
  if dmRat.qRat.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmRat.qRat, Self );

        dmRat.qRat.Cancel;
    end;
  end;
end;

procedure TfCadastroRat.btSairClick(Sender: TObject);
begin
  if dmRat.qRat.State in [dsEdit, dsInsert] then
  begin
    if fMain.A090102.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        if RatForadeVigencia(dmRat.qRatDATA.Value) then
        begin
          Application.MessageBox('Atenção, Rat fora da Vigência parametrizada!', 'CRMi', MB_ICONWARNING);
          Exit;
        end;

        if (dmRat.qRatTIPO.AsString = 'I') and (not RatInterno(dmRat.qRatIDCRMCLIENTE.AsInteger, dmRat.qRatIDCRMPROJETO.AsInteger)) then
        begin
          Application.MessageBox('Atenção, rat iterno não permitido para este Projeto!', 'CRMi', MB_ICONWARNING);
          Exit;
        end;

        btSalvarClick( sender );
        fCadastroRat.Close;
      end
      else
      begin
        dmRat.qRat.Cancel;
        fCadastroRat.Close;
      end;
    end;
  end
  else
    fCadastroRat.Close;
end;

procedure TfCadastroRat.RxSpeedButton2Click(Sender: TObject);
begin
  if dmRat.qRat.State <> dsInsert then
    ExcluiRatSemServico;

  erro := '';

  if erro = '' then
  begin
    if dmRat.qRat.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmRat.qRat.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmRat.qRat, fCadastroRat );
          dmRat.qRat.Cancel;
          dmRat.qRat.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmRat.qRat, fCadastroRat );
        dmRat.qRat.Cancel;
        dmRat.qRat.First;
      end;
    end
    else
    begin
     dmRat.qRat.First;
    end;
  end;

  dmRat.ChecaEdicaoRat;  
end;

procedure TfCadastroRat.RxSpeedButton3Click(Sender: TObject);
begin
  if dmRat.qRat.State <> dsInsert then
    ExcluiRatSemServico;

  erro := '';

  if erro = '' then
  begin
    if dmRat.qRat.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmRat.qRat.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmRat.qRat, fCadastroRat );
          dmRat.qRat.Cancel;
          dmRat.qRat.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmRat.qRat, fCadastroRat );
        dmRat.qRat.Cancel;
        dmRat.qRat.Prior;
      end;
    end
    else
    begin
     dmRat.qRat.Prior;
    end;
  end;

  dmRat.ChecaEdicaoRat;
end;

procedure TfCadastroRat.RxSpeedButton4Click(Sender: TObject);
begin
  if dmRat.qRat.State <> dsInsert then
    ExcluiRatSemServico;

  erro := '';

  if erro = '' then
  begin
    if dmRat.qRat.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmRat.qRat.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmRat.qRat, fCadastroRat );
          dmRat.qRat.Cancel;
          dmRat.qRat.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmRat.qRat, fCadastroRat );
        dmRat.qRat.Cancel;
        dmRat.qRat.Next;
      end;
    end
    else
    begin
     dmRat.qRat.Next;
    end;
  end;

  dmRat.ChecaEdicaoRat;  
end;

procedure TfCadastroRat.RxSpeedButton5Click(Sender: TObject);
begin
  if dmRat.qRat.State <> dsInsert then
    ExcluiRatSemServico;

  erro := '';

  if erro = '' then
  begin
    if dmRat.qRat.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmRat.qRat.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmRat.qRat, fCadastroRat );
          dmRat.qRat.Cancel;
          dmRat.qRat.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmRat.qRat, fCadastroRat );
        dmRat.qRat.Cancel;
        dmRat.qRat.Last;
      end;
    end
    else
    begin
     dmRat.qRat.Last;
    end;
  end;

  dmRat.ChecaEdicaoRat;  
end;

procedure TfCadastroRat.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if dmRat.qRat.State <> dsInsert then
    ExcluiRatSemServico;

  erro := '';
  
  if dmRat.qRat.State in [dsEdit, dsInsert] then
  begin
    if fMain.A090102.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
      begin
        dmRat.qRat.Cancel;
      end;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroRat );
    fCadastroRat := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroRat.VerificaCampos(Sender: TObject);
begin
  If dtData.Date = 0 then
    Erro := Erro + 'Data' + Chr(10);

  If lcbColaborador.Text = '' then
    Erro := Erro + 'Colaborador' + Chr(10);

  If lcbCliente.Text = '' then
    Erro := Erro + 'Cliente' + Chr(10);

  If lcbProjeto.Text = '' then
    Erro := Erro + 'Projeto' + Chr(10);

  If dtInicio.Date = 0 then
    Erro := Erro + 'Data Início' + Chr(10);

  If edHoraInicio.Text = '' then
    Erro := Erro + 'Hora Início' + Chr(10);

  If edMinutoInicio.Text = '' then
    Erro := Erro + 'Minuto Início' + Chr(10);

  If edHoraIntervalo.Text = '' then
    Erro := Erro + 'Hora Intervalo' + Chr(10);

  If edMinutoIntervalo.Text = '' then
    Erro := Erro + 'Minuto Intervalo' + Chr(10);

  If dtFim.Date = 0 then
    Erro := Erro + 'Data Término' + Chr(10);

  If edHoraTermino.Text = '' then
    Erro := Erro + 'Hora Término' + Chr(10);

  If edMinutoTermino.Text = '' then
    Erro := Erro + 'Minuto Término' + Chr(10);

  If (StrToFloat(StringReplace(dbOutrasDespesas.Text, '.', '', [rfReplaceAll])) > 0) and (Trim(dbObs.Text) = '') then
    Erro := Erro + 'Observação' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if TotalHoras < 0 then
  begin
    Application.MessageBox('Atenção, quantidade de horas inválida!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  if dtInicio.Date > dtFim.Date then
  begin
    edTotalHoras.Clear;
    Application.MessageBox('Atenção, Data de Início superior à Data de Término!', 'CRMi', MB_ICONWARNING);
  end;

  if (dmRat.qProjetoPERMITEDESPESAS.AsString = 'N') and ((dmRat.qRatKMDESLOCAMENTO.AsFloat > 0) or (dmRat.qRatVALORPEDAGIO.AsFloat > 0) or
                                                         (dmRat.qRatVALORALIMENTACAO.AsFloat > 0) or (dmRat.qRatVALORESTACIONAMENTO.AsFloat > 0) or
                                                         (dmRat.qRatVALORHOTEL.AsFloat > 0) or (dmRat.qRatOUTRASDESPESAS.AsFloat > 0)) then
  begin
    Application.MessageBox('Atenção, este projeto não permite lançamento de despesas!', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if (dmRat.qRatIDCRMCLIENTE.AsInteger <> 14) and (cbTipoRat.ItemIndex = 0) and (UsuarioAlteraRatdeOutros <> 'S') and (not ClientePermiteDespesasMultiplas) and (dmRat.qRatKMDESLOCAMENTO.AsFloat > 0) and
     ((RetornaDeslocamentoDiario + dmRat.qRatKMDESLOCAMENTO.AsFloat) > RetornaDeslocamentoProjeto) then
  begin
    if RetornaDeslocamentoProjeto > 0 then
      Application.MessageBox('Atenção, já existe deslocamento lançado em outro Rat' + #13 +
                             'para este cliente e/ou quantidade total de deslocamento' + #13 +
                             'excede o limite diário para o mesmo!', 'CRMi', MB_ICONWARNING)
    else
      Application.MessageBox('Atenção, este projeto não está parametrizado com deslocamento de Km!', 'CRMi', MB_ICONWARNING);

    if dbDeslocamento.CanFocus then
      dbDeslocamento.SetFocus;

    Abort;
  end
  else if (dmRat.qRatIDCRMCLIENTE.AsInteger <> 14) and (cbTipoRat.ItemIndex = 0) and (UsuarioAlteraRatdeOutros <> 'S') and (not ClientePermiteDespesasMultiplas) and (dmRat.qRatVALORPEDAGIO.AsFloat > 0) and
          ((RetornaPedagioDiario + dmRat.qRatVALORPEDAGIO.AsFloat) > RetornaPedagioProjeto) then
  begin
    if RetornaPedagioProjeto > 0 then
      Application.MessageBox('Atenção, já existe pedágio lançado em outro Rat' + #13 +
                             'para este cliente e/ou valor total de pedágio' + #13 +
                             'excede o limite diário para o mesmo!', 'CRMi', MB_ICONWARNING)
    else
      Application.MessageBox('Atenção, este projeto não está parametrizado com valores de pedágio!', 'CRMi', MB_ICONWARNING);

    if dbPedagio.CanFocus then
      dbPedagio.SetFocus;

    Abort;
  end;

  if HorasExcedidasProjeto then
  begin
    if UsuarioAlteraRatdeOutros = 'S' then
    begin
      if Application.MessageBox('Atenção, este projeto já' + #13 +
                                'excedeu o número de horas planejado!' + #13 +
                                'Deseja continuar mesmo assim?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
        Abort;
    end
    else
    begin
      Application.MessageBox('Atenção, este projeto já excedeu o número de horas definido!', 'CRMi', MB_ICONWARNING);
      Abort;
    end;
  end;
end;

procedure TfCadastroRat.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroRat.FormShow(Sender: TObject);
begin
  RxSpeedButton2.Enabled := UsuarioAlteraRatdeOutros = 'S';
  RxSpeedButton3.Enabled := UsuarioAlteraRatdeOutros = 'S';
  RxSpeedButton4.Enabled := UsuarioAlteraRatdeOutros = 'S';
  RxSpeedButton5.Enabled := UsuarioAlteraRatdeOutros = 'S';

  if fVisaoRat.FiltradoCliente then
  begin
    dbCliente.ReadOnly := True;
    lcbCliente.ReadOnly := True;
  end
  else
  begin
    dbCliente.ReadOnly := False;
    lcbCliente.ReadOnly := False;
  end;

  if fMain.A090101.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A090102.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);

//  edHoraInicio.Text := FormatFloat('00', HoraInicio);
//  edMinutoInicio.Text := FormatFloat('00', MinutoInicio);
//  edHoraIntervalo.Text := FormatFloat('00', HoraIntervalo);
//  edMinutoIntervalo.Text := FormatFloat('00', MinutoIntervalo);
//  edHoraTermino.Text := FormatFloat('00', HoraTermino);
//  edMinutoTermino.Text := FormatFloat('00', MinutoTermino);

  cbTipoRat.ItemIndex := 1;
  ChecaTipoRat;

  with dmRat do
  begin
    qColaborador.Close;
    qColaborador.SQL.Clear;
    qColaborador.SQL.Add('SELECT * FROM CRMCOLABORADOR WHERE CODCOLIGADA = :CODCOLIGADA');

    if qRat.State = dsInsert then
      qColaborador.SQL.Add(' AND ATIVO = ''S'' ');

    qColaborador.SQL.Add(' ORDER BY NOME ');
    qColaborador.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
    qColaborador.Open;

    qProjeto.Close;
    qProjeto.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
    qProjeto.ParamByName('IDCRMCLIENTE').AsInteger := qCliente2IDCRMCLIENTE.Value;
    qProjeto.ParamByName('IDCRMFILIAL').AsInteger := qColaboradorIDCRMFILIAL.AsInteger;
    qProjeto.Open;
  end;

  if dmRat.qRat.State <> dsInsert then
    dmRat.qRatAfterScroll(Nil)
  else
    dtDataChange(Nil);

  ContabilizaHoras;
  dtInicio.OnChange := dtInicioChange;
  dtFim.OnChange := dtFimChange;

  ChecaMudancaoUsuario;

  dmRat.ChecaEdicaoRat;

  with dmRat do
  begin
    try
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('SELECT * FROM CRMPROJETO WHERE IDCRMPROJETO = ' + lcbProjeto.KeyValue + ' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux.Open;

      if (qAux.FieldByName('FLAGENVIARATEMAIL').AsString = 'S') and (qRatFLAGENVIOEMAIL.AsString <> '') then
        pnlAvisoEnvioEmail.Visible := True
      else
        pnlAvisoEnvioEmail.Visible := False;
    except
    end;
  end;

  dmRat.qRatIDCRMPROJETOChange(Nil);

  AtualizaSaldoProjeto;

  with dmRat do
  begin
    qProjeto.Close;
    qProjeto.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
    qProjeto.ParamByName('IDCRMCLIENTE').AsInteger := qCliente2IDCRMCLIENTE.Value;
    qProjeto.ParamByName('IDCRMFILIAL').AsInteger := qColaboradorIDCRMFILIAL.AsInteger;
    qProjeto.Open;
  end;
end;

procedure TfCadastroRat.FormKeyPress(Sender: TObject; var Key: Char);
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
    if pnlLancamentoTarefa.Visible then
      btCancelLancamentoClick(Nil)
    else
      self.Close;
  end;
end;

procedure TfCadastroRat.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     Application.HelpJump(HelpAcesso)
  else if Key = VK_F2 then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F3 then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F4 then
  begin
    pgcPrincipal.ActivePageIndex := 2;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroRat.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmRat.qRat, Self );
end;

procedure TfCadastroRat.FormPaint(Sender: TObject);
begin
  if Tag = 0 then
    fCadastroRat.Top := fCadastroRat.Top - 75;

  Tag := 1;
end;

procedure TfCadastroRat.pgcPrincipalChange(Sender: TObject);
begin
  if (pgcPrincipal.ActivePageIndex = 0) and (dtData.CanFocus) then
    dtData.SetFocus
  else if (pgcPrincipal.ActivePageIndex = 1) and (gbTarefas.CanFocus) then
    gbTarefas.SetFocus
  else if (pgcPrincipal.ActivePageIndex = 2) and (gbCadastro.CanFocus) then
    gbCadastro.SetFocus;
end;

procedure TfCadastroRat.dbTelefoneExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroRat.gbTarefasExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 2;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroRat.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroRat.btExcluiTarefaClick(Sender: TObject);
begin
  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
    try
      with dmRat do
      begin
        qRatItem.Delete;

        qRatItem.Close;
        qRatItem.Open;
      end;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfCadastroRat.dbCotacaoDblClick(Sender: TObject);
begin
  btEditaTarefaClick(Nil);
end;

procedure TfCadastroRat.btEditaTarefaClick(Sender: TObject);
begin
  with dmRat do
  begin
    if qRatItem.IsEmpty then
      Exit;

    qRatItem.Edit;
  end;

  Panel2.Enabled := False;
  pgcPrincipal.Enabled := False;

  pnlLancamentoTarefa.Top := Round(fCadastroRat.Height / 2) - Round(pnlLancamentoTarefa.Height / 2);
  pnlLancamentoTarefa.Left := Round(fCadastroRat.Width / 2) - Round(pnlLancamentoTarefa.Width / 2);

  pnlLancamentoTarefa.Visible := True;

  if dbmTarefa.CanFocus then
    dbmTarefa.SetFocus;
end;

procedure TfCadastroRat.FormCreate(Sender: TObject);
begin
  HoraInicio := 0;
  MinutoInicio := 0;

  HoraIntervalo := 0;
  MinutoIntervalo := 0;

  HoraTermino := 0;
  MinutoTermino := 0;
end;

procedure TfCadastroRat.btAumentaHoraInicioClick(Sender: TObject);
begin
  if HoraInicio = 23 then
    Exit;

  Inc(HoraInicio);
  edHoraInicio.Text := FormatFloat('00', HoraInicio);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;
end;

procedure TfCadastroRat.btDiminuiHoraInicioClick(Sender: TObject);
begin
  if HoraInicio = 0 then
    Exit;

  Dec(HoraInicio);
  edHoraInicio.Text := FormatFloat('00', HoraInicio);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;
end;

procedure TfCadastroRat.btAumentaMinutoInicioClick(Sender: TObject);
begin
  if MinutoInicio = 55 then
    Exit;

  MinutoInicio := MinutoInicio + 5;
  edMinutoInicio.Text := FormatFloat('00', MinutoInicio);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;
end;

procedure TfCadastroRat.btDiminuiMinutoInicioClick(Sender: TObject);
begin
  if MinutoInicio = 0 then
    Exit;

  MinutoInicio := MinutoInicio - 5;
  edMinutoInicio.Text := FormatFloat('00', MinutoInicio);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;
end;

procedure TfCadastroRat.ChecaTipoRat;
begin
  if cbTipoRat.ItemIndex = 0 then
  begin
    dbDeslocamento.Enabled := True;
    dbDeslocamento.Color := clWindow;

    dbPedagio.Enabled := True;
    dbPedagio.Color := clWindow;

    dbAlimentacao.Enabled := True;
    dbAlimentacao.Color := clWindow;

    dbHotel.Enabled := True;
    dbHotel.Color := clWindow;

    dbEstacionamento.Enabled := True;
    dbEstacionamento.Color := clWindow;

    dbOutrasDespesas.Enabled := True;
    dbOutrasDespesas.Color := clWindow;

    dbObs.Enabled := True;
    dbObs.Color := clWindow;
  end
  else
  begin
    dbDeslocamento.Enabled := False;
    dbDeslocamento.Color := clBtnFace;

    dbPedagio.Enabled := False;
    dbPedagio.Color := clBtnFace;

    dbAlimentacao.Enabled := False;
    dbAlimentacao.Color := clBtnFace;

    dbHotel.Enabled := False;
    dbHotel.Color := clBtnFace;

    dbEstacionamento.Enabled := False;
    dbEstacionamento.Color := clBtnFace;

    dbOutrasDespesas.Enabled := False;
    dbOutrasDespesas.Color := clBtnFace;

    dbObs.Enabled := False;
    dbObs.Color := clBtnFace;
  end;
end;

procedure TfCadastroRat.cbTipoRatChange(Sender: TObject);
begin
  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;

  ChecaTipoRat;

  lcbProjetoChange(Nil);
end;

procedure TfCadastroRat.dtDataChange(Sender: TObject);
begin
  if dmRat.qRat.State in [dsInsert, dsEdit] then
  begin
    dtFim.Date := dtData.Date;
    dtInicio.Date := dtData.Date;
  end;
end;

procedure TfCadastroRat.btAumentaHoraIntervaloClick(Sender: TObject);
begin
  if HoraIntervalo = 23 then
    Exit;

  Inc(HoraIntervalo);
  edHoraIntervalo.Text := FormatFloat('00', HoraIntervalo);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;  
end;

procedure TfCadastroRat.btAumentaHoraFimClick(Sender: TObject);
begin
  if HoraTermino = 23 then
    Exit;

  Inc(HoraTermino);
  edHoraTermino.Text := FormatFloat('00', HoraTermino);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;  
end;

procedure TfCadastroRat.btDiminuiHoraIntervaloClick(Sender: TObject);
begin
  if HoraIntervalo = 0 then
    Exit;

  Dec(HoraIntervalo);
  edHoraIntervalo.Text := FormatFloat('00', HoraIntervalo);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;  
end;

procedure TfCadastroRat.btDiminuiHoraFimClick(Sender: TObject);
begin
  if HoraTermino = 0 then
    Exit;

  Dec(HoraTermino);
  edHoraTermino.Text := FormatFloat('00', HoraTermino);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;  
end;

procedure TfCadastroRat.btAumentaMinutoIntervaloClick(Sender: TObject);
begin
  if MinutoIntervalo = 55 then
    Exit;

  MinutoIntervalo := MinutoIntervalo + 5;
  edMinutoIntervalo.Text := FormatFloat('00', MinutoIntervalo);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;  
end;

procedure TfCadastroRat.btAumentaMinutoFimClick(Sender: TObject);
begin
  if MinutoTermino = 55 then
    Exit;

  MinutoTermino := MinutoTermino + 5;
  edMinutoTermino.Text := FormatFloat('00', MinutoTermino);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;  
end;

procedure TfCadastroRat.btDiminuiMinutoIntervaloClick(Sender: TObject);
begin
  if MinutoIntervalo = 0 then
    Exit;

  MinutoIntervalo := MinutoIntervalo - 5;
  edMinutoIntervalo.Text := FormatFloat('00', MinutoIntervalo);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;  
end;

procedure TfCadastroRat.btDiminuiMinutoFimClick(Sender: TObject);
begin
  if MinutoTermino = 0 then
    Exit;

  MinutoTermino := MinutoTermino - 5;
  edMinutoTermino.Text := FormatFloat('00', MinutoTermino);

  ContabilizaHoras;

  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;  
end;

procedure TfCadastroRat.ContabilizaHoras;
begin
  TotalHoras := 0;
  TotalMinutos := 0;

  if dtInicio.Date = dtFim.Date then
  begin
    TotalMinutos := 0;

    if edMinutoInicio.Text = '' then
      TotalMinutos := 0
    else //if StrToInt(edMinutoInicio.Text) = 30 then
      TotalMinutos := TotalMinutos - (StrToInt(edMinutoInicio.Text) / 60);

    if edMinutoIntervalo.Text = '' then
      TotalMinutos := 0
    else //if StrToInt(edMinutoIntervalo.Text) = 30 then
      TotalMinutos := TotalMinutos - (StrToInt(edMinutoIntervalo.Text) / 60);

    if edMinutoTermino.Text = '' then
      TotalMinutos := 0
    else //if StrToInt(edMinutoTermino.Text) = 30 then
      TotalMinutos := TotalMinutos + (StrToInt(edMinutoTermino.Text) / 60);

    if (edHoraTermino.Text = '') or (edHoraInicio.Text = '') or (edHoraIntervalo.Text = '') then
      TotalHoras := 0
    else
      TotalHoras := StrToInt(edHoraTermino.Text) - StrToInt(edHoraInicio.Text) - StrToInt(edHoraIntervalo.Text) + TotalMinutos;
  end
  else if dtInicio.Date < dtFim.Date then
  begin
    TotalHoras := 0;
    TotalMinutos := 0;

    if edMinutoInicio.Text = '' then
      TotalMinutos := 0
    else //if StrToInt(edMinutoInicio.Text) = 30 then
      TotalMinutos := TotalMinutos - (StrToInt(edMinutoInicio.Text) / 60);

    if edMinutoIntervalo.Text = '' then
      TotalMinutos := 0
    else //if StrToInt(edMinutoIntervalo.Text) = 30 then
      TotalMinutos := TotalMinutos - (StrToInt(edMinutoIntervalo.Text) / 60);

    if edMinutoTermino.Text = '' then
      TotalMinutos := 0
    else if StrToInt(edMinutoTermino.Text) = 30 then
      TotalMinutos := TotalMinutos + (StrToInt(edMinutoTermino.Text) / 60);

    if DaysBetween(dtInicio.Date, dtFim.Date) > 1 then
      TotalHoras := (DaysBetween(dtInicio.Date, dtFim.Date) - 1) * 24;


    if (edHoraTermino.Text = '') or (edHoraInicio.Text = '') or (edHoraIntervalo.Text = '') then
      TotalHoras := 0
    else
      TotalHoras := TotalHoras + StrToInt(edHoraTermino.Text) + (24 - StrToInt(edHoraInicio.Text)) - StrToInt(edHoraIntervalo.Text) + TotalMinutos;
  end;
  
  edTotalHoras.Text := FormataHora(TotalHoras + dmRat.qRatQTDHORASTRANSLADO.Value);
  edTranslado.Text := FormataHora(dmRat.qRatQTDHORASTRANSLADO.Value);
end;

procedure TfCadastroRat.lcbProjetoChange(Sender: TObject);
begin
  with dmRat do
  begin
    if not (qRat.State in [dsInsert, dsEdit]) then
      qRat.Edit;

    if (lcbProjeto.Text = '') or (lcbCliente.Text = '') then
    begin
      qRatKMDESLOCAMENTO.Value := 0;
      qRatVALORPEDAGIO.Value := 0;
      qRatVALORALIMENTACAO.Value := 0;
      qRatVALORHOTEL.Value := 0;
      qRatVALORESTACIONAMENTO.Value := 0;
      qRatOUTRASDESPESAS.Value := 0;
      qRatOBSERVACAO.Value := '';
      qRatQTDHORASTRANSLADO.Value := 0;
      qRatFLAGDEFAULTPROJETO.Value := 'N';

      dbOutrasDespesas.ReadOnly := False;
      dbObs.ReadOnly := False;

      Exit;
    end;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT * FROM CRMPROJETO WHERE IDCRMPROJETO = ' + lcbProjeto.KeyValue + ' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    if qAux.FieldByName('FLAGENVIARATEMAIL').AsString = 'S' then
    begin
      pnlAvisoEnvioEmail.Hint := 'Destinatário - ' + qAux.FieldByName('EMAILRESPONSAVEL').AsString;
      pnlAvisoEnvioEmail.Visible := True;
      qRatFLAGENVIOEMAIL.Value := 'P';
    end
    else
    begin
      pnlAvisoEnvioEmail.Hint := '';
      pnlAvisoEnvioEmail.Visible := False;
      qRatFLAGENVIOEMAIL.Value := 'N';
    end;

    AtualizaSaldoProjeto;

    if (cbTipoRat.ItemIndex = 0) and (lcbProjeto.Text <> '') then
    begin
      if not qAux.IsEmpty then
      begin
        qRatKMDESLOCAMENTO.Value := qAux.FieldByName('KMDESLOCAMENTO').AsFloat;
        qRatVALORPEDAGIO.Value := qAux.FieldByName('PEDAGIODESLOCAMENTO').AsFloat;
        qRatVALORESTACIONAMENTO.Value := qAux.FieldByName('VALORESTACIONAMENTO').AsFloat;
        qRatVALORALIMENTACAO.Value := qAux.FieldByName('VALORALIMENTACAO').AsFloat;
        qRatQTDHORASTRANSLADO.Value := qAux.FieldByName('QTDHORASTRANSLADO').AsFloat;
        qRatOUTRASDESPESAS.Value := qAux.FieldByName('OUTROS').AsFloat;
        qRatOBSERVACAO.Value := qAux.FieldByName('OBSERVACAO').AsString;

        if qAux.FieldByName('OUTROS').AsFloat > 0 then
          qRatFLAGDEFAULTPROJETO.AsString := 'S'
        else
          qRatFLAGDEFAULTPROJETO.AsString := 'N';

        dbOutrasDespesas.ReadOnly := qAux.FieldByName('OUTROS').AsFloat > 0;
        dbObs.ReadOnly := Trim(qAux.FieldByName('OBSERVACAO').AsString) <> '';
      end;
    end
    else
    begin
      qRatKMDESLOCAMENTO.Value := 0;
      qRatVALORPEDAGIO.Value := 0;
      qRatVALORALIMENTACAO.Value := 0;
      qRatVALORHOTEL.Value := 0;
      qRatVALORESTACIONAMENTO.Value := 0;
      qRatOUTRASDESPESAS.Value := 0;
      qRatOBSERVACAO.Value := '';
      qRatQTDHORASTRANSLADO.Value := 0;
    end;
  end;

  ContabilizaHoras;
end;

procedure TfCadastroRat.dtInicioChange(Sender: TObject);
begin
  ContabilizaHoras;
end;

procedure TfCadastroRat.dtFimChange(Sender: TObject);
begin
  ContabilizaHoras;
end;

procedure TfCadastroRat.btIncluiTarefaClick(Sender: TObject);
begin
  with dmRat do
  begin
    if qRat.State <> dsBrowse then
    begin
      if cbTipoRat.ItemIndex = 0 then
        qRatTIPO.Value := 'E'
      else
        qRatTIPO.Value := 'I';
    end;
  end;

  if RatForadeVigencia(dmRat.qRatDATA.Value) then
  begin
    Application.MessageBox('Atenção, Rat fora da Vigência parametrizada!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if (dmRat.qRatTIPO.AsString = 'I') and (not RatInterno(dmRat.qRatIDCRMCLIENTE.AsInteger, dmRat.qRatIDCRMPROJETO.AsInteger)) then
  begin
    Application.MessageBox('Atenção, rat iterno não permitido para este Projeto!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  with dmRat do
  begin
    if qRat.State <> dsBrowse then
      btSalvarClick(Nil);

    qRatItem.Append;
  end;

  Panel2.Enabled := False;
  pgcPrincipal.Enabled := False;
  pnlLancamentoTarefa.Top := Round(fCadastroRat.Height / 2) - Round(pnlLancamentoTarefa.Height / 2);
  pnlLancamentoTarefa.Left := Round(fCadastroRat.Width / 2) - Round(pnlLancamentoTarefa.Width / 2);

  pnlLancamentoTarefa.Visible := True;

  if dbmTarefa.CanFocus then
    dbmTarefa.SetFocus;
end;

procedure TfCadastroRat.btOkLancamentoClick(Sender: TObject);
var campo : String;
begin
  if Trim(dbmTarefa.Text) = '' then
  begin
    Application.MessageBox('Favor informar a descrição da tarefa!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  with dmRat do
  begin
    qRatItem.Post;

    campo := qRatItemIDCRMRATITEM.AsString;

    qRatItem.Close;
    qRatItem.Open;

    qRatItem.Locate('IDCRMRATITEM;CODCOLIGADA', VarArrayOf([campo, fMain.Empresa]), []);

    btCancelLancamentoClick(Nil);
  end;
end;

procedure TfCadastroRat.btCancelLancamentoClick(Sender: TObject);
begin
  if dmRat.qRatItem.State <> dsBrowse then
    dmRat.qRatItem.Cancel;
    
  pnlLancamentoTarefa.Visible := False;

  Panel2.Enabled := True;
  pgcPrincipal.Enabled := True;
end;

procedure TfCadastroRat.pnlLancamentoTarefaButtonClick(Sender: TObject;
  Button: TJvCapBtnStyle);
begin
  btCancelLancamentoClick(Nil);
end;

procedure TfCadastroRat.dbmTarefaKeyPress(Sender: TObject; var Key: Char);
begin
  Key := AnsiUpperCase(Key)[Length(Key)];
end;

procedure TfCadastroRat.btNovoLancamentoClick(Sender: TObject);
begin
  if dmRat.qRatItem.State <> dsBrowse then
    btOkLancamentoClick(Nil);

  btIncluiTarefaClick(Nil);
end;

procedure TfCadastroRat.ExcluiRatSemServico;
var campoCliente : String;
begin
  with dmRat do
  begin
    if qRatItem.IsEmpty then
    begin
      if Application.MessageBox('Atenção, este Rat será excluído' + #13 +
                                'pela ausência de Serviço!' + #13 +
                                'Deseja continuar?' , 'CRMi', mb_YESNO + mb_ICONQUESTION) = idYes then
      begin
        if not qRat.isEmpty then
        begin
          campoCliente := IntToStr(dmRat.qRatIDCRMCLIENTE.Value);

          qRatScroll := False;

          qRat.Delete;

          qRatScroll := True;

          fVisaoRat.btPesquisarClick(Nil);

          dmRat.qCliente.Locate('IDCRMCLIENTE;CODCOLIGADA', VarArrayOf([campoCliente, fMain.Empresa]), [loCaseInsensitive, loPartialKey]);
        end;
      end
      else
        Abort;
    end;
  end;
end;

procedure TfCadastroRat.ChecaMudancaoUsuario;
var Usuario : Integer;
begin
  with dmRat do
  begin
    Usuario := RetornaColaboradorUsuario;

    if Usuario <> -1 then
    begin
      if qRat.State = dsInsert then
        qRatIDCRMCOLABORADOR.Value := Usuario;

      if fCadastroRat <> Nil then
      begin
        with fCadastroRat do
        begin
          if UsuarioAlteraRatdeOutros = 'N' then
          begin
            lcbColaborador.ReadOnly := True;
            dbColaborador.ReadOnly := True;
          end;
        end;
      end;
    end
    else
    begin
      if fCadastroRat <> Nil then
      begin
        with fCadastroRat do
        begin
          if UsuarioAlteraRatdeOutros = 'S' then
          begin
            lcbColaborador.ReadOnly := False;
            dbColaborador.ReadOnly := False;
          end;
        end;
      end;
    end;
  end;
end;

procedure TfCadastroRat.dbDeslocamentoExit(Sender: TObject);
begin
  if (Trim(dbDeslocamento.Text) = '') and (dmRat.qRat.State <> dsBrowse) then
    dmRat.qRatKMDESLOCAMENTO.Value := 0;
end;

procedure TfCadastroRat.dbPedagioExit(Sender: TObject);
begin
  if (Trim(dbPedagio.Text) = '') and (dmRat.qRat.State <> dsBrowse) then
    dmRat.qRatVALORPEDAGIO.Value := 0;
end;

procedure TfCadastroRat.dbAlimentacaoExit(Sender: TObject);
begin
  if (Trim(dbAlimentacao.Text) = '') and (dmRat.qRat.State <> dsBrowse) then
    dmRat.qRatVALORALIMENTACAO.Value := 0;
end;

procedure TfCadastroRat.dbHotelExit(Sender: TObject);
begin
  if (Trim(dbHotel.Text) = '') and (dmRat.qRat.State <> dsBrowse) then
    dmRat.qRatVALORHOTEL.Value := 0;
end;

procedure TfCadastroRat.dbEstacionamentoExit(Sender: TObject);
begin
  if (Trim(dbEstacionamento.Text) = '') and (dmRat.qRat.State <> dsBrowse) then
    dmRat.qRatVALORESTACIONAMENTO.Value := 0;
end;

procedure TfCadastroRat.dbOutrasDespesasExit(Sender: TObject);
begin
  if (Trim(dbOutrasDespesas.Text) = '') and (dmRat.qRat.State <> dsBrowse) then
    dmRat.qRatOUTRASDESPESAS.Value := 0;
end;

procedure TfCadastroRat.btDesconsideraTransladoClick(Sender: TObject);
begin
  if not (dmRat.qRat.State in [dsInsert, dsEdit]) then
    dmRat.qRat.Edit;

  dmRat.qRatQTDHORASTRANSLADO.Value := 0;

  ContabilizaHoras;
end;

function TfCadastroRat.RetornaDeslocamentoProjeto: Real;
begin
  with dmRat do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT KMDESLOCAMENTO FROM CRMPROJETO WHERE IDCRMPROJETO = ' + lcbProjeto.KeyValue +
                 ' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    Result := qAux.FieldByName('KMDESLOCAMENTO').AsFloat;
  end;
end;

function TfCadastroRat.RetornaPedagioProjeto: Real;
begin
  with dmRat do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT PEDAGIODESLOCAMENTO FROM CRMPROJETO WHERE IDCRMPROJETO = ' + lcbProjeto.KeyValue +
                 ' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    Result := qAux.FieldByName('PEDAGIODESLOCAMENTO').AsFloat;
  end;
end;

function TfCadastroRat.RetornaDeslocamentoDiario: Real;
begin
  with dmRat do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT SUM(KMDESLOCAMENTO) KMDESLOCAMENTO FROM CRMRAT WHERE DATA = ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmRat.qRatDATA.AsDateTime))+
                 ' AND IDCRMPROJETO = ' + lcbProjeto.KeyValue + ' AND IDCRMCLIENTE = ' + qRatIDCRMCLIENTE.AsString + ' AND CODCOLIGADA = ' + qRatCODCOLIGADA.AsString + ' AND IDCRMRAT <> ' + qRatIDCRMRAT.AsString);
    qAux.Open;

    Result := qAux.FieldByName('KMDESLOCAMENTO').AsFloat;
  end;
end;

function TfCadastroRat.RetornaPedagioDiario: Real;
begin
  with dmRat do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT SUM(VALORPEDAGIO) VALORPEDAGIO FROM CRMRAT WHERE DATA = ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dmRat.qRatDATA.AsDateTime))+
                 ' AND IDCRMPROJETO = ' + lcbProjeto.KeyValue + ' AND IDCRMCLIENTE = ' + qRatIDCRMCLIENTE.AsString + ' AND CODCOLIGADA = ' + qRatCODCOLIGADA.AsString + ' AND IDCRMRAT <> ' + qRatIDCRMRAT.AsString);
    qAux.Open;

    Result := qAux.FieldByName('VALORPEDAGIO').AsFloat;
  end;
end;

function TfCadastroRat.ClientePermiteDespesasMultiplas: Boolean;
begin
  Result := False;

  with dmRat do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT PERMITEDESPESASMULTIPLAS FROM CRMCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCLIENTE = ' + qRatIDCRMCLIENTE.AsString);
    qAux.Open;

    Result := qAux.FieldByName('PERMITEDESPESASMULTIPLAS').AsString = 'S';
  end;
end;

procedure TfCadastroRat.AdvGlowButton1Click(Sender: TObject);
begin
  with dmRat do
  begin
    if not (qRat.State in [dsInsert, dsEdit]) then
      qRat.Edit;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT * FROM CRMPROJETO WHERE IDCRMPROJETO = ' + lcbProjeto.KeyValue + ' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    if (cbTipoRat.ItemIndex = 0) and (lcbProjeto.Text <> '') then
    begin
      if not qAux.IsEmpty then
        qRatKMDESLOCAMENTO.Value := qAux.FieldByName('KMDESLOCAMENTO').AsFloat;
    end;
  end;
end;

procedure TfCadastroRat.AdvGlowButton2Click(Sender: TObject);
begin
  with dmRat do
  begin
    if not (qRat.State in [dsInsert, dsEdit]) then
      qRat.Edit;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT * FROM CRMPROJETO WHERE IDCRMPROJETO = ' + lcbProjeto.KeyValue + ' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    if (cbTipoRat.ItemIndex = 0) and (lcbProjeto.Text <> '') then
    begin
      if not qAux.IsEmpty then
        qRatVALORPEDAGIO.Value := qAux.FieldByName('PEDAGIODESLOCAMENTO').AsFloat;
    end;
  end;
end;

function TfCadastroRat.HorasExcedidasProjeto: Boolean;
var QtdHorasProjeto : Real;
    FlagHoraMensal: Boolean;
    Inicio, Fim : TDate;
begin
  with dmRat do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT ISNULL(QTDHORASPROJETO, 0) QTDHORASPROJETO, FLAGHORAMENSAL FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND IDCRMPROJETO = ' + IntToStr(qRatIDCRMPROJETO.AsInteger));
    qAux.Open;

    QtdHorasProjeto := qAux.FieldByName('QTDHORASPROJETO').AsFloat;
    FlagHoraMensal :=  qAux.FieldByName('FLAGHORAMENSAL').AsString = 'S';

    if QtdHorasProjeto = 0 then
    begin
      Result := False;
      Exit;
    end;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT SUM(QTDHORAS) QTDHORAS FROM CRMRAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND IDCRMPROJETO = ' + IntToStr(qRatIDCRMPROJETO.AsInteger) +
                 ' AND IDCRMRAT <> ' + IntToStr(qRatIDCRMRAT.AsInteger));

    if FlagHoraMensal then
    begin
      RetornaDatasMesCorrente(Inicio, Fim, dtData.Date);
      qAux.SQL.Add(' AND DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', Inicio)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', Fim)));
    end;

    qAux.Open;

    Result := (qAux.FieldByName('QTDHORAS').AsFloat + TotalHoras + qRatQTDHORASTRANSLADO.Value) > QtdHorasProjeto;
  end;
end;

procedure TfCadastroRat.AtualizaSaldoProjeto;
var QtdHorasProjeto : Real;
begin
  with dmRat do
  begin
    if lcbProjeto.Text = '' then
    begin
      lbStatusProjeto.Visible := False;
      Exit;
    end;

    qAux2.Close;
    qAux2.SQL.Clear;
    qAux2.SQL.Add(' SELECT ISNULL(QTDHORASPROJETO, 0) QTDHORASPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                  ' AND IDCRMPROJETO = ' + IntToStr(qRatIDCRMPROJETO.AsInteger));
    qAux2.Open;

    QtdHorasProjeto := qAux2.FieldByName('QTDHORASPROJETO').AsFloat;

    qAux2.Close;
    qAux2.SQL.Clear;
    qAux2.SQL.Add(' SELECT SUM(QTDHORAS) QTDHORAS FROM CRMRAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                  ' AND IDCRMPROJETO = ' + IntToStr(qRatIDCRMPROJETO.AsInteger));
    qAux2.Open;

    if QtdHorasProjeto > 0 then
    begin
      lbStatusProjeto.Caption := FormataHora(qAux2.FieldByName('QTDHORAS').AsFloat) + ' horas utilizadas de ' + FormataHora(QtdHorasProjeto) + ' horas.';
      lbStatusProjeto.Visible := True;
    end
    else
    begin
//      lbStatusProjeto.Caption := FormataHora(qAux2.FieldByName('QTDHORAS').AsFloat) + ' horas utilizadas.';
      lbStatusProjeto.Visible := False;
    end;
  end;
end;

procedure TfCadastroRat.edHoraInicioKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not (Key in ['0'..'9', #35, #36, #37, #38, #13, #8]) then
    Abort;
end;

procedure TfCadastroRat.edHoraInicioExit(Sender: TObject);
begin
  try
    if StrToInt(edHoraInicio.Text) >= 24 then
      edHoraInicio.Text := '23';

    edHoraInicio.Text := FormatFloat('00', StrToInt(edHoraInicio.Text));
    HoraInicio := StrToInt(edHoraInicio.Text);

    ContabilizaHoras;
  except
    HoraInicio := 0;
    edHoraInicio.Text := '';
    ContabilizaHoras;
  end;
end;

procedure TfCadastroRat.edMinutoInicioExit(Sender: TObject);
begin
  try
    if (StrToInt(edMinutoInicio.Text) > 59) then
      edMinutoInicio.Text := '59';

    edMinutoInicio.Text := FormatFloat('00', StrToInt(edMinutoInicio.Text));
    MinutoInicio := StrToInt(edMinutoInicio.Text);

    ContabilizaHoras;
  except
    MinutoInicio := 0;
    edMinutoInicio.Text := '';
    ContabilizaHoras;
  end;
end;

procedure TfCadastroRat.edHoraIntervaloExit(Sender: TObject);
begin
  try
    if StrToInt(edHoraIntervalo.Text) >= 24 then
      edHoraIntervalo.Text := '23';

    edHoraIntervalo.Text := FormatFloat('00', StrToInt(edHoraIntervalo.Text));
    HoraIntervalo := StrToInt(edHoraIntervalo.Text);

    ContabilizaHoras;
  except
    HoraIntervalo := 0;
    edHoraIntervalo.Text := '';
    ContabilizaHoras;
  end;
end;

procedure TfCadastroRat.edMinutoIntervaloExit(Sender: TObject);
begin
  try
    if (StrToInt(edMinutoIntervalo.Text) > 59)  then
      edMinutoIntervalo.Text := '59';

    edMinutoIntervalo.Text := FormatFloat('00', StrToInt(edMinutoIntervalo.Text));
    MinutoIntervalo := StrToInt(edMinutoIntervalo.Text);

    ContabilizaHoras;
  except
    MinutoIntervalo := 0;
    edMinutoIntervalo.Text := '';
    ContabilizaHoras;
  end;
end;

procedure TfCadastroRat.edHoraTerminoExit(Sender: TObject);
begin
  try
    if StrToInt(edHoraTermino.Text) >= 24 then
      edHoraTermino.Text := '23';

    edHoraTermino.Text := FormatFloat('00', StrToInt(edHoraTermino.Text));
    HoraTermino := StrToInt(edHoraTermino.Text);

    ContabilizaHoras;
  except
    HoraTermino := 0;
    edHoraTermino.Text := '';
    ContabilizaHoras;
  end;
end;

procedure TfCadastroRat.edMinutoTerminoExit(Sender: TObject);
begin
  try
    if (StrToInt(edMinutoTermino.Text) > 59) then
      edMinutoTermino.Text := '59';

    edMinutoTermino.Text := FormatFloat('00', StrToInt(edMinutoTermino.Text));
    MinutoTermino := StrToInt(edMinutoTermino.Text);

    ContabilizaHoras;
  except
    MinutoTermino := 0;
    edMinutoTermino.Text := '';
    ContabilizaHoras;
  end;
end;

procedure TfCadastroRat.edMinutoInicioKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not (Key in ['0'..'9', #35, #36, #37, #38, #13, #8]) then
    Abort;
end;

function TfCadastroRat.RetornaObsProjeto: String;
begin
  with dmRat do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT OBSERVACAO FROM CRMPROJETO WHERE IDCRMPROJETO = ' + lcbProjeto.KeyValue +
                 ' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    Result := qAux.FieldByName('OBSERVACAO').AsString;
  end;
end;

function TfCadastroRat.RetornaOutrosProjeto: Real;
begin
  with dmRat do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT OUTROS FROM CRMPROJETO WHERE IDCRMPROJETO = ' + lcbProjeto.KeyValue +
                 ' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    Result := qAux.FieldByName('OUTROS').AsFloat;
  end;
end;

end.







