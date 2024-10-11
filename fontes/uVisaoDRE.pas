unit uVisaoDRE;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, JvExDBGrids, JvDBGrid, ExtCtrls,
  ComCtrls, JvExControls, JvDBLookup, AdvGlowButton, Mask, JvExMask,
  JvToolEdit, AdvToolBar, Buttons;

type
  TfVisaoDRE = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer2: TAdvToolBarContainer;
    Label3: TLabel;
    Label6: TLabel;
    btPesquisar: TAdvGlowButton;
    edFiltroColaborador: TEdit;
    btFiltroColaborador: TAdvGlowButton;
    lcbFilial: TJvDBLookupCombo;
    AdvToolBarContainer1: TAdvToolBarContainer;
    btRelatorio: TAdvGlowButton;
    Panel1: TPanel;
    Panel12: TPanel;
    cbDREAnual: TCheckBox;
    Panel2: TPanel;
    Panel3: TPanel;
    Shape1: TShape;
    Panel4: TPanel;
    lbTotalResultado: TLabel;
    Shape2: TShape;
    Label7: TLabel;
    lbTotalLucro: TLabel;
    Label10: TLabel;
    Shape4: TShape;
    Label11: TLabel;
    lbTotalFaturamento: TLabel;
    dbgDRE: TJvDBGrid;
    pnlFilial2: TPanel;
    Panel5: TPanel;
    Shape5: TShape;
    Label12: TLabel;
    Panel6: TPanel;
    lbTotalFilial: TLabel;
    dbgFilial2: TJvDBGrid;
    Panel7: TPanel;
    Panel8: TPanel;
    pnl01: TPanel;
    pnl02: TPanel;
    pnl03: TPanel;
    pnl04: TPanel;
    pnl05: TPanel;
    pnl06: TPanel;
    pnl07: TPanel;
    pnl08: TPanel;
    pnl09: TPanel;
    pnl10: TPanel;
    pnl11: TPanel;
    pnl12: TPanel;
    Panel13: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlAno: TPanel;
    Panel9: TPanel;
    Panel10: TPanel;
    Label1: TLabel;
    Shape3: TShape;
    Label2: TLabel;
    lbTotalImposto: TLabel;
    Label9: TLabel;
    Shape6: TShape;
    Label13: TLabel;
    lbTotalSalario: TLabel;
    Label15: TLabel;
    Shape7: TShape;
    Label16: TLabel;
    lbTotal13Salario: TLabel;
    Shape8: TShape;
    Label19: TLabel;
    lbTotalFerias: TLabel;
    Label5: TLabel;
    Shape9: TShape;
    Label21: TLabel;
    lbTotalComissao: TLabel;
    Shape11: TShape;
    Label25: TLabel;
    lbTotalAdm: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    Shape10: TShape;
    Label14: TLabel;
    lbTotalDesconto: TLabel;
    btGrafico: TAdvGlowButton;
    AdvToolBarContainer3: TAdvToolBarContainer;
    btFinalizar: TAdvGlowButton;
    btReabrir: TAdvGlowButton;
    Panel11: TPanel;
    lbStatus: TLabel;
    procedure btPesquisarClick(Sender: TObject);
    procedure CarregaFilial;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure pnl01Click(Sender: TObject);
    procedure pnl02Click(Sender: TObject);
    procedure pnl03Click(Sender: TObject);
    procedure pnl04Click(Sender: TObject);
    procedure pnl05Click(Sender: TObject);
    procedure pnl06Click(Sender: TObject);
    procedure pnl07Click(Sender: TObject);
    procedure pnl08Click(Sender: TObject);
    procedure pnl09Click(Sender: TObject);
    procedure pnl10Click(Sender: TObject);
    procedure pnl11Click(Sender: TObject);
    procedure pnl12Click(Sender: TObject);
    procedure ChecaBotaoMes(Sender: TPanel);
    procedure lcbFilialChange(Sender: TObject);
    procedure CarregaDRE;
    procedure CarregaDREFinalizado;
    procedure cbDREAnualClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure ContabilizaDRE;
    procedure btFiltroColaboradorClick(Sender: TObject);
    procedure edFiltroColaboradorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btGraficoClick(Sender: TObject);
    procedure btRelatorioClick(Sender: TObject);
    function DREFinalizado: Boolean;
    procedure btFinalizarClick(Sender: TObject);
    procedure btReabrirClick(Sender: TObject);
  private
    { Private declarations }
    Ano, Mes, OrdemFilial : String;
    DataInicio, DataFim : TDate;
  public
    { Public declarations }
    TotalDesconto : Real;
  end;

var
  fVisaoDRE: TfVisaoDRE;

implementation

uses udmDRE, uMain, uDM, uFuncCustom, DB, uFiltroColaborador, uGraficoDRE,
  DBClient;

{$R *.dfm}

procedure TfVisaoDRE.btPesquisarClick(Sender: TObject);
begin
  if Mes = '01' Then
    dmDRE.Periodo := 'Janeiro de ' + Ano
  else if Mes = '02' then
    dmDRE.Periodo := 'Fevereiro de ' + Ano
  else if Mes = '03' then
    dmDRE.Periodo := 'Março de ' + Ano
  else if Mes = '04' then
    dmDRE.Periodo := 'Abril de ' + Ano
  else if Mes = '05' then
    dmDRE.Periodo := 'Maio de ' + Ano
  else if Mes = '06' then
    dmDRE.Periodo := 'Junho de ' + Ano
  else if Mes = '07' then
    dmDRE.Periodo := 'Julho de ' + Ano
  else if Mes = '08' then
    dmDRE.Periodo := 'Agosto de ' + Ano
  else if Mes = '09' then
    dmDRE.Periodo := 'Setembro de ' + Ano
  else if Mes = '10' then
    dmDRE.Periodo := 'Outubro de ' + Ano
  else if Mes = '11' then
    dmDRE.Periodo := 'Novembro de ' + Ano
  else if Mes = '12' then
    dmDRE.Periodo := 'Dezembro de ' + Ano;

  CarregaFilial;

  if (DREFinalizado) and (not cbDREAnual.Checked) then
  begin
    btFinalizar.Enabled := False;
    btReabrir.Enabled := True;

    lbStatus.Caption := 'Demonstrativo de Resultados finalizado';
    lbStatus.Font.Color := $00A46939;

    CarregaDREFinalizado;
  end
  else
  begin
    if cbDREAnual.Checked then
    begin
      btFinalizar.Enabled := False;
      btReabrir.Enabled := False;
      lbStatus.Caption := '';
    end
    else
    begin
      btFinalizar.Enabled := True;
      btReabrir.Enabled := False;

      lbStatus.Caption := 'Demonstrativo de Resultados em aberto';
      lbStatus.Font.Color := $00408C44;
    end;

    CarregaDRE;
  end;
