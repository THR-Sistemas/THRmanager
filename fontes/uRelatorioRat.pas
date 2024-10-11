unit uRelatorioRat;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, StdCtrls, ExtCtrls,
  JvExControls, JvDBLookup, AdvGlowButton, Mask, JvExMask, JvToolEdit,
  AdvToolBar, JvExExtCtrls, JvNetscapeSplitter, ImgList, Menus, ComCtrls,
  JvExtComponent, JvCaptionPanel;

type
  TfRelatorioRat = class(TForm)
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
    dbRat: TJvDBGrid;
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
    lbQtdHoras: TLabel;
    ImageList1: TImageList;
    Shape4: TShape;
    Image1: TImage;
    Image2: TImage;
    Label4: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    lcbFilial: TJvDBLookupCombo;
    btPesquisar: TAdvGlowButton;
    Label11: TLabel;
    cbHorasClientes: TComboBox;
    Shape5: TShape;
    Label12: TLabel;
    lbQtdHorasTotal: TLabel;
    Label13: TLabel;
    cbTipoRelatorio: TComboBox;
    Label14: TLabel;
    cbOrdenacao: TComboBox;
    Label15: TLabel;
    edtProjeto: TEdit;
    btnProjeto: TAdvGlowButton;
    AdvGlowButton1: TAdvGlowButton;
    procedure btPesquisarClick(Sender: TObject);
    procedure CarregaColaborador;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure CarregaRat;
    procedure btRelatorioClick(Sender: TObject);
    procedure ContabilizaRat;
    procedure btPesquisaClienteClick(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lcbColaboradorChange(Sender: TObject);
    procedure dbRatDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure lcbFilialChange(Sender: TObject);
    procedure btnProjetoClick(Sender: TObject);
    procedure edtProjetoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure AdvGlowButton1Click(Sender: TObject);
  private
    { Private declarations }
    CancelaEnvio : Boolean;
  public
    { Public declarations }
    IdCliente, IdProjeto : Integer;
  end;

var
  fRelatorioRat: TfRelatorioRat;

implementation

uses udmRelatorioRat, uMain, uFuncCustom, DB, uPesquisaDinamica;

{$R *.dfm}

procedure TfRelatorioRat.btPesquisarClick(Sender: TObject);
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

  CarregaRat;

  ContabilizaRat;
end;

procedure TfRelatorioRat.CarregaColaborador;
begin
  with dmRelatorioRat do
  begin
    qColaborador.Close;
    qColaborador.SQL.Clear;
    qColaborador.SQL.Add(sqlPadraoColaborador);

    if IdCliente <> -1 then
      qColaborador.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if IdProjeto <> -1 then
      qColaborador.SQL.Add(' AND A.IDCRMPROJETO = ' + IntToStr(IdProjeto));

    if lcbColaborador.Text <> '' then
      qColaborador.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

    if lcbFilial.Text <> '' then
      qColaborador.SQL.Add(' AND B.IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue));

    if cbHorasClientes.ItemIndex = 1 then
      qColaborador.SQL.Add(' AND A.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMRAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)) +
                           ' AND IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                           ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' ))')
    else if cbHorasClientes.ItemIndex = 2 then
      qColaborador.SQL.Add(' AND A.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMRAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)) +
                           ' AND IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                           ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' ))');

    qColaborador.SQL.Add(' GROUP BY A.IDCRMCOLABORADOR ' +
                         ' ORDER BY 2 ');

    qColaborador.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qColaborador.ParamByName('DATAFINAL').Value := dtFim.Date;
    qColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qColaborador.Open;
  end;
end;

