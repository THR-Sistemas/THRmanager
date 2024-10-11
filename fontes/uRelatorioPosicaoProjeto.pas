unit uRelatorioPosicaoProjeto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, StdCtrls, ExtCtrls,
  JvExControls, JvDBLookup, AdvGlowButton, Mask, JvExMask, JvToolEdit,
  AdvToolBar, JvExExtCtrls, JvNetscapeSplitter, ImgList, Menus, ComCtrls,
  JvExtComponent, JvCaptionPanel;

type
  TfRelatorioPosicaoProjeto = class(TForm)
    pnlBotoes: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer1: TAdvToolBarContainer;
    Label2: TLabel;
    Label3: TLabel;
    Label1: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    edtCliente: TEdit;
    btPesquisaCliente: TAdvGlowButton;
    btPesquisar: TAdvGlowButton;
    pnlBotoesInferior: TPanel;
    pnlPrincipal: TPanel;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Panel3: TPanel;
    Panel4: TPanel;
    Shape1: TShape;
    Label6: TLabel;
    Panel6: TPanel;
    dbCliente: TJvDBGrid;
    Panel7: TPanel;
    Shape3: TShape;
    Label9: TLabel;
    Panel8: TPanel;
    lbTotalCliente: TLabel;
    btRelatorio: TAdvGlowButton;
    ImageList1: TImageList;
    Label5: TLabel;
    edtProjeto: TEdit;
    btPesquisaProjeto: TAdvGlowButton;
    pgcProjeto: TPageControl;
    TabSheet1: TTabSheet;
    dbProjeto: TJvDBGrid;
    TabSheet2: TTabSheet;
    dbProjetoUsuario: TJvDBGrid;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel9: TPanel;
    lbTotalProjetos: TLabel;
    Shape2: TShape;
    Label7: TLabel;
    lbQtdHorasProjeto: TLabel;
    Shape5: TShape;
    Label8: TLabel;
    lbQtdHorasUtilizadas: TLabel;
    Shape6: TShape;
    Label10: TLabel;
    lbQtdHorasSaldo: TLabel;
    Shape4: TShape;
    Label4: TLabel;
    lbTotalDespesas: TLabel;
    AdvGlowButton1: TAdvGlowButton;
    cbProjetoFechado: TCheckBox;
    cbIgnoraData: TCheckBox;
    Label11: TLabel;
    cbStatusProjeto: TComboBox;
    Label12: TLabel;
    lcbFilial: TJvDBLookupCombo;
    procedure btPesquisarClick(Sender: TObject);
    procedure CarregaCliente;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure CarregaPosicaoProjeto;
    procedure btRelatorioClick(Sender: TObject);
    procedure ContabilizaPosicao;
    procedure btPesquisaClienteClick(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btPesquisaProjetoClick(Sender: TObject);
    procedure edtProjetoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbProjetoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure cbProjetoFechadoClick(Sender: TObject);
    procedure cbIgnoraDataClick(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure Label3DblClick(Sender: TObject);
  private
    { Private declarations }
    CancelaEnvio : Boolean;
  public
    { Public declarations }
    IdCliente, IdProjeto : Integer;
  end;

var
  fRelatorioPosicaoProjeto: TfRelatorioPosicaoProjeto;

implementation

uses udmRelatorioPosicaoProjeto, uMain, uFuncCustom, DB, uPesquisaDinamica,
  uParametroIntervaloPesquisa;

{$R *.dfm}

procedure TfRelatorioPosicaoProjeto.btPesquisarClick(Sender: TObject);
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

  CarregaCliente;

  CarregaPosicaoProjeto;

  ContabilizaPosicao;
end;

procedure TfRelatorioPosicaoProjeto.CarregaCliente;
begin
  with dmRelatorioPosicaoProjeto do
  begin
    qCliente.Close;
    qCliente.SQL.Clear;
    qCliente.SQL.Add(sqlPadraoCliente);

    if IdCliente <> -1 then
      qCliente.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if IdProjeto <> -1 then
      qCliente.SQL.Add(' AND A.IDCRMPROJETO = ' + IntToStr(IdProjeto));

    if lcbFilial.Text <> '' then
      qCliente.SQL.Add(' AND A.IDCRMCLIENTE IN (SELECT DISTINCT(A.IDCRMCLIENTE) ' +
                       '                          FROM CRMRAT A, ' +
                       '                               CRMPROJETO B ' +
                       '                         WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                       '                           AND A.IDCRMPROJETO = B.IDCRMPROJETO ' +
                       '                           AND B.IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue) +
                       '                           AND A.CODCOLIGADA = :CODCOLIGADA )');

    if cbStatusProjeto.ItemIndex = 1 then
      qCliente.SQL.Add(' AND A.IDCRMCLIENTE IN (SELECT DISTINCT(A.IDCRMCLIENTE) ' +
                       '                          FROM CRMRAT A, ' +
                       '                               CRMPROJETO B ' +
                       '                         WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                       '                           AND A.IDCRMPROJETO = B.IDCRMPROJETO ' +
                       '                           AND A.CODCOLIGADA = :CODCOLIGADA ' +
                       '                           AND ISNULL(B.FINALIZADO, ''N'') = ''N'' )')
    else if cbStatusProjeto.ItemIndex = 2 then
      qCliente.SQL.Add(' AND A.IDCRMCLIENTE IN (SELECT DISTINCT(A.IDCRMCLIENTE) ' +
                       '                          FROM CRMRAT A, ' +
                       '                               CRMPROJETO B ' +
                       '                         WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                       '                           AND A.IDCRMPROJETO = B.IDCRMPROJETO ' +
                       '                           AND A.CODCOLIGADA = :CODCOLIGADA ' +
                       '                           AND ISNULL(B.FINALIZADO, ''N'') = ''S'' )');

    if cbProjetoFechado.Checked then
      qCliente.SQL.Add(' AND A.IDCRMCLIENTE IN (SELECT DISTINCT(A.IDCRMCLIENTE) ' +
                       '                          FROM CRMRAT A, ' +
                       '                               CRMPROJETO B ' +
                       '                         WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                       '                           AND A.IDCRMPROJETO = B.IDCRMPROJETO ' +
                       '                           AND A.CODCOLIGADA = :CODCOLIGADA ' +
                       '                           AND B.QTDHORASPROJETO > 0 )');

    if not cbIgnoraData.Checked then
      qCliente.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

    qCliente.SQL.Add(' GROUP BY A.IDCRMCLIENTE ' +
                     ' ORDER BY 2 ');

//    qCliente.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qCliente.ParamByName('DATAFINAL').Value := dtFim.Date;
    qCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qCliente.Open;
  end;
end;

procedure TfRelatorioPosicaoProjeto.FormCreate(Sender: TObject);
begin
  IdCliente := -1;
  IdProjeto := -1;
  CancelaEnvio := False;

  Application.CreateForm(TdmRelatorioPosicaoProjeto, dmRelatorioPosicaoProjeto);
end;

procedure TfRelatorioPosicaoProjeto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fRelatorioPosicaoProjeto );
  FreeAndNil(dmRelatorioPosicaoProjeto);

  fRelatorioPosicaoProjeto := Nil;
  Action := caFree;
end;

procedure TfRelatorioPosicaoProjeto.FormShow(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Ajustatela( fRelatorioPosicaoProjeto );

//  RetornaVigenciaMeta(Inicio, Fim, Date);

  DefineIntervaloPesquisa('F00047', 'PERIODO', Inicio, Fim, fMain.Usuario);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;
end;

procedure TfRelatorioPosicaoProjeto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F2 then
    pgcProjeto.ActivePageIndex := 0
  else if Key = VK_F3 then
    pgcProjeto.ActivePageIndex := 1
  else if Key = VK_F5 then
     btPesquisarClick( sender );
end;

procedure TfRelatorioPosicaoProjeto.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then
    Self.Close;
end;

procedure TfRelatorioPosicaoProjeto.CarregaPosicaoProjeto;
begin
  with dmRelatorioPosicaoProjeto do
  begin
    { TOTAL }
    qPosicaoProjeto.Close;
    qPosicaoProjeto.SQL.Clear;
    qPosicaoProjeto.SQL.Add(sqlPadrao);

    if cbStatusProjeto.ItemIndex = 1 then
      qPosicaoProjeto.SQL.Add(' AND ISNULL(A.FINALIZADO, ''N'') = ''N'' ')
    else if cbStatusProjeto.ItemIndex = 2 then
      qPosicaoProjeto.SQL.Add(' AND ISNULL(A.FINALIZADO, ''S'') = ''S'' ');

    if IdCliente <> -1 then
      qPosicaoProjeto.SQL.Add(' AND B.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if IdProjeto <> -1 then
      qPosicaoProjeto.SQL.Add(' AND B.IDCRMPROJETO = ' + IntToStr(IdProjeto));

    if cbProjetoFechado.Checked then
      qPosicaoProjeto.SQL.Add(' AND A.QTDHORASPROJETO > 0 ');

    if lcbFilial.Text <> '' then
      qPosicaoProjeto.SQL.Add(' AND A.IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue));

    if not cbIgnoraData.Checked then
      qPosicaoProjeto.SQL.Add(' AND B.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

//    qPosicaoProjeto.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qPosicaoProjeto.ParamByName('DATAFINAL').Value := dtFim.Date;
    qPosicaoProjeto.ParamByName('CODCOLIGADA').Value := fMain.Empresa;

    qPosicaoProjeto.Filtered := False;
    qPosicaoProjeto.Filter := ' IDCRMCLIENTE = ' + qClienteIDCRMCLIENTE.AsString;
    qPosicaoProjeto.Filtered := True;

    qPosicaoProjeto.SQL.Add(' GROUP BY A.CODCOLIGADA, A.NOME, A.QTDHORASPROJETO, A.IDCRMCLIENTE, A.IDCRMPROJETO, A.FINALIZADO ');
    qPosicaoProjeto.SQL.Add(' ORDER BY A.NOME ');

    if not qCliente.IsEmpty then
      qPosicaoProjeto.Open;

    { POR COLABORADOR }
    qPosicaoProjetoColaborador.Close;
    qPosicaoProjetoColaborador.SQL.Clear;
    qPosicaoProjetoColaborador.SQL.Add(sqlPadrao2);

    if cbStatusProjeto.ItemIndex = 1 then
      qPosicaoProjetoColaborador.SQL.Add(' AND ISNULL(A.FINALIZADO, ''N'') = ''N'' ')
    else if cbStatusProjeto.ItemIndex = 2 then
      qPosicaoProjetoColaborador.SQL.Add(' AND ISNULL(A.FINALIZADO, ''S'') = ''S'' ');

    if IdCliente <> -1 then
      qPosicaoProjetoColaborador.SQL.Add(' AND B.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if IdProjeto <> -1 then
      qPosicaoProjetoColaborador.SQL.Add(' AND B.IDCRMPROJETO = ' + IntToStr(IdProjeto));

    if lcbFilial.Text <> '' then
      qPosicaoProjetoColaborador.SQL.Add(' AND A.IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue));

    if cbProjetoFechado.Checked then
      qPosicaoProjetoColaborador.SQL.Add(' AND A.QTDHORASPROJETO > 0 ');

    if not cbIgnoraData.Checked then
      qPosicaoProjetoColaborador.SQL.Add(' AND B.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

//    qPosicaoProjetoColaborador.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qPosicaoProjetoColaborador.ParamByName('DATAFINAL').Value := dtFim.Date;
    qPosicaoProjetoColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;

    qPosicaoProjetoColaborador.Filtered := False;
    qPosicaoProjetoColaborador.Filter := ' IDCRMCLIENTE = ' + qClienteIDCRMCLIENTE.AsString;
    qPosicaoProjetoColaborador.Filtered := True;

    qPosicaoProjetoColaborador.SQL.Add(' GROUP BY A.NOME, A.QTDHORASPROJETO, A.IDCRMCLIENTE, B.IDCRMCOLABORADOR, A.IDCRMPROJETO ');
    qPosicaoProjetoColaborador.SQL.Add(' ORDER BY MAX(C.NOME), A.NOME, MAX(D.NOME) ');

    if not qCliente.IsEmpty then
      qPosicaoProjetoColaborador.Open;
  end;
end;

procedure TfRelatorioPosicaoProjeto.btRelatorioClick(Sender: TObject);
begin
  with dmRelatorioPosicaoProjeto do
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

    if qCliente.IsEmpty then
      btPesquisarClick(Nil);

    Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    qRelPosicaoProjeto.Close;
    qRelPosicaoProjeto.SQL.Clear;
    qRelPosicaoProjeto.SQL.Add(sqlPadraoRel);

    if cbStatusProjeto.ItemIndex = 1 then
      qRelPosicaoProjeto.SQL.Add(' AND ISNULL(A.FINALIZADO, ''N'') = ''N'' ')
    else if cbStatusProjeto.ItemIndex = 2 then
      qRelPosicaoProjeto.SQL.Add(' AND ISNULL(A.FINALIZADO, ''S'') = ''S'' ');

    if IdCliente <> -1 then
      qRelPosicaoProjeto.SQL.Add(' AND B.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if IdProjeto <> -1 then
      qRelPosicaoProjeto.SQL.Add(' AND B.IDCRMPROJETO = ' + IntToStr(IdProjeto));

    if lcbFilial.Text <> '' then
      qRelPosicaoProjeto.SQL.Add(' AND A.IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue));

    if cbProjetoFechado.Checked then
      qRelPosicaoProjeto.SQL.Add(' AND A.QTDHORASPROJETO > 0 ');

    if not cbIgnoraData.Checked then
      qRelPosicaoProjeto.SQL.Add(' AND B.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

//    qRelPosicaoProjeto.SQL.Add(' GROUP BY A.NOME, A.QTDHORASPROJETO, A.IDCRMCLIENTE, A.IDCRMPROJETO ');
    qRelPosicaoProjeto.SQL.Add(' ORDER BY A.IDCRMCLIENTE, A.IDCRMPROJETO, B.DATA ');

//    qRelPosicaoProjeto.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qRelPosicaoProjeto.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelPosicaoProjeto.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelPosicaoProjeto.Open;

    if qRelPosicaoProjeto.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        pprPosicaoProjeto.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

procedure TfRelatorioPosicaoProjeto.ContabilizaPosicao;
var QtdHorasProjeto, QtdHorasUtilizadas, DespesasTotal : Real;
begin
  QtdHorasProjeto := 0;
  QtdHorasUtilizadas := 0;
  DespesasTotal := 0;

  with dmRelatorioPosicaoProjeto do
  begin
    if not qPosicaoProjeto.isEmpty then
    begin
      qPosicaoProjeto.DisableControls;
      qPosicaoProjeto.First;

      while not qPosicaoProjeto.Eof do
      begin
        QtdHorasProjeto := QtdHorasProjeto + qPosicaoProjetoQTDHORASPROJETO.Value;
        QtdHorasUtilizadas := QtdHorasUtilizadas + qPosicaoProjetoQTDHORASUTILIZADASGERAL.Value;
        DespesasTotal := DespesasTotal + qPosicaoProjetoDESPESAS.Value;

        qPosicaoProjeto.Next;
      end;

      qPosicaoProjeto.First;
      qPosicaoProjeto.EnableControls;
    end;
  end;

  lbQtdHorasProjeto.Caption := FormataHora(QtdHorasProjeto);
  lbQtdHorasUtilizadas.Caption := FormataHora(QtdHorasUtilizadas);
  lbQtdHorasSaldo.Caption := FormataHora(QtdHorasProjeto - QtdHorasUtilizadas);
  lbTotalDespesas.Caption := FormatFloat('###,###,##0.00', DespesasTotal);
end;

procedure TfRelatorioPosicaoProjeto.btPesquisaClienteClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Cliente', [rfReplaceAll]);
    TipoPesquisa := 'CLIENTE9';
    ShowModal;
  end;
end;

procedure TfRelatorioPosicaoProjeto.edtClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtCliente.Clear;
    IdCliente := -1;
  end;
end;

procedure TfRelatorioPosicaoProjeto.btPesquisaProjetoClick(
  Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Projeto', [rfReplaceAll]);
    TipoPesquisa := 'PROJETO9';
    ShowModal;
  end;
end;

procedure TfRelatorioPosicaoProjeto.edtProjetoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtProjeto.Clear;
    IdProjeto := -1;
  end;
end;

procedure TfRelatorioPosicaoProjeto.dbProjetoDrawColumnCell(
  Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmRelatorioPosicaoProjeto.qPosicaoProjeto.IsEmpty then
    Exit;

  if (dmRelatorioPosicaoProjeto.qPosicaoProjeto.FieldByName('SALDOHORAS').Value < 0) then
  begin
    dbProjeto.Canvas.Brush.Color := $00AFB8E7;
    dbProjeto.Canvas.Font.Color := clBlack;

    dbProjeto.DefaultDrawDataCell(Rect, dbProjeto.columns[datacol].field, State);
  end;
end;

procedure TfRelatorioPosicaoProjeto.cbProjetoFechadoClick(Sender: TObject);
begin
  btPesquisarClick(Nil);
end;

procedure TfRelatorioPosicaoProjeto.cbIgnoraDataClick(Sender: TObject);
begin
  dtInicio.Enabled := not cbIgnoraData.Checked;
  dtFim.Enabled := not cbIgnoraData.Checked;

  btPesquisarClick(Nil);
end;

procedure TfRelatorioPosicaoProjeto.AdvGlowButton1Click(Sender: TObject);
begin
  with dmRelatorioPosicaoProjeto do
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

    if qCliente.IsEmpty then
      btPesquisarClick(Nil);

    Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date);

    qRelPosicaoProjeto2.Close;
    qRelPosicaoProjeto2.SQL.Clear;
    qRelPosicaoProjeto2.SQL.Add(sqlPadrao2);

    if cbStatusProjeto.ItemIndex = 1 then
      qRelPosicaoProjeto2.SQL.Add(' AND ISNULL(A.FINALIZADO, ''N'') = ''N'' ')
    else if cbStatusProjeto.ItemIndex = 2 then
      qRelPosicaoProjeto2.SQL.Add(' AND ISNULL(A.FINALIZADO, ''S'') = ''S'' ');

    if IdCliente <> -1 then
      qRelPosicaoProjeto2.SQL.Add(' AND B.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if IdProjeto <> -1 then
      qRelPosicaoProjeto2.SQL.Add(' AND B.IDCRMPROJETO = ' + IntToStr(IdProjeto));

    if lcbFilial.Text <> '' then
      qRelPosicaoProjeto2.SQL.Add(' AND D.IDCRMFILIAL = ' + IntToStr(lcbFilial.KeyValue));

    if cbProjetoFechado.Checked then
      qRelPosicaoProjeto2.SQL.Add(' AND A.QTDHORASPROJETO > 0 ');

    if not cbIgnoraData.Checked then
      qCliente.SQL.Add(' AND B.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

    qRelPosicaoProjeto2.SQL.Add(' GROUP BY A.NOME, A.QTDHORASPROJETO, A.IDCRMCLIENTE, B.IDCRMCOLABORADOR, A.IDCRMPROJETO ');
    qRelPosicaoProjeto2.SQL.Add(' ORDER BY MAX(C.NOME), A.NOME ,MAX(D.NOME) ');

//    qRelPosicaoProjeto2.ParamByName('DATAINICIAL').Value := dtInicio.Date;
//    qRelPosicaoProjeto2.ParamByName('DATAFINAL').Value := dtFim.Date;
    qRelPosicaoProjeto2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qRelPosicaoProjeto2.Open;

    if qRelPosicaoProjeto2.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        pprPosicaoProjeto2.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

procedure TfRelatorioPosicaoProjeto.Label3DblClick(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Application.CreateForm(TfParametroIntervaloPesquisa, fParametroIntervaloPesquisa);

  with fParametroIntervaloPesquisa do
  begin
    Formulario := 'F00047';
    IdData := 'PERIODO';
    ShowModal;
  end;

  DefineIntervaloPesquisa('F00047', 'PERIODO', Inicio, Fim , fMain.Usuario);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;
end;

end.
