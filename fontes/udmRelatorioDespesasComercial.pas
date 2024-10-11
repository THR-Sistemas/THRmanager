unit udmRelatorioDespesasComercial;

interface

uses
  SysUtils, Classes, DB, DBTables, ppDB, ppDBPipe, ppDBBDE, ppParameter,
  ppBands, ppBarCod, ppClass, ppCtrls, ppMemo, ppStrtch, Graphics,
  ppPrnabl, ppCache, ppComm, ppRelatv, ppProd, ppReport, ppVar;

type
  TdmRelatorioDespesasComercial = class(TDataModule)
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
    ppbdDespesasSintetico: TppBDEPipeline;
    ppLabel26: TppLabel;
    ppDBText14: TppDBText;
    ppbdDespesas: TppBDEPipeline;
    ppShape5: TppShape;
    ppLabel29: TppLabel;
    ppDBText15: TppDBText;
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
    qDespesasDATA: TDateTimeField;
    qDespesasIDCRMVISITA: TIntegerField;
    qDespesasIDCRMCLIENTE: TIntegerField;
    qDespesasNOMECLIENTE: TStringField;
    qDespesasKMDESLOCAMENTO: TFloatField;
    qDespesasVALORKM: TFloatField;
    qDespesasVALORPEDAGIO: TFloatField;
    qDespesasVALORALIMENTACAO: TFloatField;
    qDespesasVALORHOTEL: TFloatField;
    qDespesasVALORESTACIONAMENTO: TFloatField;
    qDespesasOUTRASDESPESAS: TFloatField;
    qDespesasIDCRMCOLABORADOR: TIntegerField;
    qDespesasNOMECOLABORADOR: TStringField;
    qDespesasIDCRMFILIAL: TIntegerField;
    qDespesasNOMEFILIAL: TStringField;
    qDespesasVALORTOTAL: TFloatField;
    qRelDespesasDATA: TDateTimeField;
    qRelDespesasIDCRMVISITA: TIntegerField;
    qRelDespesasIDCRMCLIENTE: TIntegerField;
    qRelDespesasNOMECLIENTE: TStringField;
    qRelDespesasKMDESLOCAMENTO: TFloatField;
    qRelDespesasVALORKM: TFloatField;
    qRelDespesasVALORPEDAGIO: TFloatField;
    qRelDespesasVALORALIMENTACAO: TFloatField;
    qRelDespesasVALORHOTEL: TFloatField;
    qRelDespesasVALORESTACIONAMENTO: TFloatField;
    qRelDespesasOUTRASDESPESAS: TFloatField;
    qRelDespesasIDCRMCOLABORADOR: TIntegerField;
    qRelDespesasNOMECOLABORADOR: TStringField;
    qRelDespesasIDCRMFILIAL: TIntegerField;
    qRelDespesasNOMEFILIAL: TStringField;
    qRelDespesasVALORTOTAL: TFloatField;
    qRelDespesasSinteticoCODCOLIGADA: TIntegerField;
    qRelDespesasSinteticoIDCRMCOLABORADOR: TIntegerField;
    qRelDespesasSinteticoNOMECOLABORADOR: TStringField;
    qRelDespesasSinteticoFUNCAO: TStringField;
    qRelDespesasSinteticoIDCRMFILIAL: TIntegerField;
    qRelDespesasSinteticoNOMEFILIAL: TStringField;
    qRelDespesasSinteticoVALORTOTAL: TFloatField;
    procedure qColaboradorAfterOpen(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qDespesasAfterOpen(DataSet: TDataSet);
    procedure dsColaboradorDataChange(Sender: TObject; Field: TField);
    procedure ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
    procedure ppHeaderBand2BeforeGenerate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlPadrao, sqlPadraoColaborador, sqlRelatorioSintetico, Periodo : String;
  end;

var
  dmRelatorioDespesasComercial: TdmRelatorioDespesasComercial;

implementation

uses uRelatorioDespesasComercial, uMain;

{$R *.dfm}

procedure TdmRelatorioDespesasComercial.qColaboradorAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioDespesasComercial <> Nil then
    fRelatorioDespesasComercial.lbTotalColaborador.Caption := IntToStr(qColaborador.RecordCount) + ' Colaborador(es) listado(s)';
end;

procedure TdmRelatorioDespesasComercial.DataModuleCreate(Sender: TObject);
begin
  sqlPadrao := ' SELECT A.DATA, ' +
               '        A.IDCRMVISITA, ' +
               '        A.IDCRMCLIENTE, ' + 
               '        B.NOME NOMECLIENTE, ' + 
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
               '   FROM CRMVISITA A, ' +
               '        CRMCOLABORADOR D, ' +
               '        CRMFILIAL E, ' +
               '        CRMCLIENTE B ' +
               '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
               '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
               '    AND D.IDCRMFILIAL = E.IDCRMFILIAL ' +
               '    AND D.CODCOLIGADA = E.CODCOLIGADA ' +
               '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
               '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ';

  sqlPadraoColaborador := ' SELECT A.IDCRMCOLABORADOR, ' +
                          '        MAX(B.NOME) NOMECOLABORADOR, ' +
                          '        MAX(C.NOME) NOMEFILIAL ' +
                          '   FROM CRMVISITA A, ' +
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
                           '   FROM CRMVISITA A, ' +
                           '        CRMCLIENTE B, ' +
                           '        CRMCOLABORADOR D, ' +
                           '        CRMFUNCAO E, ' +
                           '        CRMFILIAL F ' +
                           '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                           '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                           '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                           '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
                           '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
                           '    AND D.CODCOLIGADA = E.CODCOLIGADA ' +
                           '    AND D.IDCRMFUNCAO = E.IDCRMFUNCAO ' +
                           '    AND D.IDCRMFILIAL = F.IDCRMFILIAL ' +
                           '    AND D.CODCOLIGADA = F.CODCOLIGADA ' +
                           '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ';
//                           ' GROUP BY A.CODCOLIGADA, A.IDCRMCOLABORADOR
//                           ' ORDER BY 6, 3 ';

  qColaborador2.Close;
  qColaborador2.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qColaborador2.Open;

  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;
end;

procedure TdmRelatorioDespesasComercial.qDespesasAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioDespesasComercial <> Nil then
    fRelatorioDespesasComercial.lbTotalDepesas.Caption := IntToStr(qDespesas.RecordCount) + ' Despesa(s) listada(s)';
end;

procedure TdmRelatorioDespesasComercial.dsColaboradorDataChange(Sender: TObject;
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

    if fRelatorioDespesasComercial <> Nil then
      fRelatorioDespesasComercial.ContabilizaDespesas;

    if (fRelatorioDespesasComercial <> Nil) and (qDespesas.state <> dsInactive) then
      fRelatorioDespesasComercial.lbTotalDepesas.Caption := IntToStr(qDespesas.RecordCount) + ' Despesa(s) listada(s)'
    else
      fRelatorioDespesasComercial.lbTotalDepesas.Caption := '0 Despesa(s) listada(s)';
  end;
end;

procedure TdmRelatorioDespesasComercial.ppGroupHeaderBand1BeforeGenerate(
  Sender: TObject);
begin
  pplbPeriodo.Caption := Periodo;
end;

procedure TdmRelatorioDespesasComercial.ppHeaderBand2BeforeGenerate(
  Sender: TObject);
begin
  pplbPeriodo2.Caption := Periodo;
end;

end.
