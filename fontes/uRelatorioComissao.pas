unit uRelatorioComissao;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, StdCtrls, ExtCtrls,
  JvExControls, JvDBLookup, AdvGlowButton, Mask, JvExMask, JvToolEdit,
  AdvToolBar, JvExExtCtrls, JvNetscapeSplitter, ImgList, Menus, ComCtrls,
  JvExtComponent, JvCaptionPanel;

type
  TfRelatorioComissao = class(TForm)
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
    Panel5: TPanel;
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
    Shape4: TShape;
    Label10: TLabel;
    lbTabela: TLabel;
    Shape9: TShape;
    Label21: TLabel;
    lbValorComissao: TLabel;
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
    Shape5: TShape;
    Label8: TLabel;
    lbFaixa: TLabel;
    lbTipoLote: TLabel;
    lcbLote: TJvDBLookupCombo;
    btInvalidaLote: TAdvGlowButton;
    btRelatorioSintetico: TAdvGlowButton;
    Label11: TLabel;
    lcbFilial: TJvDBLookupCombo;
    Label12: TLabel;
    cbTipoComissao: TComboBox;
    btPesquisar: TAdvGlowButton;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    dbComissao: TJvDBGrid;
    TabSheet2: TTabSheet;
    dbComissaoAgregado: TJvDBGrid;
    Panel1: TPanel;
    lbTotalItem: TLabel;
    btComissoes: TAdvGlowButton;
    btGerarComissao: TAdvGlowButton;
    N1: TMenuItem;
    GerarComisso1: TMenuItem;
    btRelatorioGeral: TAdvGlowButton;
    procedure btPesquisarClick(Sender: TObject);
    procedure CarregaColaborador;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure CarregaRatsComissao;
    procedure CarregaRatsComissaoAgregados;
    procedure btRelatorioClick(Sender: TObject);
    procedure ContabilizaComissao;
    procedure btPesquisaClienteClick(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btEnviaEmailSupervisorClick(Sender: TObject);
    procedure EnviaEmailTodos;
    procedure EnviarEmailSupervisor1Click(Sender: TObject);
    procedure EnviaEmailSelecionado;
    procedure btCancelarClick(Sender: TObject);
    procedure BuscaTabelaComissao;
    procedure btEnviaEmailColaboradorClick(Sender: TObject);
    procedure EnviarEmailColaborador1Click(Sender: TObject);
    procedure PreparaEnvioTodos;
    procedure PreparaEnvioSelecionado;
    procedure GeraLoteComissao;
    procedure btInvalidaLoteClick(Sender: TObject);
    procedure lcbLoteChange(Sender: TObject);
    procedure lbTipoLoteDblClick(Sender: TObject);
    procedure btRelatorioSinteticoClick(Sender: TObject);
    procedure dtInicioChange(Sender: TObject);
    procedure dtFimChange(Sender: TObject);
    procedure dbComissaoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure lcbFilialChange(Sender: TObject);
    procedure dbComissaoAgregadoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure btComissoesClick(Sender: TObject);
    procedure btGerarComissaoClick(Sender: TObject);
    procedure GerarComisso1Click(Sender: TObject);
    procedure btRelatorioGeralClick(Sender: TObject);
  private
    { Private declarations }
    CancelaEnvio, Supervisor, MudouData, MostraMsg : Boolean;
    QtdHoras, QtdHorasAgregado : Real;
  public
    { Public declarations }
    IdCliente : Integer;
  end;

var
  fRelatorioComissao: TfRelatorioComissao;

implementation

uses udmRelatorioComissao, uMain, uFuncCustom, DB, uPesquisaDinamica,
  udmSMTP, uRelatorioDespesas, uRelatorioRepasse, uVisaoRat,
  uVisaoComissao, uDM;

{$R *.dfm}

procedure TfRelatorioComissao.btPesquisarClick(Sender: TObject);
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

  CarregaRatsComissao;

  ContabilizaComissao;

  MudouData := False;
end;

procedure TfRelatorioComissao.CarregaColaborador;
begin
  with dmRelatorioComissao do
  begin
    qColaborador.Close;
    qColaborador.SQL.Clear;
    qColaborador.SQL.Add(sqlPadraoColaborador);

    if (IdCliente <> -1) and (lcbLote.Text = '') then
      qColaborador.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if lcbFilial.Text <> '' then
      qColaborador.SQL.Add(' AND B.IDCRMFILIAL = ' + lcbFilial.KeyValue);

    if (lcbColaborador.Text <> '') and (lcbLote.Text = '') then
      qColaborador.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

    if lcbLote.Text <> '' then
      qColaborador.SQL.Add(' AND A.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMRAT WHERE IDCRMLOTECOMISSAO = ' + IntToStr(lcbLote.KeyValue) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ')')
    else
    begin
      qColaborador.SQL.Add(' AND A.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMRAT WHERE IDCRMLOTECOMISSAO IS NULL AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                           ' AND DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)) + ')');
      qColaborador.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));
    end;

    if cbTipoComissao.ItemIndex = 0 then
      qColaborador.SQL.Add(' AND B.TIPOCOMISSIONAMENTO = ' + QuotedStr('MENSAL'))
    else
      qColaborador.SQL.Add(' AND B.TIPOCOMISSIONAMENTO = ' + QuotedStr('QUINZENAL'));

    qColaborador.SQL.Add(' GROUP BY A.IDCRMCOLABORADOR ' +
                         ' ORDER BY 2 ');

