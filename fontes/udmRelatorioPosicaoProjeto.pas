unit udmRelatorioPosicaoProjeto;

interface

uses
  SysUtils, Classes, DB, DBTables, ppDB, ppDBPipe, ppDBBDE, ppParameter,
  ppBands, ppBarCod, ppClass, ppCtrls, ppMemo, ppStrtch, Graphics,
  ppPrnabl, ppCache, ppComm, ppRelatv, ppProd, ppReport, ppVar;

type
  TdmRelatorioPosicaoProjeto = class(TDataModule)
    pprPosicaoProjeto: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape6: TppShape;
    ppLabel1: TppLabel;
    ppImage1: TppImage;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    pplbNomeCliente: TppLabel;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppParameterList1: TppParameterList;
    dsRelPosicaoProjeto: TDataSource;
    qRelPosicaoProjeto: TQuery;
    ppLabel9: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLabel10: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLabel14: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    qCliente: TQuery;
    dsCliente: TDataSource;
    qPosicaoProjeto: TQuery;
    dsPosicaoProjeto: TDataSource;
    ppLabel15: TppLabel;
    ppDBText1: TppDBText;
    ppShape2: TppShape;
    ppLabel20: TppLabel;
    pplbPeriodo: TppLabel;
    ppLabel21: TppLabel;
    ppShape3: TppShape;
    pplbSaldoTotal: TppLabel;
    qClienteIDCRMCLIENTE: TIntegerField;
    qClienteNOMECLIENTE: TStringField;
    qPosicaoProjetoIDCRMCLIENTE: TIntegerField;
    qPosicaoProjetoNOMECLIENTE: TStringField;
    qPosicaoProjetoIDCRMPROJETO: TIntegerField;
    qPosicaoProjetoNOMEPROJETO: TStringField;
    qPosicaoProjetoQTDHORASPROJETO: TFloatField;
    qPosicaoProjetoQTDHORASUTILIZADAS: TFloatField;
    qPosicaoProjetoSALDOHORAS: TFloatField;
    qPosicaoProjetoDESPESAS: TFloatField;
    qPosicaoProjetoColaborador: TQuery;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    IntegerField2: TIntegerField;
    StringField2: TStringField;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    dsPosicaoProjetoColaborador: TDataSource;
    qPosicaoProjetoColaboradorIDCRMCOLABORADOR: TIntegerField;
    qPosicaoProjetoColaboradorNOMECOLABORADOR: TStringField;
    pipPosicaoProjeto: TppDBPipeline;
    ppDBText3: TppDBText;
    pplbQtdHoras: TppLabel;
    pplbHorasUtilizadas: TppLabel;
    qRelPosicaoProjetoIDCRMCLIENTE: TIntegerField;
    qRelPosicaoProjetoNOMECLIENTE: TStringField;
    qRelPosicaoProjetoIDCRMPROJETO: TIntegerField;
    qRelPosicaoProjetoNOMEPROJETO: TStringField;
    qRelPosicaoProjetoQTDHORASPROJETO: TFloatField;
    qRelPosicaoProjetoQTDHORASUTILIZADAS: TFloatField;
    qRelPosicaoProjetoDESPESAS: TFloatField;
    qRelPosicaoProjetoSALDOHORAS: TFloatField;
    ppShape1: TppShape;
    ppLabel6: TppLabel;
    pplbTotalHoras: TppLabel;
    dsRelPosicaoProjeto2: TDataSource;
    qRelPosicaoProjeto2: TQuery;
    pprPosicaoProjeto2: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppShape4: TppShape;
    ppLabel8: TppLabel;
    ppImage2: TppImage;
    ppLabel11: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppLabel12: TppLabel;
    ppSystemVariable5: TppSystemVariable;
    ppLabel13: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppShape5: TppShape;
    ppLabel16: TppLabel;
    pplbPeriodo2: TppLabel;
    ppDetailBand2: TppDetailBand;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppdbTextValor: TppDBText;
    pplbHorasUtilizadas2: TppLabel;
    ppFooterBand2: TppFooterBand;
    ppLabel24: TppLabel;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppLabel26: TppLabel;
    ppLine15: TppLine;
    ppLabel28: TppLabel;
    ppLabel30: TppLabel;
    ppLabel31: TppLabel;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppShape7: TppShape;
    ppLabel32: TppLabel;
    pplbSaldoTotalGeral: TppLabel;
    ppShape8: TppShape;
    ppLabel34: TppLabel;
    pplbTotalDespesasGeral: TppLabel;
    ppParameterList2: TppParameterList;
    pipPosicaoProjeto2: TppDBPipeline;
    qRelPosicaoProjeto2IDCRMCLIENTE: TIntegerField;
    qRelPosicaoProjeto2NOMECLIENTE: TStringField;
    qRelPosicaoProjeto2IDCRMCOLABORADOR: TIntegerField;
    qRelPosicaoProjeto2NOMECOLABORADOR: TStringField;
    qRelPosicaoProjeto2IDCRMPROJETO: TIntegerField;
    qRelPosicaoProjeto2NOMEPROJETO: TStringField;
    qRelPosicaoProjeto2QTDHORASPROJETO: TFloatField;
    qRelPosicaoProjeto2QTDHORASUTILIZADAS: TFloatField;
    qRelPosicaoProjeto2DESPESAS: TFloatField;
    qRelPosicaoProjeto2SALDOHORAS: TFloatField;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppLabel36: TppLabel;
    pplbSaldoTotal2: TppLabel;
    pplbTotalHorasUtilizadas: TppLabel;
    ppImage3: TppImage;
    ppDBText7: TppDBText;
    ppLine3: TppLine;
    pplbQtdHorasProjeto: TppLabel;
    pplbTotalDespesas2: TppLabel;
    ppShape9: TppShape;
    pplbNomeCliente2: TppLabel;
    ppLabel17: TppLabel;
    ppGroup4: TppGroup;
    ppGroupHeaderBand4: TppGroupHeaderBand;
    ppGroupFooterBand4: TppGroupFooterBand;
    ppLabel4: TppLabel;
    ppLine2: TppLine;
    ppLabel19: TppLabel;
    ppDBText2: TppDBText;
    ppDBText6: TppDBText;
    qRelPosicaoProjetoIDCRMRAT: TIntegerField;
    qRelPosicaoProjetoNOMECOLABORADOR: TStringField;
    ppShape10: TppShape;
    ppLabel2: TppLabel;
    qRelPosicaoProjetoQTDHORAS: TFloatField;
    ppShape11: TppShape;
    ppLabel3: TppLabel;
    pplbTotalGeralUtilizadas: TppLabel;
    qRelPosicaoProjetoQTDHORASUTILIZADASGERAL: TFloatField;
    qPosicaoProjetoCODCOLIGADA: TIntegerField;
    qPosicaoProjetoQTDHORASUTILIZADASGERAL: TFloatField;
    qRelPosicaoProjetoDATA: TDateTimeField;
    ppLabel5: TppLabel;
    ppDBText8: TppDBText;
    qRelPosicaoProjetoFATURADO: TStringField;
    ppLabel7: TppLabel;
    ppDBText9: TppDBText;
    ppShape12: TppShape;
    ppLabel18: TppLabel;
    pplbTotalHorasSIM: TppLabel;
    ppShape13: TppShape;
    ppLabel23: TppLabel;
    pplbTotalHorasNAO: TppLabel;
    qRelPosicaoProjetoIDCRMFATURA: TIntegerField;
    ppLabel22: TppLabel;
    ppDBText10: TppDBText;
    ppDBCalcSIM: TppDBCalc;
    ppDBCalcNAO: TppDBCalc;
    qPosicaoProjetoFINALIZADO: TStringField;
    qFilial: TQuery;
    IntegerField3: TIntegerField;
    IntegerField4: TIntegerField;
    StringField3: TStringField;
    FloatField5: TFloatField;
    StringField4: TStringField;
    DateTimeField1: TDateTimeField;
    StringField5: TStringField;
    DateTimeField2: TDateTimeField;
    dsFilial: TDataSource;
    procedure qClienteAfterOpen(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qPosicaoProjetoAfterOpen(DataSet: TDataSet);
    procedure dsClienteDataChange(Sender: TObject; Field: TField);
    procedure ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
    procedure ppDetailBand1BeforeGenerate(Sender: TObject);
    procedure ppHeaderBand1BeforeGenerate(Sender: TObject);
    procedure pprPosicaoProjetoInitializeParameters(Sender: TObject;
      var aCancel: Boolean);
    procedure ppDetailBand2BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand3BeforeGenerate(Sender: TObject);
    procedure ppGroupHeaderBand2BeforeGenerate(Sender: TObject);
    procedure ppHeaderBand2BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand2BeforeGenerate(Sender: TObject);
    procedure ppGroupHeaderBand3BeforeGenerate(Sender: TObject);
    procedure ppGroupHeaderBand4BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand4BeforeGenerate(Sender: TObject);
    procedure ppDetailBand1AfterGenerate(Sender: TObject);
    procedure ppDBCalcSIMCalc(Sender: TObject);
    procedure ppGroupFooterBand4AfterGenerate(Sender: TObject);
    procedure ppDBCalcNAOCalc(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlPadrao, sqlPadrao2, sqlPadraoRel, sqlPadraoCliente, Periodo : String;
    SaldoHoras, Despesas, HorasUtilizadas, HorasUtilizadasTotal, Despesas2, DespesasTotal,
    TotalHorasProjetos : Real;
  end;

var
  dmRelatorioPosicaoProjeto: TdmRelatorioPosicaoProjeto;

implementation

uses uRelatorioPosicaoProjeto, uMain, uFuncCustom;

{$R *.dfm}

procedure TdmRelatorioPosicaoProjeto.qClienteAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioPosicaoProjeto <> Nil then
    fRelatorioPosicaoProjeto.lbTotalCliente.Caption := IntToStr(qCliente.RecordCount) + ' Cliente(s) listado(s)';
end;

procedure TdmRelatorioPosicaoProjeto.DataModuleCreate(Sender: TObject);
begin
  sqlPadrao := ' SELECT A.IDCRMCLIENTE, ' +
               '        MAX(C.NOME) NOMECLIENTE, ' +
               '        A.IDCRMPROJETO, ' +
               '        A.NOME NOMEPROJETO, ' +
               '        A.QTDHORASPROJETO, ' +
               '        A.CODCOLIGADA, ' +
               '        (SELECT SUM(QTDHORAS) FROM CRMRAT WHERE CODCOLIGADA = A.CODCOLIGADA AND IDCRMPROJETO = A.IDCRMPROJETO) QTDHORASUTILIZADASGERAL, ' +
               '        SUM(B.QTDHORAS) QTDHORASUTILIZADAS, ' +
               '       CASE ISNULL(A.FINALIZADO, ''N'') ' +
               '         WHEN ''S'' THEN ''Sim'' ' +
               '         ELSE ''Não'' ' +
               '       END AS FINALIZADO, ' +
               '        SUM((B.KMDESLOCAMENTO * A.VALORKM) + B.VALORPEDAGIO + B.VALORALIMENTACAO + B.VALORESTACIONAMENTO + B.VALORHOTEL + B.OUTRASDESPESAS) DESPESAS, ' +
               '        (A.QTDHORASPROJETO -  (SELECT SUM(QTDHORAS) FROM CRMRAT WHERE CODCOLIGADA = A.CODCOLIGADA AND IDCRMPROJETO = A.IDCRMPROJETO)) SALDOHORAS ' +
               '   FROM CRMPROJETO A, ' +
               '        CRMRAT B, ' +
               '        CRMCLIENTE C ' +
               '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.IDCRMPROJETO = B.IDCRMPROJETO ' +
               '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
               '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
               '    AND A.IDCRMCLIENTE = C.IDCRMCLIENTE ';
//               '    AND B.DATA BETWEEN :DATAINICIAL AND :DATAFINAL';

  sqlPadraoRel := ' SELECT A.IDCRMCLIENTE, ' +
                  '        C.NOME NOMECLIENTE, ' +
                  '        A.IDCRMPROJETO, ' +
                  '        D.NOME NOMECOLABORADOR, ' +
                  '        B.QTDHORAS, ' +
                  '        B.IDCRMRAT, ' +
                  '        B.DATA, ' +
                  '        CASE ISNULL(B.IDCRMFATURA, -1) ' +
                  '          WHEN -1 THEN ''NÃO'' ' +
                  '          ELSE ''SIM'' ' +
                  '        END AS FATURADO, ' +
                  '        B.IDCRMFATURA, ' +
                  '        A.NOME NOMEPROJETO, ' +
                  '        A.QTDHORASPROJETO, ' +
                  '        B.QTDHORAS QTDHORASUTILIZADAS, ' +
                  '        (SELECT SUM(QTDHORAS) FROM CRMRAT WHERE CODCOLIGADA = A.CODCOLIGADA AND IDCRMPROJETO = A.IDCRMPROJETO) QTDHORASUTILIZADASGERAL, ' +
                  '        (B.KMDESLOCAMENTO * A.VALORKM) + B.VALORPEDAGIO + B.VALORALIMENTACAO + B.VALORESTACIONAMENTO + B.VALORHOTEL + B.OUTRASDESPESAS DESPESAS, ' +
                  '        (A.QTDHORASPROJETO - B.QTDHORAS) SALDOHORAS ' +
                  '   FROM CRMPROJETO A, ' +
                  '        CRMRAT B, ' +
                  '        CRMCLIENTE C, ' +
                  '        CRMCOLABORADOR D ' +
                  '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                  '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                  '    AND A.IDCRMPROJETO = B.IDCRMPROJETO ' +
                  '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                  '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                  '    AND A.IDCRMCLIENTE = C.IDCRMCLIENTE ' +
                  '    AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                  '    AND B.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ';
//               '    AND B.DATA BETWEEN :DATAINICIAL AND :DATAFINAL';

  sqlPadrao2 := ' SELECT A.IDCRMCLIENTE, ' +
                '        MAX(C.NOME) NOMECLIENTE, ' +
                '        B.IDCRMCOLABORADOR, ' +
                '        MAX(D.NOME) NOMECOLABORADOR, ' +
                '        A.IDCRMPROJETO, ' +
                '        A.NOME NOMEPROJETO, ' +
                '        A.QTDHORASPROJETO, ' +
                '        SUM(B.QTDHORAS) QTDHORASUTILIZADAS, ' +
                '        SUM((B.KMDESLOCAMENTO * A.VALORKM) + B.VALORALIMENTACAO + B.VALORESTACIONAMENTO + B.VALORHOTEL + B.OUTRASDESPESAS) DESPESAS, ' +
                '        (A.QTDHORASPROJETO -  SUM(B.QTDHORAS)) SALDOHORAS ' +
                '   FROM CRMPROJETO A, ' +
                '        CRMRAT B, ' +
                '        CRMCLIENTE C, ' +
                '        CRMCOLABORADOR D ' +
                '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                '    AND A.IDCRMPROJETO = B.IDCRMPROJETO ' +
                '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                '    AND A.IDCRMCLIENTE = C.IDCRMCLIENTE ' +
                '    AND B.CODCOLIGADA = D.CODCOLIGADA ' +
                '    AND B.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ';
//                '    AND B.DATA BETWEEN :DATAINICIAL AND :DATAFINAL';

  sqlPadraoCliente := ' SELECT A.IDCRMCLIENTE, ' +
                      '        MAX(B.NOME) NOMECLIENTE ' +
                      '   FROM CRMRAT A, ' +
                      '        CRMCLIENTE B ' +
                      '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                      '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                      '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ';
//                      '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ';

  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;
end;

procedure TdmRelatorioPosicaoProjeto.qPosicaoProjetoAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioPosicaoProjeto <> Nil then
    fRelatorioPosicaoProjeto.lbTotalProjetos.Caption := IntToStr(qPosicaoProjeto.RecordCount) + ' Projeto(s) listado(s)';
end;

procedure TdmRelatorioPosicaoProjeto.dsClienteDataChange(Sender: TObject;
  Field: TField);
begin
  if not qCliente.ControlsDisabled then
  begin
    if not qCliente.IsEmpty then
    begin
      qPosicaoProjeto.Filtered := False;
      qPosicaoProjeto.Filter := ' IDCRMCLIENTE = ' + qClienteIDCRMCLIENTE.AsString;
      qPosicaoProjeto.Filtered := True;

      qPosicaoProjetoColaborador.Filtered := False;
      qPosicaoProjetoColaborador.Filter := ' IDCRMCLIENTE = ' + qClienteIDCRMCLIENTE.AsString;
      qPosicaoProjetoColaborador.Filtered := True;
    end;

    if fRelatorioPosicaoProjeto <> Nil then
      fRelatorioPosicaoProjeto.ContabilizaPosicao;

    if (fRelatorioPosicaoProjeto <> Nil) and (qPosicaoProjeto.state <> dsInactive) then
      fRelatorioPosicaoProjeto.lbTotalProjetos.Caption := IntToStr(qPosicaoProjeto.RecordCount) + ' Projeto(s) listado(s)'
    else
      fRelatorioPosicaoProjeto.lbTotalProjetos.Caption := '0 Projeto(s) listado(s)';
  end;
end;

procedure TdmRelatorioPosicaoProjeto.ppGroupHeaderBand1BeforeGenerate(
  Sender: TObject);
begin
  pplbNomeCliente.Caption := ' ' + FormataNome(qRelPosicaoProjetoNOMECLIENTE.Value) + ' ';
end;

procedure TdmRelatorioPosicaoProjeto.ppDetailBand1BeforeGenerate(Sender: TObject);
begin
//  SaldoHoras := SaldoHoras + (qRelPosicaoProjetoQTDHORASPROJETO.Value - qRelPosicaoProjetoQTDHORASUTILIZADAS.Value);
//  Despesas := Despesas + (qRelPosicaoProjetoDESPESAS.Value);

  pplbQtdHoras.Caption := FormataHora(qRelPosicaoProjetoQTDHORAS.Value);

//  pplbHorasUtilizadas.Caption := FormataHora(qRelPosicaoProjetoQTDHORASUTILIZADAS.Value);
//  pplbSaldoHoras.Caption := FormataHora(qRelPosicaoProjetoQTDHORASPROJETO.Value - qRelPosicaoProjetoQTDHORASUTILIZADAS.Value);
end;

procedure TdmRelatorioPosicaoProjeto.ppHeaderBand1BeforeGenerate(
  Sender: TObject);
begin
  pplbPeriodo.Caption := Periodo;
end;

procedure TdmRelatorioPosicaoProjeto.pprPosicaoProjetoInitializeParameters(
  Sender: TObject; var aCancel: Boolean);
begin
//  SaldoHoras := 0;
//  Despesas := 0;
  HorasUtilizadas := 0;
  TotalHorasProjetos := 0;
  HorasUtilizadasTotal := 0;
  Despesas2 := 0;
  DespesasTotal := 0;
end;

procedure TdmRelatorioPosicaoProjeto.ppDetailBand2BeforeGenerate(
  Sender: TObject);
begin
  HorasUtilizadas := HorasUtilizadas + (qRelPosicaoProjeto2QTDHORASUTILIZADAS.Value);
  HorasUtilizadasTotal := HorasUtilizadasTotal + (qRelPosicaoProjeto2QTDHORASUTILIZADAS.Value);
  
  Despesas2 := Despesas2 + (qRelPosicaoProjeto2DESPESAS.Value);
  DespesasTotal := DespesasTotal + (qRelPosicaoProjeto2DESPESAS.Value);

  pplbHorasUtilizadas2.Caption := FormataHora(qRelPosicaoProjeto2QTDHORASUTILIZADAS.Value);
end;

procedure TdmRelatorioPosicaoProjeto.ppGroupFooterBand3BeforeGenerate(
  Sender: TObject);
begin
  pplbQtdHorasProjeto.Caption := 'Projeto de ' + FormataHora(qRelPosicaoProjeto2QTDHORASPROJETO.Value) + ' Horas';
  pplbTotalHorasUtilizadas.Caption := FormataHora(HorasUtilizadas);

  if (qRelPosicaoProjeto2QTDHORASPROJETO.Value - HorasUtilizadas) < 0 then
    pplbSaldoTotal2.Font.Color := $00120EC0
  else
    pplbSaldoTotal2.Font.Color := $00703321;

  pplbSaldoTotal2.Caption := FormataHora(qRelPosicaoProjeto2QTDHORASPROJETO.Value - HorasUtilizadas);
  pplbTotalDespesas2.Caption := FormatFloat('###,###,##0.00', Despesas2);

  HorasUtilizadas := 0;
  Despesas2 := 0;
end;

procedure TdmRelatorioPosicaoProjeto.ppGroupHeaderBand2BeforeGenerate(
  Sender: TObject);
begin
  pplbNomeCliente2.Caption := ' ' + FormataNome(qRelPosicaoProjeto2NOMECLIENTE.Value) + ' ';
end;

procedure TdmRelatorioPosicaoProjeto.ppHeaderBand2BeforeGenerate(
  Sender: TObject);
begin
  pplbPeriodo2.Caption := Periodo;
end;

procedure TdmRelatorioPosicaoProjeto.ppGroupFooterBand2BeforeGenerate(
  Sender: TObject);
begin
  pplbTotalDespesasGeral.Caption := FormatFloat('###,###,##0.00', DespesasTotal);
  pplbSaldoTotalGeral.Caption := FormataHora(TotalHorasProjetos - HorasUtilizadasTotal);

  DespesasTotal := 0;
  HorasUtilizadasTotal := 0;
  TotalHorasProjetos := 0;
end;

procedure TdmRelatorioPosicaoProjeto.ppGroupHeaderBand3BeforeGenerate(
  Sender: TObject);
begin
  TotalHorasProjetos := TotalHorasProjetos + qRelPosicaoProjeto2QTDHORASPROJETO.Value;
end;

procedure TdmRelatorioPosicaoProjeto.ppGroupHeaderBand4BeforeGenerate(
  Sender: TObject);
begin
  if qRelPosicaoProjetoQTDHORASPROJETO.Value = 0 then
    pplbHorasUtilizadas.Caption := 'Projeto sem limite de Horas'
  else
    pplbHorasUtilizadas.Caption := FormataHora(qRelPosicaoProjetoQTDHORASPROJETO.Value) + ' Hora(s)';
end;

procedure TdmRelatorioPosicaoProjeto.ppGroupFooterBand4BeforeGenerate(
  Sender: TObject);
begin
  if (qRelPosicaoProjetoQTDHORASPROJETO.Value - qRelPosicaoProjetoQTDHORASUTILIZADASGERAL.Value) < 0 then
    pplbSaldoTotal.Font.Color := $00120EC0
  else
    pplbSaldoTotal.Font.Color := $00703321;

  pplbTotalHoras.Caption := FormataHora(ppDBCalcSIM.Value + ppDBCalcNAO.Value);
  pplbTotalHorasSIM.Caption := FormataHora(ppDBCalcSIM.Value);
  pplbTotalHorasNAO.Caption := FormataHora(ppDBCalcNAO.Value);
  pplbSaldoTotal.Caption := FormataHora(qRelPosicaoProjetoQTDHORASPROJETO.Value - qRelPosicaoProjetoQTDHORASUTILIZADASGERAL.Value);
  pplbTotalGeralUtilizadas.Caption := FormataHora(qRelPosicaoProjetoQTDHORASUTILIZADASGERAL.Value);

//  SaldoHoras := 0;
//  Despesas := 0;
end;

procedure TdmRelatorioPosicaoProjeto.ppDetailBand1AfterGenerate(
  Sender: TObject);
begin
(*  if qRelPosicaoProjetoFATURADO.AsString = 'SIM' then
    ppDBCalcNAO.Value := ppDBCalcNAO.Value - qRelPosicaoProjetoQTDHORAS.Value
  else
    ppDBCalcSIM.Value := ppDBCalcSIM.Value - qRelPosicaoProjetoQTDHORAS.Value;*)
end;

procedure TdmRelatorioPosicaoProjeto.ppDBCalcSIMCalc(Sender: TObject);
begin
  if qRelPosicaoProjetoFATURADO.AsString = 'SIM' then
    ppDBCalcNAO.Value := ppDBCalcNAO.Value - qRelPosicaoProjetoQTDHORAS.Value;
end;

procedure TdmRelatorioPosicaoProjeto.ppGroupFooterBand4AfterGenerate(
  Sender: TObject);
begin
  ppDBCalcSIM.Value := 0;
  ppDBCalcNAO.Value := 0;
end;

procedure TdmRelatorioPosicaoProjeto.ppDBCalcNAOCalc(Sender: TObject);
begin
  if qRelPosicaoProjetoFATURADO.AsString = 'NÃO' then
    ppDBCalcSIM.Value := ppDBCalcSIM.Value - qRelPosicaoProjetoQTDHORAS.Value;
end;

end.
