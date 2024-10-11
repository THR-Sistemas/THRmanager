unit udmRelatorioRepasse;

interface

uses
  SysUtils, Classes, DB, DBTables, ppDB, ppDBPipe, ppDBBDE, ppParameter,
  ppBands, ppBarCod, ppClass, ppCtrls, ppMemo, ppStrtch, Graphics,
  ppPrnabl, ppCache, ppComm, ppRelatv, ppProd, ppReport, ppVar, ppModule,
  raCodMod;

type
  TdmRelatorioRepasse = class(TDataModule)
    pprRepasse: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape6: TppShape;
    ppLabel1: TppLabel;
    ppImage1: TppImage;
    ppDetailBand1: TppDetailBand;
    ppLine8: TppLine;
    ppFooterBand1: TppFooterBand;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppShape1: TppShape;
    ppLabel3: TppLabel;
    ppLine6: TppLine;
    ppLabel6: TppLabel;
    ppLine10: TppLine;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLine7: TppLine;
    ppLine12: TppLine;
    ppParameterList1: TppParameterList;
    dsRelRepasse: TDataSource;
    qRelRepasse: TQuery;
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
    qRepasse: TQuery;
    dsRepasse: TDataSource;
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
    ppLabel18: TppLabel;
    ppDBText12: TppDBText;
    ppShape2: TppShape;
    ppLabel20: TppLabel;
    pplbPeriodo: TppLabel;
    ppShape3: TppShape;
    ppLabel21: TppLabel;
    qRepasseDATA: TDateTimeField;
    qRepasseIDCRMRAT: TIntegerField;
    qRepasseIDCRMCOLABORADOR: TIntegerField;
    qRepasseNOMECOLABORADOR: TStringField;
    qRepasseIDCRMCLIENTE: TIntegerField;
    qRepasseNOMECLIENTE: TStringField;
    qRepasseHORAINICIO: TDateTimeField;
    qRepasseINTERVALO: TDateTimeField;
    qRepasseHORAFIM: TDateTimeField;
    qRepasseQTDHORAS: TFloatField;
    qRepasseHORAS: TDateTimeField;
    ppDBText6: TppDBText;
    ppLabel8: TppLabel;
    ppDBText7: TppDBText;
    ppLabel11: TppLabel;
    ppLine2: TppLine;
    ppLine3: TppLine;
    ppLine4: TppLine;
    ppShape4: TppShape;
    ppLabel12: TppLabel;
    pplbQtdTotalHoras: TppLabel;
    qRelRepasseDATA: TDateTimeField;
    qRelRepasseIDCRMRAT: TIntegerField;
    qRelRepasseIDCRMCOLABORADOR: TIntegerField;
    qRelRepasseNOMECOLABORADOR: TStringField;
    qRelRepasseIDCRMCLIENTE: TIntegerField;
    qRelRepasseNOMECLIENTE: TStringField;
    qRelRepasseHORAINICIO: TDateTimeField;
    qRelRepasseINTERVALO: TDateTimeField;
    qRelRepasseHORAFIM: TDateTimeField;
    qRelRepasseQTDHORAS: TFloatField;
    qRelRepasseHORAS: TDateTimeField;
    qAux: TQuery;
    dsLote: TDataSource;
    qLote: TQuery;
    dsRelRepasseSintetico: TDataSource;
    qRelRepasseSintetico: TQuery;
    pprRepasseSintetico: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppShape5: TppShape;
    ppLabel13: TppLabel;
    ppImage2: TppImage;
    ppLabel16: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppLabel17: TppLabel;
    ppSystemVariable5: TppSystemVariable;
    ppLabel19: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppDetailBand2: TppDetailBand;
    ppLine5: TppLine;
    ppLine9: TppLine;
    ppDBText8: TppDBText;
    ppDBText10: TppDBText;
    ppFooterBand2: TppFooterBand;
    ppLabel22: TppLabel;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppLine11: TppLine;
    ppLabel23: TppLabel;
    ppLine13: TppLine;
    ppLine14: TppLine;
    ppLabel24: TppLabel;
    ppLine15: TppLine;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppLine16: TppLine;
    ppLine17: TppLine;
    ppLine18: TppLine;
    ppShape8: TppShape;
    ppLabel28: TppLabel;
    ppParameterList2: TppParameterList;
    ppbdRepasseSintetico: TppBDEPipeline;
    qRelRepasseSinteticoIDCRMCOLABORADOR: TIntegerField;
    qRelRepasseSinteticoCODCOLIGADA: TIntegerField;
    qRelRepasseSinteticoFUNCAO: TStringField;
    qRelRepasseSinteticoNOMECOLABORADOR: TStringField;
    qRelRepasseSinteticoQTDHORAS: TFloatField;
    pplbValorTotalRepasse2: TppLabel;
    ppLabel29: TppLabel;
    pplbQtdHoras: TppLabel;
    qColaboradorNOMEFILIAL: TStringField;
    ppShape9: TppShape;
    ppLabel30: TppLabel;
    ppDBText9: TppDBText;
    qRelRepasseIDCRMFILIAL: TIntegerField;
    qRelRepasseNOMEFILIAL: TStringField;
    qRelRepasseSinteticoNOMEFILIAL: TStringField;
    qRelRepasseSinteticoIDCRMFILIAL: TIntegerField;
    ppSummaryBand1: TppSummaryBand;
    ppShape7: TppShape;
    ppLabel27: TppLabel;
    pplbPeriodo2: TppLabel;
    ppShape10: TppShape;
    ppLabel31: TppLabel;
    ppDBText11: TppDBText;
    ppShape11: TppShape;
    ppLabel32: TppLabel;
    pplbValorTotalRepasse: TppLabel;
    qRepasseVALORREPASSE: TFloatField;
    qLoteIDCRMLOTEREPASSE: TIntegerField;
    qLoteDESCRICAO: TStringField;
    ppDBText13: TppDBText;
    ppLabel33: TppLabel;
    qRelRepasseVALORREPASSE: TFloatField;
    qRelRepasseSinteticoVALORREPASSE: TFloatField;
    ppDBText14: TppDBText;
    qRepasseNOMEPROJETO: TStringField;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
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
    qRepasseNOMECOLABORADORRAT: TStringField;
    qRepasseIDCRMFILIAL: TIntegerField;
    qRepasseNOMEFILIAL: TStringField;
    qRepasseNOMECOLABORADORRESPONSAVEL: TStringField;
    qRepasseVALORHORA: TFloatField;
    qRepasseVALORHORAREPASSE: TFloatField;
    qRepasseIDCRMCOLABORADOR_1: TIntegerField;
    ppLabel34: TppLabel;
    ppDBText15: TppDBText;
    ppDBText16: TppDBText;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppDBText17: TppDBText;
    qRelRepasseNOMECOLABORADORRESPONSAVEL: TStringField;
    qRelRepasseVALORHORA: TFloatField;
    qRelRepasseVALORHORAREPASSE: TFloatField;
    qRelRepasseIDCRMCOLABORADOR_1: TIntegerField;
    ppdbRepasse: TppBDEPipeline;
    qRelRepasseNOMECOLABORADORRAT: TStringField;
    qRepasseFLAGDESCONSIDERAREPASSE: TStringField;
    qRelRepasseNOMEPROJETO: TStringField;
    ppLabel37: TppLabel;
    ppShape12: TppShape;
    ppLabel38: TppLabel;
    ppDBCalc3: TppDBCalc;
    qRelRepasseVALORHORAS: TFloatField;
    ppDBText18: TppDBText;
    procedure qColaboradorAfterOpen(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qRepasseAfterOpen(DataSet: TDataSet);
    procedure dsColaboradorDataChange(Sender: TObject; Field: TField);
    procedure ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
    procedure ppDetailBand1BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand1BeforeGenerate(Sender: TObject);
    procedure ppDetailBand2BeforeGenerate(Sender: TObject);
    procedure ppHeaderBand2BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand2BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand2AfterGenerate(Sender: TObject);
    procedure ppSummaryBand1AfterGenerate(Sender: TObject);
    procedure ppSummaryBand1BeforeGenerate(Sender: TObject);
    procedure dsRepasseDataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
//    QtdHoras : Real;
    ValorRepasseSintetico, ValorRepasseSinteticoTotal : Real;
  public
    { Public declarations }
    sqlPadrao, sqlPadraoColaborador, sqlRelatorioSintetico, Periodo : String;
    IdLote : Integer;
    GerandoLote, LiberandoLote : Boolean;
  end;

var
  dmRelatorioRepasse: TdmRelatorioRepasse;

implementation

uses uRelatorioRepasse, uMain, uFuncCustom;

{$R *.dfm}

procedure TdmRelatorioRepasse.qColaboradorAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioRepasse <> Nil then
    fRelatorioRepasse.lbTotalColaborador.Caption := IntToStr(qColaborador.RecordCount) + ' Colaboradore(s) listado(s)';
end;

procedure TdmRelatorioRepasse.DataModuleCreate(Sender: TObject);
begin
  IdLote := 0;

  GerandoLote := False;
  LiberandoLote := False;

  sqlPadrao := ' SELECT A.DATA, ' +
               '        A.IDCRMRAT, ' +
               '        C.NOME NOMEPROJETO, ' +
               '        C.IDCRMCOLABORADORREPASSE IDCRMCOLABORADOR, ' +
               '        (SELECT MAX(NOME) FROM CRMCOLABORADOR WHERE CODCOLIGADA = :CODCOLIGADA AND IDCRMCOLABORADOR = C.IDCRMCOLABORADORREPASSE) NOMECOLABORADOR, ' +
               '        (SELECT MAX(NOME) FROM CRMCOLABORADOR WHERE CODCOLIGADA = :CODCOLIGADA AND IDCRMCOLABORADOR = C.IDCRMCOLABORADOR) NOMECOLABORADORRESPONSAVEL, ' +
               '        C.VALORHORA, ' +
               '        CAST(((A.HORAFIM - A.HORAINICIO) - A.INTERVALO) AS DATETIME) HORAS, ' +
               '        CASE D.FLAGREPASSE ' +
               '          WHEN ''S'' THEN 0 ' +
               '          ELSE C.VALORHORAREPASSE ' +
               '        END AS VALORHORAREPASSE, ' +
               '        C.IDCRMCOLABORADOR, ' +
               '        D.NOME NOMECOLABORADORRAT, ' +
               '        D.IDCRMFILIAL, ' +
               '        E.NOME NOMEFILIAL, ' +
               '        A.IDCRMCLIENTE, ' +
               '        B.NOME NOMECLIENTE, ' +
               '        A.HORAINICIO, ' +
               '        A.INTERVALO, ' +
               '        A.HORAFIM, ' +
               '        A.QTDHORAS, ' +
               '        (C.VALORHORA * A.QTDHORAS) VALORHORAS, ' +
               '        A.FLAGDESCONSIDERAREPASSE, ' +
               '        CAST(((A.HORAFIM - A.HORAINICIO) - A.INTERVALO) AS DATETIME) HORAS, ' +
               '        CASE D.FLAGREPASSE ' +
               '          WHEN ''S'' THEN 0 ' +
               '          ELSE (C.VALORHORAREPASSE * A.QTDHORAS) ' +
               '        END AS VALORREPASSE ' +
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
//               '    AND ((A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR) OR (D.IDCRMCOLABORADOR = C.IDCRMCOLABORADORREPASSE)) ' +
               '    AND D.IDCRMFILIAL = E.IDCRMFILIAL ' +
               '    AND D.CODCOLIGADA = E.CODCOLIGADA ' +
               '    AND ISNULL(C.VALORHORAREPASSE, 0) > 0 ' +
               '    AND ISNULL(C.ISENTOFATURAMENTO, ''N'') <> ''S'' ';
//               '    AND (SELECT IDCRMFILIAL FROM CRMCOLABORADOR WHERE IDCRMCOLABORADOR = C.IDCRMCOLABORADORREPASSE) <> D.IDCRMFILIAL ';

  sqlPadraoColaborador := ' SELECT B.IDCRMCOLABORADOR, ' +
                          '        MAX(B.NOME) NOMECOLABORADOR, ' +
                          '        MAX(C.NOME) NOMEFILIAL ' +
                          '   FROM CRMRAT A, ' +
                          '        CRMCOLABORADOR B, ' +
                          '        CRMFILIAL C, ' +
                          '        CRMPROJETO D ' +
                          '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                          '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                          '    AND B.IDCRMFILIAL = C.IDCRMFILIAL ' +
                          '    AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                          '    AND ((A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR) OR (B.IDCRMCOLABORADOR = D.IDCRMCOLABORADORREPASSE)) ' +
                          '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
                          '    AND A.IDCRMPROJETO = D.IDCRMPROJETO ';


  sqlRelatorioSintetico := ' SELECT C.IDCRMCOLABORADORREPASSE IDCRMCOLABORADOR, ' +
                           '        A.CODCOLIGADA, ' +
                           '        MAX(F.NOME) NOMEFILIAL, ' +
                           '        MAX(F.IDCRMFILIAL) IDCRMFILIAL, ' +
                           '        MAX(E.DESCRICAO) FUNCAO, ' +
                           '        (SELECT MAX(NOME) FROM CRMCOLABORADOR WHERE CODCOLIGADA = 1 AND IDCRMCOLABORADOR = C.IDCRMCOLABORADORREPASSE) NOMECOLABORADOR, ' +
                           '        SUM(A.QTDHORAS) QTDHORAS, ' +
                           '        SUM(A.QTDHORAS * ISNULL(C.VALORHORAREPASSE, 0)) VALORREPASSE ' +
                           '   FROM CRMRAT A, ' + 
                           '        CRMCLIENTE B, ' + 
                           '        CRMPROJETO C, ' + 
                           '        CRMCOLABORADOR D, ' +
                           '        CRMFUNCAO E, ' +
                           '        CRMFILIAL F  ' +
                           '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                           '    AND A.CODCOLIGADA = B.CODCOLIGADA ' + 
                           '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' + 
                           '    AND A.CODCOLIGADA = C.CODCOLIGADA ' + 
                           '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' + 
                           '    AND A.CODCOLIGADA = D.CODCOLIGADA ' + 
                           '    AND ((A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR) OR (D.IDCRMCOLABORADOR = C.IDCRMCOLABORADORREPASSE)) ' + 
                           '    AND D.CODCOLIGADA = E.CODCOLIGADA ' +
                           '    AND D.IDCRMFUNCAO = E.IDCRMFUNCAO ' +
                           '    AND A.IDCRMLOTEREPASSE IS NULL ' +
                           '    AND D.IDCRMFILIAL = F.IDCRMFILIAL ' +
                           '    AND D.CODCOLIGADA = F.CODCOLIGADA ' +
                           '    AND ISNULL(A.FLAGDESCONSIDERAREPASSE, ''N'') = ''N'' ' +
                           '    AND C.IDCRMCOLABORADORREPASSE IS NOT NULL ' +
                           '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                           '    AND (SELECT IDCRMFILIAL FROM CRMCOLABORADOR WHERE IDCRMCOLABORADOR = C.IDCRMCOLABORADORREPASSE) <> D.IDCRMFILIAL ';

//                           ' GROUP BY A.CODCOLIGADA, C.IDCRMCOLABORADORREPASSE
//                           ' ORDER BY 4 ';

  qColaborador2.Close;
  qColaborador2.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qColaborador2.Open;

  qLote.Close;
  qLote.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qLote.ParamByName('LIBERADO').AsString := 'N';
  qLote.Open;

  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;
end;

procedure TdmRelatorioRepasse.qRepasseAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioRepasse <> Nil then
    fRelatorioRepasse.lbTotalItem.Caption := IntToStr(qRepasse.RecordCount) + ' Item(ns) listado(s)';
end;

procedure TdmRelatorioRepasse.dsColaboradorDataChange(Sender: TObject;
  Field: TField);
begin
  if not qColaborador.ControlsDisabled then
  begin
    if not qColaborador.IsEmpty then
    begin
      qRepasse.Filtered := False;
      qRepasse.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
      qRepasse.Filtered := True;
    end;

    if fRelatorioRepasse <> Nil then
      fRelatorioRepasse.ContabilizaRepasse;

    if (fRelatorioRepasse <> Nil) and (qRepasse.state <> dsInactive) then
      fRelatorioRepasse.lbTotalItem.Caption := IntToStr(qRepasse.RecordCount) + ' Item(ns) listado(s)'
    else
      fRelatorioRepasse.lbTotalItem.Caption := '0 Item(ns) listado(s)';
  end;
end;

procedure TdmRelatorioRepasse.ppGroupHeaderBand1BeforeGenerate(
  Sender: TObject);
begin
  pplbPeriodo.Caption := Periodo;
end;

procedure TdmRelatorioRepasse.ppDetailBand1BeforeGenerate(
  Sender: TObject);
var Aux : Real;
begin
  if GerandoLote then
    try
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('UPDATE CRMRAT SET IDCRMLOTEREPASSE = ' + IntToStr(IdLote) + ' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMRAT = ' + qRelRepasseIDCRMRAT.AsString);
      qAux.ExecSQL;
    except
    end;

(*  Aux := 0;

  FormataHorario(qRelRepasseHORAINICIO.Value, qRelRepasseINTERVALO.Value, qRelRepasseHORAFIM.Value, Aux);

  QtdHoras := QtdHoras +  Aux;

  ValorRepasseTotal := ValorRepasseTotal + qRelRepasseVALORREPASSE.Value;*)
end;

procedure TdmRelatorioRepasse.ppGroupFooterBand1BeforeGenerate(
  Sender: TObject);
begin
  pplbQtdTotalHoras.Caption := FormataHora(ppDBCalc2.Value);
//  pplbValorRepasse.Caption := FormatFloat('###,###,##0.00', ValorRepasseTotal);

//  ValorRepasseTotal := 0;
//  QtdHoras := 0;
end;

procedure TdmRelatorioRepasse.ppDetailBand2BeforeGenerate(Sender: TObject);
begin
  pplbQtdHoras.Caption := FormataHora(qRelRepasseSinteticoQTDHORAS.Value);

  ValorRepasseSintetico := ValorRepasseSintetico + qRelRepasseSinteticoVALORREPASSE.Value;
  ValorRepasseSinteticoTotal := ValorRepasseSinteticoTotal + qRelRepasseSinteticoVALORREPASSE.Value;
end;

procedure TdmRelatorioRepasse.ppHeaderBand2BeforeGenerate(Sender: TObject);
begin
  pplbPeriodo2.Caption := Periodo;
end;

procedure TdmRelatorioRepasse.ppGroupFooterBand2BeforeGenerate(
  Sender: TObject);
begin
  pplbValorTotalRepasse2.Caption := FormatFloat('###,###,##0.00', ValorRepasseSintetico);
end;

procedure TdmRelatorioRepasse.ppGroupFooterBand2AfterGenerate(
  Sender: TObject);
begin
  ValorRepasseSintetico := 0;
end;

procedure TdmRelatorioRepasse.ppSummaryBand1AfterGenerate(Sender: TObject);
begin
  ValorRepasseSinteticoTotal := 0;
end;

procedure TdmRelatorioRepasse.ppSummaryBand1BeforeGenerate(
  Sender: TObject);
begin
  pplbValorTotalRepasse.Caption := FormatFloat('###,###,##0.00', ValorRepasseSinteticoTotal);
end;

procedure TdmRelatorioRepasse.dsRepasseDataChange(Sender: TObject;
  Field: TField);
begin
  if fRelatorioRepasse <> Nil then
  begin
    fRelatorioRepasse.MenuItem3.Enabled := qRepasseFLAGDESCONSIDERAREPASSE.AsString <> 'S';
    fRelatorioRepasse.MenuItem4.Enabled := qRepasseFLAGDESCONSIDERAREPASSE.AsString = 'S';
  end;
end;

end.