end;

procedure TfVisaoDRE.CarregaFilial;
begin
  with dmDRE do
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

procedure TfVisaoDRE.FormCreate(Sender: TObject);
begin
  lbStatus.Caption := '';
  
  Ano := FormatDateTime('YYYY', Date);
  Mes := FormatDateTime('MM', Date);

  OrdemFilial := 'IDCRMFILIAL';

  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;

  Application.CreateForm(TdmDRE, dmDRE);
end;

procedure TfVisaoDRE.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fMain.DeletaMenu( fVisaoDRE );

  FreeAndNil(dmDRE);

  fVisaoDRE := nil;
  Action := caFree;
end;

procedure TfVisaoDRE.FormShow(Sender: TObject);
begin
  Ajustatela( fVisaoDRE );

//  CarregaGridj( dbFaturamento );

  pnlAno.Caption := Ano;

  if Mes = '01' Then
    ChecaBotaoMes(pnl01)
  else if Mes = '02' then
    ChecaBotaoMes(pnl02)
  else if Mes = '03' then
    ChecaBotaoMes(pnl03)
  else if Mes = '04' then
    ChecaBotaoMes(pnl04)
  else if Mes = '05' then
    ChecaBotaoMes(pnl05)
  else if Mes = '06' then
    ChecaBotaoMes(pnl06)
  else if Mes = '07' then
    ChecaBotaoMes(pnl07)
  else if Mes = '08' then
    ChecaBotaoMes(pnl08)
  else if Mes = '09' then
    ChecaBotaoMes(pnl09)
  else if Mes = '10' then
    ChecaBotaoMes(pnl10)
  else if Mes = '11' then
    ChecaBotaoMes(pnl11)
  else if Mes = '12' then
    ChecaBotaoMes(pnl12);

  with dmDRE do
  begin
    dsFilial.OnDataChange := Nil;

    qFilial.Close;
    qFilial.SQL.Clear;
    qFilial.SQL.Add(SQLFilial);
    qFilial.SQL.Add(' AND 1 = 2');
    qFilial.SQL.Add(' ORDER BY ' + OrdemFilial);
    qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFilial.Open;

    dsFilial.OnDataChange := dsFilialDataChange;
  end;

  if Trim(DM.FiltroColaboradorGeral) <> '' then
    edFiltroColaborador.Text := 'Filtro Ativo'
  else
    edFiltroColaborador.Text := 'Todos';

  with dmDRE do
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
end;

procedure TfVisaoDRE.BitBtn2Click(Sender: TObject);
begin
  Ano := IntToStr(StrToInt(Ano) + 1);
  pnlAno.Caption := Ano;
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.BitBtn1Click(Sender: TObject);
begin
  Ano := IntToStr(StrToInt(Ano) - 1);
  pnlAno.Caption := Ano;
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl01Click(Sender: TObject);
begin
  Mes := '01';
  ChecaBotaoMes(pnl01);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl02Click(Sender: TObject);
begin
  Mes := '02';
  ChecaBotaoMes(pnl02);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl03Click(Sender: TObject);
begin
  Mes := '03';
  ChecaBotaoMes(pnl03);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl04Click(Sender: TObject);
begin
  Mes := '04';
  ChecaBotaoMes(pnl04);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl05Click(Sender: TObject);
begin
  Mes := '05';
  ChecaBotaoMes(pnl05);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl06Click(Sender: TObject);
begin
  Mes := '06';
  ChecaBotaoMes(pnl06);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl07Click(Sender: TObject);
begin
  Mes := '07';
  ChecaBotaoMes(pnl07);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl08Click(Sender: TObject);
begin
  Mes := '08';
  ChecaBotaoMes(pnl08);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl09Click(Sender: TObject);
begin
  Mes := '09';
  ChecaBotaoMes(pnl09);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl10Click(Sender: TObject);
begin
  Mes := '10';
  ChecaBotaoMes(pnl10);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl11Click(Sender: TObject);
begin
  Mes := '11';
  ChecaBotaoMes(pnl11);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.pnl12Click(Sender: TObject);
begin
  Mes := '12';
  ChecaBotaoMes(pnl12);
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.ChecaBotaoMes(Sender: TPanel);
begin
  pnl01.BevelOuter := bvRaised;
  pnl01.Font.Color := $00003300;
  pnl02.BevelOuter := bvRaised;
  pnl02.Font.Color := $00003300;
  pnl03.BevelOuter := bvRaised;
  pnl03.Font.Color := $00003300;
  pnl04.BevelOuter := bvRaised;
  pnl04.Font.Color := $00003300;
  pnl05.BevelOuter := bvRaised;
  pnl05.Font.Color := $00003300;
  pnl06.BevelOuter := bvRaised;
  pnl06.Font.Color := $00003300;
  pnl07.BevelOuter := bvRaised;
  pnl07.Font.Color := $00003300;
  pnl08.BevelOuter := bvRaised;
  pnl08.Font.Color := $00003300;
  pnl09.BevelOuter := bvRaised;
  pnl09.Font.Color := $00003300;
  pnl10.BevelOuter := bvRaised;
  pnl10.Font.Color := $00003300;
  pnl11.BevelOuter := bvRaised;
  pnl11.Font.Color := $00003300;
  pnl12.BevelOuter := bvRaised;
  pnl12.Font.Color := $00003300;

  Sender.BevelOuter := bvLowered;
  Sender.Font.Color := $001DC921;
end;

function RetornaNomeMes(MesVigente: String): String;
begin
  if MesVigente = '01' then
    Result := 'JANEIRO'
  else if MesVigente = '02' then
    Result := 'FEVEREIRO'
  else if MesVigente = '03' then
    Result := 'MARÇO'
  else if MesVigente = '04' then
    Result := 'ABRIL'
  else if MesVigente = '05' then
    Result := 'MAIO'
  else if MesVigente = '06' then
    Result := 'JUNHO'
  else if MesVigente = '07' then
    Result := 'JULHO'
  else if MesVigente = '08' then
    Result := 'AGOSTO'
  else if MesVigente = '09' then
    Result := 'SETEMBRO'
  else if MesVigente = '10' then
    Result := 'OUTUBRO'
  else if MesVigente = '11' then
    Result := 'NOVEMBRO'
  else if MesVigente = '12' then
    Result := 'DEZEMBRO';
end;


