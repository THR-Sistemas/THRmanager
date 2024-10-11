unit uFiltroFatura;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AdvGlowButton, AdvToolBar, StdCtrls, ComCtrls,
  JvExControls, JvDBLookup, DB, DBTables;

type
  TfFiltroFatura = class(TForm)
    Panel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    RxLabel3: TLabel;
    Label1: TLabel;
    edDesconto: TEdit;
    Label2: TLabel;
    cbTipoPagamento: TComboBox;
    Label3: TLabel;
    dtDataVencimento: TDateTimePicker;
    dsCCaixa: TDataSource;
    qCCaixa: TQuery;
    lcbContaCaixa: TJvDBLookupCombo;
    qCCaixaIDCRMCONTACAIXA: TIntegerField;
    qCCaixaDESCRICAO: TStringField;
    qCCaixaBANCO: TStringField;
    qCCaixaAGENCIA: TStringField;
    qCCaixaCONTA: TStringField;
    qCCaixaCNPJ: TStringField;
    qAux: TQuery;
    procedure btokClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbTipoPagamentoChange(Sender: TObject);
    procedure VerificaCampos;
    procedure btCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDescontoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edDescontoEnter(Sender: TObject);
    function RetornaDespesasNaoRepassadas(Rats: String): Real;    
  private
    procedure ExecSP_MANAGER_FECHAMENTO_FATURA;
    { Private declarations }
  public
    { Public declarations }
    RatsSelecionados, IdFatura: String;
    Faturando, ChamadaInicial, ExecSP : Boolean;
  end;

var
  fFiltroFatura: TfFiltroFatura;

implementation                               

uses udmRat, uVisaoRat, uMain, uFuncCustom;

{$R *.dfm}

