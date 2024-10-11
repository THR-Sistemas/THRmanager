unit uConsultaRepasse;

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
  TfConsultaRepasse = class(TForm)
    ImageList1: TImageList;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    chHoras: TChart;
    BarSeries1: TBarSeries;
    Panel3: TPanel;
    cb3D: TCheckBox;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure cb3DClick(Sender: TObject);
    procedure CarregaRepassesIntervalo;
    procedure ContabilizaCampos;
    procedure MontaGrafico;
    procedure CarregaGrafico;
  private
    { Private declarations }
  public
    { Public declarations }
    IdCliente, IdProjeto : Integer;
  end;

var
  fConsultaRepasse: TfConsultaRepasse;

implementation

uses uFuncCustom, uMain, DB, udmConsultaRepasse, uPesquisaDinamica,
  uRelatorioRepasse, udmRelatorioRepasse;

{$R *.dfm}

procedure TfConsultaRepasse.FormShow(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Ajustatela( fConsultaRepasse );

//  CarregaGridj( dbAcesso );

  pgcPrincipal.ActivePageIndex := 0;

  RetornaVigenciaMeta(Inicio, Fim, Date);

  CarregaGrafico;
end;

procedure TfConsultaRepasse.FormCreate(Sender: TObject);
begin
  IdCliente := -1;
  IdProjeto := -1;

  Application.CreateForm(TdmConsultaRepasse, dmConsultaRepasse);
end;

procedure TfConsultaRepasse.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fConsultaRepasse );
  FreeAndNil(dmConsultaRepasse);

  fConsultaRepasse := Nil;
  Action := caFree;
end;

procedure TfConsultaRepasse.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     CarregaGrafico;
end;

procedure TfConsultaRepasse.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then
    Self.Close;
end;

procedure TfConsultaRepasse.AdvGlowButton1Click(Sender: TObject);
begin
  ChartPreview(Self, chHoras);
end;

procedure TfConsultaRepasse.cb3DClick(Sender: TObject);
begin
  chHoras.View3D := cb3D.Checked;
end;

procedure TfConsultaRepasse.CarregaRepassesIntervalo;
begin
  with dmConsultaRepasse do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(dmRelatorioRepasse.sqlPadrao);

    if (fRelatorioRepasse.IdCliente <> -1) and (fRelatorioRepasse.lcbLote.Text = '') then
      qAux.SQL.Add(' AND A.IDCRMCLIENTE = ' + IntToStr(fRelatorioRepasse.IdCliente));

    if fRelatorioRepasse.lcbFilial.Text <> '' then
      qAux.SQL.Add(' AND C.IDCRMCOLABORADORREPASSE IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + fRelatorioRepasse.lcbFilial.KeyValue + ')');

    if (fRelatorioRepasse.lcbColaborador.Text <> '') and (fRelatorioRepasse.lcbLote.Text = '') then
      qAux.SQL.Add(' AND C.IDCRMCOLABORADORREPASSE = ' + IntToStr(fRelatorioRepasse.lcbColaborador.KeyValue));

    if fRelatorioRepasse.lcbFilial2.Text <> '' then
      qAux.SQL.Add(' AND D.IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFILIAL = ' + fRelatorioRepasse.lcbFilial2.KeyValue + ')');

    if (fRelatorioRepasse.lcbColaborador2.Text <> '') and (fRelatorioRepasse.lcbLote.Text = '') then
      qAux.SQL.Add(' AND D.IDCRMCOLABORADOR = ' + IntToStr(fRelatorioRepasse.lcbColaborador2.KeyValue));

    qAux.SQL.Add(' AND ISNULL(A.FLAGDESCONSIDERAREPASSE, ''N'') = ''N'' ');

    if fRelatorioRepasse.lcbLote.Text <> '' then
    begin
      qAux.SQL.Add(' AND A.IDCRMLOTEREPASSE = ' + IntToStr(fRelatorioRepasse.lcbLote.KeyValue));
    end
    else
    begin
      qAux.SQL.Add(' AND A.IDCRMLOTEREPASSE IS NULL ');
      qAux.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', fRelatorioRepasse.dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', fRelatorioRepasse.dtFim.Date)));
    end;

    qAux.ParamByName('CODCOLIGADA').Value := fMain.Empresa;

    qAux.Filtered := False;
    qAux.Filter := ' IDCRMCOLABORADOR = ' + dmRelatorioRepasse.qColaboradorIDCRMCOLABORADOR.AsString;
    qAux.Filtered := True;

    qAux.SQL.Add(' ORDER BY A.CODCOLIGADA, 4, A.DATA, 8, 3 ');

    if not dmRelatorioRepasse.qColaborador.IsEmpty then
      qAux.Open;
  end;
