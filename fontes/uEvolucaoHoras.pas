unit uEvolucaoHoras;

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
  TfEvolucaoHoras = class(TForm)
    pnlBotoes: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btPesquisar: TAdvGlowButton;
    ImageList1: TImageList;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    Panel1: TPanel;
    Panel2: TPanel;
    AdvToolBarContainer3: TAdvToolBarContainer;
    AdvToolBarMenuButton3: TAdvToolBarMenuButton;
    chEvolucao: TChart;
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
    Label5: TLabel;
    btFiltroColaborador: TAdvGlowButton;
    edFiltroColaborador: TEdit;
    cbClienteFaturamento: TCheckBox;
    cbClienteSemFaturamento: TCheckBox;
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
    procedure MontaGrafico;
    procedure CriaSeries;
    procedure CarregaRats;
    procedure btFiltroColaboradorClick(Sender: TObject);
    procedure edFiltroColaboradorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbClienteFaturamentoClick(Sender: TObject);
    procedure cbClienteSemFaturamentoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    IdCliente, IdProjeto : Integer;
  end;

var
  fEvolucaoHoras: TfEvolucaoHoras;

implementation

uses uFuncCustom, uMain, DB, udmEvolucaoHoras, uPesquisaDinamica,
  uFiltroColaborador, uDM;

{$R *.dfm}

procedure TfEvolucaoHoras.FormShow(Sender: TObject);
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
  
  Ajustatela( fEvolucaoHoras );

//  CarregaGridj( dbAcesso );

  pgcPrincipal.ActivePageIndex := 0;

  RetornaVigenciaMeta(Inicio, Fim, Date);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;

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

procedure TfEvolucaoHoras.FormCreate(Sender: TObject);
begin
  IdCliente := -1;
  IdProjeto := -1;

  Application.CreateForm(TdmEvolucaoHoras, dmEvolucaoHoras);
end;

procedure TfEvolucaoHoras.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fEvolucaoHoras );
  FreeAndNil(dmEvolucaoHoras);

  fEvolucaoHoras := Nil;
  Action := caFree;
end;

procedure TfEvolucaoHoras.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     btPesquisarClick( sender );
end;

procedure TfEvolucaoHoras.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then
    Self.Close;
end;

procedure TfEvolucaoHoras.btPesquisarClick(Sender: TObject);
begin
  CriaSeries;

  CarregaRats;

  MontaGrafico;
end;

procedure TfEvolucaoHoras.AdvGlowButton1Click(Sender: TObject);
begin
  ChartPreview(Self, chEvolucao);
end;

procedure TfEvolucaoHoras.cb3DClick(Sender: TObject);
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

procedure TfEvolucaoHoras.btPesquisaClienteClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Cliente', [rfReplaceAll]);
    TipoPesquisa := 'CLIENTE3';
    ShowModal;
  end;
end;

procedure TfEvolucaoHoras.btPesquisaProjetoClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Projeto', [rfReplaceAll]);
    TipoPesquisa := 'PROJETO3';
    ShowModal;
  end;
end;

procedure TfEvolucaoHoras.edtClienteKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtCliente.Clear;
    IdCliente := -1;
  end;
end;

procedure TfEvolucaoHoras.edtProjetoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    edtProjeto.Clear;
    IdProjeto := -1;
  end;
end;

procedure TfEvolucaoHoras.MontaGrafico;
var i, j : Integer;
    Colaboradores : Array of Integer;
    Data : TDateTime;
    Registro : TBookMark;
begin
  SetLength(Colaboradores, 0);

  with dmEvolucaoHoras do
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
    chEvolucao.Title.Text.Add('Gráfico Geral de Evolução de Produtividade')
  else if (Trim(edtCliente.Text) <> '') and (Trim(edtProjeto.Text) <> '') then
    chEvolucao.Title.Text.Add('Gráfico de Evolução de Produtividade no Cliente "' + FormataNome(Trim(Copy(edtCliente.Text, Pos('-', edtCliente.Text) + 1, Length(edtCliente.Text)))) + '" para o Projeto "' + FormataNome(Trim(Copy(edtProjeto.Text, Pos('-', edtProjeto.Text) + 1, Length(edtProjeto.Text)))) + '"')
  else if (Trim(edtCliente.Text) <> '') then
    chEvolucao.Title.Text.Add('Gráfico de Evolução de Produtividade no Cliente "' + FormataNome(Trim(Copy(edtCliente.Text, Pos('-', edtCliente.Text) + 1, Length(edtCliente.Text)))) + '"')
  else if (Trim(edtProjeto.Text) <> '') then
    chEvolucao.Title.Text.Add('Gráfico de Evolução de Produtividade para o Projeto "' + FormataNome(Trim(Copy(edtProjeto.Text, Pos('-', edtProjeto.Text) + 1, Length(edtProjeto.Text)))) + '"');

  chEvolucao.Title.Text.Add('');
  chEvolucao.Title.Text.Add('');

  with dmEvolucaoHoras do
  begin
    for i := 0 to Pred(chEvolucao.SeriesCount) do
      chEvolucao.Series[i].Clear;

    if cdsHoras.IsEmpty then
      Exit;

    cdsHoras.First;

    Data := 0;

    while not cdsHoras.Eof do
    begin
      if cdsHoras.FieldByName('DATA').AsDateTime > Data then
      begin
        Registro := cdsHoras.GetBookmark;
        Data := cdsHoras.FieldByName('DATA').AsDateTime;

        for i := 0 to High(Colaboradores) do
        begin
          if Colaboradores[i] <> 0 then
          begin
            cdsHoras.Filtered := False;
            cdsHoras.Filter := ' DATA = ' + QuotedStr(FormatDateTime('DD/MM/YYYY', Data)) + ' AND IDCRMCOLABORADOR = ' + IntToStr(Colaboradores[i]);
            cdsHoras.Filtered := True;

            for j := 0 to Pred(chEvolucao.SeriesCount) do
            begin
              if chEvolucao.Series[j].Tag = Colaboradores[i] then
              begin
                if not cdsHoras.IsEmpty then
                  chEvolucao.Series[j].Add(cdsHoras.FieldByName('QTDHORAS').AsFloat, FormatDateTime('DD/MM/YYYY', cdsHoras.FieldByName('DATA').AsDateTime))
                else
                  chEvolucao.Series[j].Add(0, FormatDateTime('DD/MM/YYYY', Data));

                Break;
              end;
            end;
          end;
        end;
        
        cdsHoras.Filtered := False;
        cdsHoras.GotoBookmark(Registro);
      end;

      cdsHoras.Next;
    end;
  end;