procedure TfRelatorioRat.FormCreate(Sender: TObject);
begin
  IdCliente := -1;
  IdProjeto := -1;
  
  CancelaEnvio := False;

  Application.CreateForm(TdmRelatorioRat, dmRelatorioRat);

  if (UsuarioAlteraRatdeOutros = 'N') then
  begin
    cbHorasClientes.ItemIndex := 0;
    cbHorasClientes.Enabled := False;
    cbHorasClientes.Color := clBtnFace;

    lcbFilial.Enabled := False;
    lcbFilial.Color := clBtnFace;

    lcbColaborador.KeyValue := RetornaColaboradorUsuario;
    lcbColaborador.ReadOnly := True;
  end
  else
  begin
    cbHorasClientes.ItemIndex := 0;
    cbHorasClientes.Enabled := True;
    cbHorasClientes.Color := clWindow;

    lcbFilial.Enabled := True;
    lcbFilial.Color := clWindow;

    lcbColaborador.ReadOnly := False;
  end;
end;

procedure TfRelatorioRat.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fRelatorioRat );
  FreeAndNil(dmRelatorioRat);

  fRelatorioRat := Nil;
  Action := caFree;
end;

procedure TfRelatorioRat.FormShow(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Ajustatela( fRelatorioRat );

  RetornaVigenciaMeta(Inicio, Fim, Date);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;
end;

procedure TfRelatorioRat.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     btPesquisarClick( sender );
end;

procedure TfRelatorioRat.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then
    Self.Close;
end;

procedure TfRelatorioRat.CarregaRat;
begin
  with dmRelatorioRat do
  begin
    qRat.Close;
    qRat.SQL.Clear;
    qRat.SQL.Add(sqlPadrao);

    if IdCliente <> -1 then
      qRat.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if IdProjeto <> -1 then
      qRat.SQL.Add(' AND A.IDCRMPROJETO = ' + IntToStr(IdProjeto));

    if lcbColaborador.Text <> '' then
      qRat.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

    if cbHorasClientes.ItemIndex = 1 then
      qRat.SQL.Add(' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )')
    else if cbHorasClientes.ItemIndex = 2 then
      qRat.SQL.Add(' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )');

    qRat.ParamByName('DATAINICIAL').Value := dtInicio.Date;
    qRat.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRat.ParamByName('CODCOLIGADA').Value := fMain.Empresa;

    qRat.Filtered := False;
    qRat.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
    qRat.Filtered := True;

    qRat.SQL.Add(' ORDER BY A.CODCOLIGADA, D.NOME, A.DATA, B.NOME, C.NOME ');

    if not qColaborador.IsEmpty then
      qRat.Open;

    { Totalizando as Horas Totais }
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT SUM(QTDHORAS) QTDHORAS FROM CRMRAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 '   AND DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

    if IdCliente <> -1 then
      qAux.SQL.Add(' AND IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if IdProjeto <> -1 then
      qAux.SQL.Add(' AND IDCRMPROJETO = ' + IntToStr(IdProjeto));

    if lcbColaborador.Text <> '' then
      qAux.SQL.Add(' AND IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

    if lcbFilial.Text <> '' then
      qAux.SQL.Add(' AND IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue) + ')');

    if cbHorasClientes.ItemIndex = 1 then
      qAux.SQL.Add(' AND IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )')
    else if cbHorasClientes.ItemIndex = 2 then
      qAux.SQL.Add(' AND IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )');

    qAux.Open;

    lbQtdHorasTotal.Caption := FormataHora(qAux.FieldByName('QTDHORAS').AsFloat);  
  end;
end;

procedure TfRelatorioRat.btRelatorioClick(Sender: TObject);
var FiltroAux, sqlHoraColaboradorAux, sqlHoraClienteAux : String;
begin
  with dmRelatorioRat do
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

    if edtCliente.Text <> '' then
      Cliente := edtCliente.Text
    else
      Cliente := 'Todos';
      
    if cbTipoRelatorio.ItemIndex = 0 then
    begin
      qRelRat.Close;
      qRelRat.SQL.Clear;
      qRelRat.SQL.Add(qRat.SQL.Text);
      qRelRat.ParamByName('DATAINICIAL').Value := dtInicio.Date;
      qRelRat.ParamByName('DATAFINAL').Value := dtFim.Date;
      qRelRat.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qRelRat.Open;

      if qRelRat.IsEmpty then
      begin
        Application.MessageBox('Não existe dados para' + #13 +
                               'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
        Abort;
      end
      else
        try
          pprRat.Print;
        except on e: exception do
          Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
        end;
    end
    else if cbTipoRelatorio.ItemIndex = 1 then
    begin
      qRelRat2.Close;
      qRelRat2.SQL.Clear;
      qRelRat2.SQL.Add(sqlPadraoPeriodo);

      if IdCliente <> -1 then
        qRelRat2.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

      if IdProjeto <> -1 then
        qRelRat2.SQL.Add(' AND A.IDCRMPROJETO = ' + IntToStr(IdProjeto));

      if lcbColaborador.Text <> '' then
        qRelRat2.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue));

      if lcbFilial.Text <> '' then
        qRelRat2.SQL.Add(' AND A.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue) + ')');

      if cbHorasClientes.ItemIndex = 1 then
        qRelRat2.SQL.Add(' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )')
      else if cbHorasClientes.ItemIndex = 2 then
        qRelRat2.SQL.Add(' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )');

      qRelRat2.SQL.Add(' ORDER BY ANO, MES, E.NOME, A.DATA, A.IDCRMCOLABORADOR ');
      qRelRat2.ParamByName('DATAINICIAL').Value := dtInicio.Date;
      qRelRat2.ParamByName('DATAFINAL').Value := dtFim.Date;
      qRelRat2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qRelRat2.Open;

      if qRelRat2.IsEmpty then
      begin
        Application.MessageBox('Não existe dados para' + #13 +
                               'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
        Abort;
      end
      else
        try
          pprRat2.Print;
        except on e: exception do
          Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
        end;
    end
    else if cbTipoRelatorio.ItemIndex = 2 then
    begin
      sqlHoraColaboradorAux := sqlHoraColaborador;

      { FILTRO SUB - SQL 1 e 2}
      FiltroAux  := ' AND SA.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date));

      if IdCliente <> -1 then
        FiltroAux := FiltroAux + ' AND SA.IDCRMCLIENTE = ' + IntToStr(IdCliente);

      if IdProjeto <> -1 then
        FiltroAux := FiltroAux + ' AND SA.IDCRMPROJETO = ' + IntToStr(IdProjeto);

      if lcbColaborador.Text <> '' then
        FiltroAux := FiltroAux + ' AND SA.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue);

      if lcbFilial.Text <> '' then
        FiltroAux := FiltroAux + ' AND SA.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue) + ')';

      if cbHorasClientes.ItemIndex = 1 then
        FiltroAux := FiltroAux + ' AND SA.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )'
      else if cbHorasClientes.ItemIndex = 2 then
        FiltroAux := FiltroAux + ' AND SA.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )';

      sqlHoraColaboradorAux := StringReplace(sqlHoraColaboradorAux, '#FILTROS1#', FiltroAux, [rfReplaceAll]);
      sqlHoraColaboradorAux := StringReplace(sqlHoraColaboradorAux, '#FILTROS2#', FiltroAux, [rfReplaceAll]);

      { FILTRO SQL NORMAL }
      FiltroAux  := ' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date));

      if IdCliente <> -1 then
        FiltroAux := FiltroAux + ' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente);

      if IdProjeto <> -1 then
        FiltroAux := FiltroAux + ' AND A.IDCRMPROJETO = ' + IntToStr(IdProjeto);

      if lcbColaborador.Text <> '' then
        FiltroAux := FiltroAux + ' AND A.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue);

      if lcbFilial.Text <> '' then
        FiltroAux := FiltroAux + ' AND A.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue) + ')';

      if cbHorasClientes.ItemIndex = 1 then
        FiltroAux := FiltroAux + ' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )'
      else if cbHorasClientes.ItemIndex = 2 then
        FiltroAux := FiltroAux + ' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )';

      sqlHoraColaboradorAux := StringReplace(sqlHoraColaboradorAux, '#FILTRO#', FiltroAux, [rfReplaceAll]);

      if cbOrdenacao.ItemIndex = 0 then
        sqlHoraColaboradorAux := sqlHoraColaboradorAux + ' ORDER BY A.CODCOLIGADA ASC, NOMEFILIAL ASC, NOMECOLABORADOR ASC'
      else
        sqlHoraColaboradorAux := sqlHoraColaboradorAux + ' ORDER BY A.CODCOLIGADA ASC, NOMEFILIAL ASC, QTDHORASTOTAL DESC ';

      qHoraColaborador.Close;
      qHoraColaborador.SQL.Clear;
      qHoraColaborador.SQL.Add(sqlHoraColaboradorAux);
      qHoraColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qHoraColaborador.Open;

      if qHoraColaborador.IsEmpty then
      begin
        Application.MessageBox('Não existe dados para' + #13 +
                               'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
        Abort;
      end
      else
        try
          pprHoraColaborador.Print;
        except on e: exception do
          Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
        end;
    end
    else if cbTipoRelatorio.ItemIndex = 3 then
    begin
      sqlHoraClienteAux := sqlHoraCliente;

      { FILTRO SUB - SQL 1 e 2}
      FiltroAux  := ' AND SA.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date));

      if IdCliente <> -1 then
        FiltroAux := FiltroAux + ' AND SA.IDCRMCLIENTE = ' + IntToStr(IdCliente);

      if IdProjeto <> -1 then
        FiltroAux := FiltroAux + ' AND SA.IDCRMPROJETO = ' + IntToStr(IdProjeto);

      if lcbColaborador.Text <> '' then
        FiltroAux := FiltroAux + ' AND SA.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue);

      if lcbFilial.Text <> '' then
        FiltroAux := FiltroAux + ' AND SA.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue) + ')';

      if cbHorasClientes.ItemIndex = 1 then
        FiltroAux := FiltroAux + ' AND SA.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )'
      else if cbHorasClientes.ItemIndex = 2 then
        FiltroAux := FiltroAux + ' AND SA.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )';

      sqlHoraClienteAux := StringReplace(sqlHoraClienteAux, '#FILTROS1#', FiltroAux, [rfReplaceAll]);
      sqlHoraClienteAux := StringReplace(sqlHoraClienteAux, '#FILTROS2#', FiltroAux, [rfReplaceAll]);

      { FILTRO SQL NORMAL }
      FiltroAux  := ' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date));

      if IdCliente <> -1 then
        FiltroAux := FiltroAux + ' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente);

      if IdProjeto <> -1 then
        FiltroAux := FiltroAux + ' AND A.IDCRMPROJETO = ' + IntToStr(IdProjeto);

      if lcbColaborador.Text <> '' then
        FiltroAux := FiltroAux + ' AND A.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue);

      if lcbFilial.Text <> '' then
        FiltroAux := FiltroAux + ' AND A.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue) + ')';

      if cbHorasClientes.ItemIndex = 1 then
        FiltroAux := FiltroAux + ' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )'
      else if cbHorasClientes.ItemIndex = 2 then
        FiltroAux := FiltroAux + ' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )';

      sqlHoraClienteAux := StringReplace(sqlHoraClienteAux, '#FILTRO#', FiltroAux, [rfReplaceAll]);

      if cbOrdenacao.ItemIndex = 0 then
        sqlHoraClienteAux := sqlHoraClienteAux + ' ORDER BY A.CODCOLIGADA ASC, NOMEFILIAL ASC, NOMECLIENTE ASC '
      else
        sqlHoraClienteAux := sqlHoraClienteAux + ' ORDER BY A.CODCOLIGADA ASC, NOMEFILIAL ASC, QTDHORASTOTAL DESC ';

      qHoraCliente.Close;
      qHoraCliente.SQL.Clear;
      qHoraCliente.SQL.Add(sqlHoraClienteAux);
      qHoraCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qHoraCliente.Open;

      if qHoraCliente.IsEmpty then
      begin
        Application.MessageBox('Não existe dados para' + #13 +
                               'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
        Abort;
      end
      else
        try
          pprHoraCliente.Print;
        except on e: exception do
          Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
        end;
    end
    else if cbTipoRelatorio.ItemIndex = 4 then
    begin
      if IdCliente <> -1 then
        FiltroAux := FiltroAux + ' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente);

      if IdProjeto <> -1 then
        FiltroAux := FiltroAux + ' AND A.IDCRMPROJETO= ' + IntToStr(IdProjeto);

      if (UsuarioAlteraRatdeOutros <> 'S') then
        FiltroAux := FiltroAux + ' AND A.IDCRMCOLABORADOR = ' + IntToStr(RetornaColaboradorUsuario)
      else if lcbColaborador.Text <> '' then
        FiltroAux := FiltroAux + ' AND A.IDCRMCOLABORADOR = ' + IntToStr(lcbColaborador.KeyValue);

      if lcbFilial.Text <> '' then
        FiltroAux := FiltroAux + ' AND A.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue) + ')';

      if cbHorasClientes.ItemIndex = 1 then
        FiltroAux := FiltroAux + ' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )'
      else if cbHorasClientes.ItemIndex = 2 then
        FiltroAux := FiltroAux + ' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )';

      with dmRelatorioRat do
      begin
        qRelRatProjeto.Close;
        qRelRatProjeto.SQL.Clear;
        qRelRatProjeto.SQL.Add('  SELECT A.*, ' +
                               '         ISNULL(A.HORARIOTRANSLADO, 0) TRANSLADO, ' +
                               '         C.DESCRICAO, ' +
                               '         CASE ' +
                               '           WHEN A.TIPO = ''I'' THEN ' +
                               '             ''INTERNO'' ' +
                               '           ELSE ' +
                               '             ''EXTERNO'' ' +
                               '         END TIPORATEI, ' +
                               '         CAST(A.IDCRMRAT AS VARCHAR) + ''/'' + CAST(YEAR(A.DATA) AS VARCHAR) NUMERORAT, ' +
                               '         (SELECT B.NOME FROM CRMCLIENTE B WHERE B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMCLIENTE = A.IDCRMCLIENTE) NOMECLIENTE, ' +
                               '         (SELECT D.NOME FROM CRMCOLABORADOR D WHERE D.CODCOLIGADA = A.CODCOLIGADA AND D.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR) NOMECOLABORADOR, ' +
                               '         (SELECT NOME FROM CRMPROJETO WHERE CODCOLIGADA = A.CODCOLIGADA AND IDCRMPROJETO = A.IDCRMPROJETO) NOMEPROJETO ' +
                               '  FROM CRMRAT A LEFT OUTER JOIN CRMRATITEM C ON A.IDCRMRAT = C.IDCRMRAT AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                               ' WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                               '   AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)) +
                               FiltroAux +
                               ' ORDER BY A.CODCOLIGADA, A.IDCRMCLIENTE, A.IDCRMPROJETO, A.DATA, A.IDCRMCOLABORADOR '
                               );
        qRelRatProjeto.Open;

        if qRelRatProjeto.IsEmpty then
          Application.MessageBox('Não existe dados para' + #13 +
                                 'exibição no período informado!', 'CRMi', MB_ICONINFORMATION)
        else
          try
            pprRelRatProjeto.PrintReport;
          except on e: exception do
            Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
          end;
      end;
    end;
  end;
