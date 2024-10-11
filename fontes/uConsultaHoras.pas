unit uConsultaHoras;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, AdvGlowButton, StdCtrls, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxImageComboBox, Mask, JvExMask, JvToolEdit, AdvToolBar,
  Grids, DBGrids, JvExDBGrids, JvDBGrid, ImgList, ComCtrls, ExtCtrls,
  JvExExtCtrls, JvNetscapeSplitter, TeeProcs, TeEngine, Chart, DbChart,
  Series, TeePrevi, JvExControls, JvDBLookup, JvExStdCtrls, JvCombobox,
  JvDBCombobox, dxSkinsCore, dxSkinsDefaultPainters, CheckLst,
  JvExtComponent, JvCaptionPanel, DBClient, TeCanvas;

type
  TfConsultaHoras = class(TForm)
    pnlBotoes: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btPesquisar: TAdvGlowButton;
    ImageList1: TImageList;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    AdvToolBarContainer3: TAdvToolBarContainer;
    chHoras: TChart;
    BarSeries1: TBarSeries;
    Panel3: TPanel;
    cb3D: TCheckBox;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    Label2: TLabel;
    Label3: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    Label1: TLabel;
    Label4: TLabel;
    edtCliente: TEdit;
    edtProjeto: TEdit;
    btPesquisaCliente: TAdvGlowButton;
    btPesquisaProjeto: TAdvGlowButton;
    cbClienteFaturamento: TCheckBox;
    cbClienteSemFaturamento: TCheckBox;
    Label5: TLabel;
    lcbFilial: TJvDBLookupCombo;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btPesquisarClick(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure cb3DClick(Sender: TObject);
    procedure btPesquisaClienteClick(Sender: TObject);
    procedure btPesquisaProjetoClick(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtProjetoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CarregaRatsIntervalo;
    procedure ContabilizaCampos;
    procedure MontaGrafico;
    procedure cbClienteFaturamentoClick(Sender: TObject);
    procedure cbClienteSemFaturamentoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    IdCliente, IdProjeto : Integer;
  end;

var
  fConsultaHoras: TfConsultaHoras;

implementation

uses uFuncCustom, uMain, DB, udmConsultaHoras, uPesquisaDinamica;

{$R *.dfm}

procedure TfConsultaHoras.FormShow(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Ajustatela( fConsultaHoras );

//  CarregaGridj( dbAcesso );

  pgcPrincipal.ActivePageIndex := 0;

  RetornaVigenciaMeta(Inicio, Fim, Date);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;

  lcbFilial.KeyValue := RetornaFilialColaboradorLogado;

  if UsuarioAlteraRatdeOutros = 'N' then
  begin
    cbClienteFaturamento.Checked := True;
    cbClienteFaturamento.Visible := False;
    cbClienteSemFaturamento.Visible := False;
  end
  else
  begin
    cbClienteFaturamento.Checked := True;
    cbClienteFaturamento.Visible := True;
    cbClienteSemFaturamento.Visible := True;
  end;
end;

procedure TfConsultaHoras.FormCreate(Sender: TObject);
begin
  IdCliente := -1;
  IdProjeto := -1;

  Application.CreateForm(TdmConsultaHoras, dmConsultaHoras);
end;

procedure TfConsultaHoras.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fConsultaHoras );
  FreeAndNil(dmConsultaHoras);

  fConsultaHoras := Nil;
  Action := caFree;
end;

procedure TfConsultaHoras.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     btPesquisarClick( sender );
end;

procedure TfConsultaHoras.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then
    Self.Close;
end;

procedure TfConsultaHoras.btPesquisarClick(Sender: TObject);
begin
  CarregaRatsIntervalo;

  ContabilizaCampos;

  MontaGrafico;
end;

procedure TfConsultaHoras.AdvGlowButton1Click(Sender: TObject);
begin
  ChartPreview(Self, chHoras);
end;

procedure TfConsultaHoras.cb3DClick(Sender: TObject);
begin
  chHoras.View3D := cb3D.Checked;
end;

procedure TfConsultaHoras.btPesquisaClienteClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Cliente', [rfReplaceAll]);
    TipoPesquisa := 'CLIENTE2';
    ShowModal;
  end;
end;

procedure TfConsultaHoras.btPesquisaProjetoClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Projeto', [rfReplaceAll]);
    TipoPesquisa := 'PROJETO2';
    ShowModal;
  end;
end;

procedure TfConsultaHoras.edtClienteKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtCliente.Clear;
    IdCliente := -1;
  end;
end;

procedure TfConsultaHoras.edtProjetoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtProjeto.Clear;
    IdProjeto := -1;
  end;
end;

procedure TfConsultaHoras.CarregaRatsIntervalo;
begin
  if dtInicio.Date = 0 then
  begin
    Application.MessageBox('Favor informar a Data de Início', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if dtFim.Date = 0 then
  begin
    Application.MessageBox('Favor informar a Data de Fim', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  with dmConsultaHoras do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT A.*, B.APELIDO NOME FROM CRMRAT A, CRMCOLABORADOR B ' +
                 '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '    AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ' +
                 '    AND ISNULL(B.PARTICIPAGRAFICO, ''N'') = ''S'' ' +
                 '    AND ISNULL(A.RATFATURA, ''S'') = ''S'' ' +
                 '    AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));

    if Trim(edtCliente.Text) <> '' then
      qAux.SQL.Add(' AND A.IDCRMCLIENTE = ' + Trim(Copy(edtCliente.Text, 1, Pos('-', edtCliente.Text) - 1)));

    if Trim(edtProjeto.Text) <> '' then
      qAux.SQL.Add(' AND A.IDCRMPROJETO = ' + Trim(Copy(edtProjeto.Text, 1, Pos('-', edtProjeto.Text) - 1)));

    if (cbClienteFaturamento.Checked) and (not cbClienteSemFaturamento.Checked) then
      qAux.SQL.Add(' AND A.IDCRMCLIENTE IN (SELECT IDCRMCLIENTE FROM CRMCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )')
    else if (not cbClienteFaturamento.Checked) and (cbClienteSemFaturamento.Checked) then
      qAux.SQL.Add(' AND A.IDCRMCLIENTE IN (SELECT IDCRMCLIENTE FROM CRMCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )');

    if lcbFilial.Text <> '' then
      qAux.SQL.Add(' AND A.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + lcbFilial.KeyValue + ')');

    qAux.SQL.Add(' AND B.IDCRMFILIAL IN (SELECT IDCRMFILIAL FROM CRMFILIAL WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(FLAGGRAFICOHORAS, ''N'') = ''S'') ');

    qAux.SQL.Add(' ORDER BY A.IDCRMCOLABORADOR ');

    qAux.Open;
  end;
end;

procedure TfConsultaHoras.ContabilizaCampos;
var IdColaborador : Integer;
    QtdHoras, QtdHorasTotal : Real;
    NomeColaborador : String;
begin
  with dmConsultaHoras do
  begin
    cdsHoras.EmptyDataSet;

    if qAux.IsEmpty then
      Exit;

    IdColaborador := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger;
    NomeColaborador := qAux.FieldByName('NOME').AsString;
    QtdHoras := 0;
    QtdHorasTotal := 0;

    while not qAux.Eof do
    begin
      if IdColaborador <> qAux.FieldByName('IDCRMCOLABORADOR').AsInteger then
      begin
        cdsHoras.Insert;
        cdsHoras.FieldByName('CODCOLIGADA').AsInteger := qAux.FieldByName('CODCOLIGADA').AsInteger;
        cdsHoras.FieldByName('IDCRMCOLABORADOR').AsInteger := IdColaborador;
        cdsHoras.FieldByName('NOME').AsString := NomeColaborador;
        cdsHoras.FieldByName('QTDHORAS').AsFloat := QtdHorasTotal;
        cdsHoras.Post;

        QtdHoras := 0;
        QtdHorasTotal := 0;
        IdColaborador := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger;
        NomeColaborador := qAux.FieldByName('NOME').AsString;

        FormataHorario(qAux.FieldByName('HORAINICIO').Value, qAux.FieldByName('INTERVALO').Value, qAux.FieldByName('HORAFIM').Value, QtdHoras, qAux.FieldByName('HORARIOTRANSLADO').Value);
        QtdHorasTotal := QtdHorasTotal + QtdHoras;
      end
      else
      begin
        FormataHorario(qAux.FieldByName('HORAINICIO').Value, qAux.FieldByName('INTERVALO').Value, qAux.FieldByName('HORAFIM').Value, QtdHoras, qAux.FieldByName('HORARIOTRANSLADO').Value);
        QtdHorasTotal := QtdHorasTotal + QtdHoras;
      end;

      qAux.Next;
    end;

    cdsHoras.Insert;
    cdsHoras.FieldByName('CODCOLIGADA').AsInteger := qAux.FieldByName('CODCOLIGADA').AsInteger;
    cdsHoras.FieldByName('IDCRMCOLABORADOR').AsInteger := IdColaborador;
    cdsHoras.FieldByName('NOME').AsString := NomeColaborador;
    cdsHoras.FieldByName('QTDHORAS').AsFloat := QtdHorasTotal;
    cdsHoras.Post;
  end;
end;

procedure TfConsultaHoras.MontaGrafico;
begin
  chHoras.Title.Text.Clear;

  if (Trim(edtCliente.Text) = '') and (Trim(edtProjeto.Text) = '') then
    chHoras.Title.Text.Add('Gráfico Geral de Horas')
  else if (Trim(edtCliente.Text) <> '') and (Trim(edtProjeto.Text) <> '') then
    chHoras.Title.Text.Add('Gráfico de Horas no Cliente "' + FormataNome(Trim(Copy(edtCliente.Text, Pos('-', edtCliente.Text) + 1, Length(edtCliente.Text)))) + '" para o Projeto "' + FormataNome(Trim(Copy(edtProjeto.Text, Pos('-', edtProjeto.Text) + 1, Length(edtProjeto.Text)))) + '"')
  else if (Trim(edtCliente.Text) <> '') then
    chHoras.Title.Text.Add('Gráfico de Horas no Cliente "' + FormataNome(Trim(Copy(edtCliente.Text, Pos('-', edtCliente.Text) + 1, Length(edtCliente.Text)))) + '"')
  else if (Trim(edtProjeto.Text) <> '') then
    chHoras.Title.Text.Add('Gráfico de Horas para o Projeto "' + FormataNome(Trim(Copy(edtProjeto.Text, Pos('-', edtProjeto.Text) + 1, Length(edtProjeto.Text)))) + '"');

  chHoras.Title.Text.Add('');
  chHoras.Title.Text.Add('');

  with dmConsultaHoras do
  begin
    chHoras.Series[0].Clear;

    if cdsHoras.IsEmpty then
      Exit;

    cdsHoras.First;

    while not cdsHoras.Eof do
    begin
      chHoras.Series[0].Add(cdsHoras.FieldByName('QTDHORAS').AsFloat, cdsHoras.FieldByName('NOME').AsString);
      cdsHoras.Next;
    end;
  end;
end;

procedure TfConsultaHoras.cbClienteFaturamentoClick(Sender: TObject);
begin
  if cbClienteFaturamento.Checked then
    cbClienteSemFaturamento.Checked := False;
end;

procedure TfConsultaHoras.cbClienteSemFaturamentoClick(Sender: TObject);
begin
  if cbClienteSemFaturamento.Checked then
    cbClienteFaturamento.Checked := False;
end;

end.
