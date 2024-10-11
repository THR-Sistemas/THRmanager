unit uRelatorioRepasse;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, StdCtrls, ExtCtrls,
  JvExControls, JvDBLookup, AdvGlowButton, Mask, JvExMask, JvToolEdit,
  AdvToolBar, JvExExtCtrls, JvNetscapeSplitter, ImgList, Menus, ComCtrls,
  JvExtComponent, JvCaptionPanel;

type
  TfRelatorioRepasse = class(TForm)
    pnlBotoes: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer1: TAdvToolBarContainer;
    Label2: TLabel;
    Label3: TLabel;
    Label1: TLabel;
    Label5: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    edtCliente: TEdit;
    btPesquisaCliente: TAdvGlowButton;
    lcbColaborador: TJvDBLookupCombo;
    pnlBotoesInferior: TPanel;
    pnlPrincipal: TPanel;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Panel3: TPanel;
    Panel4: TPanel;
    Shape1: TShape;
    Label6: TLabel;
    dbRepasse: TJvDBGrid;
    Panel5: TPanel;
    lbTotalItem: TLabel;
    Panel6: TPanel;
    dbColaborador: TJvDBGrid;
    Panel7: TPanel;
    Shape3: TShape;
    Label9: TLabel;
    Panel8: TPanel;
    lbTotalColaborador: TLabel;
    btRelatorio: TAdvGlowButton;
    Shape2: TShape;
    Label7: TLabel;
    lbTotalHoras: TLabel;
    Shape9: TShape;
    Label21: TLabel;
    lbValorRepasse: TLabel;
    btEnviaEmailSupervisor: TAdvGlowButton;
    PopupMenu1: TPopupMenu;
    EnviarEmailSupervisor1: TMenuItem;
    ImageList1: TImageList;
    pnlProgressoEnvio: TJvCaptionPanel;
    Label4: TLabel;
    lbPosicao: TLabel;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btCancelar: TAdvGlowButton;
    pbEnvio: TProgressBar;
    pnlDetalhes: TPanel;
    memDetalhes: TMemo;
    jvsDetalhes: TJvNetscapeSplitter;
    btEnviaEmailColaborador: TAdvGlowButton;
    EnviarEmailColaborador1: TMenuItem;
    lbTipoLote: TLabel;
    lcbLote: TJvDBLookupCombo;
    btInvalidaLote: TAdvGlowButton;
    btRelatorioSintetico: TAdvGlowButton;
    Label8: TLabel;
    lcbFilial: TJvDBLookupCombo;
    Label10: TLabel;
    Label11: TLabel;
    lcbColaborador2: TJvDBLookupCombo;
    lcbFilial2: TJvDBLookupCombo;
    btPesquisar: TAdvGlowButton;
    btGrafico: TAdvGlowButton;
    PopupMenu2: TPopupMenu;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    procedure btPesquisarClick(Sender: TObject);
    procedure CarregaColaborador;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure CarregaRatsRepasse;
    procedure btRelatorioClick(Sender: TObject);
    procedure ContabilizaRepasse;
    procedure btPesquisaClienteClick(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btEnviaEmailSupervisorClick(Sender: TObject);
    procedure EnviaEmailTodos;
    procedure EnviarEmailSupervisor1Click(Sender: TObject);
    procedure EnviaEmailSelecionado;
    procedure btCancelarClick(Sender: TObject);
    procedure btEnviaEmailColaboradorClick(Sender: TObject);
    procedure EnviarEmailColaborador1Click(Sender: TObject);
    procedure PreparaEnvioTodos;
    procedure PreparaEnvioSelecionado;
    procedure GeraLoteRepasse;
    procedure btInvalidaLoteClick(Sender: TObject);
    procedure lcbLoteChange(Sender: TObject);
    procedure lbTipoLoteDblClick(Sender: TObject);
    procedure btRelatorioSinteticoClick(Sender: TObject);
    procedure lcbFilialChange(Sender: TObject);
    procedure lcbColaboradorChange(Sender: TObject);
    procedure btGraficoClick(Sender: TObject);
    procedure dbRepasseDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure dbRepasseTitleClick(Column: TColumn);
  private
    { Private declarations }
    CancelaEnvio, Supervisor, Entra : Boolean;
//    QtdHoras : Real;
  public
    { Public declarations }
    IdCliente, flagRepasse : Integer;
    sqlOrderRepasse : String;
  end;

var
  fRelatorioRepasse: TfRelatorioRepasse;

implementation

uses udmRelatorioRepasse, uMain, uFuncCustom, DB, uPesquisaDinamica,
  udmSMTP, uRelatorioDespesas, uRelatorioComissao, uVisaoRat,
  uConsultaRepasse;

{$R *.dfm}

procedure TfRelatorioRepasse.btPesquisarClick(Sender: TObject);
begin
  if dtInicio.Date = 0 then
  begin
    Application.MessageBox('Favor informar a Data Inicial!', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if dtFim.Date = 0 then
  begin
    Application.MessageBox('Favor informar a Data Final!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  CarregaColaborador;

  CarregaRatsRepasse;

  ContabilizaRepasse;
end;

procedure TfRelatorioRepasse.CarregaColaborador;
begin
  with dmRelatorioRepasse do
  begin
    qColaborador.Close;
    qColaborador.SQL.Clear;
    qColaborador.SQL.Add(sqlPadraoColaborador);

    if (IdCliente <> -1) and (lcbLote.Text = '') then
      qColaborador.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if lcbFilial.Text <> '' then
      qColaborador.SQL.Add(' AND B.IDCRMFILIAL = ' + lcbFilial.KeyValue);

    if (lcbColaborador.Text <> '') and (lcbLote.Text = '') then
      qColaborador.SQL.Add(' AND B.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

    if lcbLote.Text <> '' then
      qColaborador.SQL.Add(' AND A.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMRAT WHERE IDCRMLOTEREPASSE = ' + IntToStr(lcbLote.KeyValue) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ')')
    else
    begin
      qColaborador.SQL.Add(' AND B.IDCRMCOLABORADOR IN ( SELECT SB.IDCRMCOLABORADORREPASSE FROM CRMRAT SA, CRMPROJETO SB, CRMCOLABORADOR SC WHERE SA.IDCRMPROJETO = SB.IDCRMPROJETO ' +
                           ' AND SA.CODCOLIGADA = SB.CODCOLIGADA AND SA.IDCRMLOTEREPASSE IS NULL AND SA.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                           ' AND ((SA.IDCRMCOLABORADOR = SC.IDCRMCOLABORADOR) OR (SB.IDCRMCOLABORADORREPASSE = SC.IDCRMCOLABORADOR)) ' +
                           ' AND SA.CODCOLIGADA = SC.CODCOLIGADA ' +
//                           ' AND SA.IDCRMCOLABORADOR = SB.IDCRMCOLABORADOR ' +
                           ' AND ISNULL(SB.VALORHORAREPASSE, 0) > 0 ' +
                           ' AND SA.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)) + ')');
      qColaborador.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));
    end;

    qColaborador.SQL.Add(' GROUP BY B.IDCRMCOLABORADOR ' +
                         ' ORDER BY 2 ');

//    qColaborador.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qColaborador.ParamByName('DATAFINAL').Value := dtFim.Date;
    qColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qColaborador.Open;
  end;
end;

procedure TfRelatorioRepasse.FormCreate(Sender: TObject);
begin
  Entra := True;
  IdCliente := -1;
  CancelaEnvio := False;
  flagRepasse := 0;
  sqlOrderRepasse := '';

  Application.CreateForm(TdmRelatorioRepasse, dmRelatorioRepasse);
  Application.CreateForm(TdmSMTP, dmSMTP);

  if (UsuarioAlteraRatdeOutros = 'N') then
  begin
    dbRepasse.PopupMenu := Nil;

    lcbColaborador.KeyValue := RetornaColaboradorUsuario;
    lcbColaborador.ReadOnly := True;

    lcbFilial.Enabled := False;
    lcbFilial.Color := clBtnFace;

    lcbLote.ReadOnly := True;
    lbTipoLote.OnDblClick := Nil;
    btInvalidaLote.Enabled := False;

    btRelatorioSintetico.Enabled := False;
    btEnviaEmailSupervisor.Enabled := False;
    btEnviaEmailColaborador.Enabled := False;
  end
  else
  begin
    dbRepasse.PopupMenu := PopupMenu2;

    lcbColaborador.ReadOnly := False;

    lcbFilial.Enabled := True;
    lcbFilial.Color := clWindow;

    lcbLote.ReadOnly := False;
    lbTipoLote.OnDblClick := lbTipoLoteDblClick;
    btInvalidaLote.Enabled := True;

    btRelatorioSintetico.Enabled := True;
    btEnviaEmailSupervisor.Enabled := True;
    btEnviaEmailColaborador.Enabled := True;
  end;

  Entra := False;
end;

procedure TfRelatorioRepasse.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if dmSMTP.ServidorConectado then
    dmSMTP.DesconectaSMTP;

  fMain.DeletaMenu( fRelatorioRepasse );
  FreeAndNil(dmRelatorioRepasse);

  if (fRelatorioDespesas = Nil) and (fRelatorioComissao = Nil) and (fVisaoRat = Nil) then
    FreeAndNil(dmSMTP);

  fRelatorioRepasse := Nil;
  Action := caFree;
end;

procedure TfRelatorioRepasse.FormShow(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Ajustatela( fRelatorioRepasse );

  RetornaVigenciaMeta(Inicio, Fim, Date);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;
end;

procedure TfRelatorioRepasse.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     btPesquisarClick( sender );
end;

procedure TfRelatorioRepasse.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then
  begin
    if pnlDetalhes.Visible then
    begin
      pnlDetalhes.Visible := False;
      jvsDetalhes.Visible := False;
    end
    else
      Self.Close;
  end;
end;

procedure TfRelatorioRepasse.CarregaRatsRepasse;
begin
  with dmRelatorioRepasse do
  begin
    qRepasse.Close;
    qRepasse.SQL.Clear;
    qRepasse.SQL.Add(sqlPadrao + ' AND 1=1 ');

    if (IdCliente <> -1) and (lcbLote.Text = '') then
      qRepasse.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if lcbFilial.Text <> '' then
      qRepasse.SQL.Add(' AND C.IDCRMCOLABORADORREPASSE IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial.KeyValue + ')');

    if (lcbColaborador.Text <> '') and (lcbLote.Text = '') then
      qRepasse.SQL.Add(' AND C.IDCRMCOLABORADORREPASSE = ' + IntToStr(lcbColaborador.KeyValue));

    if lcbFilial2.Text <> '' then
      qRepasse.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial2.KeyValue + ')');

    if (lcbColaborador2.Text <> '') and (lcbLote.Text = '') then
      qRepasse.SQL.Add(' AND D.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador2.KeyValue));

    if lcbLote.Text <> '' then
    begin
      EnviarEmailColaborador1.Enabled := False;
      EnviarEmailSupervisor1.Enabled := False;
      qRepasse.SQL.Add(' AND A.IDCRMLOTEREPASSE = ' + IntToStr(lcbLote.KeyValue));
    end
    else
    begin
      EnviarEmailColaborador1.Enabled := True;
      EnviarEmailSupervisor1.Enabled := True;

      qRepasse.SQL.Add(' AND A.IDCRMLOTEREPASSE IS NULL ');                                                                                                           
      qRepasse.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));
    end;

//    qRepasse.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qRepasse.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRepasse.ParamByName('CODCOLIGADA').Value := fMain.Empresa;

    qRepasse.Filtered := False;
    qRepasse.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
    qRepasse.Filtered := True;

    if Trim(sqlOrderRepasse) <> '' then
      qRepasse.SQL.Add(sqlOrderRepasse)
    else
      qRepasse.SQL.Add(' ORDER BY A.CODCOLIGADA, 4, A.DATA, 8, 3 ');

    if not qColaborador.IsEmpty then
      qRepasse.Open;
  end;
end;

procedure TfRelatorioRepasse.btRelatorioClick(Sender: TObject);
begin
  with dmRelatorioRepasse do
  begin
    if dtInicio.Date = 0 then
    begin
      Application.MessageBox('Favor informar a Data Inicial!', 'CRMi', MB_ICONWARNING);
      Abort;
    end
    else if dtFim.Date = 0 then
    begin
      Application.MessageBox('Favor informar a Data Final!', 'CRMi', MB_ICONWARNING);
      Abort;
    end;

    if qColaborador.IsEmpty then
      btPesquisarClick(Nil);

    Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    qRelRepasse.Close;
    qRelRepasse.SQL.Clear;
    qRelRepasse.SQL.Add(StringReplace(qRepasse.SQL.Text, '1=1', ' ISNULL(A.FLAGDESCONSIDERAREPASSE, ''N'') = ''N'' ', [rfReplaceAll]));
//    qRelRepasse.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qRelRepasse.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelRepasse.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelRepasse.Open;

    if qRelRepasse.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        pprRepasse.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

procedure TfRelatorioRepasse.ContabilizaRepasse;
var Aux, Valor, QtdHoras, ValorAux : Real;
begin
  QtdHoras := 0;
  ValorAux := 0;

  with dmRelatorioRepasse do
  begin
    if not qRepasse.isEmpty then
    begin
      qRepasse.DisableControls;
      qRepasse.First;

      while not qRepasse.Eof do
      begin
        Aux := 0;

        if qRepasseFLAGDESCONSIDERAREPASSE.AsString <> 'S' then
        begin
          FormataHorario(qRepasseHORAINICIO.Value, qRepasseINTERVALO.Value, qRepasseHORAFIM.Value, Aux);

          QtdHoras := QtdHoras +  Aux;

          ValorAux := ValorAux + qRepasseVALORREPASSE.Value;
        end;

        qRepasse.Next;
      end;

      qRepasse.First;
      qRepasse.EnableControls;
    end;
  end;

  lbTotalHoras.Caption := FormataHora(QtdHoras);
  lbValorRepasse.Caption := FormatFloat('###,###,##0.00', ValorAux)
end;

procedure TfRelatorioRepasse.btPesquisaClienteClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Cliente', [rfReplaceAll]);
    TipoPesquisa := 'CLIENTE8';
    ShowModal;
  end;
end;

procedure TfRelatorioRepasse.edtClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtCliente.Clear;
    IdCliente := -1;
  end;
end;

procedure TfRelatorioRepasse.btEnviaEmailSupervisorClick(Sender: TObject);
begin
  if dmRelatorioRepasse.qColaborador.IsEmpty then
    Exit;

  Supervisor := True;
  
  PreparaEnvioTodos;
end;

procedure TfRelatorioRepasse.EnviaEmailTodos;
var enviados : Integer;
begin
  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Anexos') then
    try
      CreateDir(ExtractFilePath(Application.ExeName) + 'Anexos');
    except
      begin
        Application.MessageBox('Erro ao criar Diretório' + #13 +
                               'para armazenamento dos anexos!', 'CRMi', MB_ICONERROR);
        Exit;
      end;
    end;

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Anexos\Repasse') then
    try
      CreateDir(ExtractFilePath(Application.ExeName) + 'Anexos\Repasse');
    except
      begin
        Application.MessageBox('Erro ao criar Diretório' + #13 +
                               'para armazenamento dos anexos!', 'CRMi', MB_ICONERROR);
        Exit;
      end;
    end;

  with dmRelatorioRepasse do
  begin
    qRepasse.DisableControls;
    qColaborador.DisableControls;
    qColaborador.First;

    pprRepasse.DeviceType := 'PDF';
    pprRepasse.ShowPrintDialog := False;
    pprRepasse.ShowCancelDialog := False;

    pnlProgressoEnvio.Top := Round(fRelatorioRepasse.Height / 2) - Round(pnlProgressoEnvio.Height / 2);
    pnlProgressoEnvio.Left := Round(fRelatorioRepasse.Width / 2) - Round(pnlProgressoEnvio.Width / 2);

    pnlPrincipal.Enabled := False;
    pnlBotoes.Enabled := False;
    pnlBotoesInferior.Enabled := False;
    lbPosicao.Caption := '0 de ' + IntToStr(qColaborador.RecordCount);
    pbEnvio.Position := 0;
    enviados := 0;
    pbEnvio.Max := qColaborador.RecordCount;
    pnlProgressoEnvio.Visible := True;

    while not qColaborador.Eof do
    begin
      if CancelaEnvio then
        Break;

      qRelRepasse.Filtered := False;
      qRelRepasse.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
      qRelRepasse.Filtered := True;

      if not qRelRepasse.IsEmpty then
      begin
        DeleteFile(ExtractFilePath(Application.ExeName) + 'Anexos\Repasse\' + qColaboradorIDCRMCOLABORADOR.AsString + '_REPASSE.PDF');
        pprRepasse.TextFileName := ExtractFilePath(Application.ExeName) + 'Anexos\Repasse\' + qColaboradorIDCRMCOLABORADOR.AsString + '_REPASSE.PDF';

        try
          pprRepasse.Print;
        except on e: exception do
          Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
        end;

        if FileExists(ExtractFilePath(Application.ExeName) + 'Anexos\Repasse\' + qColaboradorIDCRMCOLABORADOR.AsString + '_REPASSE.PDF') then
          dmSMTP.MandaEmailRepasses(qColaboradorIDCRMCOLABORADOR.Value, ExtractFilePath(Application.ExeName) + 'Anexos\Repasse\' + qColaboradorIDCRMCOLABORADOR.AsString + '_REPASSE.PDF')
        else
          memDetalhes.Lines.Add('Relatório de Repasses não enviado ao Colaborador ' + IntToStr(qColaboradorIDCRMCOLABORADOR.Value) + ' - ' + qColaboradorNOMECOLABORADOR.Value + '  [ Problema - Erro na Geração do Anexo ]');
      end;

      inc(enviados);
      pbEnvio.Position := enviados;
      lbPosicao.Caption := IntToStr(enviados) + ' de ' + IntToStr(pbEnvio.Max);

      Application.ProcessMessages;

      qColaborador.Next;
    end;

    pbEnvio.Position := 0;
    pnlProgressoEnvio.Visible := False;

    pnlPrincipal.Enabled := True;
    pnlBotoes.Enabled := True;
    pnlBotoesInferior.Enabled := True;
    pnlProgressoEnvio.Visible := False;
    pbEnvio.Position := 0;

    pprRepasse.ArchiveFileName := '';
    pprRepasse.DeviceType := 'Screen';
    pprRepasse.ShowPrintDialog := True;
    pprRepasse.ShowCancelDialog := True;

    qRelRepasse.Filtered := False;

    qColaborador.EnableControls;
    qRepasse.EnableControls;
    qColaborador.First;
  end;
end;

procedure TfRelatorioRepasse.EnviarEmailSupervisor1Click(Sender: TObject);
begin
  if dmRelatorioRepasse.qColaborador.IsEmpty then
    Exit;

  Supervisor := True;

  PreparaEnvioSelecionado;
end;

procedure TfRelatorioRepasse.EnviaEmailSelecionado;
begin
  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Anexos') then
    try
      CreateDir(ExtractFilePath(Application.ExeName) + 'Anexos');
    except
      begin
        Application.MessageBox('Erro ao criar Diretório' + #13 +
                               'para armazenamento dos anexos!', 'CRMi', MB_ICONERROR);
        Exit;
      end;
    end;

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Anexos\Repasse') then
    try
      CreateDir(ExtractFilePath(Application.ExeName) + 'Anexos\Repasse');
    except
      begin
        Application.MessageBox('Erro ao criar Diretório' + #13 +
                               'para armazenamento dos anexos!', 'CRMi', MB_ICONERROR);
        Exit;
      end;
    end;

  with dmRelatorioRepasse do
  begin
    pprRepasse.DeviceType := 'PDF';
    pprRepasse.ShowPrintDialog := False;
    pprRepasse.ShowCancelDialog := False;

    qRelRepasse.Filtered := False;
    qRelRepasse.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
    qRelRepasse.Filtered := True;

    if not qRelRepasse.IsEmpty then
    begin
      DeleteFile(ExtractFilePath(Application.ExeName) + 'Anexos\Repasse\' + qColaboradorIDCRMCOLABORADOR.AsString + '_REPASSE.PDF');
      pprRepasse.TextFileName := ExtractFilePath(Application.ExeName) + 'Anexos\Repasse\' + qColaboradorIDCRMCOLABORADOR.AsString + '_REPASSE.PDF';

      try
        pprRepasse.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;

      if FileExists(ExtractFilePath(Application.ExeName) + 'Anexos\Repasse\' + qColaboradorIDCRMCOLABORADOR.AsString + '_REPASSE.PDF') then
        dmSMTP.MandaEmailRepasses(qColaboradorIDCRMCOLABORADOR.Value, ExtractFilePath(Application.ExeName) + 'Anexos\Repasse\' + qColaboradorIDCRMCOLABORADOR.AsString + '_REPASSE.PDF')
      else
        memDetalhes.Lines.Add('Relatório de Repasses não enviado ao Colaborador ' + IntToStr(qColaboradorIDCRMCOLABORADOR.Value) + ' - ' + qColaboradorNOMECOLABORADOR.Value + '  [ Problema - Erro na Geração do Anexo ]');
    end;

    pprRepasse.ArchiveFileName := '';
    pprRepasse.DeviceType := 'Screen';
    pprRepasse.ShowPrintDialog := True;
    pprRepasse.ShowCancelDialog := True;

    qRelRepasse.Filtered := False;
  end;
end;

procedure TfRelatorioRepasse.btCancelarClick(Sender: TObject);
begin
  CancelaEnvio := True;
end;

procedure TfRelatorioRepasse.btEnviaEmailColaboradorClick(Sender: TObject);
begin
  if dmRelatorioRepasse.qColaborador.IsEmpty then
    Exit;

  Supervisor := False;

  PreparaEnvioTodos;
end;

procedure TfRelatorioRepasse.EnviarEmailColaborador1Click(
  Sender: TObject);
begin
  if dmRelatorioRepasse.qColaborador.IsEmpty then
    Exit;

  Supervisor := False;

  PreparaEnvioSelecionado;
end;

procedure TfRelatorioRepasse.PreparaEnvioTodos;
begin
  if dmRelatorioRepasse.qColaborador.IsEmpty then
    btPesquisarClick(Nil);

  with dmRelatorioRepasse do
  begin
    Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    qRelRepasse.Close;
    qRelRepasse.SQL.Clear;
    qRelRepasse.SQL.Add(StringReplace(qRepasse.SQL.Text, '1=1', ' ISNULL(A.FLAGDESCONSIDERAREPASSE, ''N'') = ''N'' ', [rfReplaceAll]));
//    qRelRepasse.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qRelRepasse.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelRepasse.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelRepasse.Open;
  end;

  if dmRelatorioRepasse.qRepasse.IsEmpty then
  begin
    Application.MessageBox('Não existe dados para' + #13 +
                           'envio no período informado!', 'CRMi', MB_ICONINFORMATION);
    Exit;
  end;

  if Application.MessageBox('Confirma o envio do(s) Relatório(s) listado(s)?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit;

  dmSMTP.Supervisor := Supervisor;

  if Supervisor then
  begin
    if lcbLote.Text <> '' then
      GeraLoteRepasse
    else if Application.MessageBox('Deseja gerar Lote dos Relatório(s) listado(s)?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      GeraLoteRepasse
    else
    begin
      dmRelatorioRepasse.IdLote := 0;
      dmRelatorioRepasse.GerandoLote := False;
    end;
  end
  else
  begin
    if lcbLote.Text <> '' then
    begin
      dmRelatorioRepasse.IdLote := lcbLote.KeyValue;
      dmRelatorioRepasse.LiberandoLote := True;
    end
    else
      dmRelatorioRepasse.LiberandoLote := False;
  end;

  memDetalhes.Lines.Clear;
  CancelaEnvio := False;

  with dmSMTP do
  begin
    if not ServidorConectado then
      ConectaSMTP;

    if ServidorConectado then
      EnviaEmailTodos
    else
      memDetalhes.Lines.Add('Relatório(s) de Repasses não enviado(s)  [ Falha - Servidor SMTP não conectado ]');
  end;

  if memDetalhes.Lines.Count > 0 then
  begin
    if Application.MessageBox('Atenção, Existem itens que não puderam ser enviados!' + #13 + 'Deseja visualizar os detalhes do Envio?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = IDYES then
    begin
      pnlDetalhes.Visible := True;
      jvsDetalhes.Visible := True;
    end;
  end
  else
  begin
    with dmRelatorioRepasse do
    begin
      if LiberandoLote then
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add('UPDATE CRMLOTEREPASSE SET LIBERADO = ''S'' WHERE IDCRMLOTEREPASSE = ' + IntToStr(IdLote) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAux.ExecSQL;

        LiberandoLote := False;

        if lbTipoLote.Caption = 'Lotes Não Liberados' then
        begin
          qLote.Close;
          qLote.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
          qLote.ParamByName('LIBERADO').AsString := 'N';
          qLote.Open;
        end
        else
        begin
          qLote.Close;
          qLote.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
          qLote.ParamByName('LIBERADO').AsString := 'S';
          qLote.Open;
        end;

        btPesquisarClick(Nil);
      end;
    end;

    Application.MessageBox('Operação concluída com Sucesso!', 'CRMi', MB_ICONINFORMATION);
  end;

  btPesquisarClick(Nil);
end;

procedure TfRelatorioRepasse.PreparaEnvioSelecionado;
begin
  if dmRelatorioRepasse.qColaborador.IsEmpty then
    Exit;

  with dmRelatorioRepasse do
  begin
    Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    qRelRepasse.Close;
    qRelRepasse.SQL.Clear;
    qRelRepasse.SQL.Add(StringReplace(qRepasse.SQL.Text, '1=1', ' ISNULL(A.FLAGDESCONSIDERAREPASSE, ''N'') = ''N'' ', [rfReplaceAll]));
//    qRelRepasse.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qRelRepasse.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelRepasse.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelRepasse.Open;
  end;

  if dmRelatorioRepasse.qRepasse.IsEmpty then
  begin
    Application.MessageBox('Não existe dados para' + #13 +
                           'envio no período informado!', 'CRMi', MB_ICONINFORMATION);
    Exit;
  end;

  if Application.MessageBox('Confirma o envio do Relatório selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit;

  dmSMTP.Supervisor := Supervisor;

  if Supervisor then
  begin
    if lcbLote.Text <> '' then
      GeraLoteRepasse
    else if Application.MessageBox('Deseja gerar Lote dos Relatório selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      GeraLoteRepasse
    else
    begin
      dmRelatorioRepasse.IdLote := 0;
      dmRelatorioRepasse.GerandoLote := False;
    end;
  end;

  memDetalhes.Lines.Clear;

  with dmSMTP do
  begin
    if not ServidorConectado then
      ConectaSMTP;

    if ServidorConectado then
      EnviaEmailSelecionado
    else
      memDetalhes.Lines.Add('Relatórios de Repasses não enviados  [ Falha - Servidor SMTP não conectado ]');
  end;

  if memDetalhes.Lines.Count > 0 then
  begin
    if Application.MessageBox('Atenção, o Relatório selecionado não pode ser enviado!' + #13 + 'Deseja visualizar os detalhes do Envio?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = IDYES then
    begin
      pnlDetalhes.Visible := True;
      jvsDetalhes.Visible := True;
    end;
  end
  else
    Application.MessageBox('Operação concluída com Sucesso!', 'CRMi', MB_ICONINFORMATION);

  btPesquisarClick(Nil);
end;

procedure TfRelatorioRepasse.GeraLoteRepasse;
var IdCRMLote : Integer;
begin
  with dmRelatorioRepasse do
  begin
    if lcbLote.Text = '' then
    begin
      IdCRMLote := PegaProximoID('CRMLOTEREPASSE', 'IDCRMLOTEREPASSE');

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('INSERT INTO CRMLOTEREPASSE(CODCOLIGADA, IDCRMLOTEREPASSE, LIBERADO, USUARIOCRIACAO, DATACRIACAO)' +
                                       ' VALUES(' + IntToStr(fMain.Empresa) + ', ' + IntToStr(IdCRMLote) + ', ''N'', ' + QuotedStr(fMain.Usuario) + ', ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:NN:SS', Now)) + ')');
      qAux.ExecSQL;

      IdLote := IdCRMLote;
      GerandoLote := True;

      qLote.Close;
      qLote.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
      qLote.ParamByName('LIBERADO').AsString := 'N';
      qLote.Open;

      lbTipoLote.Caption := 'Lotes Não Liberados';
    end
    else
    begin
      IdCRMLote := lcbLote.KeyValue;
      IdLote := IdCRMLote;
    end;
  end;
end;

procedure TfRelatorioRepasse.btInvalidaLoteClick(Sender: TObject);
begin
  if lcbLote.Text = '' then
    Exit
  else if (lbTipoLote.Caption = 'Lotes Não Liberados') and (Application.MessageBox('Deseja excluir o Lote selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit
  else if (lbTipoLote.Caption = 'Lotes Liberados') and (Application.MessageBox('Deseja voltar a situação do Lote selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmRelatorioRepasse do
  begin
    if lbTipoLote.Caption = 'Lotes Não Liberados' then
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMRAT SET IDCRMLOTEREPASSE = NULL WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMLOTEREPASSE = ' + IntToStr(lcbLote.KeyValue));
      qAux.ExecSQL;

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' DELETE FROM CRMLOTEREPASSE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMLOTEREPASSE = ' + IntToStr(lcbLote.KeyValue));
      qAux.ExecSQL;

      qLote.Close;
      qLote.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
      qLote.ParamByName('LIBERADO').AsString := 'N';
      qLote.Open;
    end
    else
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMLOTEREPASSE SET LIBERADO = ''N'' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMLOTEREPASSE = ' + IntToStr(lcbLote.KeyValue));
      qAux.ExecSQL;

      qLote.Close;
      qLote.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
      qLote.ParamByName('LIBERADO').AsString := 'S';
      qLote.Open;
    end;

    lcbLoteChange(Nil);
  end;
end;

procedure TfRelatorioRepasse.lcbLoteChange(Sender: TObject);
begin
  if lcbLote.Text <> '' then
  begin
    EnviarEmailColaborador1.Enabled := False;
    EnviarEmailSupervisor1.Enabled := False;

    dtInicio.Enabled := False;
    dtFim.Enabled := False;

    edtCliente.Enabled := False;

    lcbColaborador.Enabled := False;
  end
  else
  begin
    EnviarEmailColaborador1.Enabled := True;
    EnviarEmailSupervisor1.Enabled := True;

    dtInicio.Enabled := True;
    dtFim.Enabled := True;

    edtCliente.Enabled := True;

    lcbColaborador.Enabled := True;
  end;

  btPesquisarClick(Nil);
end;

procedure TfRelatorioRepasse.lbTipoLoteDblClick(Sender: TObject);
begin
  if lbTipoLote.Caption = 'Lotes Não Liberados' then
  begin
    lbTipoLote.Caption := 'Lotes Liberados';

    with dmRelatorioRepasse do
    begin
      qLote.Close;
      qLote.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
      qLote.ParamByName('LIBERADO').AsString := 'S';
      qLote.Open;
    end;
  end
  else
  begin
    lbTipoLote.Caption := 'Lotes Não Liberados';

    with dmRelatorioRepasse do
    begin
      qLote.Close;
      qLote.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
      qLote.ParamByName('LIBERADO').AsString := 'N';
      qLote.Open;
    end;
  end;

  lcbLoteChange(Nil);
  btPesquisarClick(Nil);
end;

procedure TfRelatorioRepasse.btRelatorioSinteticoClick(Sender: TObject);
begin
  with dmRelatorioRepasse do
  begin
    if dtInicio.Date = 0 then
    begin
      Application.MessageBox('Favor informar a Data Inicial!', 'CRMi', MB_ICONWARNING);
      Abort;
    end
    else if dtFim.Date = 0 then
    begin
      Application.MessageBox('Favor informar a Data Final!', 'CRMi', MB_ICONWARNING);
      Abort;
    end;

    if qColaborador.IsEmpty then
      btPesquisarClick(Nil);

    Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    qRelRepasseSintetico.Close;
    qRelRepasseSintetico.SQL.Clear;
    qRelRepasseSintetico.SQL.Add(sqlRelatorioSintetico);

    if lcbFilial.Text <> '' then
      qRelRepasseSintetico.SQL.Add(' AND C.IDCRMCOLABORADORREPASSE IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial.KeyValue + ')');

    if lcbFilial2.Text <> '' then
      qRelRepasseSintetico.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial.KeyValue + ')');

    qRelRepasseSintetico.SQL.Add(' GROUP BY A.CODCOLIGADA, C.IDCRMCOLABORADORREPASSE ' +
                                 ' ORDER BY 4 ');

    qRelRepasseSintetico.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qRelRepasseSintetico.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelRepasseSintetico.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelRepasseSintetico.Open;

    if qRelRepasseSintetico.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        pprRepasseSintetico.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

procedure TfRelatorioRepasse.lcbFilialChange(Sender: TObject);
begin
  btPesquisarClick(Nil);
end;

procedure TfRelatorioRepasse.lcbColaboradorChange(Sender: TObject);
begin
  if not Entra then
    btPesquisarClick(Nil);
end;

procedure TfRelatorioRepasse.btGraficoClick(Sender: TObject);
begin
  if fConsultaRepasse = nil then
  begin
    Application.CreateForm( TfConsultaRepasse, fConsultaRepasse );
    fMain.AdicionaMenu( fConsultaRepasse );
  end
  else
    fConsultaRepasse.Show;
end;

procedure TfRelatorioRepasse.dbRepasseDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if (dmRelatorioRepasse.qRepasseFLAGDESCONSIDERAREPASSE.Value = 'S') then
  begin
    dbRepasse.Canvas.Brush.Color := $004A4AFF;
    dbRepasse.Canvas.Font.Color := clBlack;

    dbRepasse.DefaultDrawDataCell(Rect, dbRepasse.columns[datacol].field, State);
  end;
end;

procedure TfRelatorioRepasse.MenuItem3Click(Sender: TObject);
var Registro : TBookMark;
begin
  with dmRelatorioRepasse do
  begin
    Registro := qRepasse.GetBookmark;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' UPDATE CRMRAT SET FLAGDESCONSIDERAREPASSE = ''S'' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMRAT = ' + qRepasseIDCRMRAT.AsString);
    qAux.ExecSQL;

    CarregaRatsRepasse;

    ContabilizaRepasse;

    qRepasse.GotoBookmark(Registro);
  end;
end;

procedure TfRelatorioRepasse.MenuItem4Click(Sender: TObject);
var Registro : TBookMark;
begin
  with dmRelatorioRepasse do
  begin
    Registro := qRepasse.GetBookmark;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' UPDATE CRMRAT SET FLAGDESCONSIDERAREPASSE = ''N'' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMRAT = ' + qRepasseIDCRMRAT.AsString);
    qAux.ExecSQL;

    CarregaRatsRepasse;

    ContabilizaRepasse;

    qRepasse.GotoBookmark(Registro);
  end;
end;

procedure TfRelatorioRepasse.dbRepasseTitleClick(Column: TColumn);
var i, idColuna: integer;
    Campo : String;
begin
  //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;

   Campo := Column.FieldName;

   if UpperCase(Campo) = 'HORAINICIO' then
     Campo := 'CAST(HORAINICIO AS TIME)'
   else if UpperCase(Campo) = 'HORAFIM' then
     Campo := 'CAST(HORAFIM AS TIME)'
   else if UpperCase(Campo) = 'INTERVALO' then
     Campo := 'CAST(INTERVALO AS TIME)'
   else if UpperCase(Campo) = 'HORAS' then
     Campo := 'CAST(((A.HORAFIM - A.HORAINICIO) - A.INTERVALO) AS TIME)';

   if flagRepasse = 1 then
   begin
     sqlOrderRepasse := ' ORDER BY ' + Campo;
     flagRepasse:= 0;
   end
   else if flagRepasse = 0 then
   begin
     sqlOrderRepasse := ' ORDER BY ' + Campo + ' DESC';
     flagRepasse := 1;
   end;

   For i := 0 to dbRepasse.Columns.Count -1 do
     dbRepasse.Columns[i].Title.Font.Color := clNavy;

   dbRepasse.Columns[IdColuna].Title.Font.Color := clRed;

   CarregaRatsRepasse;
end;

end.
