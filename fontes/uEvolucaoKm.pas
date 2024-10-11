unit uEvolucaoKm;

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
  TfEvolucaoKm = class(TForm)
    pnlBotoes: TAdvDockPanel;
    btPesquisar: TAdvGlowButton;
    ImageList1: TImageList;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    chEvolucao: TChart;
    Panel3: TPanel;
    cb3D: TCheckBox;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    TabSheet2: TTabSheet;
    Panel4: TPanel;
    Panel5: TPanel;
    Panel6: TPanel;
    cb3D2: TCheckBox;
    AdvGlowButton3: TAdvGlowButton;
    AdvGlowButton4: TAdvGlowButton;
    chKm: TChart;
    BarSeries1: TBarSeries;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarMenuButton1: TAdvToolBarMenuButton;
    AdvToolBarContainer1: TAdvToolBarContainer;
    Label2: TLabel;
    Label3: TLabel;
    Label1: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    edtCliente: TEdit;
    edtProjeto: TEdit;
    btPesquisaCliente: TAdvGlowButton;
    btPesquisaProjeto: TAdvGlowButton;
    btFiltroColaborador: TAdvGlowButton;
    edFiltroColaborador: TEdit;
    AdvGlowButton5: TAdvGlowButton;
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
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure MontaGrafico;
    procedure MontaGrafico2;
    procedure CriaSeries;
    procedure CarregaRats;
    procedure CarregaRats2;
    procedure btFiltroColaboradorClick(Sender: TObject);
    procedure edFiltroColaboradorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cb3D2Click(Sender: TObject);
    procedure AdvGlowButton3Click(Sender: TObject);
    procedure btPesquisaProjetoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    IdCliente, IdProjeto : Integer;
  end;

var
  fEvolucaoKm: TfEvolucaoKm;

implementation

uses uFuncCustom, uMain, DB, udmEvolucaoKm, uPesquisaDinamica,
  uFiltroColaborador, uDM;

{$R *.dfm}

procedure TfEvolucaoKm.FormShow(Sender: TObject);
var Inicio, Fim : TDate;
begin
  if (UsuarioAlteraRatdeOutros = 'N') then
  begin
    edFiltroColaborador.Text := RetornaInfoColaborador(RetornaColaboradorUsuario);

    btFiltroColaborador.Enabled := False;
    edFiltroColaborador.Enabled := False;
  end
  else
  begin
    if Trim(DM.FiltroColaboradorGrafico) <> '' then
      edFiltroColaborador.Text := 'Filtro Ativo'
    else
      edFiltroColaborador.Text := 'Todos';
  end;

  Ajustatela( fEvolucaoKm );

  pgcPrincipal.ActivePageIndex := 0;

  RetornaVigenciaMeta(Inicio, Fim, Date);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;
end;

procedure TfEvolucaoKm.FormCreate(Sender: TObject);
begin
  IdCliente := -1;
  IdProjeto := -1;

  Application.CreateForm(TdmEvolucaoKm, dmEvolucaoKm);
end;

procedure TfEvolucaoKm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fEvolucaoKm );
  FreeAndNil(dmEvolucaoKm);

  fEvolucaoKm := Nil;
  Action := caFree;
end;

procedure TfEvolucaoKm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     btPesquisarClick( sender );
end;

procedure TfEvolucaoKm.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then
    Self.Close;
end;

procedure TfEvolucaoKm.btPesquisarClick(Sender: TObject);
begin
  CriaSeries;

  CarregaRats;

  MontaGrafico;

  CarregaRats2;

  MontaGrafico2;
end;

procedure TfEvolucaoKm.AdvGlowButton1Click(Sender: TObject);
begin
  ChartPreview(Self, chEvolucao);
end;

procedure TfEvolucaoKm.cb3DClick(Sender: TObject);
var i : Integer;
begin
  if cb3D.Checked then
  begin
    chEvolucao.View3D := True;

    for i := 0 to Pred(chEvolucao.SeriesCount) do
      (chEvolucao.Series[i] as TLineSeries).LinePen.Width := 1;
  end
  else
  begin
    chEvolucao.View3D := False;

    for i := 0 to Pred(chEvolucao.SeriesCount) do
      (chEvolucao.Series[i] as TLineSeries).LinePen.Width := 3;
  end;
