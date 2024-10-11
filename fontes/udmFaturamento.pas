unit udmFaturamento;

interface

uses
  SysUtils, Classes, DB, DBTables, ppDB, ppDBPipe, ppDBBDE, ppParameter,
  ppBands, ppClass, ppCtrls, ppVar, Graphics, ppPrnabl, ppCache, ppComm,
  ppRelatv, ppProd, ppReport;

type
  TdmFaturamento = class(TDataModule)
    qFaturamento: TQuery;
    dsFaturamento: TDataSource;
    qFaturamentoVALORBRUTO: TFloatField;
    qFaturamentoVALORREPASSE: TFloatField;
    qFaturamentoVALORLIQUIDO: TFloatField;
    qFaturamentoVALORLIQUIDO2: TFloatField;
    qFaturamentoCODCOLIGADA: TIntegerField;
    qFaturamento2: TQuery;
    dsFaturamento2: TDataSource;
    qFaturamento2VALORTOTAL: TFloatField;
    qFaturamento2VALORDESCONTO: TFloatField;
    qFaturamento2VALORLIQUIDO: TFloatField;
    qFaturamento2CODCOLIGADA: TIntegerField;
    qFaturamento2DATAVENCIMENTO: TDateTimeField;
    qFaturamentoCODIGOCLIENTE: TIntegerField;
    qFaturamentoNOMECLIENTE: TStringField;
    qFaturamento2CODIGOCLIENTE: TIntegerField;
    qFaturamento2NOMECLIENTE: TStringField;
    qFaturamento2CODIGOFATURA: TIntegerField;
    pprFaturamento: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape4: TppShape;
    ppLabel1: TppLabel;
    ppImage1: TppImage;
    ppLabel9: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLabel10: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLabel12: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    ppDetailBand1: TppDetailBand;
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppDBText1: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppLabel14: TppLabel;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppLine4: TppLine;
    ppLabel6: TppLabel;
    ppLine5: TppLine;
    ppLine6: TppLine;
    ppLabel2: TppLabel;
    ppLine1: TppLine;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppLabel11: TppLabel;
    ppLabel15: TppLabel;
    ppShape2: TppShape;
    ppLabel16: TppLabel;
    pplbPeriodo: TppLabel;
    ppLabel13: TppLabel;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppShape3: TppShape;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppLabel17: TppLabel;
    ppParameterList1: TppParameterList;
    ppdbFaturamento: TppBDEPipeline;
    ppDBText2: TppDBText;
    ppDBText3: TppDBText;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppDBCalc4: TppDBCalc;
    qFilial: TQuery;
    dsFilial: TDataSource;
    qFilialIDCRMFILIAL: TIntegerField;
    qFilialCODCOLIGADA: TIntegerField;
    qFilialNOME: TStringField;
    qFilialREPASSEIMPOSTO: TFloatField;
    qFilialUSUARIOCRIACAO: TStringField;
    qFilialDATACRIACAO: TDateTimeField;
    qFilialUSUARIOALTERACAO: TStringField;
    qFilialDATAALTERACAO: TDateTimeField;
    pprFaturamentoFilial: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppShape1: TppShape;
    ppLabel3: TppLabel;
    ppImage2: TppImage;
    ppLabel4: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppLabel5: TppLabel;
    ppSystemVariable5: TppSystemVariable;
    ppLabel18: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppDetailBand2: TppDetailBand;
    ppLine10: TppLine;
    ppLine11: TppLine;
    ppDBText4: TppDBText;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppDBText10: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppFooterBand2: TppFooterBand;
    ppLabel19: TppLabel;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppLine12: TppLine;
    ppLabel20: TppLabel;
    ppLine13: TppLine;
    ppLine14: TppLine;
    ppLabel21: TppLabel;
    ppLine15: TppLine;
    ppLabel22: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    ppShape5: TppShape;
    ppLabel26: TppLabel;
    pplbPeriodo2: TppLabel;
    ppLabel28: TppLabel;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppShape6: TppShape;
    ppLine16: TppLine;
    ppLine17: TppLine;
    ppLine18: TppLine;
    ppLabel29: TppLabel;
    ppDBCalc5: TppDBCalc;
    ppDBCalc6: TppDBCalc;
    ppDBCalc7: TppDBCalc;
    ppDBCalc8: TppDBCalc;
    ppParameterList2: TppParameterList;
    ppdbFaturamentoFilial: TppBDEPipeline;
    ppShape7: TppShape;
    ppLabel30: TppLabel;
    ppDBText13: TppDBText;
    qFaturamentoFilial: TQuery;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    FloatField3: TFloatField;
    FloatField4: TFloatField;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField1: TStringField;
    dsFaturamentoFilial: TDataSource;
    qFaturamentoFilialIDCRMFILIAL: TIntegerField;
    qFaturamentoFilialNOMEFILIAL: TStringField;
    qFilial2: TQuery;
    IntegerField3: TIntegerField;
    IntegerField4: TIntegerField;
    StringField2: TStringField;
    FloatField5: TFloatField;
    StringField3: TStringField;
    DateTimeField1: TDateTimeField;
    StringField4: TStringField;
    DateTimeField2: TDateTimeField;
    dsFilial2: TDataSource;
    qFaturamento2IDCRMFILIAL: TIntegerField;
    qFaturamento2NOMEFILIAL: TStringField;
    pprFaturas: TppReport;
    ppHeaderBand3: TppHeaderBand;
    ppShape8: TppShape;
    ppLabel27: TppLabel;
    ppImage3: TppImage;
    ppLabel31: TppLabel;
    ppSystemVariable7: TppSystemVariable;
    ppLabel32: TppLabel;
    ppSystemVariable8: TppSystemVariable;
    ppLabel33: TppLabel;
    ppSystemVariable9: TppSystemVariable;
    ppDetailBand3: TppDetailBand;
    ppDBText16: TppDBText;
    ppDBText18: TppDBText;
    ppDBText19: TppDBText;
    ppFooterBand3: TppFooterBand;
    ppLabel34: TppLabel;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppLine24: TppLine;
    ppLabel38: TppLabel;
    ppLabel40: TppLabel;
    ppShape9: TppShape;
    ppLabel41: TppLabel;
    pplbPeriodo3: TppLabel;
    ppLabel43: TppLabel;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppShape10: TppShape;
    ppLabel44: TppLabel;
    ppDBCalc9: TppDBCalc;
    ppParameterList3: TppParameterList;
    ppdbFaturas: TppDBPipeline;
    ppShape11: TppShape;
    ppLabel45: TppLabel;
    ppDBText17: TppDBText;
    ppLabel36: TppLabel;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppLabel35: TppLabel;
    qFaturamento2DATAFATURAMENTO: TDateTimeField;
    ppLine19: TppLine;
    ppLabel37: TppLabel;
    ppLine20: TppLine;
    ppLabel39: TppLabel;
    ppLine21: TppLine;
    ppShape12: TppShape;
    ppLabel42: TppLabel;
    pplbPeriodo4: TppLabel;
    qAux: TQuery;
    qFaturamentoIDCRMPROJETO: TIntegerField;
    qFaturamentoNOMEPROJETO: TStringField;
    qFaturamento2IDCRMPROJETO: TIntegerField;
    qFaturamento2NOMEPROJETO: TStringField;
    ppLabel46: TppLabel;
    ppDBText20: TppDBText;
    qFaturamentoFilialNOMEPROJETO: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qFaturamentoAfterOpen(DataSet: TDataSet);
    procedure qFaturamento2AfterOpen(DataSet: TDataSet);
    procedure dsFilialDataChange(Sender: TObject; Field: TField);
    procedure ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
    procedure ppGroupHeaderBand2BeforeGenerate(Sender: TObject);
    procedure qFilialAfterOpen(DataSet: TDataSet);
    procedure ppGroupHeaderBand3BeforeGenerate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    SQLFilial, SQLPadrao, SQLPadraoFilial, SQLPadrao2, Periodo, Periodo2 : String;
  end;