end;

procedure TfConsultaRepasse.ContabilizaCampos;
var IdColaborador : Integer;
    ValorRepasseTotal: Real;
    NomeColaborador : String;
begin
  with dmConsultaRepasse do
  begin
    cdsRepasses.EmptyDataSet;

    if qAux.IsEmpty then
      Exit;

    IdColaborador := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger;
    NomeColaborador := qAux.FieldByName('NOMECOLABORADOR').AsString;

    ValorRepasseTotal := 0;

    while not qAux.Eof do
    begin
      if IdColaborador <> qAux.FieldByName('IDCRMCOLABORADOR').AsInteger then
      begin
        cdsRepasses.Insert;
        cdsRepasses.FieldByName('CODCOLIGADA').AsInteger := fMain.Empresa;
        cdsRepasses.FieldByName('IDCRMCOLABORADOR').AsInteger := IdColaborador;
        cdsRepasses.FieldByName('NOME').AsString := NomeColaborador;
        cdsRepasses.FieldByName('VALOR').AsFloat := ValorRepasseTotal;
        cdsRepasses.Post;

        ValorRepasseTotal := 0;
        IdColaborador := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger;
        NomeColaborador := qAux.FieldByName('NOMECOLABORADOR').AsString;

        ValorRepasseTotal := ValorRepasseTotal + qAux.FieldByName('VALORREPASSE').AsFloat;
      end
      else
        ValorRepasseTotal := ValorRepasseTotal + qAux.FieldByName('VALORREPASSE').AsFloat;

      qAux.Next;
    end;

    cdsRepasses.Insert;
    cdsRepasses.FieldByName('CODCOLIGADA').AsInteger := fMain.Empresa;
    cdsRepasses.FieldByName('IDCRMCOLABORADOR').AsInteger := IdColaborador;
    cdsRepasses.FieldByName('NOME').AsString := NomeColaborador;
    cdsRepasses.FieldByName('VALOR').AsFloat := ValorRepasseTotal;
    cdsRepasses.Post;
  end;
end;

procedure TfConsultaRepasse.MontaGrafico;
begin
  chHoras.Title.Text.Clear;

  if (Trim(fRelatorioRepasse.edtCliente.Text) <> '') then
    chHoras.Title.Text.Add('Gráfico de Repasses no Cliente "' + FormataNome(Trim(Copy(fRelatorioRepasse.edtCliente.Text, Pos('-', fRelatorioRepasse.edtCliente.Text) + 1, Length(fRelatorioRepasse.edtCliente.Text)))) + '"');

  chHoras.Title.Text.Add('');
  chHoras.Title.Text.Add('');

  with dmConsultaRepasse do
  begin
    chHoras.Series[0].Clear;

    if cdsRepasses.IsEmpty then
      Exit;

    cdsRepasses.First;

    while not cdsRepasses.Eof do
    begin
      chHoras.Series[0].Add(cdsRepasses.FieldByName('VALOR').AsFloat, cdsRepasses.FieldByName('NOME').AsString);
      cdsRepasses.Next;
    end;
  end;
end;

procedure TfConsultaRepasse.CarregaGrafico;
begin
  CarregaRepassesIntervalo;

  ContabilizaCampos;

  MontaGrafico;
end;

end.
