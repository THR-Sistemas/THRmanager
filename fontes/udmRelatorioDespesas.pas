unit udmRelatorioDespesas;

interface

uses
  SysUtils, Classes, DB, DBTables, ppDB, ppDBPipe, ppDBBDE, ppParameter,
  ppBands, ppBarCod, ppClass, ppCtrls, ppMemo, ppStrtch, Graphics,
  ppPrnabl, ppCache, ppComm, ppRelatv, ppProd, ppReport, ppVar;

type
  TdmRelatorioDespesas = class(TDataModule)
    pprDespesas: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape6: TppShape;
    ppLabel1: TppLabel;
    ppImage1: TppImage;
    ppDetailBand1: TppDetailBand;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppFooterBand1: TppFooterBand;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppShape1: TppShape;
    ppLabel3: TppLabel;
    ppLine6: TppLine;
    ppLabel6: TppLabel;
    ppLine10: TppLine;
    ppLine11: TppLine;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLine7: TppLine;
    ppLine12: TppLine;
    ppLine13: TppLine;
    ppParameterList1: TppParameterList;
    dsRelDespesas: TDataSource;
    qRelDespesas: TQuery;
    ppLabel9: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLabel10: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLabel14: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    qColaborador: TQuery;
    dsColaborador: TDataSource;
    qColaboradorIDCRMCOLABORADOR: TIntegerField;
    qColaboradorNOMECOLABORADOR: TStringField;
    qDespesas: TQuery;
    dsDespesas: TDataSource;
    qDespesasDATA: TDateTimeField;
    qDespesasIDCRMRAT: TIntegerField;
    qDespesasIDCRMCLIENTE: TIntegerField;
    qDespesasNOMECLIENTE: TStringField;
    qDespesasNOMEPROJETO: TStringField;
    qDespesasKMDESLOCAMENTO: TFloatField;
    qDespesasVALORKM: TFloatField;
    qDespesasVALORPEDAGIO: TFloatField;
    qDespesasVALORALIMENTACAO: TFloatField;
    qDespesasVALORHOTEL: TFloatField;
    qDespesasVALORESTACIONAMENTO: TFloatField;
    qDespesasOUTRASDESPESAS: TFloatField;
    qDespesasIDCRMCOLABORADOR: TIntegerField;
    qDespesasNOMECOLABORADOR: TStringField;
    dsColaborador2: TDataSource;
    qColaborador2: TQuery;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    DateTimeField1: TDateTimeField;
    StringField5: TStringField;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    IntegerField3: TIntegerField;
    StringField6: TStringField;
    DateTimeField2: TDateTimeField;
    StringField7: TStringField;
    DateTimeField3: TDateTimeField;
    ppLabel15: TppLabel;
    ppDBText3: TppDBText;
    ppDBText1: TppDBText;
    ppLabel2: TppLabel;
    ppLine1: TppLine;
    qRelDespesasDATA: TDateTimeField;
    qRelDespesasIDCRMRAT: TIntegerField;
    qRelDespesasIDCRMCLIENTE: TIntegerField;
    qRelDespesasNOMECLIENTE: TStringField;
    qRelDespesasNOMEPROJETO: TStringField;
    qRelDespesasKMDESLOCAMENTO: TFloatField;
    qRelDespesasVALORKM: TFloatField;
    qRelDespesasVALORPEDAGIO: TFloatField;
    qRelDespesasVALORALIMENTACAO: TFloatField;
    qRelDespesasVALORHOTEL: TFloatField;
    qRelDespesasVALORESTACIONAMENTO: TFloatField;
    qRelDespesasOUTRASDESPESAS: TFloatField;
    qRelDespesasIDCRMCOLABORADOR: TIntegerField;
    qRelDespesasNOMECOLABORADOR: TStringField;
    ppLabel4: TppLabel;
    ppDBText2: TppDBText;
    ppDBText4: TppDBText;
    ppLabel5: TppLabel;
    ppDBText5: TppDBText;
    ppLabel7: TppLabel;
    ppDBText6: TppDBText;
    ppLabel8: TppLabel;
    ppDBText7: TppDBText;
    ppLabel11: TppLabel;
    ppDBText8: TppDBText;
    ppLabel12: TppLabel;
    ppLabel13: TppLabel;
    ppDBText9: TppDBText;
    ppLabel16: TppLabel;
    ppDBText10: TppDBText;
    ppLabel17: TppLabel;
    ppDBText11: TppDBText;
    ppLabel18: TppLabel;
    ppDBText12: TppDBText;
    qDespesasVALORTOTAL: TFloatField;
    qRelDespesasVALORTOTAL: TFloatField;
    ppShape2: TppShape;
    ppLabel20: TppLabel;
    pplbPeriodo: TppLabel;
    ppShape3: TppShape;
    ppLabel21: TppLabel;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    dsRelDespesasSintetico: TDataSource;
    qRelDespesasSintetico: TQuery;
    pprDespesasSintetico: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppShape4: TppShape;
    ppLabel19: TppLabel;
    ppImage2: TppImage;
    ppLabel22: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppLabel23: TppLabel;
    ppSystemVariable5: TppSystemVariable;
    ppLabel24: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppDetailBand2: TppDetailBand;
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppDBText13: TppDBText;
    ppDBText23: TppDBText;
    ppFooterBand2: TppFooterBand;
    ppLabel25: TppLabel;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppLine4: TppLine;
    ppLabel27: TppLabel;
    ppLine5: TppLine;
    ppLine14: TppLine;
    ppLabel28: TppLabel;
    ppLine15: TppLine;
    ppLabel38: TppLabel;
    ppShape7: TppShape;
    ppLabel39: TppLabel;
    pplbPeriodo2: TppLabel;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppLine16: TppLine;
    ppLine17: TppLine;
    ppLine18: TppLine;
    ppShape8: TppShape;
    ppLabel41: TppLabel;
    ppDBCalc16: TppDBCalc;
    ppParameterList2: TppParameterList;
    qRelDespesasSinteticoIDCRMCOLABORADOR: TIntegerField;
    qRelDespesasSinteticoNOMECOLABORADOR: TStringField;
    qRelDespesasSinteticoVALORTOTAL: TFloatField;
    qRelDespesasSinteticoCODCOLIGADA: TIntegerField;
    ppbdDespesasSintetico: TppBDEPipeline;
    qRelDespesasSinteticoFUNCAO: TStringField;
    ppLabel26: TppLabel;
    ppDBText14: TppDBText;
    qRelDespesasIDCRMFILIAL: TIntegerField;
    ppbdDespesas: TppBDEPipeline;
    qRelDespesasNOMEFILIAL: TStringField;
    ppShape5: TppShape;
    ppLabel29: TppLabel;
    ppDBText15: TppDBText;
    qRelDespesasSinteticoNOMEFILIAL: TStringField;
    qRelDespesasSinteticoIDCRMFILIAL: TIntegerField;
    ppShape9: TppShape;
    ppLabel31: TppLabel;
    ppDBText16: TppDBText;
    ppSummaryBand1: TppSummaryBand;
    ppShape10: TppShape;
    ppLabel30: TppLabel;
    ppDBCalc9: TppDBCalc;
    qColaboradorNOMEFILIAL: TStringField;
    qFilial: TQuery;
    IntegerField4: TIntegerField;
    IntegerField5: TIntegerField;
    StringField8: TStringField;
    FloatField3: TFloatField;
    StringField9: TStringField;
    DateTimeField4: TDateTimeField;
    StringField10: TStringField;
    DateTimeField5: TDateTimeField;
    dsFilial: TDataSource;
    pprDespesasRat: TppReport;
    ppHeaderBand3: TppHeaderBand;
    ppShape11: TppShape;
    ppLabel32: TppLabel;
    ppImage3: TppImage;
    ppLabel33: TppLabel;
    ppSystemVariable7: TppSystemVariable;
    ppLabel34: TppLabel;
    ppSystemVariable8: TppSystemVariable;
    ppLabel35: TppLabel;
    ppSystemVariable9: TppSystemVariable;
    ppDetailBand3: TppDetailBand;
    ppDBText17: TppDBText;
    ppFooterBand3: TppFooterBand;
    ppLabel36: TppLabel;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppLabel42: TppLabel;
    ppShape13: TppShape;
    ppLabel53: TppLabel;
    pplbPeriodo3: TppLabel;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppParameterList3: TppParameterList;
    dsDespesasRat: TDataSource;
    qDespesasRat: TQuery;
    qDespesasRatDATA: TDateTimeField;
    qDespesasRatIDCRMCLIENTE: TIntegerField;
    qDespesasRatNOMECLIENTE: TStringField;
    qDespesasRatIDCRMPROJETO: TIntegerField;
    qDespesasRatNOMEPROJETO: TStringField;
    qDespesasRatIDCRMCOLABORADOR: TIntegerField;
    qDespesasRatNOMECOLABORADOR: TStringField;
    qDespesasRatKMDESLOCAMENTORAT: TFloatField;
    qDespesasRatKMDESLOCAMENTOTOTAL: TFloatField;
    qDespesasRatKMDESLOCAMENTOPROJETO: TFloatField;
    ppDBText18: TppDBText;
    ppDBText19: TppDBText;
    ppDBText24: TppDBText;
    ppLabel56: TppLabel;
    ppGroup4: TppGroup;
    ppGroupHeaderBand4: TppGroupHeaderBand;
    ppGroupFooterBand4: TppGroupFooterBand;
    qDespesasRatIDCRMFILIAL: TIntegerField;
    qDespesasRatNOMEFILIAL: TStringField;
    ppShape12: TppShape;
    ppLabel37: TppLabel;
    ppDBText20: TppDBText;
    ppShape15: TppShape;
    ppLabel43: TppLabel;
    ppLine19: TppLine;
    ppDBText26: TppDBText;
    ppLabel44: TppLabel;
    ppShape17: TppShape;
    ppLabel48: TppLabel;
    ppDBText27: TppDBText;
    ppShape18: TppShape;
    ppLabel47: TppLabel;
    ppDBText29: TppDBText;
    ppShape19: TppShape;
    ppLabel49: TppLabel;
    ppDBText31: TppDBText;
    qDespesasRatVALORPEDAGIO: TFloatField;
    qDespesasRatPEDAGIORAT: TFloatField;
    qDespesasRatVALORPEDAGIOPROJETO: TFloatField;
    ppbdDespesasRat: TppBDEPipeline;
    ppLabel40: TppLabel;
    ppDBText21: TppDBText;
    ppLabel45: TppLabel;
    ppDBText22: TppDBText;
    ppLabel46: TppLabel;
    procedure qColaboradorAfterOpen(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qDespesasAfterOpen(DataSet: TDataSet);
    procedure dsColaboradorDataChange(Sender: TObject; Field: TField);
    procedure ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
    procedure ppHeaderBand2BeforeGenerate(Sender: TObject);
    procedure ppGroupHeaderBand3BeforeGenerate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlPadrao, sqlPadraoColaborador, sqlRelatorioSintetico, sqlRelatorioAnalise,
    Periodo : String;
  end;

var
  dmRelatorioDespesas: TdmRelatorioDespesas;

implementation

uses uRelatorioDespesas, uMain;

{$R *.dfm}

procedure TdmRelatorioDespesas.qColaboradorAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioDespesas <> Nil then
    fRelatorioDespesas.lbTotalColaborador.Caption := IntToStr(qColaborador.RecordCount) + ' Colaborador(es) listado(s)';
end;

procedure TdmRelatorioDespesas.DataModuleCreate(Sender: TObject);
begin
  sqlPadrao := ' SELECT A.DATA, ' +
               '        A.IDCRMRAT, ' +
               '        A.IDCRMCLIENTE, ' +
               '        B.NOME NOMECLIENTE, ' +
               '        C.NOME NOMEPROJETO, ' +
               '        A.KMDESLOCAMENTO, ' +
               '        A.KMDESLOCAMENTO * D.VALORREPASSEKM VALORKM, ' +
               '        A.VALORPEDAGIO, ' +
               '        A.VALORALIMENTACAO, ' +
               '        A.VALORHOTEL, ' +
               '        A.VALORESTACIONAMENTO, ' +
               '        A.OUTRASDESPESAS, ' +
               '        A.IDCRMCOLABORADOR, ' +
               '        D.NOME NOMECOLABORADOR, ' +
               '        D.IDCRMFILIAL, ' +
               '        E.NOME NOMEFILIAL, ' +
               '        ((A.KMDESLOCAMENTO * D.VALORREPASSEKM) + A.VALORPEDAGIO + A.VALORALIMENTACAO + A.VALORHOTEL + A.VALORESTACIONAMENTO + A.OUTRASDESPESAS) VALORTOTAL ' +
               '   FROM CRMRAT A, ' +
               '        CRMCLIENTE B, ' +
               '        CRMPROJETO C, ' +
               '        CRMCOLABORADOR D, ' +
               '        CRMFILIAL E ' +
               '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
               '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
               '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' +
               '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
               '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
               '    AND A.TIPO = ''E'' ' +
               '    AND D.IDCRMFILIAL = E.IDCRMFILIAL ' +
               '    AND D.CODCOLIGADA = E.CODCOLIGADA ' +
               '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL';

  sqlPadraoColaborador := ' SELECT A.IDCRMCOLABORADOR, ' +
                          '        MAX(B.NOME) NOMECOLABORADOR, ' +
                          '        MAX(C.NOME) NOMEFILIAL ' +
                          '   FROM CRMRAT A, ' +
                          '        CRMCOLABORADOR B, ' +
                          '        CRMFILIAL C ' +
                          '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                          '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                          '    AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ' +
                          '    AND B.IDCRMFILIAL = C.IDCRMFILIAL ' +
                          '    AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                          '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ';

  sqlRelatorioSintetico := ' SELECT A.CODCOLIGADA, ' +
                           '        A.IDCRMCOLABORADOR, ' +
                           '        MAX(D.NOME) NOMECOLABORADOR, ' +
                           '        MAX(E.DESCRICAO) FUNCAO, ' +
                           '        MAX(F.IDCRMFILIAL) IDCRMFILIAL, ' +
                           '        MAX(F.NOME) NOMEFILIAL, ' +
                           '        SUM(((A.KMDESLOCAMENTO * D.VALORREPASSEKM) + A.VALORPEDAGIO + A.VALORALIMENTACAO + A.VALORHOTEL + A.VALORESTACIONAMENTO + A.OUTRASDESPESAS)) VALORTOTAL ' +
                           '   FROM CRMRAT A, ' +
                           '        CRMCLIENTE B, ' +
                           '        CRMPROJETO C, ' +
                           '        CRMCOLABORADOR D, ' +
                           '        CRMFUNCAO E, ' +
                           '        CRMFILIAL F ' +
                           '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                           '    AND A.TIPO = ''E'' ' +
                           '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                           '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                           '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                           '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' +
                           '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
                           '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
                           '    AND D.CODCOLIGADA = E.CODCOLIGADA ' +
                           '    AND D.IDCRMFUNCAO = E.IDCRMFUNCAO ' +
                           '    AND D.IDCRMFILIAL = F.IDCRMFILIAL ' +
                           '    AND D.CODCOLIGADA = F.CODCOLIGADA ' +
                           '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ';
//                           ' GROUP BY A.CODCOLIGADA, A.IDCRMCOLABORADOR
//                           ' ORDER BY 6, 3 ';

  sqlRelatorioAnalise := ' SELECT XC.IDCRMFILIAL, ' +
                         '        XD.NOME NOMEFILIAL, ' +
                         '        XB.IDCRMCLIENTE, ' + 
                         '        XA.NOMECLIENTE, ' +
                         '        XB.DATA, ' + 
                         '        XB.IDCRMPROJETO, ' +
                         '        XA.NOMEPROJETO, ' + 
                         '        XB.IDCRMCOLABORADOR, ' +
                         '        XC.NOME NOMECOLABORADOR, ' + 
                         '        XB.KMDESLOCAMENTO KMDESLOCAMENTORAT, ' + 
                         '        XA.KMDESLOCAMENTO KMDESLOCAMENTOTOTAL, ' + 
                         '        XA.KMDESLOCAMENTOPROJETO, ' + 
                         '        XB.VALORPEDAGIO PEDAGIORAT, ' + 
                         '        XA.VALORPEDAGIO, ' + 
                         '        XA.VALORPEDAGIOPROJETO VALORPEDAGIOPROJETO ' +
                         '   FROM (SELECT A.DATA, ' +
                         '        A.IDCRMCLIENTE, ' +
                         '        MAX(B.NOME) NOMECLIENTE, ' +
                         '        A.IDCRMPROJETO, ' +
                         '        MAX(C.NOME) NOMEPROJETO, ' +
                         '        MAX(C.KMDESLOCAMENTO) KMDESLOCAMENTOPROJETO, ' +
                         '        SUM(A.KMDESLOCAMENTO) KMDESLOCAMENTO, ' +
                         '        SUM(A.VALORPEDAGIO) VALORPEDAGIO, ' +
                         '        MAX(C.PEDAGIODESLOCAMENTO) VALORPEDAGIOPROJETO, ' +
                         '        COUNT(*) QTDRATS ' + 
                         '   FROM CRMRAT A, ' +
                         '        CRMCLIENTE B, ' +
                         '        CRMPROJETO C ' +
                         '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                         '    AND A.TIPO = ''E'' ' +
                         '    AND ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0)) ' +
                         '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                         '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                         '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' +
                         '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                         '    AND A.IDCRMCLIENTE :IDCRMCLIENTE ' +
                         ' GROUP BY A.DATA, A.IDCRMCLIENTE, A.IDCRMPROJETO ' +
                         ' HAVING COUNT(*) > 1 AND ((SUM(A.KMDESLOCAMENTO) > MAX(C.KMDESLOCAMENTO)) OR (SUM(A.VALORPEDAGIO) > MAX(C.PEDAGIODESLOCAMENTO)))) XA, CRMRAT XB, CRMCOLABORADOR XC, CRMFILIAL XD ' +
                         ' WHERE XB.CODCOLIGADA = :CODCOLIGADA ' +
                         '   AND XB.DATA = XA.DATA ' +
                         '   AND XB.IDCRMCLIENTE = XA.IDCRMCLIENTE ' +
                         '   AND XB.IDCRMPROJETO = XA.IDCRMPROJETO ' +
                         '   AND XB.CODCOLIGADA = XC.CODCOLIGADA ' +
                         '   AND XB.IDCRMCOLABORADOR = XC.IDCRMCOLABORADOR ' +
                         '   AND XC.CODCOLIGADA = XD.CODCOLIGADA ' +
                         '   AND XC.IDCRMFILIAL = XD.IDCRMFILIAL ' +
                         '   AND XB.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                         '   AND XB.IDCRMCLIENTE :IDCRMCLIENTE ' +
                         '   AND XB.TIPO = ''E'' ' +
                         '   AND ((XB.VALORPEDAGIO > 0) OR (XB.KMDESLOCAMENTO > 0)) ' +
                         ' ORDER BY XB.IDCRMCLIENTE, XB.DATA, XB.IDCRMPROJETO, XC.IDCRMFILIAL ';


  qColaborador2.Close;
  qColaborador2.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qColaborador2.Open;

  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;
end;

procedure TdmRelatorioDespesas.qDespesasAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioDespesas <> Nil then
    fRelatorioDespesas.lbTotalDepesas.Caption := IntToStr(qDespesas.RecordCount) + ' Despesa(s) listada(s)';
end;

procedure TdmRelatorioDespesas.dsColaboradorDataChange(Sender: TObject;
  Field: TField);
begin
  if not qColaborador.ControlsDisabled then
  begin
    if not qColaborador.IsEmpty then
    begin
      qDespesas.Filtered := False;
      qDespesas.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
      qDespesas.Filtered := True;
    end;

    if fRelatorioDespesas <> Nil then
      fRelatorioDespesas.ContabilizaDespesas;

    if (fRelatorioDespesas <> Nil) and (qDespesas.state <> dsInactive) then
      fRelatorioDespesas.lbTotalDepesas.Caption := IntToStr(qDespesas.RecordCount) + ' Despesa(s) listada(s)'
    else
      fRelatorioDespesas.lbTotalDepesas.Caption := '0 Despesa(s) listada(s)';
  end;
end;

procedure TdmRelatorioDespesas.ppGroupHeaderBand1BeforeGenerate(
  Sender: TObject);
begin
  pplbPeriodo.Caption := Periodo;
end;

procedure TdmRelatorioDespesas.ppHeaderBand2BeforeGenerate(
  Sender: TObject);
begin
  pplbPeriodo2.Caption := Periodo;
end;

procedure TdmRelatorioDespesas.ppGroupHeaderBand3BeforeGenerate(
  Sender: TObject);
begin
  pplbPeriodo3.Caption := Periodo;
end;

end.