procedure TfVisaoDRE.lcbFilialChange(Sender: TObject);
begin
  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.CarregaDRE;

  function RetornaComissao(Coligada: Integer; Colaborador: Integer; Ano: Integer; Mes: Integer; QtdHoras: Real): Real;
  begin
    Result := 0;

    with dmDRE do
    begin
      qAux2.Close;
      qAux2.SQL.Clear;
      qAux2.SQL.Add('SELECT SUM(VALOR) VALOR FROM CRMCOMISSAO WHERE CODCOLIGADA = ' + IntToStr(Coligada) + ' AND IDCRMCOLABORADOR = ' + IntToStr(Colaborador) + ' AND ANO = ' + IntToStr(Ano) + ' AND MES = ' + IntToStr(Mes));
      qAux2.Open;

      if not qAux2.IsEmpty then
        Result := qAux2.FieldByName('VALOR').AsFloat
      else
        Result := 0;
(*      begin
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' SELECT A.IDCRMTABELA, ' +
                      '        A.DESCRICAO, ' +
                      '        B.FAIXAINICIAL, ' +
                      '        B.FAIXAFINAL, ' +
                      '        B.VALORCOMISSAO, ' +
                      '        B.IDCRMTABELAFAIXA ' +
                      '   FROM CRMTABELA A, ' +
                      '        CRMTABELAFAIXA B, ' +
                      '        CRMTABELACOLABORADOR C ' +
                      '  WHERE A.CODCOLIGADA = ' + IntToStr(Coligada) +
                      '    AND A.ATIVA = ''S'' ' +
                      '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                      '    AND A.IDCRMTABELA = B.IDCRMTABELA ' +
                      '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                      '    AND A.IDCRMTABELA = C.IDCRMTABELA ' +
                      '    AND C.IDCRMCOLABORADOR = ' + IntToStr(Colaborador) +
                      ' ORDER BY A.IDCRMTABELA, B.FAIXAINICIAL, B.FAIXAFINAL ');
        qAux2.Open;

        while not qAux2.Eof do
        begin
          if QtdHoras >= qAux2.FieldByName('FAIXAINICIAL').Value then
            Result := qAux2.FieldByName('VALORCOMISSAO').Value;

          qAux2.Next;
        end;
      end; *)
    end;
  end;

  function BuscaCustoAdmAtivo: Real;
  begin
    with dmDRE do
    begin
      qAux2.Close;
      qAux2.SQL.Clear;
      qAux2.SQL.Add(' SELECT * FROM CRMCUSTOADMINISTRATIVO WHERE ATIVO = ''S'' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux2.Open;

      while not qAux2.Eof do
      begin
        Result := Result + qAux2.FieldByName('VALOR').AsFloat;

        qAux2.Next;
      end;
    end;
  end;

var InicioMeta, FimMeta, i, QtdColaborador, FimMetaAux : Integer;
    TotalQtdHoras, TotalFaturamento, TotalImposto, TotalSalario, TotalComissao, TotalDespesa,
    Total13Salario, TotalFerias, TotalCustoAdm, ValorComissao : Real;
    FiltroColaborador, Aux, MesAux : String;
begin
  with dmDRE do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT ISNULL(DIAINICIOMETA, 1) DIAINICIOMETA, ISNULL(DIAFIMMETA, 31) DIAFIMMETA FROM CRMVIGENCIARAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    InicioMeta := qAux.FieldByName('DIAINICIOMETA').AsInteger;
    FimMeta := qAux.FieldByName('DIAFIMMETA').AsInteger;

    if (InicioMeta = 1) and (FimMeta = 31) then
    begin
      Ano := FormatFloat('0000', StrToInt(Ano));
      Mes := FormatFloat('00', StrToInt(Mes));
    end
    else if InicioMeta < FimMeta then
    begin
      if Mes = '01' then
      begin
        Ano := FormatFloat('0000', StrToInt(Ano) - 1);
        Mes := '12';
      end
      else
        Mes := FormatFloat('00', StrToInt(Mes) - 1);
    end;

    if Mes = '02' then
    begin
      if (FimMeta >= 29) and (IsLeapYear(StrToInt(Ano))) then
        FimMeta := 29
      else
        FimMeta := 28;
    end
    else if not (StrToInt(Mes) in [1, 3, 5, 7, 8, 10, 12]) then
    begin
      { Meses com 30 dias }
      if (FimMeta = 31) then
        FimMeta := 30;
    end;

    if not cbDREAnual.Checked then
    begin
      RetornaVigenciaMeta(DataInicio, DataFim, StrToDate(FormatDateTime('DD', FimMeta) + '/' + Mes + '/' + Ano));

      qAux.Close;
      qAux.Filtered := False;
      qAux.Filter := '';
      qAux.SQL.Clear;
      qAux.SQL.Add(sqlPadrao);

      qAux.SQL.Add('  AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', DataInicio)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', DataFim)));
      qAux.SQL.Add('  AND B.IDCRMFILIAL = ' + qFilialIDCRMFILIAL.AsString);

      if Trim(DM.FiltroColaboradorGeral) <> '' then
        qAux.SQL.Add(' AND B.IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGeral), 2, Length(Trim(DM.FiltroColaboradorGeral)) - 2) + ')');

      qAux.SQL.Add(' GROUP BY A.CODCOLIGADA, ' +
                   '          B.IDCRMFILIAL, ' +
                   '          A.DATA, ' +
                   '          B.IDCRMCOLABORADOR, ' +
                   '          B.NOME, ' +
                   '          C.IDCRMCLIENTE, ' +
                   '          C.NOME, ' +
                   '          C.REPASSAIMPOSTO, ' +
                   '          D.IDCRMPROJETO, ' +
                   '          D.NOME, ' +
                   '          D.FLAGNF ' +
                   ' ORDER BY B.IDCRMCOLABORADOR, A.DATA, C.IDCRMCLIENTE ');

      qAux.Open;

      cdsDRE.DisableControls;
      cdsDRE.EmptyDataSet;

      FiltroColaborador := '#';
      QtdColaborador := 0;

      while not qAux.Eof do
      begin
        if Pos('#' + qAux.FieldByName('IDCRMCOLABORADOR').AsString + '#', FiltroColaborador) = 0 then
        begin
          FiltroColaborador := FiltroColaborador + qAux.FieldByName('IDCRMCOLABORADOR').AsString + '#';
          Inc(QtdColaborador);
        end;

        qAux.Next;
      end;

      Delete(FiltroColaborador, 1, 1);

      while FiltroColaborador <> '' do
      begin
        Aux := Copy(FiltroColaborador, 1, Pos('#', FiltroColaborador) - 1);
        Delete(FiltroColaborador, 1, Pos('#', FiltroColaborador));

        qAux.Filtered := False;
        qAux.Filter := ' IDCRMCOLABORADOR = ' + Aux;
        qAux.Filtered := True;

        TotalQtdHoras := 0;
        TotalFaturamento := 0;
        TotalImposto := 0;
        TotalSalario := 0;
        ValorComissao := 0;
        TotalComissao := 0;
        TotalDespesa := 0;
        Total13Salario := 0;
        TotalFerias := 0;
        TotalCustoAdm := 0;

        while not qAux.Eof do
        begin
          if qAux.FieldByName('TIPOPESSOA').AsString = 'F' then
            Total13Salario := qAux.FieldByName('DECIMOTERCEIROSALARIO').AsFloat;

          TotalSalario := qAux.FieldByName('SALARIOFIXO').AsFloat;

          if qAux.FieldByName('TIPOPESSOA').AsString = 'F' then
            TotalFerias := TotalFerias + qAux.FieldByName('FERIAS').AsFloat;

          TotalQtdHoras := TotalQtdHoras + qAux.FieldByName('QTDHORAS').AsFloat;
          TotalFaturamento := TotalFaturamento + qAux.FieldByName('VALORHORAS').AsFloat;

          if (qAux.FieldByName('REPASSAIMPOSTO').AsString = 'N') and (qAux.FieldByName('FLAGNF').AsString = 'S')then
            TotalImposto := TotalImposto + qAux.FieldByName('VALORIMPOSTO').AsFloat;

          TotalDespesa := TotalDespesa + qAux.FieldByName('VALORDESPESAS').AsFloat;
          TotalComissao := TotalComissao + ValorComissao;

          qAux.Next;
        end;

        ValorComissao := RetornaComissao(qAux.FieldByName('CODCOLIGADA').Value, qAux.FieldByName('IDCRMCOLABORADOR').Value, StrToInt(Ano), StrToInt(Mes), TotalQtdHoras);

        cdsDRE.Append;
        cdsDRE.FieldByName('CODCOLIGADA').Value := qAux.FieldByName('CODCOLIGADA').Value;
        cdsDRE.FieldByName('IDCRMFILIAL').Value := qAux.FieldByName('IDCRMFILIAL').Value;
        cdsDRE.FieldByName('ANO').Value := StrToInt(Ano);
        cdsDRE.FieldByName('MES').Value := StrToInt(Mes);
        cdsDRE.FieldByName('IDCRMCOLABORADOR').Value := qAux.FieldByName('IDCRMCOLABORADOR').Value;
        cdsDRE.FieldByName('NOMECOLABORADOR').Value := qAux.FieldByName('NOMECOLABORADOR').Value;
        cdsDRE.FieldByName('SALARIOFIXO').Value := qAux.FieldByName('SALARIOFIXO').Value;
        cdsDRE.FieldByName('COMISSAO').Value := ValorComissao;

        if qAux.FieldByName('TIPOPESSOA').AsString = 'F' then
          cdsDRE.FieldByName('TIPOPESSOA').Value := 'P.F.'
        else
          cdsDRE.FieldByName('TIPOPESSOA').Value := 'P.J.';

        if qAux.FieldByName('TIPOPESSOA').AsString = 'F' then
          cdsDRE.FieldByName('DECIMOTERCEIROSALARIO').Value := qAux.FieldByName('DECIMOTERCEIROSALARIO').Value
        else
          cdsDRE.FieldByName('DECIMOTERCEIROSALARIO').Value := 0;

        if qAux.FieldByName('TIPOPESSOA').AsString = 'F' then
          cdsDRE.FieldByName('FERIAS').Value := qAux.FieldByName('FERIAS').Value
        else
          cdsDRE.FieldByName('FERIAS').Value := 0;

        cdsDRE.FieldByName('QTDHORAS').Value := TotalQtdHoras;
        cdsDRE.FieldByName('VALORHORAS').Value := TotalFaturamento;
        cdsDRE.FieldByName('VALORIMPOSTO').Value := TotalImposto;
        cdsDRE.FieldByName('VALORDESPESAS').Value := TotalDespesa;
        cdsDRE.FieldByName('NOMEMES').Value := RetornaNomeMes(Mes);
        cdsDRE.FieldByName('CUSTOADM').Value := BuscaCustoAdmAtivo / QtdColaborador;
        cdsDRE.FieldByName('VALORMEDIOHORA').Value := TotalFaturamento / TotalQtdHoras;
        cdsDRE.FieldByName('LUCROLIQUIDO').Value := (cdsDRE.FieldByName('VALORHORAS').AsFloat) -
                                                    (cdsDRE.FieldByName('VALORIMPOSTO').AsFloat + cdsDRE.FieldByName('SALARIOFIXO').AsFloat +
                                                     cdsDRE.FieldByName('COMISSAO').AsFloat + cdsDRE.FieldByName('DECIMOTERCEIROSALARIO').AsFloat +
                                                     cdsDRE.FieldByName('FERIAS').AsFloat + cdsDRE.FieldByName('CUSTOADM').AsFloat);
        cdsDRE.FieldByName('CUSTOHORA').Value := (qAux.FieldByName('SALARIOFIXO').Value + ValorComissao + qAux.FieldByName('DECIMOTERCEIROSALARIO').Value + qAux.FieldByName('FERIAS').Value) / TotalQtdHoras;
        cdsDRE.FieldByName('VALORDESCONTOGERAL').Value := 0;
        cdsDRE.Post;
      end;

      cdsDRE.First;
      cdsDRE.EnableControls;
    end
    else
    begin
      MesAux := Mes;

      cdsDRE.DisableControls;
      cdsDRE.EmptyDataSet;

      FimMetaAux := FimMeta;

      for i := 1 to 12 do
      begin
        Mes := FormatFloat('00', i);

        if Mes = '02' then
        begin
          if (FimMetaAux >= 29) and (IsLeapYear(StrToInt(Ano))) then
            FimMeta := 29
          else
            FimMeta := 28;
        end
        else if not (StrToInt(Mes) in [1, 3, 5, 7, 8, 10, 12]) then
        begin
          { Meses com 30 dias }
          if (FimMetaAux = 31) then
            FimMeta := 30;
        end;

        RetornaVigenciaMeta(DataInicio, DataFim, StrToDate(FormatDateTime('DD', FimMeta) + '/' + Mes + '/' + Ano));

        qAux.Close;
        qAux.SQL.Clear;
        qAux.Filtered := False;
        qAux.Filter := '';
        qAux.SQL.Add(sqlPadrao);

        qAux.SQL.Add('  AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', DataInicio)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', DataFim)));
        qAux.SQL.Add('  AND B.IDCRMFILIAL = ' + qFilialIDCRMFILIAL.AsString);

        if Trim(DM.FiltroColaboradorGeral) <> '' then
          qAux.SQL.Add(' AND B.IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGeral), 2, Length(Trim(DM.FiltroColaboradorGeral)) - 2) + ')');

        qAux.SQL.Add(' GROUP BY A.CODCOLIGADA, ' +
                     '          B.IDCRMFILIAL, ' +
                     '          A.DATA, ' +
                     '          B.IDCRMCOLABORADOR, ' +
                     '          B.NOME, ' +
                     '          C.IDCRMCLIENTE, ' +
                     '          C.NOME, ' +
                     '          C.REPASSAIMPOSTO, ' +
                     '          D.IDCRMPROJETO, ' +
                     '          D.NOME ' +
                     ' ORDER BY B.IDCRMCOLABORADOR, A.DATA, C.IDCRMCLIENTE ');

        qAux.Open;

        FiltroColaborador := '#';
        QtdColaborador := 0;

        while not qAux.Eof do
        begin
          if Pos('#' + qAux.FieldByName('IDCRMCOLABORADOR').AsString + '#', FiltroColaborador) = 0 then
          begin
            FiltroColaborador := FiltroColaborador + qAux.FieldByName('IDCRMCOLABORADOR').AsString + '#';
            Inc(QtdColaborador);
          end;

          qAux.Next;
        end;

        Delete(FiltroColaborador, 1, 1);

        while FiltroColaborador <> '' do
        begin
          Aux := Copy(FiltroColaborador, 1, Pos('#', FiltroColaborador) - 1);
          Delete(FiltroColaborador, 1, Pos('#', FiltroColaborador));

          qAux.Filtered := False;
          qAux.Filter := ' IDCRMCOLABORADOR = ' + Aux;
          qAux.Filtered := True;

          TotalQtdHoras := 0;
          TotalFaturamento := 0;
          TotalImposto := 0;
          TotalSalario := 0;
          ValorComissao := 0;
          TotalComissao := 0;
          TotalDespesa := 0;
          Total13Salario := 0;
          TotalFerias := 0;
          TotalCustoAdm := 0;

          while not qAux.Eof do
          begin
            if qAux.FieldByName('TIPOPESSOA').AsString = 'F' then
              Total13Salario := qAux.FieldByName('DECIMOTERCEIROSALARIO').AsFloat;

            TotalSalario := qAux.FieldByName('SALARIOFIXO').AsFloat;

            if qAux.FieldByName('TIPOPESSOA').AsString = 'F' then
              TotalFerias := TotalFerias + qAux.FieldByName('FERIAS').AsFloat;

            TotalQtdHoras := TotalQtdHoras + qAux.FieldByName('QTDHORAS').AsFloat;
            TotalFaturamento := TotalFaturamento + qAux.FieldByName('VALORHORAS').AsFloat;

            if (qAux.FieldByName('REPASSAIMPOSTO').AsString = 'N') and (qAux.FieldByName('FLAGNF').AsString = 'S')then
              TotalImposto := TotalImposto + qAux.FieldByName('VALORIMPOSTO').AsFloat;

            TotalDespesa := TotalDespesa + qAux.FieldByName('VALORDESPESAS').AsFloat;
            TotalComissao := TotalComissao + ValorComissao;
            TotalCustoAdm := TotalCustoAdm + 0;

            qAux.Next;
          end;

          ValorComissao := RetornaComissao(qAux.FieldByName('CODCOLIGADA').Value, qAux.FieldByName('IDCRMCOLABORADOR').Value, StrToInt(Ano), StrToInt(Mes), TotalQtdHoras);

          cdsDRE.Append;
          cdsDRE.FieldByName('CODCOLIGADA').Value := qAux.FieldByName('CODCOLIGADA').Value;
          cdsDRE.FieldByName('IDCRMFILIAL').Value := qAux.FieldByName('IDCRMFILIAL').Value;
          cdsDRE.FieldByName('ANO').Value := StrToInt(Ano);
          cdsDRE.FieldByName('MES').Value := StrToInt(Mes);
          cdsDRE.FieldByName('IDCRMCOLABORADOR').Value := qAux.FieldByName('IDCRMCOLABORADOR').Value;
          cdsDRE.FieldByName('NOMECOLABORADOR').Value := qAux.FieldByName('NOMECOLABORADOR').Value;
          cdsDRE.FieldByName('SALARIOFIXO').Value := qAux.FieldByName('SALARIOFIXO').Value;
          cdsDRE.FieldByName('COMISSAO').Value := ValorComissao;

          if qAux.FieldByName('TIPOPESSOA').AsString = 'F' then
            cdsDRE.FieldByName('DECIMOTERCEIROSALARIO').Value := qAux.FieldByName('DECIMOTERCEIROSALARIO').Value
          else
            cdsDRE.FieldByName('DECIMOTERCEIROSALARIO').Value := 0;

          if qAux.FieldByName('TIPOPESSOA').AsString = 'F' then
            cdsDRE.FieldByName('FERIAS').Value := qAux.FieldByName('FERIAS').Value
          else
            cdsDRE.FieldByName('FERIAS').Value := 0;

          cdsDRE.FieldByName('QTDHORAS').Value := TotalQtdHoras;
          cdsDRE.FieldByName('VALORHORAS').Value := TotalFaturamento;
          cdsDRE.FieldByName('VALORIMPOSTO').Value := TotalImposto;
          cdsDRE.FieldByName('VALORDESPESAS').Value := TotalDespesa;
          cdsDRE.FieldByName('NOMEMES').Value := RetornaNomeMes(Mes);
          cdsDRE.FieldByName('CUSTOADM').Value := BuscaCustoAdmAtivo / QtdColaborador;
          cdsDRE.FieldByName('VALORMEDIOHORA').Value := TotalFaturamento / TotalQtdHoras;
          cdsDRE.FieldByName('LUCROLIQUIDO').Value := TotalFaturamento - (cdsDRE.FieldByName('VALORIMPOSTO').AsFloat + cdsDRE.FieldByName('SALARIOFIXO').AsFloat +
                                                                          cdsDRE.FieldByName('COMISSAO').AsFloat + cdsDRE.FieldByName('DECIMOTERCEIROSALARIO').AsFloat +
                                                                          cdsDRE.FieldByName('FERIAS').AsFloat + cdsDRE.FieldByName('CUSTOADM').AsFloat);
          cdsDRE.FieldByName('CUSTOHORA').Value := (qAux.FieldByName('SALARIOFIXO').Value + ValorComissao + qAux.FieldByName('DECIMOTERCEIROSALARIO').Value + qAux.FieldByName('FERIAS').Value) / TotalQtdHoras;
          cdsDRE.FieldByName('VALORDESCONTOGERAL').Value := 0;

          cdsDRE.Post;
        end;
      end;

      cdsDRE.First;
      cdsDRE.EnableControls;

      Mes := MesAux;
    end;

    qAux.Filtered := False;
    qAux.Filter := '';

    ContabilizaDRE;
  end;
end;

procedure TfVisaoDRE.cbDREAnualClick(Sender: TObject);
begin
//  dbgDRE.Columns[0].Visible := cbDREAnual.Checked;
  dbgDRE.Columns[1].Visible := cbDREAnual.Checked;

  btRelatorio.Enabled := not cbDREAnual.Checked;
  btGrafico.Enabled := not cbDREAnual.Checked;

  if cbDREAnual.Checked then
  begin
    pnl01.BevelOuter := bvLowered;
    pnl01.Font.Color := clSilver;
    pnl01.Enabled := False;
    pnl02.BevelOuter := bvLowered;
    pnl02.Font.Color := clSilver;
    pnl02.Enabled := False;
    pnl03.BevelOuter := bvLowered;
    pnl03.Font.Color := clSilver;
    pnl03.Enabled := False;
    pnl04.BevelOuter := bvLowered;
    pnl04.Font.Color := clSilver;
    pnl04.Enabled := False;
    pnl05.BevelOuter := bvLowered;
    pnl05.Font.Color := clSilver;
    pnl05.Enabled := False;
    pnl06.BevelOuter := bvLowered;
    pnl06.Font.Color := clSilver;
    pnl06.Enabled := False;
    pnl07.BevelOuter := bvLowered;
    pnl07.Font.Color := clSilver;
    pnl07.Enabled := False;
    pnl08.BevelOuter := bvLowered;
    pnl08.Font.Color := clSilver;
    pnl08.Enabled := False;
    pnl09.BevelOuter := bvLowered;
    pnl09.Font.Color := clSilver;
    pnl09.Enabled := False;
    pnl10.BevelOuter := bvLowered;
    pnl10.Font.Color := clSilver;
    pnl10.Enabled := False;
    pnl11.BevelOuter := bvLowered;
    pnl11.Font.Color := clSilver;
    pnl11.Enabled := False;
    pnl12.BevelOuter := bvLowered;
    pnl12.Font.Color := clSilver;
    pnl12.Enabled := False;
  end
  else
  begin
    pnl01.Enabled := True;
    pnl02.Enabled := True;
    pnl03.Enabled := True;
    pnl04.Enabled := True;
    pnl05.Enabled := True;
    pnl06.Enabled := True;
    pnl07.Enabled := True;
    pnl08.Enabled := True;
    pnl09.Enabled := True;
    pnl10.Enabled := True;
    pnl11.Enabled := True;
    pnl12.Enabled := True;

    if Mes = '01' then
      pnl01Click(Nil)
    else if Mes = '02' then
      pnl02Click(Nil)
    else if Mes = '03' then
      pnl03Click(Nil)
    else if Mes = '04' then
      pnl04Click(Nil)
    else if Mes = '05' then
      pnl05Click(Nil)
    else if Mes = '06' then
      pnl06Click(Nil)
    else if Mes = '07' then
      pnl07Click(Nil)
    else if Mes = '08' then
      pnl08Click(Nil)
    else if Mes = '09' then
      pnl09Click(Nil)
    else if Mes = '10' then
      pnl10Click(Nil)
    else if Mes = '11' then
      pnl11Click(Nil)
    else if Mes = '12' then
      pnl12Click(Nil);
  end;

  btPesquisarClick(Nil);
end;

procedure TfVisaoDRE.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    Close;
end;

procedure TfVisaoDRE.ContabilizaDRE;
var TotalFaturamento, TotalImposto, TotalSalario, TotalComissao, TotalDespesa,
    Total13Salario, TotalFerias, TotalCustoAdm  : Real;
    i, FimMeta, QtdMes, FimMetaAux : Integer;
    Meses : String;

  function BuscaCustoAdmAtivo: Real;
  begin
    with dmDRE do
    begin
      qAux2.Close;
      qAux2.SQL.Clear;
      qAux2.SQL.Add(' SELECT * FROM CRMCUSTOADMINISTRATIVO WHERE ATIVO = ''S'' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux2.Open;

      while not qAux2.Eof do
      begin
        Result := Result + qAux2.FieldByName('VALOR').AsFloat;

        qAux2.Next;
      end;
    end;
  end;

begin
  lbTotalResultado.Caption := IntToStr(dmDRE.cdsDRE.RecordCount) + ' Resultado(s) listado(s)';

  TotalFaturamento := 0;
  TotalImposto := 0;
  TotalSalario := 0;
  TotalComissao := 0;
  TotalDespesa := 0;
  Total13Salario := 0;
  TotalFerias := 0;
  TotalCustoAdm := 0;
  TotalDesconto := 0;

  with dmDRE do
  begin
    cdsDRE.DisableControls;
    cdsDRE.First;

    Meses := '#';
    QtdMes := 0;

    while not cdsDRE.Eof do
    begin
      TotalFaturamento := TotalFaturamento + cdsDRE.FieldByName('VALORHORAS').Value;
      TotalImposto := TotalImposto + cdsDRE.FieldByName('VALORIMPOSTO').Value;
      TotalSalario := TotalSalario + cdsDRE.FieldByName('SALARIOFIXO').Value;
      TotalComissao := TotalComissao + cdsDRE.FieldByName('COMISSAO').Value;
      TotalDespesa := TotalDespesa + cdsDRE.FieldByName('VALORDESPESAS').Value;
      Total13Salario := Total13Salario + cdsDRE.FieldByName('DECIMOTERCEIROSALARIO').Value;
      TotalFerias := TotalFerias + cdsDRE.FieldByName('FERIAS').Value;

      if Pos(cdsDRE.FieldByName('MES').AsString, Meses) = 0 then
      begin
        Meses := Meses + cdsDRE.FieldByName('MES').AsString + '#';
        Inc(QtdMes);
      end;

      cdsDRE.Next;
    end;

    cdsDRE.First;
    cdsDRE.EnableControls;

    if not cbDREAnual.Checked then
    begin
      if btFinalizar.Enabled = True then
      begin
        { DRE NAO FINALIZADO }
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' SELECT A.IDCRMFATURA, A.VALORDESCONTO, MAX(B.IDCRMRAT) IDCRMRAT, MAX(B.DATAFATURAMENTO) DATAFATURAMENTO ' +
                     '   FROM CRMFATURA A, ' +
                     '        CRMRAT B ' +
                     '  WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                     '    AND A.IDCRMRAT = B.IDCRMRAT ' +
                     '    AND ISNULL(A.VALORDESCONTO, 0) > 0 ' +
                     '    AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                     '    AND B.DATAFATURAMENTO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', DataInicio)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', DataFim)) +
                     ' GROUP BY A.IDCRMFATURA, A.VALORDESCONTO ');
        qAux.Open;

        while not qAux.Eof do
        begin
          TotalDesconto := TotalDesconto + qAux.FieldByName('VALORDESCONTO').Value;
          qAux.Next;
        end;

        cdsDRE.DisableControls;
        cdsDRE.First;

        while not cdsDRE.Eof do
        begin
          cdsDRE.Edit;
          cdsDRE.FieldByName('VALORDESCONTOGERAL').AsFloat := TotalDesconto;
          cdsDRE.Post;
          cdsDRE.Next;
        end;

        cdsDRE.First;
        cdsDRE.EnableControls;
      end
      else
      begin
        { DRE FINALIZADO }
        TotalDesconto := cdsDRE.FieldByName('VALORDESCONTOGERAL').AsFloat
      end;
    end
    else
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT ISNULL(DIAINICIOMETA, 1) DIAINICIOMETA, ISNULL(DIAFIMMETA, 31) DIAFIMMETA FROM CRMVIGENCIARAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux.Open;

      FimMeta := qAux.FieldByName('DIAFIMMETA').AsInteger;
      FimMetaAux := FimMeta;

      for i := 1 to 12 do
      begin
        if i = 2 then
        begin
          if (FimMetaAux >= 29) and (IsLeapYear(StrToInt(Ano))) then
            FimMeta := 29
          else
            FimMeta := 28;
        end
        else if not (StrToInt(Mes) in [1, 3, 5, 7, 8, 10, 12]) then
        begin
          { Meses com 30 dias }
          if (FimMetaAux = 31) then
            FimMeta := 30;
        end;

        RetornaVigenciaMeta(DataInicio, DataFim, StrToDate(FormatDateTime('DD', FimMeta) + '/' + FormatFloat('00', i) + '/' + Ano));

        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' SELECT A.IDCRMFATURA, A.VALORDESCONTO, MAX(B.IDCRMRAT) IDCRMRAT, MAX(B.DATAFATURAMENTO) DATAFATURAMENTO ' +
                     '   FROM CRMFATURA A, ' +
                     '        CRMRAT B ' +
                     '  WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                     '    AND A.IDCRMRAT = B.IDCRMRAT ' +
                     '    AND ISNULL(A.VALORDESCONTO, 0) > 0 ' +
                     '    AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                     '    AND B.DATAFATURAMENTO BETWEEN ' + QuotedStr(FormatDateTime('YYYY-MM-DD', DataInicio)) + ' AND ' + QuotedStr(FormatDateTime('YYYY-MM-DD', DataFim)) +
                     ' GROUP BY A.IDCRMFATURA, A.VALORDESCONTO ');
        qAux.Open;

        while not qAux.Eof do
        begin
          TotalDesconto := TotalDesconto + qAux.FieldByName('VALORDESCONTO').Value;
          qAux.Next;
        end;
      end;
    end;
  end;

  if not dmDRE.cdsDRE.isEmpty then
    try
      TotalCustoAdm := QtdMes * BuscaCustoAdmAtivo;
    except
      TotalCustoAdm := 0;
    end;

  lbTotalFaturamento.Caption := FormatFloat('###,###,##0.00', TotalFaturamento);
  lbTotalDesconto.Caption := FormatFloat('###,###,##0.00', TotalDesconto);
  lbTotalImposto.Caption := FormatFloat('###,###,##0.00', TotalImposto);
  lbTotalSalario.Caption := FormatFloat('###,###,##0.00', TotalSalario);
  lbTotalComissao.Caption := FormatFloat('###,###,##0.00', TotalComissao);