//    qColaborador.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qColaborador.ParamByName('DATAFINAL').Value := dtFim.Date;
    qColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qColaborador.Open;
  end;
end;

procedure TfRelatorioComissao.FormCreate(Sender: TObject);
begin
  MostraMsg := True;

  TabSheet2.TabVisible := False;
  IdCliente := -1;
  CancelaEnvio := False;
  MudouData := False;

  Application.CreateForm(TdmRelatorioComissao, dmRelatorioComissao);
  Application.CreateForm(TdmSMTP, dmSMTP);

  if (UsuarioAlteraRatdeOutros = 'N') then
  begin
    lcbColaborador.KeyValue := RetornaColaboradorUsuario;
    lcbColaborador.ReadOnly := True;

    lcbFilial.Enabled := False;
    lcbFilial.Color := clBtnFace;
    lcbLote.Enabled := False;
    lcbLote.Color := clBtnFace;
    btInvalidaLote.Enabled := False;
    btRelatorioSintetico.Enabled := False;
    btGerarComissao.Enabled := False;
    btEnviaEmailSupervisor.Enabled := False;
    btEnviaEmailColaborador.Enabled := False;
    btComissoes.Enabled := False;
    btRelatorioGeral.Enabled := False;

    EnviarEmailSupervisor1.Enabled := False;
    EnviarEmailColaborador1.Enabled := False;
    GerarComisso1.Enabled := False;

    Shape4.Visible := False;
    lbTabela.Visible := False;
    Label10.Visible := False;
  end
  else
  begin
    lcbColaborador.ReadOnly := False;

    lcbFilial.Enabled := True;
    lcbFilial.Color := clWindow;
    lcbLote.Enabled := True;
    lcbLote.Color := clWindow;
    btInvalidaLote.Enabled := True;
    btRelatorioSintetico.Enabled := True;
//    btGerarComissao.Enabled := True;
    btEnviaEmailSupervisor.Enabled := True;
    btEnviaEmailColaborador.Enabled := True;
    btComissoes.Enabled := True;
    btRelatorioGeral.Enabled := True;

    EnviarEmailSupervisor1.Enabled := True;
    EnviarEmailColaborador1.Enabled := True;
    GerarComisso1.Enabled := True;

    Shape4.Visible := True;
    lbTabela.Visible := True;
    Label10.Visible := True;
  end;
end;

procedure TfRelatorioComissao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (dmSMTP <> Nil) and (dmSMTP.ServidorConectado) then
    dmSMTP.DesconectaSMTP;

  fMain.DeletaMenu( fRelatorioComissao );
  FreeAndNil(dmRelatorioComissao);

  if (fRelatorioDespesas = Nil) and (fRelatorioRepasse = Nil) and (fVisaoRat = Nil) and (dmSMTP <> Nil) then
    FreeAndNil(dmSMTP);

  fRelatorioComissao := Nil;
  Action := caFree;
end;

procedure TfRelatorioComissao.FormShow(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Ajustatela( fRelatorioComissao );

  RetornaVigenciaMeta(Inicio, Fim, Date);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;
end;

procedure TfRelatorioComissao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     btPesquisarClick( sender );
end;

procedure TfRelatorioComissao.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfRelatorioComissao.CarregaRatsComissao;
begin
  with dmRelatorioComissao do
  begin
    qComissao.Close;
    qComissao.SQL.Clear;
    qComissao.SQL.Add(sqlPadrao);

    if (IdCliente <> -1) and (lcbLote.Text = '') then
      qComissao.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if (lcbColaborador.Text <> '') and (lcbLote.Text = '') then
      qComissao.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

//    if lcbFilial.Text <> '' then
//      qComissao.SQL.Add(' AND A.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial.KeyValue + ')');

    if lcbFilial.Text <> '' then
      qComissao.SQL.Add(' AND ISNULL(C.IDCRMFILIAL, D.IDCRMFILIAL) IN ( ' + lcbFilial.KeyValue + ')');

    if cbTipoComissao.ItemIndex = 0 then
      qComissao.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND TIPOCOMISSIONAMENTO = ' + QuotedStr('MENSAL') + ')')
    else
      qComissao.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND TIPOCOMISSIONAMENTO = ' + QuotedStr('QUINZENAL') + ')');

    if lcbLote.Text <> '' then
    begin
      EnviarEmailColaborador1.Enabled := False;
      EnviarEmailSupervisor1.Enabled := False;
      qComissao.SQL.Add(' AND A.IDCRMLOTECOMISSAO = ' + IntToStr(lcbLote.KeyValue));
    end
    else
    begin
      if (UsuarioAlteraRatdeOutros = 'S') then
      begin
        EnviarEmailColaborador1.Enabled := True;
        EnviarEmailSupervisor1.Enabled := True;
      end;

      qComissao.SQL.Add(' AND A.IDCRMLOTECOMISSAO IS NULL ');
      qComissao.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));
    end;