end;

procedure TfEvolucaoHoras.CriaSeries;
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

  with dmEvolucaoHoras do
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
        SerieLinha.ValueFormat := '#,##0.0';

        if not cb3D.Checked then
          SerieLinha.LinePen.Width := 3;

        chEvolucao.AddSeries(SerieLinha);

        qAux.Next;
      end;
    end;
  end;
end;

procedure TfEvolucaoHoras.CarregaRats;
var DataInicio, DataFim, Data : TDate;
    IdColaborador : Integer;
    QtdHoras, QtdHorasTotal : Real;
    NomeColaborador : String;
begin
  DataInicio := dtInicio.Date;
  DataFim := dtFim.Date;

  with dmEvolucaoHoras do
  begin
    cdsHoras.EmptyDataSet;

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
                   '    AND ISNULL(A.RATFATURA, ''S'') = ''S'' ' +
                   '    AND A.DATA = ' + QuotedStr(FormatDateTime('MM/DD/YYYY', DataInicio)));

      if Trim(edtCliente.Text) <> '' then
        qAux.SQL.Add(' AND A.IDCRMCLIENTE = ' + Trim(Copy(edtCliente.Text, 1, Pos('-', edtCliente.Text) - 1)));

      if (cbClienteFaturamento.Checked) and (not cbClienteSemFaturamento.Checked) then
        qAux.SQL.Add(' AND A.IDCRMCLIENTE IN (SELECT IDCRMCLIENTE FROM CRMCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )')
      else if (not cbClienteFaturamento.Checked) and (cbClienteSemFaturamento.Checked) then
        qAux.SQL.Add(' AND A.IDCRMCLIENTE IN (SELECT IDCRMCLIENTE FROM CRMCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )');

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
          cdsHoras.FieldByName('DATA').AsDateTime := Data;
          cdsHoras.FieldByName('QTDHORAS').AsFloat := QtdHorasTotal;
          cdsHoras.Post;

          QtdHoras := 0;
          QtdHorasTotal := 0;
          IdColaborador := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger;
          NomeColaborador := qAux.FieldByName('NOME').AsString;
          Data := qAux.FieldByName('DATA').AsDateTime;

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

      if not qAux.isEmpty then
      begin
        cdsHoras.Insert;
        cdsHoras.FieldByName('CODCOLIGADA').AsInteger := qAux.FieldByName('CODCOLIGADA').AsInteger;
        cdsHoras.FieldByName('IDCRMCOLABORADOR').AsInteger := IdColaborador;
        cdsHoras.FieldByName('NOME').AsString := NomeColaborador;
        cdsHoras.FieldByName('DATA').AsDateTime := Data;
        cdsHoras.FieldByName('QTDHORAS').AsFloat := QtdHorasTotal;
        cdsHoras.Post;
      end;

      DataInicio := DataInicio + 1;
    end;
  end;
end;

procedure TfEvolucaoHoras.btFiltroColaboradorClick(Sender: TObject);
begin
  Application.CreateForm(TfFiltroColaborador, fFiltroColaborador);
  fFiltroColaborador.Tipo := 'GRAFICO';
  fFiltroColaborador.ShowModal;

  if Trim(DM.FiltroColaboradorGrafico) <> '' then
    edFiltroColaborador.Text := 'Filtro Ativo'
  else
    edFiltroColaborador.Text := 'Todos';
end;

procedure TfEvolucaoHoras.edFiltroColaboradorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DM.FiltroColaboradorGrafico := '';
    edFiltroColaborador.Text := 'Todos';
  end;
end;

procedure TfEvolucaoHoras.cbClienteFaturamentoClick(Sender: TObject);
begin
  if cbClienteFaturamento.Checked then
    cbClienteSemFaturamento.Checked := False;
end;

procedure TfEvolucaoHoras.cbClienteSemFaturamentoClick(Sender: TObject);
begin
  if cbClienteSemFaturamento.Checked then
    cbClienteFaturamento.Checked := False;
end;

end.
