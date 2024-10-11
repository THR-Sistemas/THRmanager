unit udmRelatorioComissao;

interface

uses
  SysUtils, Classes, DB, DBTables, ppDB, ppDBPipe, ppDBBDE, ppParameter,
  ppBands, ppBarCod, ppClass, ppCtrls, ppMemo, ppStrtch, Graphics,
  ppPrnabl, ppCache, ppComm, ppRelatv, ppProd, ppReport, ppVar;

type
  TdmRelatorioComissao = class(TDataModule)
    pprComissao: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape6: TppShape;
    ppLabel1: TppLabel;
    ppImage1: TppImage;
    ppDetailBand1: TppDetailBand;
    ppFooterBand1: TppFooterBand;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppShape1: TppShape;
    ppLabel3: TppLabel;
    ppLine6: TppLine;
    pplbRatColaborador: TppLabel;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppParameterList1: TppParameterList;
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
    qComissao: TQuery;
    dsComissao: TDataSource;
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
    ppLabel21: TppLabel;
    qComissaoDATA: TDateTimeField;
    qComissaoIDCRMRAT: TIntegerField;
    qComissaoIDCRMCOLABORADOR: TIntegerField;
    qComissaoNOMECOLABORADOR: TStringField;
    qComissaoIDCRMCLIENTE: TIntegerField;
    qComissaoNOMECLIENTE: TStringField;
    qComissaoHORAINICIO: TDateTimeField;
    qComissaoINTERVALO: TDateTimeField;
    qComissaoHORAFIM: TDateTimeField;
    qComissaoQTDHORAS: TFloatField;
    qComissaoHORAS: TDateTimeField;
    qTabelaComissao: TQuery;
    dsTabelaComissao: TDataSource;
    qTabelaComissaoIDCRMTABELA: TIntegerField;
    qTabelaComissaoDESCRICAO: TStringField;
    qTabelaComissaoFAIXAINICIAL: TFloatField;
    qTabelaComissaoFAIXAFINAL: TFloatField;
    qTabelaComissaoVALORCOMISSAO: TFloatField;
    ppDBText6: TppDBText;
    ppLabel8: TppLabel;
    ppDBText7: TppDBText;
    ppLabel11: TppLabel;
    pplbQtdTotalHorasColaborador: TppLabel;
    qAux: TQuery;
    dsLote: TDataSource;
    qLote: TQuery;
    qLoteIDCRMLOTECOMISSAO: TIntegerField;
    qLoteDESCRICAO: TStringField;
    dsRelComissaoSintetico: TDataSource;
    qRelComissaoSintetico: TQuery;
    pprComissaoSintetico: TppReport;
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
    ppbdComissaoSintetico: TppBDEPipeline;
    pplbValorComissao2: TppLabel;
    pplbValorTotalComissao2: TppLabel;
    ppLabel29: TppLabel;
    pplbQtdHoras: TppLabel;
    qColaboradorNOMEFILIAL: TStringField;
    ppShape9: TppShape;
    ppLabel30: TppLabel;
    ppDBText9: TppDBText;
    ppSummaryBand1: TppSummaryBand;
    ppShape7: TppShape;
    ppLabel27: TppLabel;
    pplbPeriodo2: TppLabel;
    ppShape10: TppShape;
    ppLabel31: TppLabel;
    ppDBText11: TppDBText;
    ppShape11: TppShape;
    ppLabel32: TppLabel;
    pplbValorTotalComissao: TppLabel;
    qTabelaComissaoIDCRMTABELAFAIXA: TIntegerField;
    qComissaoRATFATURA: TStringField;
    ppimgDesconsidera: TppImage;
    ppLabel33: TppLabel;
    ppDBText13: TppDBText;
    qComissaoHORARIOTRANSLADO: TDateTimeField;
    qTabelaComissaoFREELANCER: TStringField;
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
    ppShape12: TppShape;
    ppLabel34: TppLabel;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppLabel35: TppLabel;
    qComissaoAgregado: TQuery;
    dsComissaoAgregado: TDataSource;
    qComissaoAgregadoDATA: TDateTimeField;
    qComissaoAgregadoIDCRMRAT: TIntegerField;
    qComissaoAgregadoIDCRMCOLABORADOR: TIntegerField;
    qComissaoAgregadoNOMECOLABORADOR: TStringField;
    qComissaoAgregadoIDCRMCLIENTE: TIntegerField;
    qComissaoAgregadoNOMECLIENTE: TStringField;
    qComissaoAgregadoHORAINICIO: TDateTimeField;
    qComissaoAgregadoINTERVALO: TDateTimeField;
    qComissaoAgregadoHORAFIM: TDateTimeField;
    qComissaoAgregadoHORARIOTRANSLADO: TDateTimeField;
    qComissaoAgregadoQTDHORAS: TFloatField;
    qComissaoAgregadoRATFATURA: TStringField;
    qComissaoAgregadoHORAS: TDateTimeField;
    qComissaoIDCRMCOLABORADORPAI: TIntegerField;
    qComissaoAgregadoIDCRMCOLABORADORPAI: TIntegerField;
    ppdbComissao: TppBDEPipeline;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppShape13: TppShape;
    ppLabel36: TppLabel;
    ppShape14: TppShape;
    ppLabel37: TppLabel;
    pplbQtdTotalHoras: TppLabel;
    pplbValorComissao: TppLabel;
    ppDBCalc1: TppDBCalc;
    ppLine2: TppLine;
    ppDBCalc2: TppDBCalc;
    dsRelComissao: TDataSource;
    qRelComissao: TQuery;
    qRelComissaoCODCOLIGADA: TIntegerField;
    qRelComissaoDATA: TDateTimeField;
    qRelComissaoIDCRMRAT: TIntegerField;
    qRelComissaoIDCRMCOLABORADOR: TIntegerField;
    qRelComissaoIDCRMCOLABORADORPAI: TIntegerField;
    qRelComissaoNOMECOLABORADOR: TStringField;
    qRelComissaoTIPOCOMISSIONAMENTO: TStringField;
    qRelComissaoIDCRMFILIAL: TIntegerField;
    qRelComissaoNOMEFILIAL: TStringField;
    qRelComissaoIDCRMCLIENTE: TIntegerField;
    qRelComissaoNOMECLIENTE: TStringField;
    qRelComissaoHORAINICIO: TDateTimeField;
    qRelComissaoINTERVALO: TDateTimeField;
    qRelComissaoHORAFIM: TDateTimeField;
    qRelComissaoHORARIOTRANSLADO: TDateTimeField;
    qRelComissaoQTDHORAS: TFloatField;
    qRelComissaoTOTAL_HORAS: TFloatField;
    qRelComissaoRATFATURA: TStringField;
    qRelComissaoTABELACOMISSAO: TStringField;
    qRelComissaoVALOR_COMISSAO_PJ: TStringField;
    qRelComissaoFAIXA_COMISSAO_CLT: TStringField;
    qRelComissaoVALOR_COMISSAO_CLT: TFloatField;
    qRelComissaoVALOR_TOTAL_COMISSAO_CALCULADO: TFloatField;
    ppDBCalc3: TppDBCalc;
    qRelComissaoSinteticoCODCOLIGADA: TIntegerField;
    qRelComissaoSinteticoIDCRMCOLABORADORPAI: TIntegerField;
    qRelComissaoSinteticoNOMECOLABORADORPAI: TStringField;
    qRelComissaoSinteticoFUNCAO: TStringField;
    qRelComissaoSinteticoIDCRMFILIAL: TIntegerField;
    qRelComissaoSinteticoNOMEFILIAL: TStringField;
    qRelComissaoSinteticoQTDHORAS: TFloatField;
    qRelComissaoSinteticoTOTAL_COMISSAO: TFloatField;
    qRelComissaoSinteticoTABELA: TStringField;
    ppDBText16: TppDBText;
    ppDBText17: TppDBText;
    ppDBCalc4: TppDBCalc;
    ppDBCalc5: TppDBCalc;
    qComissaoIDCRMFILIAL: TIntegerField;
    qComissaoFILIAL: TStringField;
    qComissaoAgregadoIDCRMFILIAL: TIntegerField;
    qComissaoAgregadoFILIAL: TStringField;
    procedure qColaboradorAfterOpen(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qComissaoAfterOpen(DataSet: TDataSet);
    procedure dsColaboradorDataChange(Sender: TObject; Field: TField);
    procedure GeraComissaoColaborador(TotalHoras: Real);
    procedure BuscaTabelaComissaoRelatorioSintetico;
    procedure BuscaTabelaComissaoRelatorioAnalitico;
    procedure ppDetailBand1BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand2BeforeGenerate(Sender: TObject);
    procedure pprComissaoSinteticoBeforePrint(Sender: TObject);
    procedure ppDetailBand2BeforeGenerate(Sender: TObject);
    procedure ppHeaderBand2BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand2AfterGenerate(Sender: TObject);
    procedure ppSummaryBand1AfterGenerate(Sender: TObject);
    procedure ppSummaryBand1BeforeGenerate(Sender: TObject);
    procedure ppGroupHeaderBand2BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand3BeforeGenerate(Sender: TObject);
    procedure ppGroupHeaderBand3BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand1BeforeGenerate(Sender: TObject);
    procedure ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
    procedure ppDBCalc1Calc(Sender: TObject);
    procedure ppDBCalc2Calc(Sender: TObject);
  private
    { Private declarations }
    QtdHoras : Real;
    ValorComissaoSintetico, ValorComissaoSinteticoTotal : Real;
  public
    { Public declarations }
    sqlPadrao, sqlPadraoAgregado, sqlPadraoColaborador, sqlRelatorioSintetico, Periodo : String;
    IdLote : Integer;
    GerandoLote, LiberandoLote : Boolean;
  end;

var
  dmRelatorioComissao: TdmRelatorioComissao;

implementation

uses uRelatorioComissao, uMain, uFuncCustom;

{$R *.dfm}

procedure TdmRelatorioComissao.qColaboradorAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioComissao <> Nil then
    fRelatorioComissao.lbTotalColaborador.Caption := IntToStr(qColaborador.RecordCount) + ' Colaboradore(s) listado(s)';
end;

procedure TdmRelatorioComissao.DataModuleCreate(Sender: TObject);
begin
  IdLote := 0;

  GerandoLote := False;
  LiberandoLote := False;

  sqlPadrao := ' SELECT A.DATA, ' +
               '        A.IDCRMRAT, ' +
               '        A.IDCRMCOLABORADOR, ' +
               '        A.IDCRMCOLABORADOR IDCRMCOLABORADORPAI, ' +
               '        D.NOME NOMECOLABORADOR, ' +
               '        D.IDCRMFILIAL, ' +
               '        E.NOME NOMEFILIAL, ' +
               '        A.IDCRMCLIENTE, ' +
               '        B.NOME NOMECLIENTE, ' +
               '        A.HORAINICIO, ' +
               '        A.INTERVALO, ' +
               '        A.HORAFIM, ' +
               '        A.HORARIOTRANSLADO, ' +
               '        A.QTDHORAS, ' +
               '        A.RATFATURA, ' +
               '        CAST(ISNULL((SELECT SA.DESCRICAO ' +
               '          FROM CRMTABELA SA, ' +
               '               CRMTABELACOLABORADOR SB ' +
               '         WHERE SA.CODCOLIGADA = SB.CODCOLIGADA ' +
               '           AND SA.IDCRMTABELA = SB.IDCRMTABELA ' +
               '           AND SB.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR), ''-'') AS VARCHAR(50)) TABELACOMISSAO, ' +
               '        CAST(((A.HORAFIM - A.HORAINICIO) - A.INTERVALO + A.HORARIOTRANSLADO) AS DATETIME) HORAS, ' +
               '        E.IDCRMFILIAL, ' +
               '        E.NOME FILIAL ' +
               '   FROM CRMRAT A, ' +
               '        CRMCLIENTE B, ' +
               '        CRMCOLABORADOR D, ' +
               '        CRMPROJETO C, ' +
               '        CRMFILIAL E ' +
               '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
               '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
               '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' +
               '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
               '    AND D.COMISSIONADO = ''S'' ' +
               '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
//               '    AND D.IDCRMFILIAL = E.IDCRMFILIAL ' +

' AND C.CODCOLIGADA = E.CODCOLIGADA ' +
' AND COALESCE(C.IDCRMFILIAL, D.IDCRMFILIAL) = E.IDCRMFILIAL ' +

               '    AND D.CODCOLIGADA = E.CODCOLIGADA ';
//               '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ';

  sqlPadraoAgregado := ' SELECT A.DATA, ' +
                       '        A.IDCRMRAT, ' +
                       '        A.IDCRMCOLABORADOR, ' +
                       '        F.IDCRMCOLABORADOR IDCRMCOLABORADORPAI, ' +
                       '        D.NOME NOMECOLABORADOR, ' +
                       '        D.IDCRMFILIAL, ' +
                       '        E.NOME NOMEFILIAL, ' +
                       '        A.IDCRMCLIENTE, ' +
                       '        B.NOME NOMECLIENTE, ' +
                       '        A.HORAINICIO, ' +
                       '        A.INTERVALO, ' +
                       '        A.HORAFIM, ' +
                       '        A.HORARIOTRANSLADO, ' +
                       '        A.QTDHORAS, ' +
                       '        A.RATFATURA, ' +
                       '        CAST(ISNULL((SELECT SA.DESCRICAO ' +
                       '          FROM CRMTABELA SA, ' +
                       '               CRMTABELACOLABORADOR SB ' +
                       '         WHERE SA.CODCOLIGADA = SB.CODCOLIGADA ' +
                       '           AND SA.IDCRMTABELA = SB.IDCRMTABELA ' +
                       '           AND SB.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR), ''-'') AS VARCHAR(50)) TABELACOMISSAO, ' +
                       '        CAST(((A.HORAFIM - A.HORAINICIO) - A.INTERVALO + A.HORARIOTRANSLADO) AS DATETIME) HORAS, ' +
                       '        E.IDCRMFILIAL, ' +
                       '        E.NOME FILIAL ' +
                       '   FROM CRMRAT A, ' +
                       '        CRMCLIENTE B, ' +
                       '        CRMPROJETO C, ' +
                       '        CRMCOLABORADOR D, ' +
                       '        CRMFILIAL E, ' +
                       '        CRMCOLABORADORAGREGADO F ' +
                       '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                       '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                       '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                       '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                       '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' +
                       '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
                       '    AND D.CODCOLIGADA = F.CODCOLIGADA ' +
                       '    AND D.IDCRMCOLABORADOR = F.IDCRMCOLABORADORAGREGADO ' +

' AND D.CODCOLIGADA = E.CODCOLIGADA ' +
' AND COALESCE(C.IDCRMFILIAL, D.IDCRMFILIAL) = E.IDCRMFILIAL ' +

//                       '    AND D.COMISSIONADO = ''S'' ' +
                       '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
//                       '    AND D.IDCRMFILIAL = E.IDCRMFILIAL ' +
                       '    AND D.CODCOLIGADA = E.CODCOLIGADA ';
        //               '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ';

  sqlPadraoColaborador := ' SELECT A.IDCRMCOLABORADOR, ' +
                          '        MAX(B.NOME) NOMECOLABORADOR, ' +
                          '        MAX(C.NOME) NOMEFILIAL ' +
                          '   FROM CRMRAT A, ' +
                          '        CRMCOLABORADOR B, ' +
                          '        CRMFILIAL C ' +
                          '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                          '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                          '    AND B.COMISSIONADO = ''S'' ' +
                          '    AND B.IDCRMFILIAL = C.IDCRMFILIAL ' +
                          '    AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                          '    AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ';
//                          '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ';

  sqlRelatorioSintetico := ' SELECT A.IDCRMCOLABORADOR, ' +
                           '        A.CODCOLIGADA, ' +
                           '        MAX(F.NOME) NOMEFILIAL, ' +
                           '        MAX(F.IDCRMFILIAL) IDCRMFILIAL, ' +
                           '        MAX(E.DESCRICAO) FUNCAO, ' +
                           '        MAX(D.NOME) NOMECOLABORADOR, ' +
                           '        SUM(A.QTDHORAS) + ISNULL((SELECT SUM(SC.QTDHORAS) ' +
                           '                             FROM CRMRAT SC ' +
                           '                            WHERE SC.CODCOLIGADA = :CODCOLIGADA ' +
                           '                              AND ISNULL(SC.RATFATURA, ''S'') = ''S'' ' +
                           '                              AND SC.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ' +
                           '                              AND SC.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADORAGREGADO ' +
                           '                                                            FROM CRMCOLABORADORAGREGADO SD ' +
                           '                                                           WHERE SD.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR ' +
                           '                                                             AND SD.CODCOLIGADA = A.CODCOLIGADA ' +
                           '                                                             AND SD.CODCOLIGADA = :CODCOLIGADA)), 0) QTDHORAS, ' +
                           '        CAST(ISNULL((SELECT SA.DESCRICAO ' +
                           '                       FROM CRMTABELA SA, ' +
                           '                            CRMTABELACOLABORADOR SB ' +
                           '                      WHERE SA.CODCOLIGADA = SB.CODCOLIGADA ' +
                           '                        AND SA.IDCRMTABELA = SB.IDCRMTABELA ' +
                           '                        AND SB.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR), ''-'') AS VARCHAR(50)) TABELACOMISSAO ' +
                           '   FROM CRMRAT A, ' +
                           '        CRMCLIENTE B, ' + 
                           '        CRMPROJETO C, ' + 
                           '        CRMCOLABORADOR D, ' +
                           '        CRMFUNCAO E, ' +
                           '        CRMFILIAL F ' + 
                           '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                           '    AND A.CODCOLIGADA = B.CODCOLIGADA ' + 
                           '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' + 
                           '    AND A.CODCOLIGADA = C.CODCOLIGADA ' + 
                           '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' + 
                           '    AND A.CODCOLIGADA = D.CODCOLIGADA ' + 
                           '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' + 
                           '    AND D.CODCOLIGADA = E.CODCOLIGADA ' +
                           '    AND D.IDCRMFUNCAO = E.IDCRMFUNCAO ' +
                           '    AND D.COMISSIONADO = ''S'' ' +
                           '    AND D.FLAGRESUMOCOMISSAO = ''S'' ' +
                           '    AND COALESCE(C.IDCRMFILIAL, D.IDCRMFILIAL) = F.IDCRMFILIAL ' +
                           '    AND D.CODCOLIGADA = F.CODCOLIGADA ' +
                           '    AND ISNULL(A.RATFATURA, ''S'') = ''S'' ' +
                           '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ';
//                           ' GROUP BY A.CODCOLIGADA, A.IDCRMCOLABORADOR ' +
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

procedure TdmRelatorioComissao.qComissaoAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioComissao <> Nil then
    fRelatorioComissao.lbTotalItem.Caption := IntToStr(qComissao.RecordCount) + ' Item(ns) listado(s)';
end;

procedure TdmRelatorioComissao.dsColaboradorDataChange(Sender: TObject;
  Field: TField);
begin
  if not qColaborador.ControlsDisabled then
  begin
    if not qColaborador.IsEmpty then
    begin
      qComissao.Filtered := False;
      qComissao.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
      qComissao.Filtered := True;

      if fRelatorioComissao <> Nil then
        fRelatorioComissao.CarregaRatsComissaoAgregados;
    end;

    if fRelatorioComissao <> Nil then
      fRelatorioComissao.ContabilizaComissao;

    if (fRelatorioComissao <> Nil) and (qComissao.state <> dsInactive) then
      fRelatorioComissao.lbTotalItem.Caption := IntToStr(qComissao.RecordCount) + ' Item(ns) listado(s)'
    else
      fRelatorioComissao.lbTotalItem.Caption := '0 Item(ns) listado(s)';
  end;
end;

procedure TdmRelatorioComissao.GeraComissaoColaborador(TotalHoras: Real);
var ValorComissao : Real;
    CodigoTabela, CodigoFaixa : Integer;
begin
  if not ColaboradorComissionado(qColaboradorIDCRMCOLABORADOR.AsInteger) then
    Exit;

  ValorComissao := 0;
  CodigoTabela := 0;
  CodigoFaixa := 0;

  qTabelaComissao.Close;
  qTabelaComissao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qTabelaComissao.ParamByName('IDCRMCOLABORADOR').Value := qColaboradorIDCRMCOLABORADOR.Value;
  qTabelaComissao.Open;

  QtdHoras := TotalHoras;

  CodigoTabela := qTabelaComissaoIDCRMTABELA.Value;

  while not qTabelaComissao.Eof do
  begin
    if QtdHoras >= qTabelaComissaoFAIXAINICIAL.Value then
    begin
      CodigoFaixa := qTabelaComissaoIDCRMTABELAFAIXA.Value;

      if qTabelaComissaoFREELANCER.AsString = 'S' then
        ValorComissao := qTabelaComissaoVALORCOMISSAO.Value * QtdHoras
      else
        ValorComissao := qTabelaComissaoVALORCOMISSAO.Value;
    end;

    qTabelaComissao.Next;
  end;

  pplbQtdTotalHoras.Caption := FormataHora(ppdbCalc2.Value);
  pplbValorComissao.Caption := FormatFloat('###,###,##0.00', ValorComissao);

  if (CodigoTabela <> 0){ and (CodigoFaixa <> 0)} then
  begin
    try
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('DELETE FROM CRMCOMISSAO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   ' AND ANO = ' + FormatDateTime('YYYY', fRelatorioComissao.dtFim.Date) +
                   ' AND MES = ' + FormatDateTime('MM', fRelatorioComissao.dtFim.Date) +
                   ' AND PERIODOINICIAL IS NULL ' +
                   ' AND PERIODOFINAL IS NULL ' +
                   ' AND IDCRMCOLABORADOR = ' + IntToStr(qColaboradorIDCRMCOLABORADOR.Value));
      qAux.ExecSQL;

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('DELETE FROM CRMCOMISSAO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   ' AND ANO = ' + FormatDateTime('YYYY', fRelatorioComissao.dtFim.Date) +
                   ' AND MES = ' + FormatDateTime('MM', fRelatorioComissao.dtFim.Date) +
                   ' AND ((' + QuotedStr(FormatDateTime('YYYY-MM-DD', fRelatorioComissao.dtInicio.Date)) + ' BETWEEN PERIODOINICIAL AND PERIODOFINAL) OR (' + QuotedStr(FormatDateTime('YYYY-MM-DD', fRelatorioComissao.dtFim.Date)) + ' BETWEEN PERIODOINICIAL AND PERIODOFINAL)) ' +
                   ' AND IDCRMCOLABORADOR = ' + IntToStr(qColaboradorIDCRMCOLABORADOR.Value));
      qAux.ExecSQL;
    except
    end;

    try
      qAux.Close;
      qAux.SQL.Clear;

      if CodigoFaixa <> 0 then
        qAux.SQL.Add('INSERT INTO CRMCOMISSAO(CODCOLIGADA, IDCRMCOMISSAO, ANO, MES, IDCRMCOLABORADOR, IDCRMTABELA, IDCRMTABELAFAIXA, VALOR, PERIODOINICIAL, PERIODOFINAL, QTDHORAS) ' +
                     '                 VALUES(' + IntToStr(fMain.Empresa) + ', ' +
                                                  IntToStr(PegaProximoID('CRMCOMISSAO', 'IDCRMCOMISSAO')) + ', ' +
                                                  FormatDateTime('YYYY', fRelatorioComissao.dtFim.Date) + ', ' +
                                                  FormatDateTime('MM', fRelatorioComissao.dtFim.Date) + ', ' +
                                                  qColaboradorIDCRMCOLABORADOR.AsString + ', ' +
                                                  IntToStr(CodigoTabela) + ', ' +
                                                  IntToStr(CodigoFaixa) + ', ' +
                                                  StringReplace(StringReplace(FloatToStr(ValorComissao), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ', ' +
                                                  QuotedStr(FormatDateTime('YYYY-MM-DD', fRelatorioComissao.dtInicio.Date)) + ',' +
                                                  QuotedStr(FormatDateTime('YYYY-MM-DD', fRelatorioComissao.dtFim.Date)) + ', ' +
                                                  FormataFloatSQL(QtdHoras) +
                     ') ')
      else
        qAux.SQL.Add('INSERT INTO CRMCOMISSAO(CODCOLIGADA, IDCRMCOMISSAO, ANO, MES, IDCRMCOLABORADOR, IDCRMTABELA, VALOR, PERIODOINICIAL, PERIODOFINAL, QTDHORAS) ' +
                     '                 VALUES(' + IntToStr(fMain.Empresa) + ', ' +
                                                  IntToStr(PegaProximoID('CRMCOMISSAO', 'IDCRMCOMISSAO')) + ', ' +
                                                  FormatDateTime('YYYY', fRelatorioComissao.dtFim.Date) + ', ' +
                                                  FormatDateTime('MM', fRelatorioComissao.dtFim.Date) + ', ' +
                                                  qColaboradorIDCRMCOLABORADOR.AsString + ', ' +
                                                  IntToStr(CodigoTabela) + ', ' +
                                                  StringReplace(StringReplace(FloatToStr(ValorComissao), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ', ' +
                                                  QuotedStr(FormatDateTime('YYYY-MM-DD', fRelatorioComissao.dtInicio.Date)) + ',' +
                                                  QuotedStr(FormatDateTime('YYYY-MM-DD', fRelatorioComissao.dtFim.Date)) + ', ' +
                                                  FormataFloatSQL(QtdHoras) +
                     ') ');
      qAux.ExecSQL;
    except
    end;
  end;

  QtdHoras := 0;
end;

procedure TdmRelatorioComissao.ppDetailBand1BeforeGenerate(
  Sender: TObject);
var Aux : Real;
begin
  if GerandoLote then
    try
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('UPDATE CRMRAT SET IDCRMLOTECOMISSAO = ' + IntToStr(IdLote) + ' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMRAT = ' + qRelComissaoIDCRMRAT.AsString);
      qAux.ExecSQL;
    except
    end;

  Aux := 0;

  FormataHorario(qRelComissaoHORAINICIO.Value, qRelComissaoINTERVALO.Value, qRelComissaoHORAFIM.Value, Aux, qRelComissaoHORARIOTRANSLADO.Value);

  if qRelComissaoRATFATURA.Value <> 'N' then
    ppimgDesconsidera.Visible := False
  else
    ppimgDesconsidera.Visible := True;
end;

procedure TdmRelatorioComissao.ppGroupFooterBand2BeforeGenerate(
  Sender: TObject);
begin
  pplbValorTotalComissao2.Caption := FormatFloat('###,###,##0.00', ValorComissaoSintetico);
end;

procedure TdmRelatorioComissao.BuscaTabelaComissaoRelatorioSintetico;
var ValorComissao : Real;
begin
  ValorComissao := 0;

  qTabelaComissao.Close;
  qTabelaComissao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qTabelaComissao.ParamByName('IDCRMCOLABORADOR').Value := qRelComissaoSinteticoIDCRMCOLABORADORPAI.Value;
  qTabelaComissao.Open;

  while not qTabelaComissao.Eof do
  begin
    if qRelComissaoSinteticoQTDHORAS.Value >= qTabelaComissaoFAIXAINICIAL.Value then
    begin
      if qTabelaComissaoFREELANCER.AsString = 'S' then
        ValorComissao := qTabelaComissaoVALORCOMISSAO.Value * qRelComissaoSinteticoQTDHORAS.Value
      else
        ValorComissao := qTabelaComissaoVALORCOMISSAO.Value;
    end;

    qTabelaComissao.Next;
  end;

  ValorComissaoSintetico := ValorComissaoSintetico + ValorComissao;
  ValorComissaoSinteticoTotal := ValorComissaoSinteticoTotal + ValorComissao;

  pplbValorComissao2.Caption := FormatFloat('###,###,##0.00', ValorComissao);
end;

procedure TdmRelatorioComissao.pprComissaoSinteticoBeforePrint(
  Sender: TObject);
begin
  ValorComissaoSintetico := 0;
  ValorComissaoSinteticoTotal := 0;
end;

procedure TdmRelatorioComissao.ppDetailBand2BeforeGenerate(
  Sender: TObject);
begin
  if UsuarioAlteraRatdeOutros = 'S' then
    ppDBText15.Visible := True
  else
    ppDBText15.Visible := False;

  pplbQtdHoras.Caption := FormataHora(qRelComissaoSinteticoQTDHORAS.Value);

  BuscaTabelaComissaoRelatorioSintetico;
end;

procedure TdmRelatorioComissao.ppHeaderBand2BeforeGenerate(
  Sender: TObject);
begin
  pplbPeriodo2.Caption := Periodo;
end;

procedure TdmRelatorioComissao.ppGroupFooterBand2AfterGenerate(
  Sender: TObject);
begin
  ValorComissaoSintetico := 0;
end;

procedure TdmRelatorioComissao.ppSummaryBand1AfterGenerate(
  Sender: TObject);
begin
  ValorComissaoSinteticoTotal := 0;
end;

procedure TdmRelatorioComissao.ppSummaryBand1BeforeGenerate(
  Sender: TObject);
begin
  pplbValorTotalComissao.Caption := FormatFloat('###,###,##0.00', ValorComissaoSinteticoTotal);
end;

procedure TdmRelatorioComissao.ppGroupHeaderBand2BeforeGenerate(
  Sender: TObject);
begin
  if UsuarioAlteraRatdeOutros = 'S' then
    ppLabel35.Visible := True
  else
    ppLabel35.Visible := False;
end;

procedure TdmRelatorioComissao.ppGroupFooterBand3BeforeGenerate(
  Sender: TObject);
begin
  pplbQtdTotalHoras.Caption := FormataHora(ppDBCalc2.Value);

  BuscaTabelaComissaoRelatorioAnalitico;
end;

procedure TdmRelatorioComissao.ppGroupHeaderBand3BeforeGenerate(
  Sender: TObject);
begin
  pplbPeriodo.Caption := Periodo;

  if UsuarioAlteraRatdeOutros = 'S' then
  begin
    ppLabel34.Visible := True;
    ppDBText14.Visible := True;
    ppShape12.Visible := True;
  end
  else
  begin
    ppLabel34.Visible := False;
    ppDBText14.Visible := False;
    ppShape12.Visible := False;
  end;
end;

procedure TdmRelatorioComissao.ppGroupFooterBand1BeforeGenerate(
  Sender: TObject);
begin
  pplbQtdTotalHorasColaborador.Caption := FormataHora(ppDBCalc1.Value);
end;

procedure TdmRelatorioComissao.ppGroupHeaderBand1BeforeGenerate(
  Sender: TObject);
begin
  pplbRatColaborador.Caption := ' Rats - ' + qRelComissaoNOMECOLABORADOR.AsString + ' ';
end;

procedure TdmRelatorioComissao.ppDBCalc1Calc(Sender: TObject);
begin
  if qRelComissaoRATFATURA.Value = 'N' then
    ppDBCalc1.Value := ppDBCalc1.Value - qRelComissaoQTDHORAS.AsFloat;
end;

procedure TdmRelatorioComissao.ppDBCalc2Calc(Sender: TObject);
begin
  if qRelComissaoRATFATURA.Value = 'N' then
    ppDBCalc2.Value := ppDBCalc2.Value - qRelComissaoQTDHORAS.AsFloat;
end;

procedure TdmRelatorioComissao.BuscaTabelaComissaoRelatorioAnalitico;
var ValorComissao : Real;
begin
  ValorComissao := 0;

  qTabelaComissao.Close;
  qTabelaComissao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qTabelaComissao.ParamByName('IDCRMCOLABORADOR').Value := qRelComissaoIDCRMCOLABORADORPAI.Value;
  qTabelaComissao.Open;

  while not qTabelaComissao.Eof do
  begin
    if ppDBCalc2.Value >= qTabelaComissaoFAIXAINICIAL.Value then
    begin
      if qTabelaComissaoFREELANCER.AsString = 'S' then
        ValorComissao := qTabelaComissaoVALORCOMISSAO.Value * ppDBCalc2.Value
      else
        ValorComissao := qTabelaComissaoVALORCOMISSAO.Value;
    end;

    qTabelaComissao.Next;
  end;

  pplbValorComissao.Caption := FormatFloat('###,###,##0.00', ValorComissao);
end;

end.