var
  dmFaturamento: TdmFaturamento;

implementation

uses uVisaoFaturamento, uMain;

{$R *.dfm}

procedure TdmFaturamento.DataModuleCreate(Sender: TObject);
begin
  Periodo := '';
  Periodo2 := '';

  qFilial2.Close;
  qFilial2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial2.Open;

  SQLFilial := ' SELECT * FROM CRMFILIAL WHERE CODCOLIGADA = :CODCOLIGADA ';

  SQLPadrao := ' SELECT A.CODCOLIGADA, ' +
               '        A.IDCRMCLIENTE CODIGOCLIENTE, ' +
               '        B.NOME NOMECLIENTE, ' +
               '        C.IDCRMPROJETO, ' +
               '        MAX(C.NOME) NOMEPROJETO, ' +
               '        SUM(((A.QTDHORAS * C.VALORHORA) + (A.KMDESLOCAMENTO * C.VALORKM) + (A.VALORPEDAGIO + A.VALORHOTEL + A.VALORESTACIONAMENTO + A.VALORALIMENTACAO + A.OUTRASDESPESAS))) VALORBRUTO, ' +
               '        SUM((A.QTDHORAS * ISNULL(C.VALORHORAREPASSE, 0))) VALORREPASSE, ' +
               '        CAST(ISNULL(SUM(((A.QTDHORAS * C.VALORHORA) + (A.KMDESLOCAMENTO * C.VALORKM) + (A.VALORPEDAGIO + A.VALORHOTEL + A.VALORESTACIONAMENTO + A.VALORALIMENTACAO + A.OUTRASDESPESAS)) - ' +
               '        (A.QTDHORAS * ISNULL(C.VALORHORAREPASSE, 0))), 0) AS FLOAT) VALORLIQUIDO, ' +
               '        CAST(ISNULL(SUM(((A.QTDHORAS * C.VALORHORA) + (A.KMDESLOCAMENTO * C.VALORKM) + (A.VALORPEDAGIO + A.VALORHOTEL + A.VALORESTACIONAMENTO + A.VALORALIMENTACAO + A.OUTRASDESPESAS))), 0) AS FLOAT) VALORLIQUIDO2 ' +
               '   FROM CRMRAT A, ' +
               '        CRMCLIENTE B, ' +
               '        CRMPROJETO C, ' +
               '        CRMCOLABORADOR D ' +
               '  WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
               '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
               '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' +
               '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
               '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
               '    AND A.CODCOLIGADA = :CODCOLIGADA ' +
             //  '    AND C.ISENTOFATURAMENTO <> ''S'' ' +
               '    AND ISNULL(C.FLAGDESCONSIDERACARTEIRA, ''N'') = ''N'' ' +
               '    AND A.STATUS = ''N'' ';

  SQLPadraoFilial := ' SELECT A.CODCOLIGADA, ' +
                     '        A.IDCRMCLIENTE CODIGOCLIENTE, ' +
                     '        B.NOME NOMECLIENTE, ' +
                     '        SUM(((A.QTDHORAS * C.VALORHORA) + (A.KMDESLOCAMENTO * C.VALORKM) + (A.VALORPEDAGIO + A.VALORHOTEL + A.VALORESTACIONAMENTO + A.VALORALIMENTACAO + A.OUTRASDESPESAS))) VALORBRUTO, ' +
                     '        SUM((A.QTDHORAS * ISNULL(C.VALORHORAREPASSE, 0))) VALORREPASSE, ' +
                     '        CAST(ISNULL(SUM(((A.QTDHORAS * C.VALORHORA) + (A.KMDESLOCAMENTO * C.VALORKM) + (A.VALORPEDAGIO + A.VALORHOTEL + A.VALORESTACIONAMENTO + A.VALORALIMENTACAO + A.OUTRASDESPESAS)) - ' +
                     '        (A.QTDHORAS * ISNULL(C.VALORHORAREPASSE, 0))), 0) AS FLOAT) VALORLIQUIDO, ' +
                     '        CAST(ISNULL(SUM(((A.QTDHORAS * C.VALORHORA) + (A.KMDESLOCAMENTO * C.VALORKM) + (A.VALORPEDAGIO + A.VALORHOTEL + A.VALORESTACIONAMENTO + A.VALORALIMENTACAO + A.OUTRASDESPESAS))), 0) AS FLOAT) VALORLIQUIDO2, ' +
                     '        E.IDCRMFILIAL, ' +
                     '        MAX(E.NOME) NOMEFILIAL, ' +
                     '        C.NOME NOMEPROJETO ' +
                     '   FROM CRMRAT A, ' +
                     '        CRMCLIENTE B, ' +
                     '        CRMPROJETO C, ' +
                     '        CRMCOLABORADOR D, ' +
                     '        CRMFILIAL E ' +
                     '  WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                     '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                     '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                     '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' +
                     '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
                     '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
                     '    AND D.CODCOLIGADA = E.CODCOLIGADA ' +
                     '    AND D.IDCRMFILIAL = E.IDCRMFILIAL ' +
                     '    AND A.CODCOLIGADA = :CODCOLIGADA ' +