end;

procedure TfRelatorioRat.ContabilizaRat;
var Aux, Aux2 : Real;
begin
  { Contabiliza Horas do Colaborador }
  Aux := 0;
  Aux2 := 0;

  with dmRelatorioRat do
  begin
    if not qRat.isEmpty then
    begin
      qRat.DisableControls;
      qRat.First;

      while not qRat.Eof do
      begin
        Aux2 := 0;
        FormataHorario(qRatHORAINICIO.Value, qRatINTERVALO.Value, qRatHORAFIM.Value, Aux2, qRatHORARIOTRANSLADO.Value);

        Aux := Aux + Aux2;

        qRat.Next;
      end;

      qRat.First;
      qRat.EnableControls;
    end;
  end;

  lbQtdHoras.Caption := FormataHora(Aux);
end;

procedure TfRelatorioRat.btPesquisaClienteClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Cliente', [rfReplaceAll]);
    TipoPesquisa := 'CLIENTE6';
    ShowModal;
  end;
end;

procedure TfRelatorioRat.edtClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtCliente.Clear;
    IdCliente := -1;
  end;
end;

procedure TfRelatorioRat.lcbColaboradorChange(Sender: TObject);
begin
  if (UsuarioAlteraRatdeOutros = 'S') then
    btPesquisarClick(Nil);
