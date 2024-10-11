unit udmDRE;

interface

uses
  SysUtils, Classes, Messages, Forms, DB, DBTables, DBClient, ppDB, ppDBPipe, ppDBBDE,
  ppParameter, ppCtrls, ppBands, ppClass, ppVar, Graphics, ppPrnabl,
  ppCache, ppComm, ppRelatv, ppProd, ppReport;

type
  TdmDRE = class(TDataModule)
    qFilial: TQuery;
    qFilialIDCRMFILIAL: TIntegerField;
    qFilialCODCOLIGADA: TIntegerField;
    qFilialNOME: TStringField;
    qFilialREPASSEIMPOSTO: TFloatField;
    qFilialUSUARIOCRIACAO: TStringField;
    qFilialDATACRIACAO: TDateTimeField;
    qFilialUSUARIOALTERACAO: TStringField;
    qFilialDATAALTERACAO: TDateTimeField;
    dsFilial: TDataSource;
    qFilial2: TQuery;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField1: TStringField;
    FloatField1: TFloatField;
    StringField2: TStringField;
    DateTimeField1: TDateTimeField;
    StringField3: TStringField;
    DateTimeField2: TDateTimeField;
    dsFilial2: TDataSource;
    dsDRE: TDataSource;
    cdsDRE: TClientDataSet;
    qAux: TQuery;
    qAux2: TQuery;
    pprDRE: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape4: TppShape;
    ppLabel1: TppLabel;
    ppImage1: TppImage;
    ppLabel9: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLabel10: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLabel14: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    ppDetailBand1: TppDetailBand;
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppDBText2: TppDBText;
    ppDBText4: TppDBText;
    ppDBText12: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppLabel15: TppLabel;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppLine4: TppLine;
    ppLabel6: TppLabel;
    ppLine5: TppLine;
    ppLine6: TppLine;
    ppLine1: TppLine;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel18: TppLabel;
    ppShape2: TppShape;
    ppLabel19: TppLabel;
    pplbPeriodo: TppLabel;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppLabel21: TppLabel;
    ppDBCalc8: TppDBCalc;
    ppParameterList1: TppParameterList;
    ppbdDRE: TppBDEPipeline;
    ppShape1: TppShape;
    dsRelDRE: TDataSource;
    cdsRelDRE: TClientDataSet;
    ppLabel2: TppLabel;
    ppDBText1: TppDBText;
    ppDBText3: TppDBText;
    ppLabel3: TppLabel;
    ppLabel7: TppLabel;
    ppDBText5: TppDBText;
    ppLabel8: TppLabel;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppDBText6: TppDBText;
    ppDBText7: TppDBText;
    ppDBText8: TppDBText;
    ppLabel13: TppLabel;
    ppDBText9: TppDBText;
    ppLabel16: TppLabel;
    ppDBText10: TppDBText;
    ppLabel17: TppLabel;
    ppDBText11: TppDBText;
    ppShape3: TppShape;
    ppLabel20: TppLabel;
    pplbNomeFilial: TppLabel;
    ppLabel22: TppLabel;
    ppDBText13: TppDBText;
    procedure dsFilialDataChange(Sender: TObject; Field: TField);
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsDREAfterOpen(DataSet: TDataSet);
    procedure qFilialAfterOpen(DataSet: TDataSet);
    procedure ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand1BeforeGenerate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlFilial, sqlPadrao, Periodo : String;
  end;

var
  dmDRE: TdmDRE;

implementation

uses uMain, uVisaoDRE;

{$R *.dfm}

procedure TdmDRE.dsFilialDataChange(Sender: TObject; Field: TField);
begin
  if fVisaoDRE <> Nil then
    fVisaoDRE.CarregaDRE;
end;