//  lbTotalDespesa.Caption := FormatFloat('###,###,##0.00', TotalDespesa);
  lbTotal13Salario.Caption := FormatFloat('###,###,##0.00', Total13Salario);
  lbTotalFerias.Caption := FormatFloat('###,###,##0.00', TotalFerias);
  lbTotalAdm.Caption := FormatFloat('###,###,##0.00', TotalCustoAdm);
  lbTotalLucro.Caption := FormatFloat('###,###,##0.00', ((TotalFaturamento{ + TotalImposto}) - (TotalDesconto + TotalSalario + TotalComissao + Total13Salario + TotalFerias + TotalCustoAdm)));
end;

procedure TfVisaoDRE.btFiltroColaboradorClick(Sender: TObject);
begin
  Application.CreateForm(TfFiltroColaborador, fFiltroColaborador);
  fFiltroColaborador.Tipo := 'GERAL';
  fFiltroColaborador.ShowModal;

  if Trim(DM.FiltroColaboradorGeral) <> '' then
    edFiltroColaborador.Text := 'Filtro Ativo'
  else
    edFiltroColaborador.Text := 'Todos';
end;

procedure TfVisaoDRE.edFiltroColaboradorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DM.FiltroColaboradorGeral := '';
    edFiltroColaborador.Text := 'Todos';
  end;