end;

procedure TfEvolucaoKm.btPesquisaClienteClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Cliente', [rfReplaceAll]);
    TipoPesquisa := 'CLIENTE7';
    ShowModal;
  end;
end;

procedure TfEvolucaoKm.edtClienteKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtCliente.Clear;
    IdCliente := -1;
  end;
end;

procedure TfEvolucaoKm.MontaGrafico;
var i, j : Integer;
    Colaboradores : Array of Integer;
    Data : TDateTime;
    Registro : TBookMark;
begin
  SetLength(Colaboradores, 0);

  with dmEvolucaoKm do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ATIVO = ''S'' AND ISNULL(PARTICIPAGRAFICO, ''N'') = ''S'' ');

    if (UsuarioAlteraRatdeOutros = 'N') then
      qAux.SQL.Add(' AND IDCRMCOLABORADOR = ' + IntToStr(RetornaColaboradorUsuario))
    else if Trim(DM.FiltroColaboradorGrafico) <> '' then
      qAux.SQL.Add(' AND IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGrafico), 2, Length(Trim(DM.FiltroColaboradorGrafico)) - 2) + ')');

    qAux.SQL.Add(' ORDER BY IDCRMCOLABORADOR DESC ');
    qAux.Open;

    if qAux.FieldByName('IDCRMCOLABORADOR').AsInteger = 0 then
      Exit;

    SetLength(Colaboradores, qAux.FieldByName('IDCRMCOLABORADOR').AsInteger + 1);

    while not qAux.Eof do
    begin
      Colaboradores[qAux.FieldByName('IDCRMCOLABORADOR').AsInteger] := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger;

      qAux.Next;
    end;
  end;

  chEvolucao.Title.Text.Clear;

  if (Trim(edtCliente.Text) = '') and (Trim(edtProjeto.Text) = '') then
    chEvolucao.Title.Text.Add('Gráfico Geral de Evolução de Km')
  else if (Trim(edtCliente.Text) <> '') and (Trim(edtProjeto.Text) <> '') then
    chEvolucao.Title.Text.Add('Gráfico de Evolução de Km no Cliente "' + FormataNome(Trim(Copy(edtCliente.Text, Pos('-', edtCliente.Text) + 1, Length(edtCliente.Text)))) + '" para o Projeto "' + FormataNome(Trim(Copy(edtProjeto.Text, Pos('-', edtProjeto.Text) + 1, Length(edtProjeto.Text)))) + '"')
  else if (Trim(edtCliente.Text) <> '') then
    chEvolucao.Title.Text.Add('Gráfico de Evolução de Km no Cliente "' + FormataNome(Trim(Copy(edtCliente.Text, Pos('-', edtCliente.Text) + 1, Length(edtCliente.Text)))) + '"')
  else if (Trim(edtProjeto.Text) <> '') then
    chEvolucao.Title.Text.Add('Gráfico de Evolução de Km para o Projeto "' + FormataNome(Trim(Copy(edtProjeto.Text, Pos('-', edtProjeto.Text) + 1, Length(edtProjeto.Text)))) + '"');

  chEvolucao.Title.Text.Add('');
  chEvolucao.Title.Text.Add('');

  with dmEvolucaoKm do
  begin
    for i := 0 to Pred(chEvolucao.SeriesCount) do
      chEvolucao.Series[i].Clear;

    if cdsKm.IsEmpty then
      Exit;

    cdsKm.First;

    Data := 0;

    while not cdsKm.Eof do
    begin
      if cdsKm.FieldByName('DATA').AsDateTime > Data then
      begin
        Registro := cdsKm.GetBookmark;
        Data := cdsKm.FieldByName('DATA').AsDateTime;

        for i := 0 to High(Colaboradores) do
        begin
          if Colaboradores[i] <> 0 then
          begin
            cdsKm.Filtered := False;
            cdsKm.Filter := ' DATA = ' + QuotedStr(FormatDateTime('DD/MM/YYYY', Data)) + ' AND IDCRMCOLABORADOR = ' + IntToStr(Colaboradores[i]);
            cdsKm.Filtered := True;

            for j := 0 to Pred(chEvolucao.SeriesCount) do
            begin
              if chEvolucao.Series[j].Tag = Colaboradores[i] then
              begin
                if not cdsKm.IsEmpty then
                  chEvolucao.Series[j].Add(cdsKm.FieldByName('QTDKM').AsFloat, FormatDateTime('DD/MM/YYYY', cdsKm.FieldByName('DATA').AsDateTime))
                else
                  chEvolucao.Series[j].Add(0, FormatDateTime('DD/MM/YYYY', Data));

                Break;
              end;
            end;
          end;
        end;
        
        cdsKm.Filtered := False;
        cdsKm.GotoBookmark(Registro);
      end;

      cdsKm.Next;
    end;
  end;