//                     '    AND C.ISENTOFATURAMENTO <> ''S'' ' +
                     '    AND ISNULL(C.FLAGDESCONSIDERACARTEIRA, ''N'') = ''N'' ' +
                     '    AND A.STATUS = ''N'' ';

  SQLPadrao2 := ' SELECT A.CODCOLIGADA, ' +
                '        E.IDCRMFILIAL, ' +
                '        E.NOME NOMEFILIAL, ' +
                '        A.IDCRMCLIENTE CODIGOCLIENTE, ' +
                '        B.NOME NOMECLIENTE, ' +
                '        A.IDCRMFATURA CODIGOFATURA, ' +
                '        A.DATAVENCIMENTO, ' +
                '        C.DATAFATURAMENTO, ' +
                '        F.IDCRMPROJETO, ' +
                '        MAX(F.NOME) NOMEPROJETO, ' +
                '        MAX(A.VALORTOTAL) VALORTOTAL, ' +
                '        MAX(A.VALORDESCONTO) VALORDESCONTO, ' +
                '        MAX(A.VALORLIQUIDO) VALORLIQUIDO ' +
                '   FROM CRMFATURA A, ' +
                '        CRMCLIENTE B, ' +
                '        CRMRAT C, ' +
                '        CRMCOLABORADOR D, ' +
                '        CRMFILIAL E, ' +
                '        CRMPROJETO F ' +
                '  WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                '    AND A.IDCRMRAT = C.IDCRMRAT ' +
                '    AND C.CODCOLIGADA = D.CODCOLIGADA ' +
                '    AND C.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
                '    AND D.CODCOLIGADA = E.CODCOLIGADA ' +
                '    AND D.IDCRMFILIAL = E.IDCRMFILIAL ' +
                '    AND A.CODCOLIGADA = :CODCOLIGADA ' +