end;

procedure TfVisaoDRE.btGraficoClick(Sender: TObject);
begin
  if dmDRE.cdsDRE.IsEmpty then
    Exit;

  if fGraficoDRE = nil then
  begin
    Application.CreateForm( TfGraficoDRE, fGraficoDRE );
    fMain.AdicionaMenu( fGraficoDRE );
  end
  else
    fGraficoDRE.Show;
end;

procedure TfVisaoDRE.btRelatorioClick(Sender: TObject);
begin
  if not dmDRE.cdsDRE.IsEmpty then
  begin
    with dmDRE do
    begin
      cdsRelDRE.EmptyDataSet;

      cdsRelDRE.Data := cdsDRE.Data;

      pprDRE.Print;
    end;
  end;
end;

procedure TfVisaoDRE.CarregaDREFinalizado;

function RetornaNomeColaborador(Colaborador: Integer): String;
begin
  with DM do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMCOLABORADOR WHERE IDCRMCOLABORADOR = ' + IntToStr(Colaborador) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    if not qAux.IsEmpty then
      Result := qAux.FieldByName('NOME').AsString
    else
      Result := 'Colaborador Não Identificado';
  end;
end;

begin
  with dmDRE do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMDRE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND CODFILIAL = ' + lcbFilial.KeyValue +
                 ' AND MES = ' + IntToStr(StrToInt(Mes)) +
                 ' AND ANO = ' + IntToStr(StrToInt(Ano)) +
                 ' ORDER BY LUCROLIQUIDO ');
    qAux.Open;

    cdsDRE.EmptyDataSet;

    while not qAux.Eof do
    begin
      cdsDRE.Append;
      cdsDRE.FieldByName('CODCOLIGADA').AsInteger := qAux.FieldByName('CODCOLIGADA').AsInteger;
      cdsDRE.FieldByName('IDCRMFILIAL').AsInteger := qAux.FieldByName('CODFILIAL').AsInteger;
      cdsDRE.FieldByName('ANO').AsString := FormatFloat('0000', qAux.FieldByName('ANO').AsInteger);
      cdsDRE.FieldByName('MES').AsString := FormatFloat('00', qAux.FieldByName('MES').AsInteger);
      cdsDRE.FieldByName('IDCRMCOLABORADOR').AsInteger := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger;
      cdsDRE.FieldByName('NOMECOLABORADOR').AsString := RetornaNomeColaborador(qAux.FieldByName('IDCRMCOLABORADOR').AsInteger);
      cdsDRE.FieldByName('SALARIOFIXO').AsFloat := qAux.FieldByName('SALARIOFIXO').AsFloat;
      cdsDRE.FieldByName('COMISSAO').AsFloat := qAux.FieldByName('COMISSAO').AsFloat;
      cdsDRE.FieldByName('DECIMOTERCEIROSALARIO').Value := qAux.FieldByName('DECIMOTERCEIRO').AsFloat;
      cdsDRE.FieldByName('FERIAS').Value := qAux.FieldByName('PROVISAOFERIAS').AsFloat;
      cdsDRE.FieldByName('QTDHORAS').Value := qAux.FieldByName('HORASFATURADAS').AsFloat;
      cdsDRE.FieldByName('VALORHORAS').Value := qAux.FieldByName('VALORFATURAMENTO').AsFloat;
      cdsDRE.FieldByName('VALORIMPOSTO').Value := qAux.FieldByName('VALORIMPOSTO').AsFloat;
      cdsDRE.FieldByName('VALORDESPESAS').Value := 0;
      cdsDRE.FieldByName('NOMEMES').Value := RetornaNomeMes(FormatFloat('00', qAux.FieldByName('MES').AsInteger));
      cdsDRE.FieldByName('CUSTOADM').Value := qAux.FieldByName('CUSTOADMINISTRATIVO').AsFloat;
      cdsDRE.FieldByName('VALORMEDIOHORA').Value := qAux.FieldByName('VALORMEDIOHORA').AsFloat;
      cdsDRE.FieldByName('LUCROLIQUIDO').Value := qAux.FieldByName('LUCROLIQUIDO').AsFloat;
      cdsDRE.FieldByName('CUSTOHORA').Value := qAux.FieldByName('CUSTOHORA').AsFloat;
      cdsDRE.FieldByName('VALORDESCONTOGERAL').Value := qAux.FieldByName('VALORDESCONTOGERAL').AsFloat;

      qAux.Next;
    end;
  end;

  ContabilizaDRE;