//    qComissao.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qComissao.ParamByName('DATAFINAL').Value := dtFim.Date;
    qComissao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;

    qComissao.Filtered := False;
    qComissao.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
    qComissao.Filtered := True;

    qComissao.SQL.Add(' ORDER BY A.CODCOLIGADA, D.NOME, A.DATA, B.NOME, C.NOME ');

    if not qColaborador.IsEmpty then
      qComissao.Open;
  end;
end;

procedure TfRelatorioComissao.btRelatorioClick(Sender: TObject);
begin
  with dmRelatorioComissao do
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

    qRelComissao.Close;                                      
    {qRelComissao.SQL.Clear;
    qRelComissao.SQL.Add(Copy(qComissao.SQL.Text, 1, Pos('ORDER BY', qComissao.SQL.Text) - 1));
    qRelComissao.SQL.Add(' UNION ALL ');
    qRelComissao.SQL.Add(sqlPadraoAgregado);

    qRelComissao.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));

    if (lcbColaborador.Text <> '') then
      qRelComissao.SQL.Add(' AND F.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

    qRelComissao.SQL.Add(' AND A.IDCRMCOLABORADOR IN (SELECT SA.IDCRMCOLABORADORAGREGADO SA FROM CRMCOLABORADORAGREGADO SA, CRMCOLABORADOR SB WHERE SA.CODCOLIGADA = :CODCOLIGADA AND SA.CODCOLIGADA = SB.CODCOLIGADA AND SA.IDCRMCOLABORADOR = SB.IDCRMCOLABORADOR ');

    if cbTipoComissao.ItemIndex = 0 then
      qRelComissao.SQL.Add(' AND SB.TIPOCOMISSIONAMENTO = ''MENSAL'' )')
    else
      qRelComissao.SQL.Add(' AND SB.TIPOCOMISSIONAMENTO = ''QUINZENAL'' )');

    qRelComissao.SQL.Add(' ORDER BY 4, 5, 1, 9 ');

//    qRelComissao.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qRelComissao.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelComissao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    }

    if (lcbColaborador.Text <> '') then
    begin
      qRelComissao.ParamByName('IDCRMCOLABORADORINICIAL').Value := lcbColaborador.KeyValue;
      qRelComissao.ParamByName('IDCRMCOLABORADORFINAL').Value   := lcbColaborador.KeyValue;
    end
    else
    begin
       qRelComissao.ParamByName('IDCRMCOLABORADORINICIAL').Value := 0;
       qRelComissao.ParamByName('IDCRMCOLABORADORFINAL').Value   := 99999;
    end;


    if (IdCliente <> -1) and (lcbLote.Text = '') then
    begin
      //qComissao.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));
      qRelComissao.ParamByName('IDCRMCLIENTEINICIAL').Value := IdCliente;
      qRelComissao.ParamByName('IDCRMCLIENTEFINAL').Value   := IdCliente;
    end
    else
    begin
      qRelComissao.ParamByName('IDCRMCLIENTEINICIAL').Value := 0;
      qRelComissao.ParamByName('IDCRMCLIENTEFINAL').Value   := 9999999;
    end;


    if lcbFilial.Text <> '' then
    begin
      //qComissao.SQL.Add(' AND A.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial.KeyValue + ')');
      qRelComissao.ParamByName('IDCRMFILIALINICIAL').Value := lcbFilial.KeyValue;
      qRelComissao.ParamByName('IDCRMFILIALFINAL').Value   := lcbFilial.KeyValue;
    end
    else
    begin
      qRelComissao.ParamByName('IDCRMFILIALINICIAL').Value := 0;
      qRelComissao.ParamByName('IDCRMFILIALFINAL').Value   := 9999999;
    end;

    if cbTipoComissao.ItemIndex = 0 then
    begin
      //qComissao.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND TIPOCOMISSIONAMENTO = ' + QuotedStr('MENSAL') + ')')
      qRelComissao.ParamByName('TIPOCOMISSIONAMENTO').Value := 'MENSAL';
    end
    else
    begin
      //qComissao.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND TIPOCOMISSIONAMENTO = ' + QuotedStr('QUINZENAL') + ')');
      qRelComissao.ParamByName('TIPOCOMISSIONAMENTO').Value := 'QUINZENAL';
    end;


    qRelComissao.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qRelComissao.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelComissao.Open;

    if qRelComissao.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        pprComissao.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

procedure TfRelatorioComissao.ContabilizaComissao;
begin
  TabSheet2.TabVisible := ColaboradorAgregado(dmRelatorioComissao.qColaboradorIDCRMCOLABORADOR.AsInteger, -1);

  QtdHoras := 0;
  QtdHorasAgregado := 0;

  with dmRelatorioComissao do
  begin
    if not qComissao.isEmpty then
    begin
      qComissao.DisableControls;
      qComissao.First;

      while not qComissao.Eof do
      begin
        if qComissaoRATFATURA.Value <> 'N' then
          QtdHoras := QtdHoras +  qComissaoQTDHORAS.AsFloat;

        qComissao.Next;
      end;

      qComissao.First;
      qComissao.EnableControls;

      qComissaoAgregado.DisableControls;
      qComissaoAgregado.First;

      while not qComissaoAgregado.Eof do
      begin
        if qComissaoAgregadoRATFATURA.Value <> 'N' then
          QtdHorasAgregado := QtdHorasAgregado +  qComissaoAgregadoQTDHORAS.AsFloat;

        qComissaoAgregado.Next;
      end;

      qComissaoAgregado.First;
      qComissaoAgregado.EnableControls;
    end;
  end;

  lbTotalHoras.Caption := FormataHora(QtdHoras + QtdHorasAgregado);

  BuscaTabelaComissao;
end;

procedure TfRelatorioComissao.btPesquisaClienteClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Cliente', [rfReplaceAll]);
    TipoPesquisa := 'CLIENTE5';
    ShowModal;
  end;
end;

procedure TfRelatorioComissao.edtClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtCliente.Clear;
    IdCliente := -1;
  end;
end;

procedure TfRelatorioComissao.btEnviaEmailSupervisorClick(Sender: TObject);
begin
  if dmRelatorioComissao.qColaborador.IsEmpty then
    Exit;

  Supervisor := True;
  
  PreparaEnvioTodos;
end;

procedure TfRelatorioComissao.EnviaEmailTodos;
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

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Anexos\Comissao') then
    try
      CreateDir(ExtractFilePath(Application.ExeName) + 'Anexos\Comissao');
    except
      begin
        Application.MessageBox('Erro ao criar Diretório' + #13 +
                               'para armazenamento dos anexos!', 'CRMi', MB_ICONERROR);
        Exit;
      end;
    end;

  with dmRelatorioComissao do
  begin
    qComissao.DisableControls;
    qColaborador.DisableControls;
    qColaborador.First;

    pprComissao.DeviceType := 'PDF';
    pprComissao.ShowPrintDialog := False;
    pprComissao.ShowCancelDialog := False;

    pnlProgressoEnvio.Top := Round(fRelatorioComissao.Height / 2) - Round(pnlProgressoEnvio.Height / 2);
    pnlProgressoEnvio.Left := Round(fRelatorioComissao.Width / 2) - Round(pnlProgressoEnvio.Width / 2);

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

      qRelComissao.Filtered := False;
      qRelComissao.Filter := ' IDCRMCOLABORADORPAI = ' + qColaboradorIDCRMCOLABORADOR.AsString;
      qRelComissao.Filtered := True;

      if not qRelComissao.IsEmpty then
      begin
        DeleteFile(ExtractFilePath(Application.ExeName) + 'Anexos\Comissao\' + qColaboradorIDCRMCOLABORADOR.AsString + '_COMISSAO.PDF');
        pprComissao.TextFileName := ExtractFilePath(Application.ExeName) + 'Anexos\Comissao\' + qColaboradorIDCRMCOLABORADOR.AsString + '_COMISSAO.PDF';

        try
          pprComissao.Print;
        except on e: exception do
          Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
        end;

        if FileExists(ExtractFilePath(Application.ExeName) + 'Anexos\Comissao\' + qColaboradorIDCRMCOLABORADOR.AsString + '_COMISSAO.PDF') then
          dmSMTP.MandaEmailComissoes(qColaboradorIDCRMCOLABORADOR.Value, ExtractFilePath(Application.ExeName) + 'Anexos\Comissao\' + qColaboradorIDCRMCOLABORADOR.AsString + '_COMISSAO.PDF')
        else
          memDetalhes.Lines.Add('Relatório de Comissões não enviado ao Colaborador ' + IntToStr(qColaboradorIDCRMCOLABORADOR.Value) + ' - ' + qColaboradorNOMECOLABORADOR.Value + '  [ Problema - Erro na Geração do Anexo ]');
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

    pprComissao.ArchiveFileName := '';
    pprComissao.DeviceType := 'Screen';
    pprComissao.ShowPrintDialog := True;
    pprComissao.ShowCancelDialog := True;

    qRelComissao.Filtered := False;

    qColaborador.EnableControls;
    qComissao.EnableControls;
    qColaborador.First;
  end;
end;

procedure TfRelatorioComissao.EnviarEmailSupervisor1Click(Sender: TObject);
begin
  if dmRelatorioComissao.qColaborador.IsEmpty then
    Exit;

  Supervisor := True;

  PreparaEnvioSelecionado;
end;

procedure TfRelatorioComissao.EnviaEmailSelecionado;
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

  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Anexos\Comissao') then
    try
      CreateDir(ExtractFilePath(Application.ExeName) + 'Anexos\Comissao');
    except
      begin
        Application.MessageBox('Erro ao criar Diretório' + #13 +
                               'para armazenamento dos anexos!', 'CRMi', MB_ICONERROR);
        Exit;
      end;
    end;

  with dmRelatorioComissao do
  begin
    pprComissao.DeviceType := 'PDF';
    pprComissao.ShowPrintDialog := False;
    pprComissao.ShowCancelDialog := False;

    qRelComissao.Filtered := False;
    qRelComissao.Filter := ' IDCRMCOLABORADORPAI = ' + qColaboradorIDCRMCOLABORADOR.AsString;
    qRelComissao.Filtered := True;

    if not qRelComissao.IsEmpty then
    begin
      DeleteFile(ExtractFilePath(Application.ExeName) + 'Anexos\Comissao\' + qColaboradorIDCRMCOLABORADOR.AsString + '_COMISSAO.PDF');
      pprComissao.TextFileName := ExtractFilePath(Application.ExeName) + 'Anexos\Comissao\' + qColaboradorIDCRMCOLABORADOR.AsString + '_COMISSAO.PDF';

      try
        pprComissao.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;

      if FileExists(ExtractFilePath(Application.ExeName) + 'Anexos\Comissao\' + qColaboradorIDCRMCOLABORADOR.AsString + '_COMISSAO.PDF') then
        dmSMTP.MandaEmailComissoes(qColaboradorIDCRMCOLABORADOR.Value, ExtractFilePath(Application.ExeName) + 'Anexos\Comissao\' + qColaboradorIDCRMCOLABORADOR.AsString + '_COMISSAO.PDF')
      else
        memDetalhes.Lines.Add('Relatório de Comissões não enviado ao Colaborador ' + IntToStr(qColaboradorIDCRMCOLABORADOR.Value) + ' - ' + qColaboradorNOMECOLABORADOR.Value + '  [ Problema - Erro na Geração do Anexo ]');
    end;

    pprComissao.ArchiveFileName := '';
    pprComissao.DeviceType := 'Screen';
    pprComissao.ShowPrintDialog := True;
    pprComissao.ShowCancelDialog := True;

    qRelComissao.Filtered := False;
  end;
end;

procedure TfRelatorioComissao.btCancelarClick(Sender: TObject);
begin
  CancelaEnvio := True;
end;

procedure TfRelatorioComissao.BuscaTabelaComissao;
var TabelaComissao, FaixaComissao : String;
    ValorComissao : Real;
    Agregado : Boolean;
begin
  with dmRelatorioComissao do
  begin
    ValorComissao := 0;
    TabelaComissao := '';
    FaixaComissao := '';
    Agregado := False;

    qTabelaComissao.Close;
    qTabelaComissao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qTabelaComissao.ParamByName('IDCRMCOLABORADOR').Value := qColaboradorIDCRMCOLABORADOR.Value;
    qTabelaComissao.Open;

    while not qTabelaComissao.Eof do
    begin
      if (QtdHoras + QtdHorasAgregado) >= qTabelaComissaoFAIXAINICIAL.Value then
      begin
        if qTabelaComissaoFREELANCER.AsString = 'S' then
        begin
          Agregado := True;
          ValorComissao := qTabelaComissaoVALORCOMISSAO.Value * QtdHoras;
        end
        else
          ValorComissao := qTabelaComissaoVALORCOMISSAO.Value;

        TabelaComissao := qTabelaComissaoDESCRICAO.Value;
        FaixaComissao := FormataHora(qTabelaComissaoFAIXAINICIAL.Value) + ' à ' + FormataHora(qTabelaComissaoFAIXAFINAL.Value);
      end;

      qTabelaComissao.Next;
    end;

    if Agregado then
    begin
      qComissaoAgregado.First;

      while not qComissaoAgregado.Eof do
      begin
       // ValorComissao := ValorComissao + qComissaoAgregadoVALORRATCOMISSAO.Value;

        qComissaoAgregado.Next;
      end;

      qComissaoAgregado.First;
    end;

    if TabelaComissao = '' then
    begin
      lbTabela.Caption := 'Tabela Não Encontrada';
      lbValorComissao.Caption := FormatFloat('###,###,##0.00', 0);
      lbFaixa.Caption := 'Faixa Não Encontrada';
    end
    else
    begin
      lbTabela.Caption := TabelaComissao;
      lbValorComissao.Caption := FormatFloat('###,###,##0.00', ValorComissao);
      lbFaixa.Caption := FaixaComissao;
    end;
  end;
end;

procedure TfRelatorioComissao.btEnviaEmailColaboradorClick(Sender: TObject);
begin
  if MudouData then
    Application.MessageBox('Atenção, o intervalo de data foi alterado!' + #13 + 'Favor realizar a pesquisa novamente antes de prosseguir.', 'CRMi', MB_ICONWARNING)
  else
  begin
    if dmRelatorioComissao.qColaborador.IsEmpty then
      Exit;

    MostraMsg := False;
    btGerarComissaoClick(Nil);
    MostraMsg := True;

    Supervisor := False;

    PreparaEnvioTodos;
  end;
end;

procedure TfRelatorioComissao.EnviarEmailColaborador1Click(
  Sender: TObject);
begin
  if dmRelatorioComissao.qColaborador.IsEmpty then
    Exit;

  Supervisor := False;

  PreparaEnvioSelecionado;
end;

procedure TfRelatorioComissao.PreparaEnvioTodos;
begin
  if dmRelatorioComissao.qColaborador.IsEmpty then
    btPesquisarClick(Nil);

  with dmRelatorioComissao do
  begin
    Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    qRelComissao.Close;
    qRelComissao.SQL.Clear;
    qRelComissao.SQL.Add(Copy(qComissao.SQL.Text, 1, Pos('ORDER BY', qComissao.SQL.Text) - 1));
    qRelComissao.SQL.Add(' UNION ALL ');
    qRelComissao.SQL.Add(sqlPadraoAgregado);

    qRelComissao.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));

    if (lcbColaborador.Text <> '') then
      qRelComissao.SQL.Add(' AND F.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

    qRelComissao.SQL.Add(' ORDER BY 4, 5, 1, 9 ');

//    qRelComissao.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qRelComissao.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelComissao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelComissao.Open;
  end;

  if dmRelatorioComissao.qComissao.IsEmpty then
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
      GeraLoteComissao
    else if Application.MessageBox('Deseja gerar Lote dos Relatório(s) listado(s)?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      GeraLoteComissao
    else
    begin
      dmRelatorioComissao.IdLote := 0;
      dmRelatorioComissao.GerandoLote := False;
    end;
  end
  else
  begin
    if lcbLote.Text <> '' then
    begin
      dmRelatorioComissao.IdLote := lcbLote.KeyValue;
      dmRelatorioComissao.LiberandoLote := True;
    end
    else
      dmRelatorioComissao.LiberandoLote := False;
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
      memDetalhes.Lines.Add('Relatório(s) de Comissões não enviado(s)  [ Falha - Servidor SMTP não conectado ]');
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
    with dmRelatorioComissao do
    begin
      if LiberandoLote then
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add('UPDATE CRMLOTECOMISSAO SET LIBERADO = ''S'' WHERE IDCRMLOTECOMISSAO = ' + IntToStr(IdLote) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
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

procedure TfRelatorioComissao.PreparaEnvioSelecionado;
begin
  if dmRelatorioComissao.qColaborador.IsEmpty then
    Exit;

  with dmRelatorioComissao do
  begin
    Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    qRelComissao.Close;
    qRelComissao.SQL.Clear;
    qRelComissao.SQL.Add(Copy(qComissao.SQL.Text, 1, Pos('ORDER BY', qComissao.SQL.Text) - 1));
    qRelComissao.SQL.Add(' UNION ALL ');
    qRelComissao.SQL.Add(sqlPadraoAgregado);

    qRelComissao.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));

    if (lcbColaborador.Text <> '') then
      qRelComissao.SQL.Add(' AND F.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

    qRelComissao.SQL.Add(' ORDER BY 4, 5, 1, 9 ');

//    qRelComissao.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qRelComissao.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelComissao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelComissao.Open;
  end;

  if dmRelatorioComissao.qComissao.IsEmpty then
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
      GeraLoteComissao
    else if Application.MessageBox('Deseja gerar Lote dos Relatório selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      GeraLoteComissao
    else
    begin
      dmRelatorioComissao.IdLote := 0;
      dmRelatorioComissao.GerandoLote := False;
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
      memDetalhes.Lines.Add('Relatórios de Comissões não enviados  [ Falha - Servidor SMTP não conectado ]');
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

procedure TfRelatorioComissao.GeraLoteComissao;
var IdCRMLote : Integer;
begin
  with dmRelatorioComissao do
  begin
    if lcbLote.Text = '' then
    begin
      IdCRMLote := PegaProximoID('CRMLOTECOMISSAO', 'IDCRMLOTECOMISSAO');

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('INSERT INTO CRMLOTECOMISSAO(CODCOLIGADA, IDCRMLOTECOMISSAO, LIBERADO, USUARIOCRIACAO, DATACRIACAO)' +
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

procedure TfRelatorioComissao.btInvalidaLoteClick(Sender: TObject);
begin
  if lcbLote.Text = '' then
    Exit
  else if (lbTipoLote.Caption = 'Lotes Não Liberados') and (Application.MessageBox('Deseja excluir o Lote selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit
  else if (lbTipoLote.Caption = 'Lotes Liberados') and (Application.MessageBox('Deseja voltar a situação do Lote selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmRelatorioComissao do
  begin
    if lbTipoLote.Caption = 'Lotes Não Liberados' then
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMRAT SET IDCRMLOTECOMISSAO = NULL WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMLOTECOMISSAO = ' + IntToStr(lcbLote.KeyValue));
      qAux.ExecSQL;

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' DELETE FROM CRMLOTECOMISSAO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMLOTECOMISSAO = ' + IntToStr(lcbLote.KeyValue));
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
      qAux.SQL.Add(' UPDATE CRMLOTECOMISSAO SET LIBERADO = ''N'' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMLOTECOMISSAO = ' + IntToStr(lcbLote.KeyValue));
      qAux.ExecSQL;

      qLote.Close;
      qLote.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
      qLote.ParamByName('LIBERADO').AsString := 'S';
      qLote.Open;
    end;

    lcbLoteChange(Nil);
  end;
end;

procedure TfRelatorioComissao.lcbLoteChange(Sender: TObject);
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
    if (UsuarioAlteraRatdeOutros = 'S') then
    begin
      EnviarEmailColaborador1.Enabled := True;
      EnviarEmailSupervisor1.Enabled := True;
    end;

    dtInicio.Enabled := True;
    dtFim.Enabled := True;

    edtCliente.Enabled := True;

    lcbColaborador.Enabled := True;
  end;

  btPesquisarClick(Nil);
end;

procedure TfRelatorioComissao.lbTipoLoteDblClick(Sender: TObject);
begin
  if lbTipoLote.Caption = 'Lotes Não Liberados' then
  begin
    lbTipoLote.Caption := 'Lotes Liberados';

    with dmRelatorioComissao do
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

    with dmRelatorioComissao do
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

procedure TfRelatorioComissao.btRelatorioSinteticoClick(Sender: TObject);
begin
  with dmRelatorioComissao do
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

    qRelComissaoSintetico.Close;
    {
    qRelComissaoSintetico.SQL.Clear;
    qRelComissaoSintetico.SQL.Add(sqlRelatorioSintetico);

    if lcbFilial.Text <> '' then
      qRelComissaoSintetico.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial.KeyValue + ')');

    if cbTipoComissao.ItemIndex = 0 then
      qRelComissaoSintetico.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND TIPOCOMISSIONAMENTO = ' + QuotedStr('MENSAL') + ')')
    else
      qRelComissaoSintetico.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND TIPOCOMISSIONAMENTO = ' + QuotedStr('QUINZENAL') + ')');

    qRelComissaoSintetico.SQL.Add(' GROUP BY A.CODCOLIGADA, A.IDCRMCOLABORADOR ' +
                                  ' ORDER BY 4 ');

    qRelComissaoSintetico.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qRelComissaoSintetico.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelComissaoSintetico.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    }




    if (lcbColaborador.Text <> '') then
    begin
      qRelComissaoSintetico.ParamByName('IDCRMCOLABORADORINICIAL').Value := lcbColaborador.KeyValue;
      qRelComissaoSintetico.ParamByName('IDCRMCOLABORADORFINAL').Value   := lcbColaborador.KeyValue;
    end
    else
    begin
       qRelComissaoSintetico.ParamByName('IDCRMCOLABORADORINICIAL').Value := 0;
       qRelComissaoSintetico.ParamByName('IDCRMCOLABORADORFINAL').Value   := 99999;
    end;


    if (IdCliente <> -1) and (lcbLote.Text = '') then
    begin
      //qComissao.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));
      qRelComissaoSintetico.ParamByName('IDCRMCLIENTEINICIAL').Value := IdCliente;
      qRelComissaoSintetico.ParamByName('IDCRMCLIENTEFINAL').Value   := IdCliente;
    end
    else
    begin
      qRelComissaoSintetico.ParamByName('IDCRMCLIENTEINICIAL').Value := 0;
      qRelComissaoSintetico.ParamByName('IDCRMCLIENTEFINAL').Value   := 9999999;
    end;


    if lcbFilial.Text <> '' then
    begin
      //qComissao.SQL.Add(' AND A.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial.KeyValue + ')');
      qRelComissaoSintetico.ParamByName('IDCRMFILIALINICIAL').Value := lcbFilial.KeyValue;
      qRelComissaoSintetico.ParamByName('IDCRMFILIALFINAL').Value   := lcbFilial.KeyValue;
    end
    else
    begin
      qRelComissaoSintetico.ParamByName('IDCRMFILIALINICIAL').Value := 0;
      qRelComissaoSintetico.ParamByName('IDCRMFILIALFINAL').Value   := 9999999;
    end;

    if cbTipoComissao.ItemIndex = 0 then
    begin
      //qComissao.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND TIPOCOMISSIONAMENTO = ' + QuotedStr('MENSAL') + ')')
      qRelComissaoSintetico.ParamByName('TIPOCOMISSIONAMENTO').Value := 'MENSAL';
    end
    else
    begin
      //qComissao.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND TIPOCOMISSIONAMENTO = ' + QuotedStr('QUINZENAL') + ')');
      qRelComissaoSintetico.ParamByName('TIPOCOMISSIONAMENTO').Value := 'QUINZENAL';
    end;


    qRelComissaoSintetico.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qRelComissaoSintetico.ParamByName('DATAFINAL').Value := dtFim.Date;

    qRelComissaoSintetico.Open;

    if qRelComissaoSintetico.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        pprComissaoSintetico.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

procedure TfRelatorioComissao.dtInicioChange(Sender: TObject);
begin
  MudouData := True;
end;

procedure TfRelatorioComissao.dtFimChange(Sender: TObject);
begin
  MudouData := True;
end;

procedure TfRelatorioComissao.dbComissaoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if (dmRelatorioComissao.qComissaoRATFATURA.Value = 'N') then
  begin
    dbComissao.Canvas.Brush.Color := $004A4AFF;
    dbComissao.Canvas.Font.Color := clBlack;

    dbComissao.DefaultDrawDataCell(Rect, dbComissao.columns[datacol].field, State);
  end;
end;

procedure TfRelatorioComissao.lcbFilialChange(Sender: TObject);
begin
  btPesquisarClick(Nil);
end;

procedure TfRelatorioComissao.CarregaRatsComissaoAgregados;
begin
  with dmRelatorioComissao do
  begin
    qComissaoAgregado.Close;
    qComissaoAgregado.SQL.Clear;
    qComissaoAgregado.SQL.Add(sqlPadraoAgregado);

    if (IdCliente <> -1) and (lcbLote.Text = '') then
      qComissaoAgregado.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

//    if lcbFilial.Text <> '' then
//      qComissaoAgregado.SQL.Add(' AND A.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial.KeyValue + ')');

    if lcbFilial.Text <> '' then
      qComissaoAgregado.SQL.Add(' AND COALESCE(C.IDCRMFILIAL, D.IDCRMFILIAL) IN ( ' + lcbFilial.KeyValue + ')');

    qComissaoAgregado.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADORAGREGADO FROM CRMCOLABORADORAGREGADO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCOLABORADOR = ' + IntToStr(qColaboradorIDCRMCOLABORADOR.AsInteger) + ')');

    qComissaoAgregado.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));
    qComissaoAgregado.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qComissaoAgregado.SQL.Add(' ORDER BY A.CODCOLIGADA, D.NOME, A.DATA, B.NOME, C.NOME ');
    qComissaoAgregado.Open;
  end;
end;

procedure TfRelatorioComissao.dbComissaoAgregadoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if (dmRelatorioComissao.qComissaoAgregadoRATFATURA.Value = 'N') then
  begin
    dbComissaoAgregado.Canvas.Brush.Color := $004A4AFF;
    dbComissaoAgregado.Canvas.Font.Color := clBlack;

    dbComissaoAgregado.DefaultDrawDataCell(Rect, dbComissaoAgregado.columns[datacol].field, State);
  end;
end;

procedure TfRelatorioComissao.btComissoesClick(Sender: TObject);
begin
  Application.CreateForm(tfVisaoComissao, fVisaoComissao);
  fVisaoComissao.var_Mes := FormatDateTime('MM', dtInicio.Date);
  fVisaoComissao.var_Ano := FormatDateTime('YYYY', dtInicio.Date);
  fVisaoComissao.ShowModal;
end;

procedure TfRelatorioComissao.btGerarComissaoClick(Sender: TObject);
begin
  if Application.MessageBox('Deseja gerar o comissionamento' + #13 +
                            'para o(s) colaborador(es) listado(s)?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit;

  with dmRelatorioComissao do
  begin
    qColaborador.DisableControls;
    qColaborador.First;

    while not qColaborador.Eof do
    begin
      QtdHoras := 0;

      qComissao.Filtered := False;
      qComissao.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
      qComissao.Filtered := True;

      CarregaRatsComissaoAgregados;

      if not qComissao.isEmpty then
      begin
        qComissao.DisableControls;
        qComissao.First;

        while not qComissao.Eof do
        begin
          if qComissaoRATFATURA.Value <> 'N' then
            QtdHoras := QtdHoras +  qComissaoQTDHORAS.AsFloat;

          qComissao.Next;
        end;

        qComissao.First;
        qComissao.EnableControls;

        qComissaoAgregado.DisableControls;
        qComissaoAgregado.First;

        while not qComissaoAgregado.Eof do
        begin
          if qComissaoAgregadoRATFATURA.Value <> 'N' then
            QtdHoras := QtdHoras +  qComissaoAgregadoQTDHORAS.AsFloat;

          qComissaoAgregado.Next;
        end;

        qComissaoAgregado.First;
        qComissaoAgregado.EnableControls;
      end;

      GeraComissaoColaborador(QtdHoras);

      qColaborador.Next;
    end;

    qColaborador.EnableControls;
    qColaborador.First;
  end;

  if MostraMsg then
    Application.MessageBox('Processo de geração finalizado!', 'CRMi', MB_ICONINFORMATION);
end;

procedure TfRelatorioComissao.GerarComisso1Click(Sender: TObject);
begin
  if Application.MessageBox('Deseja gerar o comissionamento' + #13 +
                            'para o colaborador selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit;

  with dmRelatorioComissao do
  begin
    QtdHoras := 0;

    qComissao.Filtered := False;
    qComissao.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
    qComissao.Filtered := True;

    CarregaRatsComissaoAgregados;

    if not qComissao.isEmpty then
    begin
      qComissao.DisableControls;
      qComissao.First;

      while not qComissao.Eof do
      begin
        if qComissaoRATFATURA.Value <> 'N' then
          QtdHoras := QtdHoras +  qComissaoQTDHORAS.AsFloat;

        qComissao.Next;
      end;

      qComissao.First;
      qComissao.EnableControls;

      qComissaoAgregado.DisableControls;
      qComissaoAgregado.First;

      while not qComissaoAgregado.Eof do
      begin
        if qComissaoAgregadoRATFATURA.Value <> 'N' then
          QtdHoras := QtdHoras +  qComissaoAgregadoQTDHORAS.AsFloat;

        qComissaoAgregado.Next;
      end;

      qComissaoAgregado.First;
      qComissaoAgregado.EnableControls;

      GeraComissaoColaborador(QtdHoras);
    end;
  end;

  Application.MessageBox('Processo de geração finalizado!', 'CRMi', MB_ICONINFORMATION);
end;

procedure TfRelatorioComissao.btRelatorioGeralClick(Sender: TObject);
var Aux_SQL: String;
begin
  with dmRelatorioComissao do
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