end;

procedure TfRelatorioRat.dbRatDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmRelatorioRat.qRat.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'TIPO' then
  begin
    if dmRelatorioRat.qRat.FieldByName('TIPO').AsString = 'I' then
    begin
      dbRat.Canvas.FillRect(Rect);
      ImageList1.Draw(dbRat.Canvas, Rect.Left + 6 , Rect.Top + 1, 7);
    end
    else if dmRelatorioRat.qRat.FieldByName('TIPO').AsString = 'E' then
    begin
      dbRat.Canvas.FillRect(Rect);
      ImageList1.Draw(dbRat.Canvas, Rect.Left + 6 , Rect.Top + 1, 6);
    end;
  end;
end;

procedure TfRelatorioRat.lcbFilialChange(Sender: TObject);
begin
  if (UsuarioAlteraRatdeOutros = 'S') then
    btPesquisarClick(Nil);
end;

procedure TfRelatorioRat.btnProjetoClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Projeto', [rfReplaceAll]);
    TipoPesquisa := 'PROJETO6';
    ShowModal;
  end;
end;

procedure TfRelatorioRat.edtProjetoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtProjeto.Clear;
    IdProjeto := -1;
  end;
end;

procedure TfRelatorioRat.AdvGlowButton1Click(Sender: TObject);
var AuxRatsSelecionados : String;

  function RetornaRatsSelecionados: String;
  begin
    with dmRelatorioRat do
    begin
      qRat.DisableControls;
      qRat.First;

      while not qRat.Eof do
      begin
        Result := Result + QuotedStr(qRatIDCRMRAT.AsString) + ',';

        qRat.Next;
      end;

      Result := Copy(Result, 1, Length(Result) - 1);

      qRat.First;
      qRat.EnableControls;
    end;
  end;
