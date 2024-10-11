unit udmRelatorioRat;

interface

uses
  SysUtils, Classes, DB, DBTables, ppDB, ppDBPipe, ppDBBDE, ppParameter,
  ppBands, ppBarCod, ppClass, ppCtrls, ppMemo, ppStrtch, Graphics,
  ppPrnabl, ppCache, ppComm, ppRelatv, ppProd, ppReport, ppVar, TXComp,
  TXRB;

type
  TdmRelatorioRat = class(TDataModule)
    pprRat: TppReport;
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
    ppbdRat: TppBDEPipeline;
    dsRelRat: TDataSource;
    qRelRat: TQuery;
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
    qRat: TQuery;
    dsRat: TDataSource;
    qRatDATA: TDateTimeField;
    qRatIDCRMRAT: TIntegerField;
    qRatIDCRMCLIENTE: TIntegerField;
    qRatNOMECLIENTE: TStringField;
    qRatNOMEPROJETO: TStringField;
    qRatKMDESLOCAMENTO: TFloatField;
    qRatVALORKM: TFloatField;
    qRatVALORPEDAGIO: TFloatField;
    qRatVALORALIMENTACAO: TFloatField;
    qRatVALORHOTEL: TFloatField;
    qRatVALORESTACIONAMENTO: TFloatField;
    qRatOUTRASDESPESAS: TFloatField;
    qRatIDCRMCOLABORADOR: TIntegerField;
    qRatNOMECOLABORADOR: TStringField;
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
    qRelRatDATA: TDateTimeField;
    qRelRatIDCRMRAT: TIntegerField;
    qRelRatIDCRMCLIENTE: TIntegerField;
    qRelRatNOMECLIENTE: TStringField;
    qRelRatNOMEPROJETO: TStringField;
    qRelRatKMDESLOCAMENTO: TFloatField;
    qRelRatVALORKM: TFloatField;
    qRelRatVALORPEDAGIO: TFloatField;
    qRelRatVALORALIMENTACAO: TFloatField;
    qRelRatVALORHOTEL: TFloatField;
    qRelRatVALORESTACIONAMENTO: TFloatField;
    qRelRatOUTRASDESPESAS: TFloatField;
    qRelRatIDCRMCOLABORADOR: TIntegerField;
    qRelRatNOMECOLABORADOR: TStringField;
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
    ppLabel18: TppLabel;
    qRatVALORTOTAL: TFloatField;
    qRelRatVALORTOTAL: TFloatField;
    ppShape2: TppShape;
    ppLabel20: TppLabel;
    pplbPeriodo: TppLabel;
    ppLabel21: TppLabel;
    ppShape3: TppShape;
    qRelRatHORAINICIO: TDateTimeField;
    qRelRatINTERVALO: TDateTimeField;
    qRelRatHORAFIM: TDateTimeField;
    qRatHORAINICIO: TDateTimeField;
    qRatINTERVALO: TDateTimeField;
    qRatHORAFIM: TDateTimeField;
    qRelRatHORAS: TDateTimeField;
    qRatHORAS: TDateTimeField;
    qRelRatQTDHORAS: TFloatField;
    qRatQTDHORAS: TFloatField;
    ppDBText8: TppDBText;
    pplTotalHoras: TppLabel;
    qRelRatTIPO: TStringField;
    qRatTIPO: TStringField;
    pplbTipo: TppLabel;
    ppLabel13: TppLabel;
    qRelRatHORARIOTRANSLADO: TDateTimeField;
    ppLabel12: TppLabel;
    ppDBText9: TppDBText;
    qRatHORARIOTRANSLADO: TDateTimeField;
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
    qAux: TQuery;
    pprHoraColaborador: TppReport;
    ppHeaderBand2: TppHeaderBand;
    ppShape4: TppShape;
    ppLabel16: TppLabel;
    ppImage2: TppImage;
    ppLabel17: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    ppLabel19: TppLabel;
    ppSystemVariable5: TppSystemVariable;
    ppLabel22: TppLabel;
    ppSystemVariable6: TppSystemVariable;
    ppDetailBand2: TppDetailBand;
    ppDBText12: TppDBText;
    ppFooterBand2: TppFooterBand;
    ppLabel24: TppLabel;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppLine15: TppLine;
    ppLabel29: TppLabel;
    ppLabel30: TppLabel;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppShape8: TppShape;
    ppLabel38: TppLabel;
    pplbSubQtdHorasCom: TppLabel;
    ppParameterList2: TppParameterList;
    dsHoraColaborador: TDataSource;
    qHoraColaborador: TQuery;
    ppShape5: TppShape;
    ppLabel25: TppLabel;
    ppDBText18: TppDBText;
    qHoraColaboradorCODCOLIGADA: TIntegerField;
    qHoraColaboradorIDCRMFILIAL: TIntegerField;
    qHoraColaboradorIDCRMCOLABORADOR: TIntegerField;
    qHoraColaboradorNOMECOLABORADOR: TStringField;
    qHoraColaboradorNOMEFILIAL: TStringField;
    qHoraColaboradorQTDHORASTOTAL: TFloatField;
    qHoraColaboradorQTDHORASFATURAMENTO: TFloatField;
    qHoraColaboradorQTDHORASSEMFATURAMENTO: TFloatField;
    ppdbHoraColaborador: TppBDEPipeline;
    ppLabel23: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppDBText10: TppDBText;
    ppdbcTotal: TppDBCalc;
    ppdbcSem: TppDBCalc;
    ppdbcCom: TppDBCalc;
    pplbQtdHorasTotal: TppLabel;
    pplbQtdHorasSem: TppLabel;
    pplbQtdHorasCom: TppLabel;
    pplbSubQtdHorasSem: TppLabel;
    pplbSubQtdHorasTotal: TppLabel;
    pprHoraCliente: TppReport;
    ppHeaderBand3: TppHeaderBand;
    ppShape7: TppShape;
    ppLabel28: TppLabel;
    ppImage3: TppImage;
    ppLabel31: TppLabel;
    ppSystemVariable7: TppSystemVariable;
    ppLabel32: TppLabel;
    ppSystemVariable8: TppSystemVariable;
    ppLabel33: TppLabel;
    ppSystemVariable9: TppSystemVariable;
    ppDetailBand3: TppDetailBand;
    ppDBText11: TppDBText;
    ppDBText13: TppDBText;
    ppdbcTotal2: TppDBCalc;
    ppdbcSem2: TppDBCalc;
    ppdbcCom2: TppDBCalc;
    pplbQtdHorasTotal2: TppLabel;
    pplbQtdHorasSem2: TppLabel;
    pplbQtdHorasCom2: TppLabel;
    ppFooterBand3: TppFooterBand;
    ppLabel37: TppLabel;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppLine2: TppLine;
    ppLabel39: TppLabel;
    ppLabel40: TppLabel;
    ppShape9: TppShape;
    ppLabel41: TppLabel;
    ppDBText14: TppDBText;
    ppLabel42: TppLabel;
    ppLabel43: TppLabel;
    ppLabel44: TppLabel;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppShape10: TppShape;
    ppLabel45: TppLabel;
    pplbSubQtdHorasCom2: TppLabel;
    pplbSubQtdHorasSem2: TppLabel;
    pplbSubQtdHorasTotal2: TppLabel;
    ppParameterList3: TppParameterList;
    dsHoraCliente: TDataSource;
    qHoraCliente: TQuery;
    qHoraClienteCODCOLIGADA: TIntegerField;
    qHoraClienteIDCRMFILIAL: TIntegerField;
    qHoraClienteIDCRMCLIENTE: TIntegerField;
    qHoraClienteNOMECLIENTE: TStringField;
    qHoraClienteNOMEFILIAL: TStringField;
    qHoraClienteQTDHORASTOTAL: TFloatField;
    qHoraClienteQTDHORASFATURAMENTO: TFloatField;
    qHoraClienteQTDHORASSEMFATURAMENTO: TFloatField;
    ppdbHoraCliente: TppBDEPipeline;
    ppdbRat2: TppBDEPipeline;
    dsRelRat2: TDataSource;
    qRelRat2: TQuery;
    pprRat2: TppReport;
    ppHeaderBand4: TppHeaderBand;
    ppShape11: TppShape;
    ppLabel34: TppLabel;
    ppImage4: TppImage;
    ppLabel35: TppLabel;
    ppSystemVariable10: TppSystemVariable;
    ppLabel36: TppLabel;
    ppSystemVariable11: TppSystemVariable;
    ppLabel46: TppLabel;
    ppSystemVariable12: TppSystemVariable;
    ppDetailBand4: TppDetailBand;
    ppDBText15: TppDBText;
    ppDBText16: TppDBText;
    ppDBText17: TppDBText;
    ppDBText19: TppDBText;
    ppDBText20: TppDBText;
    ppDBText21: TppDBText;
    ppDBText22: TppDBText;
    pplbTipo2: TppLabel;
    ppDBText23: TppDBText;
    ppFooterBand4: TppFooterBand;
    ppLabel48: TppLabel;
    ppGroup4: TppGroup;
    ppGroupHeaderBand4: TppGroupHeaderBand;
    ppLabel51: TppLabel;
    ppLine17: TppLine;
    ppLabel52: TppLabel;
    ppLabel53: TppLabel;
    ppLabel54: TppLabel;
    ppLabel55: TppLabel;
    ppLabel56: TppLabel;
    ppLabel57: TppLabel;
    ppShape13: TppShape;
    ppLabel58: TppLabel;
    pplbPeriodo2: TppLabel;
    ppLabel60: TppLabel;
    ppLabel61: TppLabel;
    ppGroupFooterBand4: TppGroupFooterBand;
    pplbTotalHorasMes: TppLabel;
    ppParameterList4: TppParameterList;
    qRelRat2ANO: TIntegerField;
    qRelRat2MES: TIntegerField;
    qRelRat2DESCRICAOMES: TStringField;
    ppShape12: TppShape;
    ppDBText24: TppDBText;
    qRelRat2IDCRMFILIAL: TIntegerField;
    qRelRat2NOMEFILIAL: TStringField;
    ppGroup5: TppGroup;
    ppGroupHeaderBand5: TppGroupHeaderBand;
    ppGroupFooterBand5: TppGroupFooterBand;
    ppDBText25: TppDBText;
    pplbTotalHoras: TppLabel;
    ppLine3: TppLine;
    ppShape14: TppShape;
    ppDBText26: TppDBText;
    ppDBText27: TppDBText;
    ppDBCalc1: TppDBCalc;
    ppDBCalc2: TppDBCalc;
    ppDBCalc3: TppDBCalc;
    ppShape15: TppShape;
    ppLabel49: TppLabel;
    pplbCliente: TppLabel;
    qRelRat2DATA: TDateTimeField;
    qRelRat2TIPO: TStringField;
    qRelRat2IDCRMRAT: TIntegerField;
    qRelRat2HORAINICIO: TDateTimeField;
    qRelRat2INTERVALO: TDateTimeField;
    qRelRat2HORAFIM: TDateTimeField;
    qRelRat2HORARIOTRANSLADO: TDateTimeField;
    qRelRat2QTDHORAS: TFloatField;
    qRelRat2HORAS: TDateTimeField;
    qRelRat2IDCRMCLIENTE: TIntegerField;
    qRelRat2NOMECLIENTE: TStringField;
    qRelRat2NOMEPROJETO: TStringField;
    qRelRat2KMDESLOCAMENTO: TFloatField;
    qRelRat2VALORKM: TFloatField;
    qRelRat2VALORPEDAGIO: TFloatField;
    qRelRat2VALORALIMENTACAO: TFloatField;
    qRelRat2VALORHOTEL: TFloatField;
    qRelRat2VALORESTACIONAMENTO: TFloatField;
    qRelRat2OUTRASDESPESAS: TFloatField;
    qRelRat2IDCRMCOLABORADOR: TIntegerField;
    qRelRat2NOMECOLABORADOR: TStringField;
    qRelRat2VALORTOTAL: TFloatField;
    pprRelRatProjeto: TppReport;
    ppHeaderBand5: TppHeaderBand;
    ppShape16: TppShape;
    ppLabel47: TppLabel;
    ppImage5: TppImage;
    ppLabel50: TppLabel;
    ppSystemVariable13: TppSystemVariable;
    ppLabel59: TppLabel;
    ppSystemVariable14: TppSystemVariable;
    ppLabel62: TppLabel;
    ppSystemVariable15: TppSystemVariable;
    ppDetailBand5: TppDetailBand;
    ppDBMemo1: TppDBMemo;
    ppImage6: TppImage;
    ppLine4: TppLine;
    ppLine5: TppLine;
    ppFooterBand5: TppFooterBand;
    ppShape17: TppShape;
    ppLabel63: TppLabel;
    ppMemo1: TppMemo;
    ppLine14: TppLine;
    ppLine16: TppLine;
    ppDBText28: TppDBText;
    ppDBText29: TppDBText;
    ppMemo2: TppMemo;
    ppGroup6: TppGroup;
    ppGroupHeaderBand6: TppGroupHeaderBand;
    ppShape18: TppShape;
    ppShape19: TppShape;
    ppShape20: TppShape;
    ppShape21: TppShape;
    ppShape22: TppShape;
    ppDBText30: TppDBText;
    ppDBText31: TppDBText;
    ppLabel64: TppLabel;
    ppLabel65: TppLabel;
    ppLabel66: TppLabel;
    ppDBText32: TppDBText;
    ppDBText33: TppDBText;
    ppDBText34: TppDBText;
    ppDBText35: TppDBText;
    ppLabel67: TppLabel;
    ppLabel68: TppLabel;
    ppDBText36: TppDBText;
    ppLabel69: TppLabel;
    ppLabel70: TppLabel;
    ppLabel71: TppLabel;
    ppLabel72: TppLabel;
    ppLine18: TppLine;
    ppLabel73: TppLabel;
    ppDBBarCode1: TppDBBarCode;
    ppLine19: TppLine;
    ppLine20: TppLine;
    ppLabel74: TppLabel;
    ppLabel75: TppLabel;
    ppDBText37: TppDBText;
    ppShape23: TppShape;
    ppDBText38: TppDBText;
    ppLabel76: TppLabel;
    ppGroupFooterBand6: TppGroupFooterBand;
    ppShape24: TppShape;
    ppLabel77: TppLabel;
    ppLine21: TppLine;
    ppLine22: TppLine;
    ppLine23: TppLine;
    ppLine24: TppLine;
    ppLine25: TppLine;
    ppLine26: TppLine;
    ppLine27: TppLine;
    ppParameterList5: TppParameterList;
    ppdbRelRatProjeto: TppBDEPipeline;
    ppbdRatppField1: TppField;
    ppbdRatppField2: TppField;
    ppbdRatppField3: TppField;
    ppbdRatppField4: TppField;
    ppbdRatppField5: TppField;
    ppbdRatppField6: TppField;
    ppbdRatppField7: TppField;
    ppbdRatppField8: TppField;
    ppbdRatppField9: TppField;
    ppbdRatppField10: TppField;
    ppbdRatppField11: TppField;
    ppbdRatppField12: TppField;
    ppbdRatppField13: TppField;
    ppbdRatppField14: TppField;
    ppbdRatppField15: TppField;
    ppbdRatppField16: TppField;
    ppbdRatppField17: TppField;
    ppbdRatppField18: TppField;
    ppbdRatppField19: TppField;
    ppbdRatppField20: TppField;
    ppbdRatppField21: TppField;
    ppbdRatppField22: TppField;
    ppbdRatppField23: TppField;
    ppbdRatppField24: TppField;
    ppbdRatppField25: TppField;
    ppbdRatppField26: TppField;
    ppbdRatppField27: TppField;
    ppbdRatppField28: TppField;
    ppbdRatppField29: TppField;
    ppbdRatppField30: TppField;
    ppbdRatppField31: TppField;
    ppbdRatppField32: TppField;
    ppbdRatppField33: TppField;
    ppbdRatppField34: TppField;
    ppbdRatppField35: TppField;
    ppbdRatppField36: TppField;
    ppbdRatppField37: TppField;
    ppbdRatppField38: TppField;
    ppbdRatppField39: TppField;
    ppbdRatppField40: TppField;
    ppbdRatppField41: TppField;
    ppbdRatppField42: TppField;
    ppbdRatppField43: TppField;
    ppbdRatppField44: TppField;
    ppbdRatppField45: TppField;
    ppbdRatppField46: TppField;
    dsRelRatProjeto: TDataSource;
    qRelRatProjeto: TQuery;
    IntegerField6: TIntegerField;
    qRelRatCODCOLIGADA: TIntegerField;
    qRelRatSTATUS: TStringField;
    StringField11: TStringField;
    IntegerField7: TIntegerField;
    IntegerField8: TIntegerField;
    qRelRatIDCRMPROJETO: TIntegerField;
    DateTimeField6: TDateTimeField;
    DateTimeField7: TDateTimeField;
    DateTimeField8: TDateTimeField;
    DateTimeField9: TDateTimeField;
    FloatField4: TFloatField;
    FloatField5: TFloatField;
    FloatField6: TFloatField;
    FloatField7: TFloatField;
    FloatField8: TFloatField;
    FloatField9: TFloatField;
    qRelRatOBSERVACAO: TStringField;
    qRelRatUSUARIOCRIACAO: TStringField;
    qRelRatDATACRIACAO: TDateTimeField;
    qRelRatUSUARIOALTERACAO: TStringField;
    qRelRatDATAALTERACAO: TDateTimeField;
    qRelRatTIPORATEI: TStringField;
    qRelRatNUMERORAT: TStringField;
    StringField12: TStringField;
    qRelRatDESCRICAO: TMemoField;
    StringField13: TStringField;
    qRelRatIDCRMFATURA: TIntegerField;
    qRelRatDATAFATURAMENTO: TDateTimeField;
    qRelRatUSUARIOFATURAMENTO: TStringField;
    qRelRatCUSTOHORA: TFloatField;
    qRelRatVALORHORAS: TFloatField;
    qRelRatPORCENTAGEMIMPOSTO: TFloatField;
    qRelRatVALORIMPOSTO: TFloatField;
    qRelRatVALORLIQUIDO: TFloatField;
    FloatField10: TFloatField;
    qRelRatIDCRMLOTECOMISSAO: TIntegerField;
    qRelRatIDCRMLOTEREPASSE: TIntegerField;
    qRelRatRATFATURA: TStringField;
    qRelRatUSUARIODESCONSIDERACAO: TStringField;
    qRelRatDATADESCONSIDERACAO: TDateTimeField;
    qRelRatMOTIVODESCONSIDERACAO: TMemoField;
    qRelRatQTDHORASTRANSLADO: TFloatField;
    DateTimeField10: TDateTimeField;
    qRelRatTRANSLADO: TDateTimeField;
    StringField14: TStringField;
    ExtraOptions1: TExtraOptions;
    pprRat3: TppReport;
    ppHeaderBand6: TppHeaderBand;
    ppShape25: TppShape;
    ppLabel78: TppLabel;
    ppImage7: TppImage;
    ppLabel79: TppLabel;
    ppSystemVariable16: TppSystemVariable;
    ppLabel80: TppLabel;
    ppSystemVariable17: TppSystemVariable;
    ppLabel81: TppLabel;
    ppSystemVariable18: TppSystemVariable;
    ppDetailBand6: TppDetailBand;
    ppDBMemo2: TppDBMemo;
    ppImage8: TppImage;
    ppLine28: TppLine;
    ppLine29: TppLine;
    ppFooterBand6: TppFooterBand;
    ppShape26: TppShape;
    ppLabel82: TppLabel;
    ppMemo3: TppMemo;
    ppLine30: TppLine;
    ppLine31: TppLine;
    ppDBText39: TppDBText;
    ppDBText40: TppDBText;
    ppMemo4: TppMemo;
    ppGroup7: TppGroup;
    ppGroupHeaderBand7: TppGroupHeaderBand;
    ppShape27: TppShape;
    ppShape28: TppShape;
    ppShape29: TppShape;
    ppShape30: TppShape;
    ppShape31: TppShape;
    ppDBText41: TppDBText;
    ppDBText42: TppDBText;
    ppLabel83: TppLabel;
    ppLabel84: TppLabel;
    ppLabel85: TppLabel;
    ppDBText43: TppDBText;
    ppDBText44: TppDBText;
    ppDBText45: TppDBText;
    ppDBText46: TppDBText;
    ppLabel86: TppLabel;
    ppLabel87: TppLabel;
    ppDBText47: TppDBText;
    ppLabel88: TppLabel;
    ppLabel89: TppLabel;
    ppLabel90: TppLabel;
    ppLabel91: TppLabel;
    ppLine32: TppLine;
    ppLabel92: TppLabel;
    ppDBBarCode2: TppDBBarCode;
    ppLine33: TppLine;
    ppLine34: TppLine;
    ppLabel93: TppLabel;
    ppLabel94: TppLabel;
    ppDBText48: TppDBText;
    ppShape32: TppShape;
    ppDBText49: TppDBText;
    ppLabel95: TppLabel;
    ppGroupFooterBand7: TppGroupFooterBand;
    ppShape33: TppShape;
    ppLabel96: TppLabel;
    ppLine35: TppLine;
    ppLine36: TppLine;
    ppLine37: TppLine;
    ppLine38: TppLine;
    ppLine39: TppLine;
    ppLine40: TppLine;
    ppLine41: TppLine;
    ppParameterList6: TppParameterList;
    ppdbRat3: TppBDEPipeline;
    ppField1: TppField;
    ppField2: TppField;
    ppField3: TppField;
    ppField4: TppField;
    ppField5: TppField;
    ppField6: TppField;
    ppField7: TppField;
    ppField8: TppField;
    ppField9: TppField;
    ppField10: TppField;
    ppField11: TppField;
    ppField12: TppField;
    ppField13: TppField;
    ppField14: TppField;
    ppField15: TppField;
    ppField16: TppField;
    ppField17: TppField;
    ppField18: TppField;
    ppField19: TppField;
    ppField20: TppField;
    ppField21: TppField;
    ppField22: TppField;
    ppField23: TppField;
    ppField24: TppField;
    ppField25: TppField;
    ppField26: TppField;
    ppField27: TppField;
    ppField28: TppField;
    ppField29: TppField;
    ppField30: TppField;
    ppField31: TppField;
    ppField32: TppField;
    ppField33: TppField;
    ppField34: TppField;
    ppField35: TppField;
    ppField36: TppField;
    ppField37: TppField;
    ppField38: TppField;
    ppField39: TppField;
    ppField40: TppField;
    ppField41: TppField;
    ppField42: TppField;
    ppField43: TppField;
    ppField44: TppField;
    ppField45: TppField;
    ppField46: TppField;
    qRelRat3: TQuery;
    IntegerField9: TIntegerField;
    IntegerField10: TIntegerField;
    StringField15: TStringField;
    StringField16: TStringField;
    IntegerField11: TIntegerField;
    IntegerField12: TIntegerField;
    IntegerField13: TIntegerField;
    DateTimeField11: TDateTimeField;
    DateTimeField12: TDateTimeField;
    DateTimeField13: TDateTimeField;
    DateTimeField14: TDateTimeField;
    FloatField11: TFloatField;
    FloatField12: TFloatField;
    FloatField13: TFloatField;
    FloatField14: TFloatField;
    FloatField15: TFloatField;
    FloatField16: TFloatField;
    StringField17: TStringField;
    StringField18: TStringField;
    DateTimeField15: TDateTimeField;
    StringField19: TStringField;
    DateTimeField16: TDateTimeField;
    StringField20: TStringField;
    StringField21: TStringField;
    StringField22: TStringField;
    MemoField1: TMemoField;
    StringField23: TStringField;
    IntegerField14: TIntegerField;
    DateTimeField17: TDateTimeField;
    StringField24: TStringField;
    FloatField17: TFloatField;
    FloatField18: TFloatField;
    FloatField19: TFloatField;
    FloatField20: TFloatField;
    FloatField21: TFloatField;
    FloatField22: TFloatField;
    IntegerField15: TIntegerField;
    IntegerField16: TIntegerField;
    StringField25: TStringField;
    StringField26: TStringField;
    DateTimeField18: TDateTimeField;
    MemoField2: TMemoField;
    FloatField23: TFloatField;
    DateTimeField19: TDateTimeField;
    DateTimeField20: TDateTimeField;
    StringField27: TStringField;
    dsRelRat3: TDataSource;
    procedure qColaboradorAfterOpen(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qRatAfterOpen(DataSet: TDataSet);
    procedure dsColaboradorDataChange(Sender: TObject; Field: TField);
    procedure ppDetailBand1BeforeGenerate(Sender: TObject);
    procedure ppDetailBand2BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand2BeforeGenerate(Sender: TObject);
    procedure ppDetailBand3BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand3BeforeGenerate(Sender: TObject);
    procedure ppHeaderBand4BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand1BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand1AfterGenerate(Sender: TObject);
    procedure ppGroupFooterBand5BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand5AfterGenerate(Sender: TObject);
    procedure ppGroupFooterBand4BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand4AfterGenerate(Sender: TObject);
    procedure ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
    procedure ppDetailBand4BeforeGenerate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlPadrao, sqlPadraoColaborador, sqlPadraoPeriodo, Periodo, Cliente,
    sqlHoraColaborador, sqlHoraCliente : String;
  end;

var
  dmRelatorioRat: TdmRelatorioRat;

implementation

uses uRelatorioRat, uMain, uFuncCustom;

{$R *.dfm}

procedure TdmRelatorioRat.qColaboradorAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioRat <> Nil then
    fRelatorioRat.lbTotalColaborador.Caption := IntToStr(qColaborador.RecordCount) + ' Colaborador(es) listado(s)';
end;

procedure TdmRelatorioRat.DataModuleCreate(Sender: TObject);
begin
  sqlPadrao := ' SELECT A.DATA, ' +
               '        A.TIPO, ' +
               '        A.HORAINICIO, ' +
               '        A.INTERVALO, ' +
               '        A.HORAFIM, ' +
               '        A.HORARIOTRANSLADO, ' +
               '        A.QTDHORAS, ' +
               '        CAST((((A.HORAFIM - A.HORAINICIO) - A.INTERVALO) + A.HORARIOTRANSLADO) AS DATETIME) HORAS, ' +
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
               '        ((A.KMDESLOCAMENTO * D.VALORREPASSEKM) + A.VALORPEDAGIO + A.VALORALIMENTACAO + A.VALORHOTEL + A.VALORESTACIONAMENTO + A.OUTRASDESPESAS) VALORTOTAL ' +
               '   FROM CRMRAT A, ' +
               '        CRMCLIENTE B, ' +
               '        CRMPROJETO C, ' +
               '        CRMCOLABORADOR D ' +
               '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
               '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
               '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' +
               '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
               '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
               '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL';

  sqlPadraoColaborador := ' SELECT A.IDCRMCOLABORADOR, ' +
                          '        MAX(B.NOME) NOMECOLABORADOR ' +
                          '   FROM CRMRAT A, ' +
                          '        CRMCOLABORADOR B ' +
                          '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                          '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                          '    AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ' +
                          '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ';

  sqlPadraoPeriodo := ' SELECT CAST(YEAR(A.DATA) AS INTEGER) ANO, ' +
                      '        CAST(MONTH(A.DATA) AS INTEGER) MES, ' +
                      '        CASE CAST(MONTH(A.DATA) AS INTEGER) ' +
                      '          WHEN 1 THEN ''JANEIRO'' ' +
                      '          WHEN 2 THEN ''FEVEREIRO'' ' +
                      '          WHEN 3 THEN ''MARÇO'' ' +
                      '          WHEN 4 THEN ''ABRIL'' ' +
                      '          WHEN 5 THEN ''MAIO'' ' +
                      '          WHEN 6 THEN ''JUNHO'' ' +
                      '          WHEN 7 THEN ''JULHO'' ' +
                      '          WHEN 8 THEN ''AGOSTO'' ' +
                      '          WHEN 9 THEN ''SETEMBRO'' ' +
                      '          WHEN 10 THEN ''OUTUBRO'' ' +
                      '          WHEN 11 THEN ''NOVEMBRO'' ' +
                      '          WHEN 12 THEN ''DEZEMBRO'' ' +
                      '          ELSE ''-'' ' +
                      '        END + ''/'' + CAST(YEAR(A.DATA) AS VARCHAR) AS DESCRICAOMES, ' +
                      '        D.IDCRMFILIAL, ' +
                      '        E.NOME NOMEFILIAL, ' +
                      '        A.DATA, ' +
                      '        A.TIPO, ' +
                      '        A.IDCRMRAT, ' +
                      '        A.HORAINICIO, ' +
                      '        A.INTERVALO, ' +
                      '        A.HORAFIM, ' +
                      '        A.HORARIOTRANSLADO, ' +
                      '        A.QTDHORAS, ' +
                      '        CAST((((A.HORAFIM - A.HORAINICIO) - A.INTERVALO) + A.HORARIOTRANSLADO) AS DATETIME) HORAS, ' +
                      '        A.IDCRMCLIENTE, ' +
                      '        B.NOME NOMECLIENTE, ' +
                      '        C.NOME NOMEPROJETO, ' +
                      '        A.KMDESLOCAMENTO, ' +
                      '        A.KMDESLOCAMENTO * C.VALORKM VALORKM, ' +
                      '        A.VALORPEDAGIO, ' +
                      '        A.VALORALIMENTACAO, ' +
                      '        A.VALORHOTEL, ' +
                      '        A.VALORESTACIONAMENTO, ' +
                      '        A.OUTRASDESPESAS, ' +
                      '        A.IDCRMCOLABORADOR, ' +
                      '        D.NOME NOMECOLABORADOR, ' +
                      '        ((A.KMDESLOCAMENTO * C.VALORKM) + A.VALORPEDAGIO + A.VALORALIMENTACAO + A.VALORHOTEL + A.VALORESTACIONAMENTO + A.OUTRASDESPESAS) VALORTOTAL ' +
                      '   FROM CRMRAT A, ' +
                      '        CRMCLIENTE B, ' +
                      '        CRMPROJETO C, ' +
                      '        CRMCOLABORADOR D, ' +
                      '        CRMFILIAL E ' +
                      '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
//                      '    AND A.TIPO = ''E'' ' +
                      '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                      '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                      '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                      '    AND A.IDCRMPROJETO = C.IDCRMPROJETO ' +
                      '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
                      '    AND A.IDCRMCOLABORADOR = D.IDCRMCOLABORADOR ' +
                      '    AND D.CODCOLIGADA = E.CODCOLIGADA ' +
                      '    AND D.IDCRMFILIAL = E.IDCRMFILIAL ' +
                      '    AND A.DATA BETWEEN :DATAINICIAL AND :DATAFINAL ';
                     
  sqlHoraColaborador := ' SELECT A.CODCOLIGADA, ' +
                        '        C.IDCRMFILIAL, ' +
                        '        A.IDCRMCOLABORADOR, ' +
                        '        MAX(B.NOME) NOMECOLABORADOR, ' +
                        '        MAX(C.NOME) NOMEFILIAL, ' +       
                        '        SUM(A.QTDHORAS) QTDHORASTOTAL, ' +
                        '        (SELECT ISNULL(SUM(SA.QTDHORAS), 0) ' +
                        '           FROM CRMRAT SA, ' +
                        '                CRMCLIENTE SB, ' +
                        '                CRMPROJETO SC ' +
                        '          WHERE SA.CODCOLIGADA = A.CODCOLIGADA ' + 
                        '            AND SA.CODCOLIGADA = SB.CODCOLIGADA ' +
                        '            AND SA.IDCRMCLIENTE = SB.IDCRMCLIENTE ' +
                        '            AND SA.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR ' +
                        '            AND SA.CODCOLIGADA = SC.CODCOLIGADA ' +
                        '            AND SA.IDCRMPROJETO = SC.IDCRMPROJETO ' +
                        '            AND ISNULL(SC.ISENTOFATURAMENTO, ''N'') = ''N'' #FILTROS1# ) QTDHORASFATURAMENTO, ' +
                        '        (SELECT ISNULL(SUM(SA.QTDHORAS), 0) ' +
                        '           FROM CRMRAT SA, ' +
                        '                CRMCLIENTE SB, ' +
                        '                CRMPROJETO SC ' +
                        '          WHERE SA.CODCOLIGADA = A.CODCOLIGADA ' +
                        '            AND SA.CODCOLIGADA = SB.CODCOLIGADA ' +
                        '            AND SA.IDCRMCLIENTE = SB.IDCRMCLIENTE ' +
                        '            AND SA.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR ' +
                        '            AND SA.CODCOLIGADA = SC.CODCOLIGADA ' +
                        '            AND SA.IDCRMPROJETO = SC.IDCRMPROJETO ' +
                        '            AND ISNULL(SC.ISENTOFATURAMENTO, ''N'') = ''S'' #FILTROS2# ) QTDHORASSEMFATURAMENTO ' +
                        '   FROM CRMRAT A, ' +
                        '        CRMCOLABORADOR B, ' +
                        '        CRMFILIAL C ' +
                        '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                        '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                        '    AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ' +
                        '    AND B.CODCOLIGADA = C.CODCOLIGADA ' +
                        '    AND B.IDCRMFILIAL = C.IDCRMFILIAL ' +
                        '    #FILTRO# ' +
                        ' GROUP BY A.CODCOLIGADA, C.IDCRMFILIAL, A.IDCRMCOLABORADOR ';

  sqlHoraCliente := ' SELECT A.CODCOLIGADA, ' +
                    '        C.IDCRMFILIAL, ' +
                    '        A.IDCRMCLIENTE, ' +
                    '        MAX(B.NOME) NOMECLIENTE, ' +
                    '        MAX(C.NOME) NOMEFILIAL, ' +       
                    '        SUM(A.QTDHORAS) QTDHORASTOTAL, ' +
                    '        (SELECT ISNULL(SUM(SA.QTDHORAS), 0) ' + 
                    '           FROM CRMRAT SA, ' +
                    '                CRMCLIENTE SB, ' +
                    '                CRMPROJETO SC ' +
                    '          WHERE SA.CODCOLIGADA = A.CODCOLIGADA ' + 
                    '            AND SA.CODCOLIGADA = SB.CODCOLIGADA ' +
                    '            AND SA.IDCRMCLIENTE = SB.IDCRMCLIENTE ' +
                    '            AND SA.IDCRMCLIENTE = A.IDCRMCLIENTE ' +
                    '            AND SA.CODCOLIGADA = SC.CODCOLIGADA ' +
                    '            AND SA.IDCRMPROJETO = SC.IDCRMPROJETO ' +
                    '            AND ISNULL(SC.ISENTOFATURAMENTO, ''N'') = ''N'' #FILTROS1#) QTDHORASFATURAMENTO, ' +
                    '        (SELECT ISNULL(SUM(SA.QTDHORAS), 0) ' +
                    '           FROM CRMRAT SA, ' +
                    '                CRMCLIENTE SB, ' +
                    '                CRMPROJETO SC ' +
                    '          WHERE SA.CODCOLIGADA = A.CODCOLIGADA ' +
                    '            AND SA.CODCOLIGADA = SB.CODCOLIGADA ' +
                    '            AND SA.IDCRMCLIENTE = SB.IDCRMCLIENTE ' +
                    '            AND SA.IDCRMCLIENTE = A.IDCRMCLIENTE ' +
                    '            AND SA.CODCOLIGADA = SC.CODCOLIGADA ' +
                    '            AND SA.IDCRMPROJETO = SC.IDCRMPROJETO ' +
                    '            AND ISNULL(SC.ISENTOFATURAMENTO, ''N'') = ''S'' #FILTROS2#) QTDHORASSEMFATURAMENTO ' +
                    '   FROM CRMRAT A, ' +
                    '        CRMCLIENTE B, ' +
                    '        CRMFILIAL C ' +
                    '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                    '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                    '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                    '    #FILTRO# ' +
                    ' GROUP BY A.CODCOLIGADA, C.IDCRMFILIAL, A.IDCRMCLIENTE ';

  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;

  qColaborador2.Close;
  qColaborador2.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qColaborador2.Open;
end;

procedure TdmRelatorioRat.qRatAfterOpen(DataSet: TDataSet);
begin
  if fRelatorioRat <> Nil then
    fRelatorioRat.lbTotalDepesas.Caption := IntToStr(qRat.RecordCount) + ' Rat(s) listado(s)';
end;

procedure TdmRelatorioRat.dsColaboradorDataChange(Sender: TObject;
  Field: TField);
begin
  if not qColaborador.ControlsDisabled then
  begin
    if not qColaborador.IsEmpty then
    begin
      qRat.Filtered := False;
      qRat.Filter := ' IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString;
      qRat.Filtered := True;
    end;

    if fRelatorioRat <> Nil then
      fRelatorioRat.ContabilizaRat;

    if (fRelatorioRat <> Nil) and (qRat.state <> dsInactive) then
      fRelatorioRat.lbTotalDepesas.Caption := IntToStr(qRat.RecordCount) + ' Rat(s) listado(s)'
    else
      fRelatorioRat.lbTotalDepesas.Caption := '0 Rat(s) listado(s)';
  end;
end;

procedure TdmRelatorioRat.ppDetailBand1BeforeGenerate(Sender: TObject);
var Aux : Real;
begin
  FormataHorario(qRelRatHORAINICIO.Value, qRelRatINTERVALO.Value, qRelRatHORAFIM.Value, Aux, qRelRatHORARIOTRANSLADO.Value);

  if qRelRatTIPO.Value = 'E' then
    pplbTipo.Caption := 'EXTERNO'
  else
    pplbTipo.Caption := 'INTERNO';
end;

procedure TdmRelatorioRat.ppDetailBand2BeforeGenerate(Sender: TObject);
begin
  pplbQtdHorasTotal.Caption := FormataHora(qHoraColaboradorQTDHORASTOTAL.AsFloat);
  pplbQtdHorasSem.Caption := FormataHora(qHoraColaboradorQTDHORASSEMFATURAMENTO.AsFloat);
  pplbQtdHorasCom.Caption := FormataHora(qHoraColaboradorQTDHORASFATURAMENTO.AsFloat);
end;

procedure TdmRelatorioRat.ppGroupFooterBand2BeforeGenerate(
  Sender: TObject);
begin
  pplbSubQtdHorasTotal.Caption := FormataHora(ppdbcTotal.Value);
  pplbSubQtdHorasSem.Caption := FormataHora(ppdbcSem.Value);
  pplbSubQtdHorasCom.Caption := FormataHora(ppdbcCom.Value);
end;

procedure TdmRelatorioRat.ppDetailBand3BeforeGenerate(Sender: TObject);
begin
  pplbQtdHorasTotal2.Caption := FormataHora(qHoraClienteQTDHORASTOTAL.AsFloat);
  pplbQtdHorasSem2.Caption := FormataHora(qHoraClienteQTDHORASSEMFATURAMENTO.AsFloat);
  pplbQtdHorasCom2.Caption := FormataHora(qHoraClienteQTDHORASFATURAMENTO.AsFloat);
end;

procedure TdmRelatorioRat.ppGroupFooterBand3BeforeGenerate(
  Sender: TObject);
begin
  pplbSubQtdHorasTotal2.Caption := FormataHora(ppdbcTotal2.Value);
  pplbSubQtdHorasSem2.Caption := FormataHora(ppdbcSem2.Value);
  pplbSubQtdHorasCom2.Caption := FormataHora(ppdbcCom2.Value);
end;

procedure TdmRelatorioRat.ppHeaderBand4BeforeGenerate(Sender: TObject);
begin
  pplbPeriodo2.Caption := Periodo;
  pplbCliente.Caption := Cliente;
end;

procedure TdmRelatorioRat.ppGroupFooterBand1BeforeGenerate(
  Sender: TObject);
begin
  pplTotalHoras.Caption := FormataHora(ppDBCalc1.Value);
end;

procedure TdmRelatorioRat.ppGroupFooterBand1AfterGenerate(Sender: TObject);
begin
  ppDBCalc1.Value := 0;
end;

procedure TdmRelatorioRat.ppGroupFooterBand5BeforeGenerate(
  Sender: TObject);
begin
  pplbTotalHoras.Caption := FormataHora(ppDBCalc2.Value);
end;

procedure TdmRelatorioRat.ppGroupFooterBand5AfterGenerate(Sender: TObject);
begin
  ppDBCalc2.Value := 0;
end;

procedure TdmRelatorioRat.ppGroupFooterBand4BeforeGenerate(
  Sender: TObject);
begin
  pplbTotalHorasMes.Caption := FormataHora(ppDBCalc3.Value);
end;

procedure TdmRelatorioRat.ppGroupFooterBand4AfterGenerate(Sender: TObject);
begin
  ppDBCalc3.Value := 0;
end;

procedure TdmRelatorioRat.ppGroupHeaderBand1BeforeGenerate(
  Sender: TObject);
begin
  pplbPeriodo.Caption := Periodo;
end;

procedure TdmRelatorioRat.ppDetailBand4BeforeGenerate(Sender: TObject);
begin
  if qRelRat2TIPO.Value = 'E' then
    pplbTipo2.Caption := 'EXTERNO'
  else
    pplbTipo2.Caption := 'INTERNO';
end;

end.