end;

procedure TfEvolucaoKm.CriaSeries;
var DataInicio, DataFim : TDate;
    i : Integer;
    SerieLinha : TLineSeries;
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

  DataInicio := dtInicio.Date;
  DataFim := dtFim.Date;
  chEvolucao.SeriesList.Clear;

  with dmEvolucaoKm do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT A.IDCRMCOLABORADOR, B.APELIDO NOME ' +
                 '   FROM CRMRAT A, CRMCOLABORADOR B ' +
                 '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '    AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ' +
                 '    AND ISNULL(B.PARTICIPAGRAFICO, ''N'') = ''S'' ' +
                 '    AND ISNULL(B.ATIVO, ''N'') = ''S'' ' +
                 '    AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', DataInicio)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', DataFim)));

    if Trim(edtCliente.Text) <> '' then
      qAux.SQL.Add(' AND A.IDCRMCLIENTE = ' + Trim(Copy(edtCliente.Text, 1, Pos('-', edtCliente.Text) - 1)));

    if Trim(edtProjeto.Text) <> '' then
      qAux.SQL.Add(' AND A.IDCRMPROJETO = ' + Trim(Copy(edtProjeto.Text, 1, Pos('-', edtProjeto.Text) - 1)));

    if (UsuarioAlteraRatdeOutros = 'N') then
      qAux.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + IntToStr(RetornaColaboradorUsuario))
    else if Trim(DM.FiltroColaboradorGrafico) <> '' then
      qAux.SQL.Add(' AND A.IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGrafico), 2, Length(Trim(DM.FiltroColaboradorGrafico)) - 2) + ')');

    qAux.SQL.Add(' GROUP BY A.IDCRMCOLABORADOR, B.APELIDO ' +
                 ' ORDER BY A.IDCRMCOLABORADOR');
    qAux.Open;

    if qAux.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para' + #13 +
                             'exibição no período informado!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
    begin
      while not qAux.Eof do
      begin
        SerieLinha := TLineSeries.Create(chEvolucao);
        SerieLinha.Title := FormataNome(qAux.FieldByName('NOME').AsString);
        SerieLinha.Tag := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger;
        SerieLinha.Marks.Visible := True;
        SerieLinha.Marks.Style := smsValue;
        SerieLinha.Marks.BackColor := clWhite;
        SerieLinha.ValueFormat := '#,##0.#';

        if not cb3D.Checked then
          SerieLinha.LinePen.Width := 3;

        chEvolucao.AddSeries(SerieLinha);

        qAux.Next;
      end;
    end;
  end;
end;

procedure TfEvolucaoKm.CarregaRats;
var DataInicio, DataFim, Data : TDate;
    IdColaborador : Integer;
    QtdKm, QtdKmTotal : Real;
    NomeColaborador : String;