begin
  if dmRelatorioRat.qRat.IsEmpty then
    Exit;

  AuxRatsSelecionados := RetornaRatsSelecionados;

  with dmRelatorioRat do
  begin
    qRelRat3.Close;
    qRelRat3.SQL.Clear;
    qRelRat3.SQL.Add('  SELECT A.*, ' +
                     '         ISNULL(A.HORARIOTRANSLADO, 0) TRANSLADO, ' +
                     '         C.DESCRICAO, ' +
                     '         CASE ' +
                     '           WHEN A.TIPO = ''I'' THEN ' +
                     '             ''INTERNO'' ' +
                     '           ELSE ' +
                     '             ''EXTERNO'' ' +
                     '         END TIPORATEI, ' +
                     '         CAST(A.IDCRMRAT AS VARCHAR) + ''/'' + CAST(YEAR(A.DATA) AS VARCHAR) NUMERORAT, ' +
                     '         (SELECT B.NOME FROM CRMCLIENTE B WHERE B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMCLIENTE = A.IDCRMCLIENTE) NOMECLIENTE, ' +
                     '         (SELECT D.NOME FROM CRMCOLABORADOR D WHERE D.CODCOLIGADA = A.CODCOLIGADA AND D.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR) NOMECOLABORADOR, ' +
                     '         (SELECT NOME FROM CRMPROJETO WHERE CODCOLIGADA = A.CODCOLIGADA AND IDCRMPROJETO = A.IDCRMPROJETO) NOMEPROJETO ' +
                     '  FROM CRMRAT A LEFT OUTER JOIN CRMRATITEM C ON A.IDCRMRAT = C.IDCRMRAT AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                     ' WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                     ' AND A.IDCRMRAT IN (' + AuxRatsSelecionados + ')');
    qRelRat3.Open;

    if not qRelRat3.IsEmpty then
      try
        pprRat3.PrintReport;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

end.