//                '    AND F.ISENTOFATURAMENTO <> ''S'' ' +
                '    AND C.CODCOLIGADA = F.CODCOLIGADA ' +
                '    AND C.IDCRMPROJETO = F.IDCRMPROJETO ' +
                '    AND ISNULL(F.FLAGDESCONSIDERACARTEIRA, ''N'') = ''N'' ';
end;

procedure TdmFaturamento.qFaturamentoAfterOpen(DataSet: TDataSet);
begin
  if fVisaoFaturamento <> Nil then
  begin
    fVisaoFaturamento.lbTotalItem.Caption := IntToStr(qFaturamento.RecordCount) + ' Item(ns) listado(s)';

    fVisaoFaturamento.ContabilizaValores;
  end;
end;

procedure TdmFaturamento.qFaturamento2AfterOpen(DataSet: TDataSet);
begin
  if fVisaoFaturamento <> Nil then
  begin
    fVisaoFaturamento.lbTotalItem2.Caption := IntToStr(qFaturamento2.RecordCount) + ' Item(ns) listado(s)';

    fVisaoFaturamento.ContabilizaValores2;
  end;
end;

procedure TdmFaturamento.dsFilialDataChange(Sender: TObject;
  Field: TField);
begin
  if fVisaoFaturamento <> Nil then
    fVisaoFaturamento.btPesquisarClick(Nil);
end;

procedure TdmFaturamento.ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
begin
  pplbPeriodo.Caption := Periodo;
end;

procedure TdmFaturamento.ppGroupHeaderBand2BeforeGenerate(Sender: TObject);
begin
  pplbPeriodo2.Caption := Periodo;
end;

procedure TdmFaturamento.qFilialAfterOpen(DataSet: TDataSet);
begin
  if fVisaoFaturamento <> Nil then
  begin
    fVisaoFaturamento.lbTotalFilial.Caption := IntToStr(qFilial.RecordCount) + ' Filial(is) listada(s)';
    fVisaoFaturamento.lbTotalFilial2.Caption := IntToStr(qFilial.RecordCount) + ' Filial(is) listada(s)';
  end;
end;

procedure TdmFaturamento.ppGroupHeaderBand3BeforeGenerate(Sender: TObject);
begin
  pplbPeriodo3.Caption := Periodo2;
  pplbPeriodo4.Caption := Periodo;
end;

end.