end;

function TfVisaoDRE.DREFinalizado: Boolean;
begin
  with dmDRE do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMDRE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND CODFILIAL = ' + lcbFilial.KeyValue +
                 ' AND MES = ' + IntToStr(StrToInt(Mes)) +
                 ' AND ANO = ' + IntToStr(StrToInt(Ano)));
    qAux.Open;

    Result := not qAux.isEmpty;
  end;
end;

procedure TfVisaoDRE.btFinalizarClick(Sender: TObject);
var Registro: TBookMark;
begin
  if Application.MessageBox('Confirma a finalização deste Mês/Ano?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = IDYES then
  begin
    with dmDRE do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' DELETE FROM CRMDRE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   ' AND CODFILIAL = ' + lcbFilial.KeyValue +
                   ' AND MES = ' + IntToStr(StrToInt(Mes)) +
                   ' AND ANO = ' + IntToStr(StrToInt(Ano)));
      qAux.ExecSQL;

      cdsDRE.DisableControls;
      Registro := cdsDRE.GetBookmark;
      cdsDRE.First;

      while not cdsDRE.Eof do
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' INSERT INTO CRMDRE(CODCOLIGADA, ' +
                     '                    CODFILIAL, ' +
                     '                    ANO, ' +
                     '                    MES, ' +
                     '                    IDCRMCOLABORADOR, ' +
                     '                    SALARIOFIXO, ' +
                     '                    COMISSAO, ' +
                     '                    DECIMOTERCEIRO, ' +
                     '                    PROVISAOFERIAS, ' +
                     '                    HORASFATURADAS, ' +
                     '                    VALORMEDIOHORA, ' +
                     '                    VALORFATURAMENTO, ' +
                     '                    VALORIMPOSTO, ' +
                     '                    CUSTOADMINISTRATIVO, ' +
                     '                    LUCROLIQUIDO, ' +
                     '                    CUSTOHORA, ' +
                     '                    VALORDESCONTOGERAL ' +
                     '                    ) VALUES ( ' +
                                          IntToStr(fMain.Empresa) + ', ' +
                                          IntToStr(lcbFilial.KeyValue) + ', ' +
                                          IntToStr(StrToInt(Ano)) + ', ' +
                                          IntToStr(StrToInt(Mes)) + ', ' +
                                          cdsDRE.FieldByName('IDCRMCOLABORADOR').AsString + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('SALARIOFIXO').AsFloat) + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('COMISSAO').AsFloat) + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('DECIMOTERCEIROSALARIO').AsFloat) + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('FERIAS').AsFloat) + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('QTDHORAS').AsFloat) + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('VALORMEDIOHORA').AsFloat) + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('VALORHORAS').AsFloat) + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('VALORIMPOSTO').AsFloat) + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('CUSTOADM').AsFloat) + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('LUCROLIQUIDO').AsFloat) + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('CUSTOHORA').AsFloat) + ', ' +
                                          FormataFloatSQL(cdsDRE.FieldByName('VALORDESCONTOGERAL').AsFloat) + 
                                         ')');
        qAux.ExecSQL;

        cdsDRE.Next;
      end;

      cdsDRE.GotoBookmark(Registro);
      cdsDRE.EnableControls;

      Application.MessageBox('Processo finalizado!', 'CRMi', MB_ICONINFORMATION);

      btFinalizar.Enabled := False;
      btReabrir.Enabled := True;
      lbStatus.Caption := 'Demonstrativo de Resultados finalizado';
      lbStatus.Font.Color := $00A46939;
    end;
  end;
end;

procedure TfVisaoDRE.btReabrirClick(Sender: TObject);
begin
  if Application.MessageBox('Confirma a reabertura deste Mês/Ano?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = IDYES then
  begin
    with dmDRE do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' DELETE FROM CRMDRE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   ' AND CODFILIAL = ' + lcbFilial.KeyValue +
                   ' AND MES = ' + IntToStr(StrToInt(Mes)) +
                   ' AND ANO = ' + IntToStr(StrToInt(Ano)));
      qAux.ExecSQL;
    end;

    btPesquisarClick(Nil);
  end;
end;

end.
