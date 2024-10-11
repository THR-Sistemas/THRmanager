unit uRelatorioDespesas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, StdCtrls, ExtCtrls,
  JvExControls, JvDBLookup, AdvGlowButton, Mask, JvExMask, JvToolEdit,
  AdvToolBar, JvExExtCtrls, JvNetscapeSplitter, ImgList, Menus, ComCtrls,
  JvExtComponent, JvCaptionPanel;

type
  TfRelatorioDespesas = class(TForm)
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
    btPesquisar: TAdvGlowButton;
    pnlBotoesInferior: TPanel;
    pnlPrincipal: TPanel;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Panel3: TPanel;
    Panel4: TPanel;
    Shape1: TShape;
    Label6: TLabel;
    dbDespesa: TJvDBGrid;
    Panel5: TPanel;
    lbTotalDepesas: TLabel;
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
    lbValorKm: TLabel;
    Shape4: TShape;
    Label10: TLabel;
    lbValorPedagio: TLabel;
    Label19: TLabel;
    Shape5: TShape;
    Label12: TLabel;
    lbValorAlimentacao: TLabel;
    Shape6: TShape;
    Label14: TLabel;
    lbValorHotel: TLabel;
    Shape7: TShape;
    Label16: TLabel;
    lbValorEstacionamento: TLabel;
    Shape8: TShape;
    Label18: TLabel;
    lbValorOutras: TLabel;
    Shape9: TShape;
    Label21: TLabel;
    lbValorTotal: TLabel;
    btEnviaEmail: TAdvGlowButton;
    PopupMenu1: TPopupMenu;
    SelecionaEmpresa1: TMenuItem;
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
    btRelatorioSintetico: TAdvGlowButton;
    Label8: TLabel;
    lcbFilial: TJvDBLookupCombo;
    btRelatorioAnalise: TAdvGlowButton;
    btRelatorioGeral: TAdvGlowButton;
    procedure btPesquisarClick(Sender: TObject);
    procedure CarregaColaborador;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure CarregaDespesas;
    procedure btRelatorioClick(Sender: TObject);
    procedure ContabilizaDespesas;
    procedure btPesquisaClienteClick(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lcbColaboradorChange(Sender: TObject);
    procedure btEnviaEmailClick(Sender: TObject);
    procedure EnviaEmailTodos;
    procedure SelecionaEmpresa1Click(Sender: TObject);
    procedure EnviaEmailSelecionado;
    procedure btCancelarClick(Sender: TObject);
    procedure btRelatorioSinteticoClick(Sender: TObject);
    procedure lcbFilialChange(Sender: TObject);
    procedure btRelatorioAnaliseClick(Sender: TObject);
    procedure btRelatorioGeralClick(Sender: TObject);
  private
    { Private declarations }
    CancelaEnvio : Boolean;
  public
    { Public declarations }
    IdCliente : Integer;
  end;

var
  fRelatorioDespesas: TfRelatorioDespesas;

implementation

uses udmRelatorioDespesas, uMain, uFuncCustom, DB, uPesquisaDinamica,
  udmSMTP, uRelatorioRepasse, uRelatorioComissao, uVisaoRat, uDM;

{$R *.dfm}

procedure TfRelatorioDespesas.btPesquisarClick(Sender: TObject);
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

  CarregaDespesas;

  ContabilizaDespesas;
end;

procedure TfRelatorioDespesas.CarregaColaborador;
begin
  with dmRelatorioDespesas do
  begin
    qColaborador.Close;
    qColaborador.SQL.Clear;
    qColaborador.SQL.Add(sqlPadraoColaborador);

    if IdCliente <> -1 then
      qColaborador.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if lcbFilial.Text <> '' then
      qColaborador.SQL.Add(' AND B.IDCRMFILIAL = ' + lcbFilial.KeyValue);

    if lcbColaborador.Text <> '' then
      qColaborador.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

    qColaborador.SQL.Add(' GROUP BY A.IDCRMCOLABORADOR ' +
                         ' ORDER BY 2, 3 ');

    qColaborador.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qColaborador.ParamByName('DATAFINAL').Value := dtFim.Date;
    qColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qColaborador.Open;
  end;
end;

procedure TfRelatorioDespesas.FormCreate(Sender: TObject);
begin
  IdCliente := -1;
  CancelaEnvio := False;

  btEnviaEmail.Caption := 'Enviar Email';
  SelecionaEmpresa1.Caption := 'Enviar Email Colaborador';
  SelecionaEmpresa1.ImageIndex := 0;

  Application.CreateForm(TdmRelatorioDespesas, dmRelatorioDespesas);
  Application.CreateForm(TdmSMTP, dmSMTP);

  if (UsuarioAlteraRatdeOutros = 'N') then
  begin
    lcbColaborador.KeyValue := RetornaColaboradorUsuario;
    lcbColaborador.ReadOnly := True;

    lcbFilial.Enabled := False;
    lcbFilial.Color := clBtnFace;
    btRelatorioSintetico.Enabled := False;
    btRelatorioGeral.Enabled := False;
  end
  else
  begin
    lcbColaborador.ReadOnly := False;

    lcbFilial.Enabled := True;
    lcbFilial.Color := clWindow;
    btRelatorioSintetico.Enabled := True;
    btRelatorioGeral.Enabled := True;
  end;
end;

procedure TfRelatorioDespesas.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if dmSMTP.ServidorConectado then
    dmSMTP.DesconectaSMTP;

  fMain.DeletaMenu( fRelatorioDespesas );
  FreeAndNil(dmRelatorioDespesas);

  if (fRelatorioRepasse = Nil) and (fRelatorioComissao = Nil) and (fVisaoRat = Nil) then
    FreeAndNil(dmSMTP);

  fRelatorioDespesas := Nil;
  Action := caFree;
end;

procedure TfRelatorioDespesas.FormShow(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Ajustatela( fRelatorioDespesas );

  RetornaDatasMesCorrente(Inicio, Fim);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;

  btRelatorioAnalise.Enabled := UsuarioAlteraRatdeOutros = 'S';
end;

procedure TfRelatorioDespesas.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     btPesquisarClick( sender );
end;

procedure TfRelatorioDespesas.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfRelatorioDespesas.CarregaDespesas;
begin
  with dmRelatorioDespesas do
  begin
    qDespesas.Close;
    qDespesas.SQL.Clear;
    qDespesas.SQL.Add(sqlPadrao);

    if IdCliente <> -1 then
      qDespesas.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if lcbColaborador.Text <> '' then
      qDespesas.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

    if lcbFilial.Text <> '' then
      qDespesas.SQL.Add(' AND A.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial.KeyValue + ')');

    qDespesas.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qDespesas.ParamByName('DATAFINAL').Value := dtFim.Date;
    qDespesas.ParamByName('CODCOLIGADA').Value := fMain.Empresa;

    qDespesas.Filtered := False;
    qDespesas.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
    qDespesas.Filtered := True;

    qDespesas.SQL.Add(' ORDER BY A.CODCOLIGADA, E.NOME , D.NOME, A.DATA, B.NOME, C.NOME ');

    if not qColaborador.IsEmpty then
      qDespesas.Open;
  end;
end;

procedure TfRelatorioDespesas.btRelatorioClick(Sender: TObject);
begin
  with dmRelatorioDespesas do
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

    qRelDespesas.Close;
    qRelDespesas.SQL.Clear;
    qRelDespesas.SQL.Add(qDespesas.SQL.Text);
    qRelDespesas.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qRelDespesas.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelDespesas.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelDespesas.Open;

    if qRelDespesas.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        pprDespesas.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

procedure TfRelatorioDespesas.ContabilizaDespesas;
var ValorKm, ValorPedagio, ValorAlimentacao, ValorHotel, ValorEstacionamento,
    ValorOutras : Real;
begin
  ValorKm := 0;
  ValorPedagio := 0;
  ValorAlimentacao := 0;
  ValorHotel := 0;
  ValorEstacionamento := 0;
  ValorOutras := 0;


  with dmRelatorioDespesas do
  begin
    if not qDespesas.isEmpty then
    begin
      qDespesas.DisableControls;
      qDespesas.First;

      while not qDespesas.Eof do
      begin
        ValorKm := ValorKm + qDespesasVALORKM.Value;
        ValorPedagio := ValorPedagio + qDespesasVALORPEDAGIO.Value;
        ValorAlimentacao := ValorAlimentacao + qDespesasVALORALIMENTACAO.Value;
        ValorHotel := ValorHotel + qDespesasVALORHOTEL.Value;
        ValorEstacionamento := ValorEstacionamento + qDespesasVALORESTACIONAMENTO.Value;
        ValorOutras := ValorOutras + qDespesasOUTRASDESPESAS.Value;

        qDespesas.Next;
      end;

      qDespesas.First;
      qDespesas.EnableControls;
    end;
  end;

  lbValorKm.Caption := FormatFloat('###,##0.00', ValorKm);
  lbValorPedagio.Caption := FormatFloat('###,##0.00', ValorPedagio);
  lbValorAlimentacao.Caption := FormatFloat('###,##0.00', ValorAlimentacao);
  lbValorHotel.Caption := FormatFloat('###,##0.00', ValorHotel);
  lbValorEstacionamento.Caption := FormatFloat('###,##0.00', ValorEstacionamento);
  lbValorOutras.Caption := FormatFloat('###,##0.00', ValorOutras);
  lbValorTotal.Caption := FormatFloat('###,##0.00', ValorKm + ValorPedagio + ValorAlimentacao + ValorHotel + ValorEstacionamento + ValorOutras);
end;

procedure TfRelatorioDespesas.btPesquisaClienteClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Cliente', [rfReplaceAll]);
    TipoPesquisa := 'CLIENTE4';
    ShowModal;
  end;
end;

procedure TfRelatorioDespesas.edtClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtCliente.Clear;
    IdCliente := -1;
  end;
end;

procedure TfRelatorioDespesas.lcbColaboradorChange(Sender: TObject);
begin
  if (UsuarioAlteraRatdeOutros = 'S') then
    btPesquisarClick(Nil);
end;

procedure TfRelatorioDespesas.btEnviaEmailClick(Sender: TObject);
begin
  if dmRelatorioDespesas.qColaborador.IsEmpty then
    btPesquisarClick(Nil);

  with dmRelatorioDespesas do
  begin
    Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    qRelDespesas.Close;
    qRelDespesas.SQL.Clear;
    qRelDespesas.SQL.Add(qDespesas.SQL.Text);
    qRelDespesas.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qRelDespesas.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelDespesas.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelDespesas.Open;
  end;

  if dmRelatorioDespesas.qDespesas.IsEmpty then
  begin
    Application.MessageBox('Não existe dados para' + #13 +
                           'envio no período informado!', 'CRMi', MB_ICONINFORMATION);
    Exit;
  end;

  if Application.MessageBox('Confirma o envio do(s) Relatório(s)' + #13 +
                            'do(s) Colaborador(es) listado(s)?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit;

  memDetalhes.Lines.Clear;
  CancelaEnvio := False;

  with dmSMTP do
  begin
    if not ServidorConectado then
      ConectaSMTP;

    if ServidorConectado then
      EnviaEmailTodos
    else
      memDetalhes.Lines.Add('Relatório(s) de Reembolso não enviado(s)  [ Falha - Servidor SMTP não conectado ]');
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
    Application.MessageBox('Operação concluída com Sucesso!', 'CRMi', MB_ICONINFORMATION);
end;

procedure TfRelatorioDespesas.EnviaEmailTodos;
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

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Anexos\Despesas') then
    try
      CreateDir(ExtractFilePath(Application.ExeName) + 'Anexos\Despesas');
    except
      begin
        Application.MessageBox('Erro ao criar Diretório' + #13 +
                               'para armazenamento dos anexos!', 'CRMi', MB_ICONERROR);
        Exit;
      end;
    end;

  with dmRelatorioDespesas do
  begin
    qDespesas.DisableControls;
    qColaborador.DisableControls;
    qColaborador.First;

    pprDespesas.DeviceType := 'PDF';
    pprDespesas.ShowPrintDialog := False;
    pprDespesas.ShowCancelDialog := False;

    pnlProgressoEnvio.Top := Round(fRelatorioDespesas.Height / 2) - Round(pnlProgressoEnvio.Height / 2);
    pnlProgressoEnvio.Left := Round(fRelatorioDespesas.Width / 2) - Round(pnlProgressoEnvio.Width / 2);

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

      qRelDespesas.Filtered := False;
      qRelDespesas.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
      qRelDespesas.Filtered := True;

      if not qRelDespesas.IsEmpty then
      begin
        DeleteFile(ExtractFilePath(Application.ExeName) + 'Anexos\Despesas\' + qColaboradorIDCRMCOLABORADOR.AsString + '_DESPESAS.PDF');
        pprDespesas.TextFileName := ExtractFilePath(Application.ExeName) + 'Anexos\Despesas\' + qColaboradorIDCRMCOLABORADOR.AsString + '_DESPESAS.PDF';

        try
          pprDespesas.Print;
        except on e: exception do
          Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
        end;

        if FileExists(ExtractFilePath(Application.ExeName) + 'Anexos\Despesas\' + qColaboradorIDCRMCOLABORADOR.AsString + '_DESPESAS.PDF') then
          dmSMTP.MandaEmailDespesas(qColaboradorIDCRMCOLABORADOR.Value, ExtractFilePath(Application.ExeName) + 'Anexos\Despesas\' + qColaboradorIDCRMCOLABORADOR.AsString + '_DESPESAS.PDF')
        else
          memDetalhes.Lines.Add('Relatório de Reembolso não enviado ao Colaborador ' + IntToStr(qColaboradorIDCRMCOLABORADOR.Value) + ' - ' + qColaboradorNOMECOLABORADOR.Value + '  [ Problema - Erro na Geração do Anexo ]');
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

    pprDespesas.ArchiveFileName := '';
    pprDespesas.DeviceType := 'Screen';
    pprDespesas.ShowPrintDialog := True;
    pprDespesas.ShowCancelDialog := True;

    qRelDespesas.Filtered := False;

    qColaborador.EnableControls;
    qDespesas.EnableControls;
    qColaborador.First;
  end;
end;

procedure TfRelatorioDespesas.SelecionaEmpresa1Click(Sender: TObject);
begin
  if dmRelatorioDespesas.qColaborador.IsEmpty then
    Exit;

  with dmRelatorioDespesas do
  begin
    Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    qRelDespesas.Close;
    qRelDespesas.SQL.Clear;
    qRelDespesas.SQL.Add(qDespesas.SQL.Text);
    qRelDespesas.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qRelDespesas.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelDespesas.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelDespesas.Open;
  end;

  if dmRelatorioDespesas.qDespesas.IsEmpty then
  begin
    Application.MessageBox('Não existe dados para' + #13 +
                           'envio no período informado!', 'CRMi', MB_ICONINFORMATION);
    Exit;
  end;

  if Application.MessageBox('Confirma o envio do Relatório' + #13 +
                            'do Colaborador selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit;

  memDetalhes.Lines.Clear;

  with dmSMTP do
  begin
    if not ServidorConectado then
      ConectaSMTP;

    if ServidorConectado then
      EnviaEmailSelecionado
    else
      memDetalhes.Lines.Add('Relatórios de Reembolso não enviados  [ Falha - Servidor SMTP não conectado ]');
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
end;

procedure TfRelatorioDespesas.EnviaEmailSelecionado;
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

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Anexos\Despesas') then
    try
      CreateDir(ExtractFilePath(Application.ExeName) + 'Anexos\Despesas');
    except
      begin
        Application.MessageBox('Erro ao criar Diretório' + #13 +
                               'para armazenamento dos anexos!', 'CRMi', MB_ICONERROR);
        Exit;
      end;
    end;

  with dmRelatorioDespesas do
  begin
    pprDespesas.DeviceType := 'PDF';
    pprDespesas.ShowPrintDialog := False;
    pprDespesas.ShowCancelDialog := False;

    qRelDespesas.Filtered := False;
    qRelDespesas.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
    qRelDespesas.Filtered := True;

    if not qRelDespesas.IsEmpty then
    begin
      DeleteFile(ExtractFilePath(Application.ExeName) + 'Anexos\Despesas\' + qColaboradorIDCRMCOLABORADOR.AsString + '_DESPESAS.PDF');
      pprDespesas.TextFileName := ExtractFilePath(Application.ExeName) + 'Anexos\Despesas\' + qColaboradorIDCRMCOLABORADOR.AsString + '_DESPESAS.PDF';

      try
        pprDespesas.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;

      if FileExists(ExtractFilePath(Application.ExeName) + 'Anexos\Despesas\' + qColaboradorIDCRMCOLABORADOR.AsString + '_DESPESAS.PDF') then
        dmSMTP.MandaEmailDespesas(qColaboradorIDCRMCOLABORADOR.Value, ExtractFilePath(Application.ExeName) + 'Anexos\Despesas\' + qColaboradorIDCRMCOLABORADOR.AsString + '_DESPESAS.PDF')
      else
        memDetalhes.Lines.Add('Relatório de Reembolso não enviado ao Colaborador ' + IntToStr(qColaboradorIDCRMCOLABORADOR.Value) + ' - ' + qColaboradorNOMECOLABORADOR.Value + '  [ Problema - Erro na Geração do Anexo ]');
    end;

    pprDespesas.ArchiveFileName := '';
    pprDespesas.DeviceType := 'Screen';
    pprDespesas.ShowPrintDialog := True;
    pprDespesas.ShowCancelDialog := True;

    qRelDespesas.Filtered := False;
  end;
end;

procedure TfRelatorioDespesas.btCancelarClick(Sender: TObject);
begin
  CancelaEnvio := True;
end;

procedure TfRelatorioDespesas.btRelatorioSinteticoClick(Sender: TObject);
begin
  with dmRelatorioDespesas do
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

    qRelDespesasSintetico.Close;
    qRelDespesasSintetico.SQL.Clear;
    qRelDespesasSintetico.SQL.Add(sqlRelatorioSintetico);

    if lcbFilial.Text <> '' then
      qRelDespesasSintetico.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial.KeyValue + ')');

    qRelDespesasSintetico.SQL.Add(' GROUP BY A.CODCOLIGADA, A.IDCRMCOLABORADOR ' +
                                  ' ORDER BY 6, 3 ');

    qRelDespesasSintetico.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qRelDespesasSintetico.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelDespesasSintetico.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelDespesasSintetico.Open;

    if qRelDespesasSintetico.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        pprDespesasSintetico.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

procedure TfRelatorioDespesas.lcbFilialChange(Sender: TObject);
begin
  btPesquisarClick(Nil);
end;

procedure TfRelatorioDespesas.btRelatorioAnaliseClick(Sender: TObject);
var sqlAux : String;
begin
  with dmRelatorioDespesas do
  begin
    sqlAux := sqlRelatorioAnalise;

    sqlAux := StringReplace(sqlAux, ':CODCOLIGADA', IntToStr(fMain.Empresa), [rfReplaceAll]);

    sqlAux := StringReplace(sqlAux, ':DATAINICIAL', QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)), [rfReplaceAll]);
    sqlAux := StringReplace(sqlAux, ':DATAFINAL', QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)), [rfReplaceAll]);

    if IdCliente <> -1 then
      sqlAux := StringReplace(sqlAux, ':IDCRMCLIENTE', ' = ' + IntToStr(IdCliente), [rfReplaceAll])
    else
      sqlAux := StringReplace(sqlAux, ':IDCRMCLIENTE', ' <> 0 ', [rfReplaceAll]);

    qDespesasRat.Close;
    qDespesasRat.SQL.Clear;
    qDespesasRat.SQL.Add(sqlAux);
    qDespesasRat.Open;

    Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    if qDespesasRat.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        pprDespesasRat.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

procedure TfRelatorioDespesas.btRelatorioGeralClick(Sender: TObject);
var Aux_SQL: String;
begin
  with dmRelatorioDespesas do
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

    with DM do
    begin
      Aux_SQL := sqlRelatorioConsolidado;
      PeriodoRelatorio := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

      qRelDespesaGeral.Close;
      qRelDespesaGeral.SQL.Clear;

      if lcbFilial.Text <> '' then
      begin
        Aux_SQL := StringReplace(Aux_SQL, '--FILTROFILIAL1', ' AND C.IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue), [rfReplaceAll, rfIgnoreCase]);
        Aux_SQL := StringReplace(Aux_SQL, '--FILTROFILIAL2', ' AND D.IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue), [rfReplaceAll, rfIgnoreCase]);
      end
      else
      begin
        Aux_SQL := StringReplace(Aux_SQL, '--FILTROFILIAL1', '', [rfReplaceAll, rfIgnoreCase]);
        Aux_SQL := StringReplace(Aux_SQL, '--FILTROFILIAL2', '', [rfReplaceAll, rfIgnoreCase]);
      end;

      qRelDespesaGeral.SQL.Add(Aux_SQL);
      qRelDespesaGeral.ParamByName('DATAINICIAL').Value := dtInicio.Date;
      qRelDespesaGeral.ParamByName('DATAFINAL').Value := dtFim.Date;
      qRelDespesaGeral.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qRelDespesaGeral.Open;

      if qRelDespesaGeral.IsEmpty then
      begin
        Application.MessageBox('Não existe dados para' + #13 +
                               'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
        Abort;
      end
      else
        try
          pprDespesasGeral.Print;
        except on e: exception do
          Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
        end;
    end;
  end;
end;

end.
