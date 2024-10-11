unit uVisaoFaturamento;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinsDefaultPainters, Grids, DBGrids,
  JvExDBGrids, JvDBGrid, ExtCtrls, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxImageComboBox, AdvGlowButton, StdCtrls, Mask, JvExMask, JvToolEdit,
  AdvToolBar, ImgList, ComCtrls, JvExControls, JvDBLookup;

type
  TfVisaoFaturamento = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer2: TAdvToolBarContainer;
    Label3: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    edtCliente: TEdit;
    btPesquisar: TAdvGlowButton;
    edtProjeto: TEdit;
    btPesquisaCliente: TAdvGlowButton;
    btPesquisaProjeto: TAdvGlowButton;
    edFiltroColaborador: TEdit;
    btFiltroColaborador: TAdvGlowButton;
    Panel1: TPanel;
    Panel5: TPanel;
    cbProjetoFechado: TCheckBox;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Panel2: TPanel;
    Panel3: TPanel;
    Shape1: TShape;
    Label7: TLabel;
    Panel4: TPanel;
    lbTotalItem: TLabel;
    Label10: TLabel;
    Shape4: TShape;
    Label12: TLabel;
    lbTotalLiquidoCliente: TLabel;
    Label9: TLabel;
    Shape3: TShape;
    Label11: TLabel;
    lbTotalLiquidoCRM: TLabel;
    Label8: TLabel;
    Shape2: TShape;
    Label13: TLabel;
    lbTotalRepasse: TLabel;
    Label14: TLabel;
    Shape5: TShape;
    Label15: TLabel;
    lbTotalBruto: TLabel;
    dbFaturamento: TJvDBGrid;
    Panel6: TPanel;
    Panel7: TPanel;
    Shape6: TShape;
    Label16: TLabel;
    Panel8: TPanel;
    lbTotalItem2: TLabel;
    Label18: TLabel;
    Shape8: TShape;
    Label19: TLabel;
    lbTotalLiquidoCliente2: TLabel;
    Label24: TLabel;
    Shape9: TShape;
    Label25: TLabel;
    lbTotalDesconto2: TLabel;
    Label27: TLabel;
    Shape10: TShape;
    Label28: TLabel;
    lbTotalBruto2: TLabel;
    dbFaturamento2: TJvDBGrid;
    ImageList1: TImageList;
    Timer1: TTimer;
    Timer2: TTimer;
    AdvToolBarContainer1: TAdvToolBarContainer;
    sbImprimirRat: TAdvGlowButton;
    AdvGlowButton1: TAdvGlowButton;
    pnlFilial: TPanel;
    Panel10: TPanel;
    Shape7: TShape;
    Label5: TLabel;
    Panel11: TPanel;
    lbTotalFilial: TLabel;
    dbgFilial: TJvDBGrid;
    cbFilial: TCheckBox;
    pnlFilial2: TPanel;
    Panel12: TPanel;
    Shape11: TShape;
    Label20: TLabel;
    Panel13: TPanel;
    lbTotalFilial2: TLabel;
    dbgFilial2: TJvDBGrid;
    Label17: TLabel;
    lcbFilial: TJvDBLookupCombo;
    Label21: TLabel;
    Label22: TLabel;
    dtInicio2: TJvDateEdit;
    dtFim2: TJvDateEdit;
    cbData: TCheckBox;
    cbData2: TCheckBox;
    Label23: TLabel;
    cbHorasClientes: TComboBox;
    procedure btPesquisarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure ContabilizaValores;
    procedure cbProjetoFechadoClick(Sender: TObject);
    procedure cbTipoPropertiesChange(Sender: TObject);
    procedure btFiltroColaboradorClick(Sender: TObject);
    procedure CarregaCarteira;
    procedure CarregaFaturas;
    procedure ContabilizaValores2;
    procedure pgcPrincipalChange(Sender: TObject);
    procedure DesabilitaFiltros;
    procedure dbFaturamentoTitleClick(Column: TColumn);
    procedure dbFaturamento2TitleClick(Column: TColumn);
    procedure Timer1Timer(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure ContabilizaHint;
    procedure ContabilizaHint2;
    procedure dbFaturamentoCellClick(Column: TColumn);
    procedure dbFaturamentoKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbFaturamento2CellClick(Column: TColumn);
    procedure dbFaturamento2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btPesquisaClienteClick(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtProjetoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btPesquisaProjetoClick(Sender: TObject);
    procedure sbImprimirRatClick(Sender: TObject);
    procedure cbFilialClick(Sender: TObject);
    procedure CarregaFilial;
    procedure dbgFilialTitleClick(Column: TColumn);
    procedure dbgFilial2TitleClick(Column: TColumn);
    procedure lcbFilialChange(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure cbDataClick(Sender: TObject);
    procedure cbData2Click(Sender: TObject);
    procedure Label1DblClick(Sender: TObject);
    procedure Label21DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Ordem, Ordem2, OrdemFilial : String;
    IdCliente, IdProjeto : Integer;
  end;

var
  fVisaoFaturamento: TfVisaoFaturamento;

implementation

uses udmFaturamento, uMain, uDM, uFuncCustom, DB, uFiltroColaborador,
  uPesquisaDinamica, uParametroIntervaloPesquisa;

{$R *.dfm}

procedure TfVisaoFaturamento.btPesquisarClick(Sender: TObject);
begin
  dbFaturamento.Hint := '';
  dbFaturamento2.Hint := '';

  if not cbData.Checked then
    dmFaturamento.Periodo := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date)
  else
    dmFaturamento.Periodo := 'Todos';

  if not cbData2.Checked then
    dmFaturamento.Periodo2 := FormatDateTime('DD/MM/YYYY', dtInicio.Date) + ' à ' + FormatDateTime('DD/MM/YYYY', dtFim.Date)
  else
    dmFaturamento.Periodo2 := 'Todos';

  CarregaCarteira;

  CarregaFaturas;
end;

procedure TfVisaoFaturamento.ContabilizaValores;
var TotalBruto, TotalRepasse, TotalLiquidoCRM, TotalLiquidoCliente : Real;
begin
  TotalBruto := 0;
  TotalRepasse := 0;
  TotalLiquidoCRM := 0;
  TotalLiquidoCliente := 0;

  with dmFaturamento do
  begin
    qFaturamento.DisableControls;
    qFaturamento.First;

    while not qFaturamento.Eof do
    begin
      TotalBruto := TotalBruto + qFaturamentoVALORBRUTO.Value;
      TotalRepasse := TotalRepasse + qFaturamentoVALORREPASSE.Value;
      TotalLiquidoCRM := TotalLiquidoCRM + qFaturamentoVALORLIQUIDO.Value;
      TotalLiquidoCliente := TotalLiquidoCliente + qFaturamentoVALORLIQUIDO2.Value;

      qFaturamento.Next;
    end;

    qFaturamento.First;
    qFaturamento.EnableControls;
  end;

  lbTotalBruto.Caption := FormatFloat('###,###,##0.00', TotalBruto);
  lbTotalRepasse.Caption := FormatFloat('###,###,##0.00', TotalRepasse);
  lbTotalLiquidoCRM.Caption := FormatFloat('###,###,##0.00', TotalLiquidoCRM);
  lbTotalLiquidoCliente.Caption := FormatFloat('###,###,##0.00', TotalLiquidoCliente);
end;

procedure TfVisaoFaturamento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fVisaoFaturamento );

  FreeAndNil(dmFaturamento);

  fVisaoFaturamento := nil;
  Action := caFree;
end;

procedure TfVisaoFaturamento.FormCreate(Sender: TObject);
begin
  Ordem := 'NOMECLIENTE';
  Ordem2 := 'DATAVENCIMENTO';
  OrdemFilial := 'IDCRMFILIAL';

  IdCliente := -1;
  IdProjeto := -1;

  pgcPrincipal.ActivePageIndex := 0;

  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;

  Application.CreateForm(TdmFaturamento, dmFaturamento);
end;

procedure TfVisaoFaturamento.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then
    Self.Close;
end;

procedure TfVisaoFaturamento.FormShow(Sender: TObject);
var Inicio, Fim : TDate;
begin
  cbFilialClick(Nil);

  if Trim(DM.FiltroColaboradorGeral) <> '' then
    edFiltroColaborador.Text := 'Filtro Ativo'
  else
    edFiltroColaborador.Text := 'Todos';

  Ajustatela( fVisaoFaturamento );

//  CarregaGridj( dbFaturamento );

  dtInicio.Date := Date - 7;
  dtFim.Date := Date;

  dtInicio2.Date := Date - 7;
  dtFim2.Date := Date;

  edtCliente.SetFocus;

  with dmFaturamento do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT IDCRMFILIAL FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMUSUARIO = ' + QuotedStr(fMain.Usuario));
    qAux.Open;

    if qAux.FieldByName('IDCRMFILIAL').AsInteger <> 0 then
    begin
      lcbFilial.KeyValue := qAux.FieldByName('IDCRMFILIAL').AsInteger;
      lcbFilial.Enabled := False;
    end;
  end;

  DefineIntervaloPesquisa('F00048', 'PERIODORAT', Inicio, Fim, fMain.Usuario);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;

  DefineIntervaloPesquisa('F00048', 'PERIODOFATURAMENTO', Inicio, Fim, fMain.Usuario);

  dtInicio2.Date := Inicio;
  dtFim2.Date := Fim;

  btPesquisarClick(Nil);
end;

procedure TfVisaoFaturamento.cbProjetoFechadoClick(Sender: TObject);
begin
  btPesquisarClick(Nil);
end;

procedure TfVisaoFaturamento.cbTipoPropertiesChange(Sender: TObject);
begin
  btPesquisarClick(Nil);
end;

procedure TfVisaoFaturamento.btFiltroColaboradorClick(Sender: TObject);
begin
  Application.CreateForm(TfFiltroColaborador, fFiltroColaborador);
  fFiltroColaborador.Tipo := 'GERAL';
  fFiltroColaborador.ShowModal;

  if Trim(DM.FiltroColaboradorGeral) <> '' then
    edFiltroColaborador.Text := 'Filtro Ativo'
  else
    edFiltroColaborador.Text := 'Todos';
end;

procedure TfVisaoFaturamento.CarregaCarteira;
begin
  with dmFaturamento do
  begin
    qFaturamento.Close;
    qFaturamento.SQL.Clear;

    qFaturamento.SQL.Add(SQLPadrao);

    if cbProjetoFechado.Checked then
      qFaturamento.SQL.Add(' AND C.QTDHORASPROJETO > 0 ');

    if Trim(DM.FiltroColaboradorGeral) <> '' then
      qFaturamento.SQL.Add(' AND A.IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGeral), 2, Length(Trim(DM.FiltroColaboradorGeral)) - 2) + ')');

    if IdCliente <> -1 then
      qFaturamento.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if IdProjeto <> -1 then
      qFaturamento.SQL.Add(' AND C.IDCRMPROJETO = ' + IntToStr(IdProjeto));

    if cbHorasClientes.ItemIndex = 1 then
      qFaturamento.SQL.Add(' AND C.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )')
    else if cbHorasClientes.ItemIndex = 2 then
      qFaturamento.SQL.Add(' AND C.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )');

    if (cbFilial.Checked) and (not qFilial.IsEmpty) then
      qFaturamento.SQL.Add(' AND D.IDCRMFILIAL = ' + qFilialIDCRMFILIAL.AsString)
    else if lcbFilial.Text <> '' then
      qFaturamento.SQL.Add(' AND D.IDCRMFILIAL = ' + lcbFilial.KeyValue);

    if not cbData.Checked then
      qFaturamento.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

    qFaturamento.SQL.Add(' GROUP BY A.CODCOLIGADA, ' +
                         '          A.IDCRMCLIENTE, ' +
                         '          B.NOME, ' +
                         '          C.IDCRMPROJETO ');

    qFaturamento.SQL.Add(' ORDER BY A.CODCOLIGADA, ' + Ordem);

    qFaturamento.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFaturamento.Open;

    { RELATORIO POR FILIAL }
    qFaturamentoFilial.Close;
    qFaturamentoFilial.SQL.Clear;

    qFaturamentoFilial.SQL.Add(SQLPadraoFilial);

    if cbProjetoFechado.Checked then
      qFaturamentoFilial.SQL.Add(' AND C.QTDHORASPROJETO > 0 ');

    if Trim(DM.FiltroColaboradorGeral) <> '' then
      qFaturamentoFilial.SQL.Add(' AND A.IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGeral), 2, Length(Trim(DM.FiltroColaboradorGeral)) - 2) + ')');

    if IdCliente <> -1 then
      qFaturamentoFilial.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if IdProjeto <> -1 then
      qFaturamentoFilial.SQL.Add(' AND C.IDCRMPROJETO = ' + IntToStr(IdProjeto));

    if cbHorasClientes.ItemIndex = 1 then
      qFaturamentoFilial.SQL.Add(' AND C.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )')
    else if cbHorasClientes.ItemIndex = 2 then
      qFaturamentoFilial.SQL.Add(' AND C.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )');

    if lcbFilial.Text <> '' then
      qFaturamentoFilial.SQL.Add(' AND D.IDCRMFILIAL = ' + lcbFilial.KeyValue);

    if not cbData.Checked then
      qFaturamentoFilial.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

    qFaturamentoFilial.SQL.Add(' GROUP BY A.CODCOLIGADA, ' +
                               '          A.IDCRMCLIENTE, ' +
                               '          B.NOME, ' +
                               '          C.NOME, ' +
                               '          E.IDCRMFILIAL ');

    qFaturamentoFilial.SQL.Add(' ORDER BY A.CODCOLIGADA, E.IDCRMFILIAL, ' + Ordem);

    qFaturamentoFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFaturamentoFilial.Open;
  end;
end;

procedure TfVisaoFaturamento.CarregaFaturas;
begin
  with dmFaturamento do
  begin
    qFaturamento2.Close;
    qFaturamento2.SQL.Clear;
    qFaturamento2.SQL.Add(SQLPadrao2);

    if IdCliente <> -1 then
      qFaturamento2.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(IdCliente));

    if (cbFilial.Checked) and (not qFilial.IsEmpty) then
      qFaturamento2.SQL.Add(' AND D.IDCRMFILIAL = ' + qFilialIDCRMFILIAL.AsString)
    else if lcbFilial.Text <> '' then
      qFaturamento2.SQL.Add(' AND D.IDCRMFILIAL = ' + lcbFilial.KeyValue);

    if cbHorasClientes.ItemIndex = 1 then
      qFaturamento2.SQL.Add(' AND F.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )')
    else if cbHorasClientes.ItemIndex = 2 then
      qFaturamento2.SQL.Add(' AND F.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )');

    if not cbData.Checked then
      qFaturamento2.SQL.Add(' AND CAST(A.DATAVENCIMENTO AS DATE) BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim.Date)));

    if not cbData2.Checked then
      qFaturamento2.SQL.Add(' AND CAST(C.DATAFATURAMENTO AS DATE) BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio2.Date)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtFim2.Date)));

    qFaturamento2.SQL.Add(' GROUP BY A.CODCOLIGADA, ' +
                          '          E.IDCRMFILIAL, ' +
                          '          E.NOME, ' +
                          '          A.IDCRMCLIENTE, ' +
                          '          B.NOME, ' +
                          '          F.IDCRMPROJETO, ' +
                          '          A.IDCRMFATURA, ' +
                          '          A.DATAVENCIMENTO, ' +
                          '          C.DATAFATURAMENTO ');

    qFaturamento2.SQL.Add(' ORDER BY A.CODCOLIGADA, E.IDCRMFILIAL, ' + Ordem2);

    qFaturamento2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFaturamento2.Open;
  end;
end;

procedure TfVisaoFaturamento.ContabilizaValores2;
var TotalBruto, TotalDesconto, TotalLiquidoCliente : Real;
begin
  TotalBruto := 0;
  TotalDesconto := 0;
  TotalLiquidoCliente := 0;

  with dmFaturamento do
  begin
    qFaturamento2.DisableControls;
    qFaturamento2.First;

    while not qFaturamento2.Eof do
    begin
      TotalBruto := TotalBruto + qFaturamento2VALORTOTAL.Value;
      TotalDesconto := TotalDesconto + qFaturamento2VALORDESCONTO.Value;
      TotalLiquidoCliente := TotalLiquidoCliente + qFaturamento2VALORLIQUIDO.Value;

      qFaturamento2.Next;
    end;

    qFaturamento2.First;
    qFaturamento2.EnableControls;
  end;

  lbTotalBruto2.Caption := FormatFloat('###,###,##0.00', TotalBruto);
  lbTotalDesconto2.Caption := FormatFloat('###,###,##0.00', TotalDesconto);
  lbTotalLiquidoCliente2.Caption := FormatFloat('###,###,##0.00', TotalLiquidoCliente);
end;

procedure TfVisaoFaturamento.pgcPrincipalChange(Sender: TObject);
begin
  DesabilitaFiltros;
end;

procedure TfVisaoFaturamento.DesabilitaFiltros;
begin
  if pgcPrincipal.ActivePageIndex = 0 then
  begin
    Label1.Caption := 'Período Rat';
    cbData.Caption := 'Ignorar Período Rat';

    edFiltroColaborador.Enabled := True;
    btFiltroColaborador.Enabled := True;

    edtProjeto.Enabled := True;
    edtProjeto.Color := clWhite;
    btPesquisaProjeto.Enabled := True;

    cbProjetoFechado.Enabled := True;
  end
  else
  begin
    Label1.Caption := 'Período Vencimento';
    cbData.Caption := 'Ignorar Período Vencimento';

    edFiltroColaborador.Enabled := False;
    btFiltroColaborador.Enabled := False;

    edtProjeto.Enabled := False;
    edtProjeto.Color := clBtnFace;
    btPesquisaProjeto.Enabled := False;

    cbProjetoFechado.Enabled := False;
  end;
end;

procedure TfVisaoFaturamento.dbFaturamentoTitleClick(Column: TColumn);
var i : Integer;
    Aux : String;
begin
  Aux := Column.FieldName;

  if Aux = 'NOMEPROJETO' then
    Aux := '5';

  if Pos(Aux, Ordem) <> 0 then
  begin
    if Pos('DESC', Ordem) = 0 then
      Ordem := Trim(Ordem) + ' DESC '
    else
      Ordem := Trim(StringReplace(Ordem, ' DESC ', '', [rfReplaceAll]));
  end
  else
    Ordem := Aux;

  for i := 0 to dbFaturamento.Columns.Count - 1 do
    dbFaturamento.Columns[i].Title.Font.Color := clNavy;

  dbFaturamento.Columns[Column.Index].Title.Font.Color := clRed;

  btPesquisarClick(Nil);
end;

procedure TfVisaoFaturamento.dbFaturamento2TitleClick(Column: TColumn);
var i : Integer;
    Aux : String;
begin
  Aux := Column.FieldName;

  if Aux = 'NOMEPROJETO' then
    Aux := '10';

  if Pos(Aux, Ordem) <> 0 then
  begin
    if Pos('DESC', Ordem2) = 0 then
      Ordem2 := Trim(Ordem2) + ' DESC '
    else
      Ordem2 := Trim(StringReplace(Ordem2, ' DESC ', '', [rfReplaceAll]));
  end
  else
    Ordem2 := Aux;

  for i := 0 to dbFaturamento2.Columns.Count - 1 do
    dbFaturamento2.Columns[i].Title.Font.Color := clNavy;

  dbFaturamento2.Columns[Column.Index].Title.Font.Color := clRed;

  btPesquisarClick(Nil);
end;

procedure TfVisaoFaturamento.Timer1Timer(Sender: TObject);
begin
  ContabilizaHint;
end;

procedure TfVisaoFaturamento.Timer2Timer(Sender: TObject);
begin
  ContabilizaHint2;
end;

procedure TfVisaoFaturamento.ContabilizaHint;
var TotalBruto, TotalRepasse, TotalLiquidoCRM, TotalLiquidoCliente : Real;
    i : Integer;
    Registro : TBookMark;
begin
  Timer1.Enabled := False;
  dbFaturamento.ShowHint := False;
  dbFaturamento.Hint := '';

  TotalBruto := 0;
  TotalRepasse := 0;
  TotalLiquidoCRM := 0;
  TotalLiquidoCliente := 0;

  with dmFaturamento do
  begin
    Registro := qFaturamento.GetBookmark;
    dbFaturamento.DisableScroll;
    qFaturamento.DisableControls;
    qFaturamento.First;

    for i := 0 to Pred(dbFaturamento.SelectedRows.Count) do
    begin
      qFaturamento.GotoBookmark(Pointer(dbFaturamento.SelectedRows.Items[i]));

      TotalBruto := TotalBruto + qFaturamentoVALORBRUTO.Value;
      TotalRepasse := TotalRepasse + qFaturamentoVALORREPASSE.Value;
      TotalLiquidoCRM := TotalLiquidoCRM + qFaturamentoVALORLIQUIDO.Value;
      TotalLiquidoCliente := TotalLiquidoCliente + qFaturamentoVALORLIQUIDO2.Value;
    end;

    qFaturamento.GotoBookmark(Registro);
    qFaturamento.EnableControls;
    dbFaturamento.EnableScroll;
    dbFaturamento.ShowHint := True;
  end;

  dbFaturamento.Hint := 'Resumo dos item(ns) em Carteira selecionado(s)' + #13 + #13;

  dbFaturamento.Hint := dbFaturamento.Hint + 'Valor Bruto : ' + FormatFloat('###,###,##0.00', TotalBruto) + #13;
  dbFaturamento.Hint := dbFaturamento.Hint + 'Valor Repasse : ' + FormatFloat('###,###,##0.00', TotalRepasse) + #13;
  dbFaturamento.Hint := dbFaturamento.Hint + 'Valor Líquido CRM : ' + FormatFloat('###,###,##0.00', TotalLiquidoCRM) + #13;
  dbFaturamento.Hint := dbFaturamento.Hint + 'Valor Líquido Cliente : ' + FormatFloat('###,###,##0.00', TotalLiquidoCliente);
end;

procedure TfVisaoFaturamento.ContabilizaHint2;
var TotalBruto, TotalDesconto, TotalLiquidoCliente : Real;
    i : Integer;
    Registro : TBookMark;
begin
  Timer2.Enabled := False;

  TotalBruto := 0;
  TotalDesconto := 0;
  TotalLiquidoCliente := 0;

  with dmFaturamento do
  begin
    Registro := qFaturamento2.GetBookmark;
    dbFaturamento2.DisableScroll;
    qFaturamento2.DisableControls;
    qFaturamento2.First;

    for i := 0 to Pred(dbFaturamento2.SelectedRows.Count) do
    begin
      qFaturamento2.GotoBookmark(Pointer(dbFaturamento2.SelectedRows.Items[i]));

      TotalBruto := TotalBruto + qFaturamento2VALORTOTAL.Value;
      TotalDesconto := TotalDesconto + qFaturamento2VALORDESCONTO.Value;
      TotalLiquidoCliente := TotalLiquidoCliente + qFaturamento2VALORLIQUIDO.Value;
    end;

    qFaturamento2.GotoBookmark(Registro);
    qFaturamento2.EnableControls;
    dbFaturamento2.EnableScroll;
    dbFaturamento2.ShowHint := True;
  end;

  dbFaturamento2.Hint := 'Resumo dos item(ns) Faturado(s) selecionado(s)' + #13 + #13;

  dbFaturamento2.Hint := dbFaturamento2.Hint + 'Valor Bruto : ' + FormatFloat('###,###,##0.00', TotalBruto) + #13;
  dbFaturamento2.Hint := dbFaturamento2.Hint + 'Valor Desconto : ' + FormatFloat('###,###,##0.00', TotalDesconto) + #13;
  dbFaturamento2.Hint := dbFaturamento2.Hint + 'Valor Líquido Cliente : ' + FormatFloat('###,###,##0.00', TotalLiquidoCliente);
end;

procedure TfVisaoFaturamento.dbFaturamentoCellClick(Column: TColumn);
begin
  dbFaturamento.ShowHint := False;
  dbFaturamento.Hint := '';

  Timer1.Enabled := False;
  Timer1.Enabled := True;
end;

procedure TfVisaoFaturamento.dbFaturamentoKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  dbFaturamentoCellClick(Nil);
end;

procedure TfVisaoFaturamento.dbFaturamento2CellClick(Column: TColumn);
begin
  dbFaturamento2.ShowHint := False;
  dbFaturamento2.Hint := '';

  Timer2.Enabled := False;
  Timer2.Enabled := True;
end;

procedure TfVisaoFaturamento.dbFaturamento2KeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  dbFaturamento2CellClick(Nil);
end;

procedure TfVisaoFaturamento.btPesquisaClienteClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Cliente', [rfReplaceAll]);
    TipoPesquisa := 'CLIENTE10';
    ShowModal;
  end;
end;

procedure TfVisaoFaturamento.edtClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtCliente.Clear;
    IdCliente := -1;
  end;
end;

procedure TfVisaoFaturamento.edtProjetoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtCliente.Clear;
    IdProjeto := -1;
  end;
end;

procedure TfVisaoFaturamento.btPesquisaProjetoClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Projeto', [rfReplaceAll]);
    TipoPesquisa := 'PROJETO10';
    ShowModal;
  end;
end;

procedure TfVisaoFaturamento.sbImprimirRatClick(Sender: TObject);
begin
  with dmFaturamento do
  begin
    if qFaturamento.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        if cbFilial.Checked then
          pprFaturamentoFilial.Print
        else
          pprFaturamento.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

procedure TfVisaoFaturamento.cbFilialClick(Sender: TObject);
begin
  CarregaFilial;

  if cbFilial.Checked then
  begin
    pnlFilial.Visible := True;
    pnlFilial2.Visible := True;
  end
  else
  begin
    pnlFilial.Visible := False;
    pnlFilial2.Visible := False;
  end;

  btPesquisarClick(Nil);
end;

procedure TfVisaoFaturamento.CarregaFilial;
begin
  with dmFaturamento do
  begin
    dsFilial.OnDataChange := Nil;

    qFilial.Close;
    qFilial.SQL.Clear;
    qFilial.SQL.Add(SQLFilial);

    if lcbFilial.Text <> '' then
      qFilial.SQL.Add(' AND IDCRMFILIAL = ' + lcbFilial.KeyValue);

    qFilial.SQL.Add(' ORDER BY ' + OrdemFilial);

    qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFilial.Open;

    dsFilial.OnDataChange := dsFilialDataChange;
  end;
end;

procedure TfVisaoFaturamento.dbgFilialTitleClick(Column: TColumn);
var i : Integer;
begin
  if Pos(Column.FieldName, OrdemFilial) <> 0 then
  begin
    if Pos('DESC', OrdemFilial) = 0 then
      OrdemFilial := Trim(OrdemFilial) + ' DESC '
    else
      OrdemFilial := Trim(StringReplace(OrdemFilial, ' DESC ', '', [rfReplaceAll]));
  end
  else
    OrdemFilial := Column.FieldName;

  for i := 0 to dbgFilial.Columns.Count - 1 do
    dbgFilial.Columns[i].Title.Font.Color := clNavy;

  dbgFilial.Columns[Column.Index].Title.Font.Color := clRed;

  btPesquisarClick(Nil);
end;

procedure TfVisaoFaturamento.dbgFilial2TitleClick(Column: TColumn);
var i : Integer;
begin
  if Pos(Column.FieldName, OrdemFilial) <> 0 then
  begin
    if Pos('DESC', OrdemFilial) = 0 then
      OrdemFilial := Trim(OrdemFilial) + ' DESC '
    else
      OrdemFilial := Trim(StringReplace(OrdemFilial, ' DESC ', '', [rfReplaceAll]));
  end
  else
    OrdemFilial := Column.FieldName;

  for i := 0 to dbgFilial2.Columns.Count - 1 do
    dbgFilial2.Columns[i].Title.Font.Color := clNavy;

  dbgFilial2.Columns[Column.Index].Title.Font.Color := clRed;

  btPesquisarClick(Nil);
end;

procedure TfVisaoFaturamento.lcbFilialChange(Sender: TObject);
begin
  CarregaFilial;

  btPesquisarClick(Nil);
end;

procedure TfVisaoFaturamento.AdvGlowButton1Click(Sender: TObject);
begin
  with dmFaturamento do
  begin
    if qFaturamento2.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        pprFaturas.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

procedure TfVisaoFaturamento.cbDataClick(Sender: TObject);
begin
  if cbData.Checked then
  begin
    dtInicio.Enabled := False;
    dtFim.Enabled := False;
  end
  else
  begin
    dtInicio.Enabled := True;
    dtFim.Enabled := True;
  end;

  btPesquisarClick(Nil);
end;

procedure TfVisaoFaturamento.cbData2Click(Sender: TObject);
begin
  if cbData2.Checked then
  begin
    dtInicio2.Enabled := False;
    dtFim2.Enabled := False;
  end
  else
  begin
    dtInicio2.Enabled := True;
    dtFim2.Enabled := True;
  end;

  btPesquisarClick(Nil);
end;

procedure TfVisaoFaturamento.Label1DblClick(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Application.CreateForm(TfParametroIntervaloPesquisa, fParametroIntervaloPesquisa);

  with fParametroIntervaloPesquisa do
  begin
    Formulario := 'F00048';
    IdData := 'PERIODORAT';
    ShowModal;
  end;

  DefineIntervaloPesquisa('F00048', 'PERIODORAT', Inicio, Fim, fMain.Usuario);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;
end;

procedure TfVisaoFaturamento.Label21DblClick(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Application.CreateForm(TfParametroIntervaloPesquisa, fParametroIntervaloPesquisa);

  with fParametroIntervaloPesquisa do
  begin
    Formulario := 'F00048';
    IdData := 'PERIODOFATURAMENTO';
    ShowModal;
  end;

  DefineIntervaloPesquisa('F00048', 'PERIODOFATURAMENTO', Inicio, Fim, fMain.Usuario);

  dtInicio2.Date := Inicio;
  dtFim2.Date := Fim;
end;

end.