procedure TfFiltroFatura.btokClick(Sender: TObject);
var campo, campoCliente : String;
begin
  VerificaCampos;

  if fVisaoRat.pgcPrincipal.ActivePageIndex = 1 then
    IdFatura := dmRat.qFaturaIDCRMFATURA.AsString
  else
    IdFatura := IntToStr(PegaProximoID('CRMFATURA', 'IDCRMFATURA'));

  with dmRat do
  begin
    TipoPagto := cbTipoPagamento.Text;

    DataVencimento := dtDataVencimento.Date;
    ValorDesconto := StrToFloat(StringReplace(edDesconto.Text, '.', '', [rfReplaceAll]));

    qSQL.Close;
    qSQL.SQL.Clear;
    qSQL.SQL.Add(' SELECT ' + IdFatura + ' IDFATURA, ' +
                 '        B.NOME NOMECLIENTE, ' +
                 '        D.NOME NOMECOLABORADOR, ' +
                 '        A.CODCOLIGADA, '  +
                 '        A.IDCRMRAT, ' +
                 '        A.TIPO, ' +
                 '        A.DATA, ' +
                 '        A.IDCRMCOLABORADOR CONSULTOR, ' +
                 '        A.HORAINICIO HORAINI, ' +
                 '        A.INTERVALO ALMOCO, ' +
                 '        A.HORAFIM, ' +
                 '        0 TOTALHORAS, ' +
                 '        CASE C.FLAGPROJETODIARIO WHEN ''S'' THEN 0 ELSE C.VALORHORA END AS VALORHORA, ' +
                 '        0 VLRTOTALHORAS, ' +
                 '        CASE C.FLAGPROJETODIARIO WHEN ''S'' THEN 0 ELSE A.KMDESLOCAMENTO END AS KM, ' +
                 '        CASE C.FLAGPROJETODIARIO WHEN ''S'' THEN 0 ELSE C.VALORKM END AS VALORKM, ' +
                 '        C.NOME NOMEPROJETO, ' +
                 '        C.IDCRMPROJETO, ' +
                 '        CASE C.FLAGPROJETODIARIO WHEN ''S'' THEN 0  ELSE ROUND(A.KMDESLOCAMENTO * C.VALORKM, 2) END AS VLRTOTALKM, ' +
                 '        CASE C.FLAGPROJETODIARIO WHEN ''S'' THEN 0 ELSE A.VALORALIMENTACAO END AS ALIMENTACAO, ' +
                 '        CASE C.FLAGPROJETODIARIO WHEN ''S'' THEN 0 ELSE A.VALORPEDAGIO END AS PEDAGIO, ' +
                 '        CASE C.FLAGPROJETODIARIO WHEN ''S'' THEN 0 ELSE A.VALORESTACIONAMENTO END AS VALORESTACIONAMENTO, ' +
                 '        CASE C.FLAGPROJETODIARIO WHEN ''S'' THEN 0 ELSE A.VALORHOTEL END AS HOTEL, ' +
                 '        CAST(E.IDCRMFILIAL AS VARCHAR) + '' - '' + E.NOME NOMEFILIAL, ' +
                 '        CAST(F.IDCRMFILIAL AS VARCHAR) + '' - '' + ISNULL(F.NOME, ''-'') NOMEFILIALCOBRANCA, ' +
                 '        CASE C.FLAGPROJETODIARIO WHEN ''S'' THEN 0 ELSE A.OUTRASDESPESAS END AS OUTRASDESPESAS, ' +
                 '        CASE ISNULL(B.PERCENTUALREPASSE, 0) ' +
                 '          WHEN 0 THEN F.REPASSEIMPOSTO ' +
                 '          ELSE B.PERCENTUALREPASSE ' +
                 '        END AS REPASSEIMPOSTO, ' +
                 '        E.IDCRMFILIAL, ' +
                 '        CASE ISNULL(A.OBSERVACAO,'''') ' +
                 '          WHEN '''' THEN '''' ' +
                 '          ELSE ' +
                 '            ''OBSERVAÇÃO OUTRAS DESPESESAS - '' + A.OBSERVACAO ' +
                 '        END AS OBSERVACAO, ' +
                 '        ROUND( ( A.KMDESLOCAMENTO * C.VALORKM) + A.VALORPEDAGIO + A.VALORALIMENTACAO + A.VALORHOTEL + A.OUTRASDESPESAS,2) VALORDESPESAS, ' +
                 '        '''' DESCRICAO, ' +
                 '        B.REPASSAIMPOSTO, ' +
                 '        C.FLAGNF, ' +
                 '        C.FLAGPROJETODIARIO, ' +
                 '        C.FLAGVALORDIARIORATEADO, ' +
                 '        C.VALORDIARIO, ' +
                 '        C.PORCENTAGEMGERENCIAL, ' +
                 '        ISNULL(A.QTDHORASTRANSLADO, 0) QTDHORASTRANSLADO, ' +
                 '        ISNULL(A.HORARIOTRANSLADO, 0) HORARIOTRANSLADO, ' +
                 '        (SELECT COUNT(*) FROM CRMRAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCLIENTE = A.IDCRMCLIENTE AND IDCRMPROJETO = A.IDCRMPROJETO AND DATA = A.DATA GROUP BY DATA) QTDRATS ' +
                 '   FROM CRMRAT A, ' +
                 '        CRMCLIENTE B, ' +
                 '        CRMPROJETO C LEFT OUTER JOIN CRMFILIAL F ON C.CODCOLIGADA = F.CODCOLIGADA AND C.IDCRMFILIALCOBRANCA = F.IDCRMFILIAL, ' +
                 '        CRMCOLABORADOR D, ' +
                 '        CRMFILIAL E ' +
                 '  WHERE A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                 '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                 '    AND A.IDCRMCLIENTE = C.IDCRMCLIENTE ' +
                 '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' +
                 '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
                 '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
                 '    AND D.CODCOLIGADA = E.CODCOLIGADA ' +
                 '    AND D.IDCRMFILIAL = E.IDCRMFILIAL ' +
                 '    AND B.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 '    AND A.IDCRMRAT IN ( ' + RatsSelecionados + ' ) ' +
                 ' ORDER BY A.DATA ');
    qSQL.Open;

    qSQL2.Close;
    qSQL2.SQL.Clear;
    qSQL2.SQL.Add(' SELECT ' + IdFatura + ' IDFATURA, ' +
                  '        A.* ' +
                  ' FROM CRMRATITEM A ' +
                  '  WHERE A.IDCRMRAT IN ( ' + RatsSelecionados + ' ) ' +
                  '    AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                  ' ORDER BY A.IDCRMRAT ');
    qSQL2.Open;

    if lcbContaCaixa.Text <> '' then
    begin
      pplbBanco.Visible := True;
      pplbAgencia.Visible := True;
      pplbConta.Visible := True;
      pplbCNPJ.Visible := True;

      pplbBanco2.Caption := qCCaixaBANCO.Value;
      pplbAgencia2.Caption := qCCaixaAGENCIA.Value;
      pplbConta2.Caption := qCCaixaCONTA.Value;
      pplbCNPJ2.Caption := qCCaixaCNPJ.Value;
    end
    else
    begin
      pplbBanco.Visible := False;
      pplbAgencia.Visible := False;
      pplbConta.Visible := False;
      pplbCNPJ.Visible := False;

      pplbBanco2.Caption := '';
      pplbAgencia2.Caption := '';
      pplbConta2.Caption := '';
      pplbCNPJ2.Caption := '';
    end;

    pplbDataVencimento.Caption := FormatDateTime('DD/MM/YYYY', dtDataVencimento.Date);

    if Faturando then
    begin
      try
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' INSERT INTO CRMFATURA(CODCOLIGADA, IDCRMFATURA, VALORTOTAL, VALORDESCONTO, VALORLIQUIDO, PERCENTUALGERENCIA, VALORGERENCIA, VALORFATURA, IDCRMRAT, IDCRMCLIENTE, DATAVENCIMENTO) ' +
                     '              SELECT ' + IntToStr(fMain.Empresa) + ', ' + IdFatura + ', 0, 0, 0, 0, 0, 0, IDCRMRAT, IDCRMCLIENTE, ' + QuotedStr(FormatDateTime('YYYY-MM-DD', Now)) + ' FROM CRMRAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMRAT IN (' + fFiltroFatura.RatsSelecionados + ') ');
        qAux.ExecSQL;

        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' UPDATE CRMRAT SET STATUS = ''F'', ' +
                     '                   IDCRMFATURA = ' + IdFatura + ', ' +
                     '                   USUARIOFATURAMENTO = ' + QuotedStr(fMain.Usuario) +  ', ' +
                     '                   DATAFATURAMENTO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:NN:SS', Now)) +
                     ' WHERE STATUS = ''N'' ' +
                     '   AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                     '   AND IDCRMRAT IN ( ' + RatsSelecionados + ' )');
        qAux.ExecSQL;
      except on e: exception do
        begin
          Application.MessageBox(PChar('Erro ao faturar Rat(s)!' + #13 +
                                       'Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
          Exit;
        end;
      end;

      Application.MessageBox('Rat(s) faturado(s) com sucesso!', 'CRMi', MB_ICONINFORMATION);
    end;

    fFiltroFatura.Visible := False;

    ChamadaInicial := False;

    if fVisaoRat.pgcPrincipal.ActivePageIndex = 1 then
      Faturando := True;

    try
      pprFaturaRat.Print;
    except
      try
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' DELETE FROM CRMFATURA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFATURA = ' + IdFatura);
        qAux.ExecSQL;

        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' UPDATE CRMRAT SET STATUS = ''N'', ' +
                     '                   IDCRMFATURA = NULL, ' +
                     '                   USUARIOFATURAMENTO = NULL, ' +
                     '                   DATAFATURAMENTO = NULL' +
                     ' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                     '   AND IDCRMRAT IN ( ' + RatsSelecionados + ' )');
        qAux.ExecSQL;
      except on e: exception do
        begin
          Application.MessageBox(PChar('Erro ao faturar Rat(s)!' + #13 +
                                       'Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
          Exit;
        end;
      end;
    end;

    // chamada da store procedure SP_MANAGER_FECHAMENTO_FATURA
    if (ExecSP) then
      ExecSP_MANAGER_FECHAMENTO_FATURA;

    fFiltroFatura.Close;
    Application.ProcessMessages;

    campo := inttostr( dmRat.qRatIDCRMRAT.Value );
    campoCliente := IntToStr(dmRat.qRatIDCRMCLIENTE.Value);

    if Faturando then
    begin
      fVisaoRat.btPesquisarClick(Nil);

      dmRat.qCliente.Locate('IDCRMCLIENTE;CODCOLIGADA', VarArrayOf([campoCliente, fMain.Empresa]), [loCaseInsensitive, loPartialKey]);
      dmRat.qVisaoRat.Locate('IDCRMRAT;CODCOLIGADA', VarArrayOf([campo, fMain.Empresa]), [loCaseInsensitive, loPartialKey]);
    end;
  end;
end;

procedure TfFiltroFatura.ExecSP_MANAGER_FECHAMENTO_FATURA;
var qry: TQuery;
begin
  qry := TQuery.Create(nil);
  qry.DataBaseName := 'BD';
  qry.SQL.Add(' EXEC SP_MANAGER_FECHAMENTO_FATURA ' + IdFatura);
  try
    qry.ExecSQL;
  except
    qry.Close;
    qry.Free;
  end;
  qry.Close;
  qry.Free;
end;

procedure TfFiltroFatura.FormCreate(Sender: TObject);
begin
  Faturando := False;
  ChamadaInicial := True;
  ExecSP := True;

  dtDataVencimento.Date := Now + dmRat.qVisaoRatDIASVENCIMENTO.AsInteger;

  IdFatura := '0';

  if fVisaoRat.pgcPrincipal.ActivePageIndex = 0 then
    RatsSelecionados := fVisaoRat.RetornaRatsSelecionados
  else
    RatsSelecionados := fVisaoRat.RetornaRatsFaturasSelecionadas;

  qCCaixa.Close;
  qCCaixa.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qCCaixa.Open;
end;

procedure TfFiltroFatura.cbTipoPagamentoChange(Sender: TObject);
begin
  lcbContaCaixa.Enabled := cbTipoPagamento.ItemIndex = 1;
end;

procedure TfFiltroFatura.VerificaCampos;
begin
  if (cbTipoPagamento.ItemIndex = 1) and (lcbContaCaixa.Text = '') then
  begin
    Application.MessageBox('Favor informar a Conta Caixa!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;
end;

procedure TfFiltroFatura.btCancelarClick(Sender: TObject);
begin
  Faturando := false;
  fFiltroFatura.Close;
end;

procedure TfFiltroFatura.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (Faturando) and (ChamadaInicial) then
  begin
    Application.MessageBox('Atenção, é necessário imprimir o Relatório' + #13 +
                           'para concluir o processo de faturamento!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  fFiltroFatura := Nil;
  Action := caFree;
end;

procedure TfFiltroFatura.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    btCancelarClick(Nil);
end;

procedure TfFiltroFatura.edDescontoExit(Sender: TObject);
begin
  try
    edDesconto.Text := FormatFloat('###,###,##0.00', StrToFloat(edDesconto.Text));
  except
    edDesconto.Text := '0';
  end;
end;

procedure TfFiltroFatura.FormShow(Sender: TObject);
begin
  dtDataVencimento.SetFocus;

//  if Faturando then
//  begin
  if RetornaTipoPagamentoCliente(dmRat.qRatIDCRMCLIENTE.AsInteger) = 'D' then
    cbTipoPagamento.ItemIndex := 1
  else
    cbTipoPagamento.ItemIndex := 0;

  cbTipoPagamentoChange(Nil);
    
  lcbContaCaixa.KeyValue := RetornaContaCaixaCliente(dmRat.qRatIDCRMCLIENTE.AsInteger);
//  end;
end;

procedure TfFiltroFatura.edDescontoEnter(Sender: TObject);
begin
  edDesconto.Text := StringReplace(edDesconto.Text, '.', '', [rfReplaceAll]);
end;

function TfFiltroFatura.RetornaDespesasNaoRepassadas(Rats: String): Real;
begin
  try
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT CASE B.FLAGPROJETODIARIO WHEN ''S'' THEN 0 ELSE ISNULL(SUM(A.VALORALIMENTACAO + A.VALORESTACIONAMENTO + A.VALORHOTEL + A.OUTRASDESPESAS + A.VALORPEDAGIO + (A.KMDESLOCAMENTO * B.VALORKM)), 0) END AS VALORTOTAL ' +
                 '   FROM CRMRAT A, CRMPROJETO B ' +
                 '  WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '    AND A.IDCRMPROJETO = B.IDCRMPROJETO ' +
                 '    AND A.IDCRMRAT IN (' + Rats + ') ' +
                 '    AND ISNULL(B.FLAGNAOREPASSADESPESA, ''N'') = ''S'' GROUP BY B.FLAGPROJETODIARIO ');
    qAux.Open;

    Result := qAux.FieldByName('VALORTOTAL').Value;
  except
    Result := 0;
  end;
end;

end.