begin
  DataInicio := dtInicio.Date;
  DataFim := dtFim.Date;

  with dmEvolucaoKm do
  begin
    cdsKm.EmptyDataSet;

    while DataInicio <= DataFim do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT A.*, B.APELIDO NOME FROM CRMRAT A, CRMCOLABORADOR B ' +
                   '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                   '    AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ' +
                   '    AND ISNULL(B.PARTICIPAGRAFICO, ''N'') = ''S'' ' +
                   '    AND ISNULL(B.ATIVO, ''N'') = ''S'' ' +
                   '    AND A.DATA = ' + QuotedStr(FormatDateTime('MM/DD/YYYY', DataInicio)));

      if Trim(edtCliente.Text) <> '' then
        qAux.SQL.Add(' AND A.IDCRMCLIENTE = ' + Trim(Copy(edtCliente.Text, 1, Pos('-', edtCliente.Text) - 1)));

      if Trim(edtProjeto.Text) <> '' then
        qAux.SQL.Add(' AND A.IDCRMPROJETO = ' + Trim(Copy(edtProjeto.Text, 1, Pos('-', edtProjeto.Text) - 1)));

      if (UsuarioAlteraRatdeOutros = 'N') then
        qAux.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + IntToStr(RetornaColaboradorUsuario))
      else if Trim(DM.FiltroColaboradorGrafico) <> '' then
        qAux.SQL.Add(' AND A.IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGrafico), 2, Length(Trim(DM.FiltroColaboradorGrafico)) - 2) + ')');

      qAux.SQL.Add(' ORDER BY A.IDCRMCOLABORADOR ');
      qAux.Open;

      IdColaborador := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger;
      NomeColaborador := qAux.FieldByName('NOME').AsString;
      Data := qAux.FieldByName('DATA').AsDateTime;
      QtdKm := 0;
      QtdKmTotal := 0;

      while not qAux.Eof do
      begin
        if IdColaborador <> qAux.FieldByName('IDCRMCOLABORADOR').AsInteger then
        begin
          cdsKm.Insert;
          cdsKm.FieldByName('CODCOLIGADA').AsInteger := qAux.FieldByName('CODCOLIGADA').AsInteger;
          cdsKm.FieldByName('IDCRMCOLABORADOR').AsInteger := IdColaborador;
          cdsKm.FieldByName('NOME').AsString := NomeColaborador;
          cdsKm.FieldByName('DATA').AsDateTime := Data;
          cdsKm.FieldByName('QTDKM').AsFloat := QtdKmTotal;
          cdsKm.Post;

          QtdKm := 0;
          QtdKmTotal := 0;
          IdColaborador := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger;
          NomeColaborador := qAux.FieldByName('NOME').AsString;
          Data := qAux.FieldByName('DATA').AsDateTime;

          QtdKm := qAux.FieldByName('KMDESLOCAMENTO').AsFloat;
          QtdKmTotal := QtdKmTotal + QtdKm;
        end
        else
        begin
          QtdKm := qAux.FieldByName('KMDESLOCAMENTO').AsFloat;
          QtdKmTotal := QtdKmTotal + QtdKm;
        end;

        qAux.Next;
      end;

      if not qAux.isEmpty then
      begin
        cdsKm.Insert;
        cdsKm.FieldByName('CODCOLIGADA').AsInteger := qAux.FieldByName('CODCOLIGADA').AsInteger;
        cdsKm.FieldByName('IDCRMCOLABORADOR').AsInteger := IdColaborador;
        cdsKm.FieldByName('NOME').AsString := NomeColaborador;
        cdsKm.FieldByName('DATA').AsDateTime := Data;
        cdsKm.FieldByName('QTDKM').AsFloat := QtdKmTotal;
        cdsKm.Post;
      end;

      DataInicio := DataInicio + 1;
    end;
  end;
end;

procedure TfEvolucaoKm.btFiltroColaboradorClick(Sender: TObject);
begin
  Application.CreateForm(TfFiltroColaborador, fFiltroColaborador);
  fFiltroColaborador.Tipo := 'GRAFICO';
  fFiltroColaborador.ShowModal;

  if Trim(DM.FiltroColaboradorGrafico) <> '' then
    edFiltroColaborador.Text := 'Filtro Ativo'
  else
    edFiltroColaborador.Text := 'Todos';
end;

procedure TfEvolucaoKm.edFiltroColaboradorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DM.FiltroColaboradorGrafico := '';
    edFiltroColaborador.Text := 'Todos';
  end;
end;