procedure TdmDRE.DataModuleCreate(Sender: TObject);
begin
  Periodo := '';
  
  sqlFilial := ' SELECT * FROM CRMFILIAL WHERE CODCOLIGADA = :CODCOLIGADA ';

  sqlPadrao := ' SELECT A.CODCOLIGADA, ' +
               '        B.IDCRMFILIAL, ' +
               '        A.DATA, ' +
               '        B.IDCRMCOLABORADOR, ' +
               '        MAX(B.TIPOPESSOA) TIPOPESSOA, ' +
               '        B.NOME NOMECOLABORADOR, ' +
               '        MAX(ISNULL(B.SALARIOFIXO, 0)) SALARIOFIXO, ' +
               '        MAX(ISNULL(B.SALARIOFIXO, 0) / 12) DECIMOTERCEIROSALARIO, ' +
               '        MAX(((ISNULL(B.SALARIOFIXO, 0) / 3) / 12) + (ISNULL(B.SALARIOFIXO, 0) / 12)) FERIAS, ' +
               '        C.IDCRMCLIENTE, ' +
               '        C.NOME NOMECLIENTE, ' +
               '        C.REPASSAIMPOSTO, ' +
               '        D.IDCRMPROJETO, ' +
               '        D.NOME NOMEPROJETO, ' +
               '        D.FLAGNF, ' +
               '        SUM(ISNULL(A.QTDHORAS, 0)) QTDHORAS, ' +
               '        SUM(ISNULL(A.QTDHORAS, 0) * ISNULL(D.VALORHORA, 0)) VALORHORAS, ' +
               '        SUM(ISNULL(A.VALORIMPOSTO, 0)) VALORIMPOSTO, ' +
               '        SUM((ISNULL(A.VALORALIMENTACAO, 0) + ISNULL(A.VALORESTACIONAMENTO, 0) + ISNULL(A.VALORHOTEL, 0) + ISNULL(A.VALORPEDAGIO, 0) + ' + 'ISNULL(A.OUTRASDESPESAS, 0) + ISNULL(A.VALORHOTEL, 0)) + (ISNULL(A.KMDESLOCAMENTO, 0) * ISNULL(B.VALORREPASSEKM, 0))) VALORDESPESAS ' +
               '   FROM CRMRAT A, ' +
               '        CRMCOLABORADOR B, ' +
               '        CRMCLIENTE C, ' +
               '        CRMPROJETO D ' +
               '  WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ' +
               '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
               '    AND A.IDCRMCLIENTE = C.IDCRMCLIENTE ' +
               '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
               '    AND A.IDCRMPROJETO = D.IDCRMPROJETO ' +
               '    AND B.PARTICIPAGRAFICO = ''S'' ' +
               '    AND ISNULL(A.RATFATURA, ''S'') = ''S'' ' +
//               '    AND ISNULL(C.ISENTOFATURAMENTO, ''N'') = ''N'' ' +
               '    AND B.ATIVO = ''S'' ';
               
  qFilial2.Close;
  qFilial2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial2.Open;
end;

procedure TdmDRE.cdsDREAfterOpen(DataSet: TDataSet);
begin
  (DataSet.FieldByName('QTDHORAS') as TNumericField).DisplayFormat := '###,##0.0';
  (DataSet.FieldByName('SALARIOFIXO') as TNumericField).DisplayFormat := '###,###,##0.00';
  (DataSet.FieldByName('COMISSAO') as TNumericField).DisplayFormat := '###,###,##0.00';
  (DataSet.FieldByName('DECIMOTERCEIROSALARIO') as TNumericField).DisplayFormat := '###,###,##0.00';
  (DataSet.FieldByName('FERIAS') as TNumericField).DisplayFormat := '###,###,##0.00';
  (DataSet.FieldByName('VALORHORAS') as TNumericField).DisplayFormat := '###,###,##0.00';
  (DataSet.FieldByName('VALORIMPOSTO') as TNumericField).DisplayFormat := '###,###,##0.00';
  (DataSet.FieldByName('VALORDESPESAS') as TNumericField).DisplayFormat := '###,###,##0.00';
  (DataSet.FieldByName('CUSTOADM') as TNumericField).DisplayFormat := '###,###,##0.00';
  (DataSet.FieldByName('LUCROLIQUIDO') as TNumericField).DisplayFormat := '###,###,##0.00';
  (DataSet.FieldByName('CUSTOHORA') as TNumericField).DisplayFormat := '###,###,##0.00';
  (DataSet.FieldByName('VALORMEDIOHORA') as TNumericField).DisplayFormat := '###,###,##0.00';
end;

procedure TdmDRE.qFilialAfterOpen(DataSet: TDataSet);
begin
  if fVisaoDRE <> Nil then
    fVisaoDRE.lbTotalFilial.Caption := IntToStr(qFilial.RecordCount) + ' Filial(is) listada(s)';
end;

procedure TdmDRE.ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
begin
  pplbPeriodo.Caption := Periodo;

  pplbNomeFilial.Caption := qFilialIDCRMFILIAL.AsString + ' - ' + qFilialNOME.AsString;
end;

procedure TdmDRE.ppGroupFooterBand1BeforeGenerate(Sender: TObject);
begin
  ppDBCalc8.Value := ppDBCalc8.Value - fVisaoDRE.TotalDesconto;
end;

end.