procedure TfEvolucaoKm.CarregaRats2;
begin
  with dmEvolucaoKm do
  begin
    cdsKmGeral.EmptyDataSet;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT SUM(ISNULL(A.KMDESLOCAMENTO, 0)) QTDKM, MAX(B.APELIDO) NOME, A.IDCRMCOLABORADOR, A.CODCOLIGADA FROM CRMRAT A, CRMCOLABORADOR B ' +
                 '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '    AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ' +
                 '    AND ISNULL(B.PARTICIPAGRAFICO, ''N'') = ''S'' ' +
                 '    AND ISNULL(B.ATIVO, ''N'') = ''S'' ' +
                 '    AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' +  QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));

    if Trim(edtCliente.Text) <> '' then
      qAux.SQL.Add(' AND A.IDCRMCLIENTE = ' + Trim(Copy(edtCliente.Text, 1, Pos('-', edtCliente.Text) - 1)));

    if Trim(edtProjeto.Text) <> '' then
      qAux.SQL.Add(' AND A.IDCRMPROJETO = ' + Trim(Copy(edtProjeto.Text, 1, Pos('-', edtProjeto.Text) - 1)));

    if (UsuarioAlteraRatdeOutros = 'N') then
      qAux.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + IntToStr(RetornaColaboradorUsuario))
    else if Trim(DM.FiltroColaboradorGrafico) <> '' then
      qAux.SQL.Add(' AND A.IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGrafico), 2, Length(Trim(DM.FiltroColaboradorGrafico)) - 2) + ')');

    qAux.SQL.Add(' GROUP BY A.CODCOLIGADA, A.IDCRMCOLABORADOR ');
    qAux.SQL.Add(' ORDER BY 1 DESC, 2 ASC ');
    qAux.Open;

    while not qAux.Eof do
    begin
      cdsKmGeral.Insert;
      cdsKmGeral.FieldByName('CODCOLIGADA').AsInteger := qAux.FieldByName('CODCOLIGADA').AsInteger;
      cdsKmGeral.FieldByName('IDCRMCOLABORADOR').AsInteger := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger;
      cdsKmGeral.FieldByName('NOME').AsString := qAux.FieldByName('NOME').AsString;
      cdsKmGeral.FieldByName('QTDKM').AsFloat := qAux.FieldByName('QTDKM').AsFloat;
      cdsKmGeral.Post;

      qAux.Next;
    end;
  end;
end;

procedure TfEvolucaoKm.MontaGrafico2;
begin
  chKm.Title.Text.Clear;

  if (Trim(edtCliente.Text) = '') and (Trim(edtProjeto.Text) = '') then
    chKm.Title.Text.Add('Gráfico Geral de Km')
  else if (Trim(edtCliente.Text) <> '') and (Trim(edtProjeto.Text) <> '') then
    chKm.Title.Text.Add('Gráfico de Km no Cliente "' + FormataNome(Trim(Copy(edtCliente.Text, Pos('-', edtCliente.Text) + 1, Length(edtCliente.Text)))) + '" para o Projeto "' + FormataNome(Trim(Copy(edtProjeto.Text, Pos('-', edtProjeto.Text) + 1, Length(edtProjeto.Text)))) + '"')
  else if (Trim(edtCliente.Text) <> '') then
    chKm.Title.Text.Add('Gráfico de Km no Cliente "' + FormataNome(Trim(Copy(edtCliente.Text, Pos('-', edtCliente.Text) + 1, Length(edtCliente.Text)))) + '"')
  else if (Trim(edtProjeto.Text) <> '') then
    chKm.Title.Text.Add('Gráfico de Km para o Projeto "' + FormataNome(Trim(Copy(edtProjeto.Text, Pos('-', edtProjeto.Text) + 1, Length(edtProjeto.Text)))) + '"');

  chKm.Title.Text.Add('');
  chKm.Title.Text.Add('');

  with dmEvolucaoKm do
  begin
    chKm.Series[0].Clear;

    if cdsKmGeral.IsEmpty then
      Exit;

    cdsKmGeral.First;

    while not cdsKmGeral.Eof do
    begin
      chKm.Series[0].Add(cdsKmGeral.FieldByName('QTDKM').AsFloat, cdsKmGeral.FieldByName('NOME').AsString);
      cdsKmGeral.Next;
    end;
  end;
end;

procedure TfEvolucaoKm.cb3D2Click(Sender: TObject);
var i : Integer;
begin
  if cb3D2.Checked then
    chKm.View3D := True
  else
    chKm.View3D := False;
end;

procedure TfEvolucaoKm.AdvGlowButton3Click(Sender: TObject);
begin
  ChartPreview(Self, chKm);
end;

procedure TfEvolucaoKm.btPesquisaProjetoClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Projeto', [rfReplaceAll]);
    TipoPesquisa := 'PROJETO7';
    ShowModal;
  end;
end;

end.
