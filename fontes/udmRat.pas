unit udmRat;

interface

uses
  SysUtils, Classes, DB, DBTables, Variants, ppDB, ppDBPipe, ppDBBDE,
  ppParameter, ppMemo, ppBands, ppCtrls, ppStrtch, jpeg, ppBarCod,
  ppPrnabl, ppClass, ppCache, ppComm, ppRelatv, ppProd, ppReport, Graphics,
  TXComp, TXRB, Forms, Dialogs, Windows, ppModule, raCodMod, ppSubRpt,
  ppVar, ppRichTx;

type
  TdmRat = class(TDataModule)
    qCliente: TQuery;
    dsCliente: TDataSource;
    qAux: TQuery;
    qClienteIDCRMCLIENTE: TIntegerField;
    qClienteCODCOLIGADA: TIntegerField;
    qClienteNOME: TStringField;
    qClienteTIPOPESSOA: TStringField;
    qClienteIE: TStringField;
    qClienteTELEFONE: TStringField;
    qClienteUSUARIOCRIACAO: TStringField;
    qClienteDATACRIACAO: TDateTimeField;
    qClienteUSUARIOALTERACAO: TStringField;
    qClienteDATAALTERACAO: TDateTimeField;
    qClienteCNPJCPF: TStringField;
    qColaborador: TQuery;
    qColaboradorIDCRMCOLABORADOR: TIntegerField;
    qColaboradorCODCOLIGADA: TIntegerField;
    qColaboradorNOME: TStringField;
    qColaboradorTIPOPESSOA: TStringField;
    qColaboradorCNPJCPF: TStringField;
    qColaboradorTELEFONE: TStringField;
    qColaboradorDATAADMISSAO: TDateTimeField;
    qColaboradorCOMISSIONADO: TStringField;
    qColaboradorSALARIOFIXO: TFloatField;
    qColaboradorVALORREPASSEKM: TFloatField;
    qColaboradorIDCRMFUNCAO: TIntegerField;
    qColaboradorUSUARIOCRIACAO: TStringField;
    qColaboradorDATACRIACAO: TDateTimeField;
    qColaboradorUSUARIOALTERACAO: TStringField;
    qColaboradorDATAALTERACAO: TDateTimeField;
    dsColaborador: TDataSource;
    qRat: TQuery;
    dsRat: TDataSource;
    qVisaoRat: TQuery;
    dsVisaoRat: TDataSource;
    qRatIDCRMRAT: TIntegerField;
    qRatCODCOLIGADA: TIntegerField;
    qRatSTATUS: TStringField;
    qRatIDCRMCLIENTE: TIntegerField;
    qRatIDCRMCOLABORADOR: TIntegerField;
    qRatIDCRMPROJETO: TIntegerField;
    qRatDATA: TDateTimeField;
    qRatHORAINICIO: TDateTimeField;
    qRatHORAFIM: TDateTimeField;
    qRatINTERVALO: TDateTimeField;
    qRatKMDESLOCAMENTO: TFloatField;
    qRatVALORPEDAGIO: TFloatField;
    qRatVALORALIMENTACAO: TFloatField;
    qRatVALORHOTEL: TFloatField;
    qRatVALORESTACIONAMENTO: TFloatField;
    qRatOUTRASDESPESAS: TFloatField;
    qRatOBSERVACAO: TStringField;
    qRatUSUARIOCRIACAO: TStringField;
    qRatDATACRIACAO: TDateTimeField;
    qRatUSUARIOALTERACAO: TStringField;
    qRatDATAALTERACAO: TDateTimeField;
    qVisaoRatIDCRMRAT: TIntegerField;
    qVisaoRatCODCOLIGADA: TIntegerField;
    qVisaoRatSTATUS: TStringField;
    qVisaoRatIDCRMCLIENTE: TIntegerField;
    qVisaoRatIDCRMCOLABORADOR: TIntegerField;
    qVisaoRatIDCRMPROJETO: TIntegerField;
    qVisaoRatDATA: TDateTimeField;
    qVisaoRatHORAINICIO: TDateTimeField;
    qVisaoRatHORAFIM: TDateTimeField;
    qVisaoRatINTERVALO: TDateTimeField;
    qVisaoRatKMDESLOCAMENTO: TFloatField;
    qVisaoRatVALORPEDAGIO: TFloatField;
    qVisaoRatVALORALIMENTACAO: TFloatField;
    qVisaoRatVALORHOTEL: TFloatField;
    qVisaoRatVALORESTACIONAMENTO: TFloatField;
    qVisaoRatOUTRASDESPESAS: TFloatField;
    qVisaoRatOBSERVACAO: TStringField;
    qVisaoRatUSUARIOCRIACAO: TStringField;
    qVisaoRatDATACRIACAO: TDateTimeField;
    qVisaoRatUSUARIOALTERACAO: TStringField;
    qVisaoRatDATAALTERACAO: TDateTimeField;
    qVisaoRatNOMECLIENTE: TStringField;
    qVisaoRatNOMECOLABORADOR: TStringField;
    qCliente2: TQuery;
    dsCliente2: TDataSource;
    qCliente2IDCRMCLIENTE: TIntegerField;
    qCliente2CODCOLIGADA: TIntegerField;
    qCliente2NOME: TStringField;
    qCliente2TIPOPESSOA: TStringField;
    qCliente2CNPJCPF: TStringField;
    qCliente2IE: TStringField;
    qCliente2TELEFONE: TStringField;
    qCliente2USUARIOCRIACAO: TStringField;
    qCliente2DATACRIACAO: TDateTimeField;
    qCliente2USUARIOALTERACAO: TStringField;
    qCliente2DATAALTERACAO: TDateTimeField;
    qProjeto: TQuery;
    dsProjeto: TDataSource;
    qProjetoIDCRMPROJETO: TIntegerField;
    qProjetoCODCOLIGADA: TIntegerField;
    qProjetoIDCRMCLIENTE: TIntegerField;
    qProjetoNOME: TStringField;
    qProjetoVALORHORA: TFloatField;
    qProjetoVALORKM: TFloatField;
    qProjetoQTDHORASPROJETO: TFloatField;
    qProjetoKMDESLOCAMENTO: TFloatField;
    qProjetoPEDAGIODESLOCAMENTO: TFloatField;
    qProjetoIDCRMCOLABORADOR: TIntegerField;
    qProjetoUSUARIOCRIACAO: TStringField;
    qProjetoDATACRIACAO: TDateTimeField;
    qProjetoUSUARIOALTERACAO: TStringField;
    qProjetoDATAALTERACAO: TDateTimeField;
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
    dsColaborador2: TDataSource;
    qRatTIPO: TStringField;
    qVisaoRatTIPO: TStringField;
    qRatItem: TQuery;
    dsRatItem: TDataSource;
    qRatItemIDCRMRATITEM: TIntegerField;
    qRatItemIDCRMRAT: TIntegerField;
    qRatItemCODCOLIGADA: TIntegerField;
    qRatItemDESCRICAO: TMemoField;
    qRatItemUSUARIOCRIACAO: TStringField;
    qRatItemDATACRIACAO: TDateTimeField;
    qRatItemUSUARIOALTERACAO: TStringField;
    qRatItemDATAALTERACAO: TDateTimeField;
    pprRat: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape1: TppShape;
    ppLabel1: TppLabel;
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppLabel3: TppLabel;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppDBText3: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText7: TppDBText;
    ppLabel11: TppLabel;
    ppLabel12: TppLabel;
    ppImage1: TppImage;
    ppDBText6: TppDBText;
    ppDetailBand1: TppDetailBand;
    ppShape8: TppShape;
    ppLabel9: TppLabel;
    ppLine3: TppLine;
    ppLine5: TppLine;
    ppLine4: TppLine;
    ppShape9: TppShape;
    ppLabel10: TppLabel;
    ppMemo1: TppMemo;
    ppLine1: TppLine;
    ppLine2: TppLine;
    ppDBText8: TppDBText;
    ppDBText9: TppDBText;
    ppMemo2: TppMemo;
    ppParameterList1: TppParameterList;
    ppbdRat: TppBDEPipeline;
    dsRelRat: TDataSource;
    qRelRat: TQuery;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppDBMemo1: TppDBMemo;
    qRelRatIDCRMRAT: TIntegerField;
    qRelRatCODCOLIGADA: TIntegerField;
    qRelRatSTATUS: TStringField;
    qRelRatTIPO: TStringField;
    qRelRatIDCRMCLIENTE: TIntegerField;
    qRelRatIDCRMCOLABORADOR: TIntegerField;
    qRelRatIDCRMPROJETO: TIntegerField;
    qRelRatDATA: TDateTimeField;
    qRelRatHORAINICIO: TDateTimeField;
    qRelRatHORAFIM: TDateTimeField;
    qRelRatINTERVALO: TDateTimeField;
    qRelRatKMDESLOCAMENTO: TFloatField;
    qRelRatVALORPEDAGIO: TFloatField;
    qRelRatVALORALIMENTACAO: TFloatField;
    qRelRatVALORHOTEL: TFloatField;
    qRelRatVALORESTACIONAMENTO: TFloatField;
    qRelRatOUTRASDESPESAS: TFloatField;
    qRelRatOBSERVACAO: TStringField;
    qRelRatUSUARIOCRIACAO: TStringField;
    qRelRatDATACRIACAO: TDateTimeField;
    qRelRatUSUARIOALTERACAO: TStringField;
    qRelRatDATAALTERACAO: TDateTimeField;
    qRelRatTIPORATEI: TStringField;
    qRelRatNUMERORAT: TStringField;
    qRelRatNOMECLIENTE: TStringField;
    qRelRatDESCRICAO: TMemoField;
    ppShape2: TppShape;
    ppLabel7: TppLabel;
    ppShape3: TppShape;
    ppLabel2: TppLabel;
    ppShape4: TppShape;
    ppLabel8: TppLabel;
    ppLabel13: TppLabel;
    ppShape5: TppShape;
    ppImage2: TppImage;
    ppLine6: TppLine;
    ppLabel6: TppLabel;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppDBBarCode2: TppDBBarCode;
    ppLine10: TppLine;
    ppLine11: TppLine;
    ppLine12: TppLine;
    ppLine13: TppLine;
    ppLine14: TppLine;
    pplTotalHoras: TppLabel;
    qRelRatNOMECOLABORADOR: TStringField;
    ExtraOptions1: TExtraOptions;
    dsSQL: TDataSource;
    qSQL: TQuery;
    ppbdSQL: TppBDEPipeline;
    pprFaturaRat: TppReport;
    ppParameterList2: TppParameterList;
    ppbdSQL2: TppBDEPipeline;
    qSQL2: TQuery;
    dsSQL2: TDataSource;
    qSQLDATA: TDateTimeField;
    qSQLCONSULTOR: TIntegerField;
    qSQLHORAINI: TDateTimeField;
    qSQLALMOCO: TDateTimeField;
    qSQLHORAFIM: TDateTimeField;
    qSQLTOTALHORAS: TIntegerField;
    qSQLVALORHORA: TFloatField;
    qSQLVLRTOTALHORAS: TIntegerField;
    qSQLKM: TFloatField;
    qSQLVALORKM: TFloatField;
    qSQLVLRTOTALKM: TFloatField;
    qSQLALIMENTACAO: TFloatField;
    qSQLPEDAGIO: TFloatField;
    qSQLHOTEL: TFloatField;
    qSQLVALORDESPESAS: TFloatField;
    qSQLDESCRICAO: TStringField;
    qSQLNOMECLIENTE: TStringField;
    qSQLNOMECOLABORADOR: TStringField;
    qSQLVALORESTACIONAMENTO: TFloatField;
    qSQLOUTRASDESPESAS: TFloatField;
    qSQL2IDCRMRATITEM: TIntegerField;
    qSQL2IDCRMRAT: TIntegerField;
    qSQL2CODCOLIGADA: TIntegerField;
    qSQL2DESCRICAO: TMemoField;
    qSQL2USUARIOCRIACAO: TStringField;
    qSQL2DATACRIACAO: TDateTimeField;
    qSQL2USUARIOALTERACAO: TStringField;
    qSQL2DATAALTERACAO: TDateTimeField;
    qSQLCODCOLIGADA: TIntegerField;
    qSQLIDCRMRAT: TIntegerField;
    ppFooterBand1: TppFooterBand;
    qSQLNOMEPROJETO: TStringField;
    qSQLNOMEFILIAL: TStringField;
    qVisaoRatNOMEPROJETO: TStringField;
    qVisaoRatFILIALCOLABORADOR: TIntegerField;
    qSQLIDFATURA: TIntegerField;
    qSQLOBSERVACAO: TStringField;
    qSQL2IDFATURA: TIntegerField;
    qAux2: TQuery;
    qSQLREPASSEIMPOSTO: TFloatField;
    qVisaoRatIDCRMFATURA: TIntegerField;
    qVisaoRatDATAFATURAMENTO: TDateTimeField;
    qVisaoRatUSUARIOFATURAMENTO: TStringField;
    qVisaoRatCUSTOHORA: TFloatField;
    qVisaoRatVALORHORAS: TFloatField;
    qVisaoRatPORCENTAGEMIMPOSTO: TFloatField;
    qVisaoRatVALORIMPOSTO: TFloatField;
    qVisaoRatVALORLIQUIDO: TFloatField;
    qVisaoRatFaturado: TQuery;
    dsVisaoRatFaturado: TDataSource;
    qFatura: TQuery;
    dsFatura: TDataSource;
    qFaturaIDCRMFATURA: TIntegerField;
    qFaturaDATAVENCIMENTO: TDateTimeField;
    qFaturaVALORTOTAL: TFloatField;
    qFaturaVALORDESCONTO: TFloatField;
    qFaturaVALORLIQUIDO: TFloatField;
    qVisaoRatFaturadoIDCRMRAT: TIntegerField;
    qVisaoRatFaturadoCODCOLIGADA: TIntegerField;
    qVisaoRatFaturadoSTATUS: TStringField;
    qVisaoRatFaturadoTIPO: TStringField;
    qVisaoRatFaturadoIDCRMCLIENTE: TIntegerField;
    qVisaoRatFaturadoIDCRMCOLABORADOR: TIntegerField;
    qVisaoRatFaturadoIDCRMPROJETO: TIntegerField;
    qVisaoRatFaturadoDATA: TDateTimeField;
    qVisaoRatFaturadoHORAINICIO: TDateTimeField;
    qVisaoRatFaturadoHORAFIM: TDateTimeField;
    qVisaoRatFaturadoINTERVALO: TDateTimeField;
    qVisaoRatFaturadoKMDESLOCAMENTO: TFloatField;
    qVisaoRatFaturadoVALORPEDAGIO: TFloatField;
    qVisaoRatFaturadoVALORALIMENTACAO: TFloatField;
    qVisaoRatFaturadoVALORHOTEL: TFloatField;
    qVisaoRatFaturadoVALORESTACIONAMENTO: TFloatField;
    qVisaoRatFaturadoOUTRASDESPESAS: TFloatField;
    qVisaoRatFaturadoOBSERVACAO: TStringField;
    qVisaoRatFaturadoUSUARIOCRIACAO: TStringField;
    qVisaoRatFaturadoDATACRIACAO: TDateTimeField;
    qVisaoRatFaturadoUSUARIOALTERACAO: TStringField;
    qVisaoRatFaturadoDATAALTERACAO: TDateTimeField;
    qVisaoRatFaturadoIDCRMFATURA: TIntegerField;
    qVisaoRatFaturadoDATAFATURAMENTO: TDateTimeField;
    qVisaoRatFaturadoUSUARIOFATURAMENTO: TStringField;
    qVisaoRatFaturadoCUSTOHORA: TFloatField;
    qVisaoRatFaturadoVALORHORAS: TFloatField;
    qVisaoRatFaturadoPORCENTAGEMIMPOSTO: TFloatField;
    qVisaoRatFaturadoVALORIMPOSTO: TFloatField;
    qVisaoRatFaturadoVALORLIQUIDO: TFloatField;
    qVisaoRatFaturadoNOMECLIENTE: TStringField;
    qVisaoRatFaturadoNOMECOLABORADOR: TStringField;
    qVisaoRatFaturadoFILIALCOLABORADOR: TIntegerField;
    qVisaoRatFaturadoNOMEPROJETO: TStringField;
    qFaturaCLIENTE: TStringField;
    ppShape16: TppShape;
    ppLabel44: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLabel46: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    ppLabel47: TppLabel;
    ppSystemVariable4: TppSystemVariable;
    qRatIDCRMFATURA: TIntegerField;
    qRatDATAFATURAMENTO: TDateTimeField;
    qRatUSUARIOFATURAMENTO: TStringField;
    qRatCUSTOHORA: TFloatField;
    qRatVALORHORAS: TFloatField;
    qRatPORCENTAGEMIMPOSTO: TFloatField;
    qRatVALORIMPOSTO: TFloatField;
    qRatVALORLIQUIDO: TFloatField;
    qRatQTDHORAS: TFloatField;
    qVisaoRatQTDHORAS: TFloatField;
    qVisaoRatHORAS: TDateTimeField;
    qVisaoRatFaturadoQTDHORAS: TFloatField;
    qVisaoRatFaturadoHORAS: TDateTimeField;
    qSQLIDCRMFILIAL: TIntegerField;
    qSQLFLAGNF: TStringField;
    qSQLREPASSAIMPOSTO: TStringField;
    qFilial2: TQuery;
    IntegerField4: TIntegerField;
    IntegerField5: TIntegerField;
    StringField8: TStringField;
    FloatField3: TFloatField;
    StringField9: TStringField;
    DateTimeField4: TDateTimeField;
    StringField10: TStringField;
    DateTimeField5: TDateTimeField;
    dsFilial2: TDataSource;
    qVisaoRatIDCRMLOTECOMISSAO: TIntegerField;
    qVisaoRatIDCRMLOTEREPASSE: TIntegerField;
    qVisaoRatRATFATURA: TStringField;
    qVisaoRatFaturadoIDCRMLOTECOMISSAO: TIntegerField;
    qVisaoRatFaturadoIDCRMLOTEREPASSE: TIntegerField;
    qVisaoRatFaturadoRATFATURA: TStringField;
    qRatIDCRMLOTECOMISSAO: TIntegerField;
    qRatIDCRMLOTEREPASSE: TIntegerField;
    qRatRATFATURA: TStringField;
    qRatUSUARIODESCONSIDERACAO: TStringField;
    qRatDATADESCONSIDERACAO: TDateTimeField;
    qSQLNOMEFILIALCOBRANCA: TStringField;
    qSQLTIPO: TStringField;
    qRatMOTIVODESCONSIDERACAO: TMemoField;
    qRatQTDHORASTRANSLADO: TFloatField;
    qVisaoRatUSUARIODESCONSIDERACAO: TStringField;
    qVisaoRatDATADESCONSIDERACAO: TDateTimeField;
    qVisaoRatMOTIVODESCONSIDERACAO: TMemoField;
    qVisaoRatQTDHORASTRANSLADO: TFloatField;
    qVisaoRatFaturadoUSUARIODESCONSIDERACAO: TStringField;
    qVisaoRatFaturadoDATADESCONSIDERACAO: TDateTimeField;
    qVisaoRatFaturadoMOTIVODESCONSIDERACAO: TMemoField;
    qVisaoRatFaturadoQTDHORASTRANSLADO: TFloatField;
    qVisaoRatFaturadoHORASTRANSLADO: TStringField;
    qVisaoRatHORASTRANSLADO: TStringField;
    qVisaoRatHORASTOTAL: TStringField;
    qVisaoRatFaturadoHORASTOTAL: TStringField;
    qRatHORARIOTRANSLADO: TDateTimeField;
    qRelRatIDCRMFATURA: TIntegerField;
    qRelRatDATAFATURAMENTO: TDateTimeField;
    qRelRatUSUARIOFATURAMENTO: TStringField;
    qRelRatCUSTOHORA: TFloatField;
    qRelRatVALORHORAS: TFloatField;
    qRelRatPORCENTAGEMIMPOSTO: TFloatField;
    qRelRatVALORIMPOSTO: TFloatField;
    qRelRatVALORLIQUIDO: TFloatField;
    qRelRatQTDHORAS: TFloatField;
    qRelRatIDCRMLOTECOMISSAO: TIntegerField;
    qRelRatIDCRMLOTEREPASSE: TIntegerField;
    qRelRatRATFATURA: TStringField;
    qRelRatUSUARIODESCONSIDERACAO: TStringField;
    qRelRatDATADESCONSIDERACAO: TDateTimeField;
    qRelRatMOTIVODESCONSIDERACAO: TMemoField;
    qRelRatQTDHORASTRANSLADO: TFloatField;
    qRelRatHORARIOTRANSLADO: TDateTimeField;
    ppLabel15: TppLabel;
    ppDBText10: TppDBText;
    qRelRatTRANSLADO: TDateTimeField;
    qSQLQTDHORASTRANSLADO: TFloatField;
    qSQLHORARIOTRANSLADO: TDateTimeField;
    qVisaoRatHORARIOTRANSLADO: TDateTimeField;
    qVisaoRatFaturadoHORARIOTRANSLADO: TDateTimeField;
    qRatFLAGENVIOEMAIL: TStringField;
    qFaturaVALORIMPOSTO: TFloatField;
    qSQLFLAGPROJETODIARIO: TStringField;
    qSQLVALORDIARIO: TFloatField;
    qSQLQTDRATS: TIntegerField;
    qSQLFLAGVALORDIARIORATEADO: TStringField;
    qSQLPORCENTAGEMGERENCIAL: TFloatField;
    qRelRatNOMEPROJETO: TStringField;
    ppShape22: TppShape;
    ppDBText31: TppDBText;
    ppLabel56: TppLabel;
    qRatFLAGDESCONSIDERAREPASSE: TStringField;
    qRatFLAGENVIOEMAILMANUAL: TStringField;
    qRatFLAGDEFAULTPROJETO: TStringField;
    ppHeaderBand2: TppHeaderBand;
    ppShape23: TppShape;
    ppShape24: TppShape;
    ppLabel14: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLabel21: TppLabel;
    ppLabel57: TppLabel;
    ppShape10: TppShape;
    ppDBText11: TppDBText;
    ppLabel19: TppLabel;
    ppDBText13: TppDBText;
    ppLabel49: TppLabel;
    pplbTipoFatura: TppLabel;
    ppLabel50: TppLabel;
    ppDBText27: TppDBText;
    ppShape17: TppShape;
    ppLabel52: TppLabel;
    ppShape18: TppShape;
    ppLabel53: TppLabel;
    ppDBText29: TppDBText;
    ppDBText30: TppDBText;
    ppDetailBand2: TppDetailBand;
    ppDBText32: TppDBText;
    ppDBText33: TppDBText;
    ppDBText34: TppDBText;
    ppDBText35: TppDBText;
    pplbQtdHoras: TppLabel;
    pplbValorHoras: TppLabel;
    ppLine15: TppLine;
    ppLine16: TppLine;
    ppDBText14: TppDBText;
    ppDBText15: TppDBText;
    ppDBText28: TppDBText;
    ppDBText12: TppDBText;
    ppFooterBand2: TppFooterBand;
    ppRichText1: TppRichText;
    ppGroup2: TppGroup;
    ppGroupHeaderBand2: TppGroupHeaderBand;
    ppLabel59: TppLabel;
    ppLabel60: TppLabel;
    ppLabel61: TppLabel;
    ppLabel62: TppLabel;
    ppLabel63: TppLabel;
    ppLabel64: TppLabel;
    ppLine23: TppLine;
    ppLabel16: TppLabel;
    ppLabel22: TppLabel;
    ppLine29: TppLine;
    ppLabel58: TppLabel;
    ppLine33: TppLine;
    ppLine34: TppLine;
    ppLabel51: TppLabel;
    ppLabel20: TppLabel;
    ppGroupFooterBand2: TppGroupFooterBand;
    ppSubReport1: TppSubReport;
    ppChildReport1: TppChildReport;
    ppDetailBand3: TppDetailBand;
    ppDBText16: TppDBText;
    ppDBText17: TppDBText;
    ppDBText18: TppDBText;
    ppDBText19: TppDBText;
    ppDBText20: TppDBText;
    ppDBText21: TppDBText;
    ppDBText22: TppDBText;
    ppDBText23: TppDBText;
    ppDBText24: TppDBText;
    pplbValorDespesas: TppLabel;
    ppLine39: TppLine;
    ppLine40: TppLine;
    ppDBText25: TppDBText;
    ppGroup3: TppGroup;
    ppGroupHeaderBand3: TppGroupHeaderBand;
    ppLine35: TppLine;
    ppLabel33: TppLabel;
    ppLabel23: TppLabel;
    ppLabel24: TppLabel;
    ppLabel25: TppLabel;
    ppLabel26: TppLabel;
    ppLabel27: TppLabel;
    ppLabel30: TppLabel;
    ppLabel31: TppLabel;
    ppLabel32: TppLabel;
    ppLabel28: TppLabel;
    ppLine17: TppLine;
    ppLine37: TppLine;
    ppLine38: TppLine;
    ppLabel38: TppLabel;
    ppGroupFooterBand3: TppGroupFooterBand;
    ppLine36: TppLine;
    ppLine41: TppLine;
    ppLine42: TppLine;
    ppSubReport2: TppSubReport;
    ppChildReport2: TppChildReport;
    ppDetailBand4: TppDetailBand;
    ppDBMemo2: TppDBMemo;
    ppDBText26: TppDBText;
    ppLine43: TppLine;
    ppLine44: TppLine;
    ppLine46: TppLine;
    ppSummaryBand1: TppSummaryBand;
    ppShape11: TppShape;
    ppShape6: TppShape;
    ppLabel17: TppLabel;
    ppShape12: TppShape;
    ppLabel18: TppLabel;
    ppShape13: TppShape;
    ppLabel29: TppLabel;
    ppLabel34: TppLabel;
    pplbDataVencimento: TppLabel;
    ppShape14: TppShape;
    ppLabel35: TppLabel;
    ppLabel36: TppLabel;
    ppLabel37: TppLabel;
    pplbBanco2: TppLabel;
    pplbAgencia2: TppLabel;
    pplbConta2: TppLabel;
    pplbCNPJ2: TppLabel;
    pplbBanco: TppLabel;
    pplbAgencia: TppLabel;
    pplbConta: TppLabel;
    pplbCNPJ: TppLabel;
    pplbValorFatura: TppLabel;
    pplbValorDesconto: TppLabel;
    pplbValorTotal: TppLabel;
    ppLine18: TppLine;
    ppLine19: TppLine;
    ppLine22: TppLine;
    ppLine24: TppLine;
    ppLine25: TppLine;
    ppShape15: TppShape;
    ppLabel39: TppLabel;
    pplbValorTotalHoras: TppLabel;
    ppLine28: TppLine;
    ppShape7: TppShape;
    ppLabel48: TppLabel;
    pplbValorImposto: TppLabel;
    ppShape19: TppShape;
    ppLabel54: TppLabel;
    pplbPorcentagemImposto: TppLabel;
    ppShape20: TppShape;
    ppLabel55: TppLabel;
    pplbPorcGerencia: TppLabel;
    ppShape21: TppShape;
    ppLabel65: TppLabel;
    pplbValorGerencia: TppLabel;
    ppLine20: TppLine;
    ppLine21: TppLine;
    ppLine26: TppLine;
    ppLine27: TppLine;
    ppGroup4: TppGroup;
    ppGroupHeaderBand4: TppGroupHeaderBand;
    ppLine45: TppLine;
    ppLabel40: TppLabel;
    ppLabel41: TppLabel;
    ppLine47: TppLine;
    ppLine48: TppLine;
    ppLabel42: TppLabel;
    ppGroupFooterBand4: TppGroupFooterBand;
    ppLine49: TppLine;
    ppLine50: TppLine;
    ppLine51: TppLine;
    ppLabel43: TppLabel;
    pplbTotalKm: TppLabel;
    pplbTotalDespesas: TppLabel;
    pplbTotalValorKM: TppLabel;
    pplbTotalPedagio: TppLabel;
    pplbTotalHotel: TppLabel;
    pplbTotalEstacionamento: TppLabel;
    pplbTotalRefeicao: TppLabel;
    pplbTotalOutrasDespesas: TppLabel;
    ppLine30: TppLine;
    ppLine31: TppLine;
    ppLine32: TppLine;
    pplbSubHoras: TppLabel;
    pplbSubValorHoras: TppLabel;
    ppLabel45: TppLabel;
    qProjetoPERMITEDESPESAS: TStringField;
    ppImage3: TppImage;
    dsResponsavelProjeto: TDataSource;
    qResponsavelProjeto: TQuery;
    dsResponsabelComercial: TDataSource;
    qResponsavelComercial: TQuery;
    qResponsavelComercialIDCRMCOLABORADOR: TIntegerField;
    qResponsavelComercialNOME: TStringField;
    qResponsavelProjetoIDCRMCOLABORADOR: TIntegerField;
    qResponsavelProjetoNOME: TStringField;
    qProjetoIDCOMERCIAL: TIntegerField;
    qVisaoRatDIASVENCIMENTO: TIntegerField;
    ppLabelPREVISAO: TppLabel;
    qFilial3: TQuery;
    dsFilial3: TDataSource;
    qFilial3IDCRMFILIAL: TIntegerField;
    qFilial3CODCOLIGADA: TIntegerField;
    qFilial3NOME: TStringField;
    qFilial3REPASSEIMPOSTO: TFloatField;
    qFilial3USUARIOCRIACAO: TStringField;
    qFilial3DATACRIACAO: TDateTimeField;
    qFilial3USUARIOALTERACAO: TStringField;
    qFilial3DATAALTERACAO: TDateTimeField;
    qFilial3FLAGAGENDA: TStringField;
    qFilial3FLAGGRAFICOHORAS: TStringField;
    qProjetoIDCRMFILIAL: TIntegerField;
    qRatNUMEROCHAMADO: TIntegerField;
    qVisaoRatNUMEROCHAMADO: TIntegerField;
    qVisaoRatFaturadoNUMEROCHAMADO: TIntegerField;
    qFaturaPERCENTUALGERENCIA: TBCDField;
    qFaturaVALORGERENCIA: TBCDField;
    qFaturaVALORFATURA: TBCDField;
    qColaboradorATIVO: TStringField;
    qColaboradorIDCRMUSUARIO: TStringField;
    qColaboradorCUSTOMEDIOHORA: TFloatField;
    qColaboradorIDCRMFILIAL: TIntegerField;
    qColaboradorPARTICIPAGRAFICO: TStringField;
    qColaboradorAPELIDO: TStringField;
    qColaboradorFLAGREPASSE: TStringField;
    qColaboradorRECEBEAGENDA: TStringField;
    qColaboradorFLAGRESUMOCOMISSAO: TStringField;
    qColaboradorTIPOCOMISSIONAMENTO: TStringField;
    qSQLIDCRMPROJETO: TIntegerField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qClienteAfterScroll(DataSet: TDataSet);
    procedure qClienteAfterOpen(DataSet: TDataSet);
    procedure qVisaoRatAfterOpen(DataSet: TDataSet);
    procedure qVisaoRatAfterScroll(DataSet: TDataSet);
    procedure qRatAfterInsert(DataSet: TDataSet);
    procedure qRatIDCRMCLIENTEChange(Sender: TField);
    procedure qRatAfterScroll(DataSet: TDataSet);
    procedure qRatItemAfterInsert(DataSet: TDataSet);
    procedure qRatItemBeforePost(DataSet: TDataSet);
    procedure ppGroupHeaderBand1BeforePrint(Sender: TObject);
    procedure ppDetailBand3BeforeGenerate(Sender: TObject);
    procedure ppSummaryBand1BeforeGenerate(Sender: TObject);
    procedure ppDetailBand2BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand2BeforeGenerate(Sender: TObject);
    procedure ppGroupFooterBand3BeforeGenerate(Sender: TObject);
    procedure qFaturaAfterScroll(DataSet: TDataSet);
    procedure qFaturaAfterOpen(DataSet: TDataSet);
    procedure qVisaoRatFaturadoAfterOpen(DataSet: TDataSet);
    procedure ChecaEdicaoRat;
    procedure qRatBeforePost(DataSet: TDataSet);
    procedure pprFaturaRatBeforePrint(Sender: TObject);
    procedure qRatAfterPost(DataSet: TDataSet);
    procedure ppGroupHeaderBand3BeforeGenerate(Sender: TObject);
    procedure ppGroupHeaderBand2BeforeGenerate(Sender: TObject);
    procedure ppHeaderBand2BeforeGenerate(Sender: TObject);
    procedure dsVisaoRatDataChange(Sender: TObject; Field: TField);
    procedure dsVisaoRatFaturadoDataChange(Sender: TObject; Field: TField);
    procedure qVisaoRatCalcFields(DataSet: TDataSet);
    procedure qVisaoRatFaturadoCalcFields(DataSet: TDataSet);
    procedure qProjetoAfterOpen(DataSet: TDataSet);
    procedure qRatIDCRMPROJETOChange(Sender: TField);
    procedure qRatIDCRMCOLABORADORChange(Sender: TField);
  private
    { Private declarations }
  public
    { Public declarations }
    SQLRat, SQLRat2, SQLFatura, TipoPagto : String;
    ValorDesconto, ValorHoras, ValorDespesas, TotalQtdHoras, TotalKM, ValorTotalKM,
    ValorTotalPedagio, ValorTotalHotel, ValorEstacionamento, ValorTotalOutras,
    ValorTotalAlimentacao : Real;
    DataVencimento : TDateTime;
    qRatScroll, qVisaoRatScroll, qVisaoRatFaturadoScroll, impressaoPrevisao : Boolean;
  end;

var
  dmRat: TdmRat;

implementation

uses uMain, uVisaoRat, uFuncCustom, uCadastroRat, uFiltroFatura, uDM;

{$R *.dfm}

procedure TdmRat.DataModuleCreate(Sender: TObject);
begin
  impressaoPrevisao := False;
  TipoPagto := '';

  qRatScroll := True;
  qVisaoRatScroll := True;
  qVisaoRatFaturadoScroll := True;

  SQLRat := ' SELECT A.*, ' +
            '        ISNULL(A.HORARIOTRANSLADO, 0) TRANSLADO, ' +
            '        CAST(((A.HORAFIM - A.HORAINICIO) - A.INTERVALO) AS DATETIME) HORAS, ' +
            '        B.NOME NOMECLIENTE, ' +
            '        C.NOME NOMECOLABORADOR, ' +
            '        C.IDCRMFILIAL FILIALCOLABORADOR, ' +
            '        D.NOME NOMEPROJETO, ' +
            '        D.DIASVENCIMENTO ' +
            '   FROM CRMRAT A, ' +
            '        CRMCLIENTE B, ' +
            '        CRMCOLABORADOR C, ' +
            '        CRMPROJETO D ' +
            ' WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
            '   AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
            '   AND A.CODCOLIGADA = B.CODCOLIGADA ' +
            '   AND A.IDCRMCOLABORADOR = C.IDCRMCOLABORADOR ' +
            '   AND A.CODCOLIGADA = C.CODCOLIGADA ' +
            '   AND A.CODCOLIGADA = D.CODCOLIGADA ' +
            '   AND A.IDCRMPROJETO = D.IDCRMPROJETO ';

  SQLRat2 := ' SELECT * FROM CRMRAT A WHERE 1 = 1 ';

  SQLFatura := ' SELECT B.IDCRMFATURA, ' +
               '        MAX(C.NOME) CLIENTE, ' +
               '        MAX(B.DATAVENCIMENTO) DATAVENCIMENTO, ' +
               '        MAX(B.VALORTOTAL) VALORTOTAL, ' +
               '        MAX(B.VALORDESCONTO) VALORDESCONTO, ' +
               '        MAX(B.VALORIMPOSTO) VALORIMPOSTO, ' +
               '        MAX(B.VALORLIQUIDO) VALORLIQUIDO, ' +
               '        MAX(B.PERCENTUALGERENCIA) PERCENTUALGERENCIA, ' +
               '        MAX(B.VALORGERENCIA) VALORGERENCIA, ' +
               '        MAX(B.VALORFATURA) VALORFATURA ' +
               '   FROM CRMRAT A, ' +
               '        CRMFATURA B, ' +
               '        CRMCLIENTE C ' +
               '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.IDCRMRAT = B.IDCRMRAT ' +
               '    AND A.STATUS = ''F'' ' +
               '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
               '    AND A.IDCRMCLIENTE = C.IDCRMCLIENTE ';
//               ' GROUP BY B.IDCRMFATURA ';

  qCliente2.Close;
  qCliente2.SQL.Clear;
  qCLiente2.SQL.Add(' SELECT * FROM CRMCLIENTE WHERE CODCOLIGADA = :CODCOLIGADA  AND ((ISNULL(FLAGATIVO, ''N'') = ''S'') OR (IDCRMCLIENTE = :IDCRMCLIENTE)) ');

  if Trim(DM.FiltroColaboradorCliente) <> '' then
    qCliente2.SQL.Add(' AND IDCRMCLIENTE IN (' + DM.FiltroColaboradorCliente + ')');

  qCliente2.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qCliente2.ParamByName('IDCRMCLIENTE').AsInteger := -1;
  qCliente2.Open;

  qColaborador2.Close;
  qColaborador2.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qColaborador2.Open;

  qProjeto.Close;
  qProjeto.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qProjeto.ParamByName('IDCRMCLIENTE').AsInteger := qCliente2IDCRMCLIENTE.Value;
  qProjeto.ParamByName('IDCRMFILIAL').AsInteger := qColaboradorIDCRMFILIAL.AsInteger;
  qProjeto.Open;

  qCliente.Close;
  qCliente.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qCliente.Open;

  qFilial2.Close;
  qFilial2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial2.Open;

  qFilial3.Close;
  qFilial3.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial3.Open;

  fVisaoRat.CarregaRats;

  qFatura.Close;
  qFatura.SQL.Clear;
  qFatura.SQL.Add(SQLFatura);
  qFatura.SQL.Add(' AND 1 = 2 ');
  qFatura.SQL.Add(' GROUP BY B.IDCRMFATURA ');
  qFatura.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFatura.Open;

  fVisaoRat.CarregaRatsFaturados;
end;

procedure TdmRat.qClienteAfterScroll(DataSet: TDataSet);
begin
  if fVisaoRat <> Nil then
  begin
    with fVisaoRat do
    begin
      DiferencaFilialRatSelecionada := False;
      DiferencaProjetoRatSelecionado := False;
      CarregaRats;
    end;
  end;

  qCliente2.Close;
  qCliente2.SQL.Clear;
  qCLiente2.SQL.Add(' SELECT * FROM CRMCLIENTE WHERE CODCOLIGADA = :CODCOLIGADA  AND ((ISNULL(FLAGATIVO, ''N'') = ''S'') OR (IDCRMCLIENTE = :IDCRMCLIENTE)) ');

  if Trim(DM.FiltroColaboradorCliente) <> '' then
    qCliente2.SQL.Add(' AND IDCRMCLIENTE IN (' + DM.FiltroColaboradorCliente + ')');

  qCliente2.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qCliente2.ParamByName('IDCRMCLIENTE').AsInteger := qClienteIDCRMCLIENTE.AsInteger;
  qCliente2.Open;
end;

procedure TdmRat.qClienteAfterOpen(DataSet: TDataSet);
begin
  if fVisaoRat <> Nil then
    fVisaoRat.lbTotalCliente.Caption := IntToStr(qCliente.RecordCount) + ' Cliente(s) listado(s)';
end;

procedure TdmRat.qVisaoRatAfterOpen(DataSet: TDataSet);
var QuantidadeHoras, QuantidadeHorasTotal : Real;
    TotalHorasExibicao : String;
begin
  qVisaoRatScroll := False;
  qVisaoRat.DisableControls;

  QuantidadeHoras := 0;
  QuantidadeHorasTotal := 0;

  while not qVisaoRat.Eof do
  begin
    FormataHorario(qVisaoRatHORAINICIO.Value, qVisaoRatINTERVALO.Value, qVisaoRatHORAFIM.Value, QuantidadeHoras);

    QuantidadeHorasTotal := QuantidadeHorasTotal + QuantidadeHoras;

    qVisaoRat.Next;
  end;

  qVisaoRatScroll := True;
  
  qVisaoRat.First;
  qVisaoRat.EnableControls;

  //if Frac(QuantidadeHorasTotal ) = 0.00 then
    //TotalHorasExibicao := FloatToStr(QuantidadeHorasTotal) + ':00'
  //else
    //TotalHorasExibicao := FloatToStr(Trunc(QuantidadeHorasTotal)) + ':30';
  TotalHorasExibicao := FormataHora(QuantidadeHorasTotal);  

  if fVisaoRat <> Nil then
  begin
    fVisaoRat.lbTotalRat.Caption := IntToStr(qVisaoRat.RecordCount) + ' Rat(s) listado(s) totalizando ' + TotalHorasExibicao + ' hora(s)';

    if qVisaoRat.IsEmpty then
      fVisaoRat.dbRat.PopupMenu := Nil
    else if (UsuarioAlteraRatdeOutros = 'S') then
      fVisaoRat.dbRat.PopupMenu := fVisaoRat.ppmNaoFaturado
    else
      fVisaoRat.dbRat.PopupMenu := fVisaoRat.ppmNaoFaturado2;
  end;

  qRat.Close;
  qRat.SQL.Clear;
  qRat.SQL.Add(SQLRat2);
  qRat.SQL.Add(' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCLIENTE = ' + IntToStr(qClienteIDCRMCLIENTE.AsInteger));
  qRat.SQL.Add(' AND DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', fVisaoRat.dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', fVisaoRat.dtFim.Date)));
  qRat.Open;
end;

procedure TdmRat.qVisaoRatAfterScroll(DataSet: TDataSet);
begin
  if not qVisaoRatScroll then
    Exit;

  if not qVisaoRat.IsEmpty then
    qRat.Locate('IDCRMRAT;CODCOLIGADA', varArrayOf([qVisaoRatIDCRMRAT.Value, Fmain.Empresa]), []);
end;

procedure TdmRat.qRatAfterInsert(DataSet: TDataSet);
begin
  qRatScroll := False;

  qRatIDCRMRAT.Value := PegaProximoIDAutoInc('RAT');
//  qRatDATA.Value := Date();
  qRatCODCOLIGADA.Value := fMain.Empresa;
  qRatSTATUS.Value := 'N';
  qRatTIPO.Value := 'I';
  qRatKMDESLOCAMENTO.Value := 0;
  qRatVALORPEDAGIO.Value := 0;
  qRatVALORALIMENTACAO.Value := 0;
  qRatVALORHOTEL.Value := 0;
  qRatVALORESTACIONAMENTO.Value := 0;
  qRatOUTRASDESPESAS.Value := 0;
  qRatUSUARIOCRIACAO.Value := fMain.Usuario;
  qRatDATACRIACAO.Value := Now();
  qRatFLAGENVIOEMAIL.Value := 'N';
  qRatFLAGDEFAULTPROJETO.Value := 'N';

  if (not qCliente.IsEmpty) and (ClienteAtivo(qClienteIDCRMCLIENTE.AsInteger)) then
    qRatIDCRMCLIENTE.Value := qClienteIDCRMCLIENTE.Value;

  qRatScroll := True;
end;

procedure TdmRat.qRatIDCRMCLIENTEChange(Sender: TField);
begin
  qRatIDCRMPROJETO.AsString := '';

  qProjeto.Close;
  qProjeto.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qProjeto.ParamByName('IDCRMCLIENTE').AsInteger := qCliente2IDCRMCLIENTE.AsInteger;
  qProjeto.ParamByName('IDCRMFILIAL').AsInteger := qColaboradorIDCRMFILIAL.AsInteger;
  qProjeto.Open;
end;

procedure TdmRat.qRatAfterScroll(DataSet: TDataSet);
begin
  if not qRatScroll then
    Exit;

  qRatItem.Close;
  qRatItem.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qRatItem.ParamByName('IDCRMRAT').Value := qRatIDCRMRAT.Value;
  qRatItem.Open;

  if fCadastroRat <> Nil then
    with fCadastroRat do
    begin
      dtInicio.OnChange := Nil;
      dtFim.OnChange := Nil;

      lcbColaborador.ReadOnly := False;
      dbColaborador.ReadOnly := False;

      try
        edMinutoTermino.Text := FormatDateTime('NN', qRatHORAFIM.Value);
        MinutoTermino := StrToInt(FormatDateTime('NN', qRatHORAFIM.Value));

        edHoraTermino.Text := FormatDateTime('HH', qRatHORAFIM.Value);
        HoraTermino := StrToInt(FormatDateTime('HH', qRatHORAFIM.Value));

        edMinutoIntervalo.Text := FormatDateTime('NN', qRatINTERVALO.Value);
        MinutoIntervalo := StrToInt(FormatDateTime('NN', qRatINTERVALO.Value));

        edHoraIntervalo.Text := FormatDateTime('HH', qRatINTERVALO.Value);
        HoraIntervalo := StrToInt(FormatDateTime('HH', qRatINTERVALO.Value));

        edMinutoInicio.Text := FormatDateTime('NN', qRatHORAINICIO.Value);
        MinutoInicio := StrToInt(FormatDateTime('NN', qRatHORAINICIO.Value));

        edHoraInicio.Text := FormatDateTime('HH', qRatHORAINICIO.Value);
        HoraInicio := StrToInt(FormatDateTime('HH', qRatHORAINICIO.Value));
      except
        edHoraInicio.Clear;
        edMinutoInicio.Clear;
        edHoraInicio.Clear;
        edMinutoIntervalo.Clear;
        edHoraTermino.Clear;
        edHoraTermino.Clear;
      end;

      if qRatTIPO.Value = 'E' then
        cbTipoRat.ItemIndex := 0
      else
        cbTipoRat.ItemIndex := 1;

      dbOutrasDespesas.ReadOnly := qRatFLAGDEFAULTPROJETO.AsString = 'S';
      dbObs.ReadOnly := qRatFLAGDEFAULTPROJETO.AsString = 'S';

      ChecaTipoRat;

      ContabilizaHoras;

      dtInicio.OnChange := dtInicioChange;
      dtFim.OnChange := dtFimChange;

      ChecaMudancaoUsuario;
    end;
end;

procedure TdmRat.qRatItemAfterInsert(DataSet: TDataSet);
begin
  qRatItemIDCRMRATITEM.Value := PegaProximoIDAutoInc('RATITEM');
  qRatItemIDCRMRAT.Value := qRatIDCRMRAT.Value;
  qRatItemCODCOLIGADA.Value := fMain.Empresa;
  qRatItemUSUARIOCRIACAO.Value := fMain.Usuario;
  qRatItemDATACRIACAO.Value := Now();
end;

procedure TdmRat.qRatItemBeforePost(DataSet: TDataSet);
begin
  qRatItemUSUARIOALTERACAO.Value := fMain.Usuario;
  qRatItemDATAALTERACAO.Value := Now();
end;

procedure TdmRat.ppGroupHeaderBand1BeforePrint(Sender: TObject);
var QtdHoras : Real;
begin
  pplTotalHoras.Caption := FormataHorario(qRelRatHORAINICIO.Value, qRelRatINTERVALO.Value, qRelRatHORAFIM.Value, QtdHoras, qRelRatHORARIOTRANSLADO.Value);
end;

procedure TdmRat.ppDetailBand3BeforeGenerate(Sender: TObject);
begin
  if Trim(qSQLOBSERVACAO.Value) = '' then
    ppDetailBand3.Height := 4.233
  else
    ppDetailBand3.Height := 8.731;

  TotalKM := TotalKM + qSQLKM.Value;
  ValorTotalKM := ValorTotalKM + qSQLVLRTOTALKM.Value;
  ValorTotalPedagio := ValorTotalPedagio + qSQLPEDAGIO.Value;
  ValorTotalHotel := ValorTotalHotel + qSQLHOTEL.Value;
  ValorEstacionamento := ValorEstacionamento + qSQLVALORESTACIONAMENTO.Value;
  ValorTotalOutras := ValorTotalOutras + qSQLOUTRASDESPESAS.Value;
  ValorTotalAlimentacao := ValorTotalAlimentacao + qSQLALIMENTACAO.Value;

  ValorDespesas :=  qSQLVLRTOTALKM.Value + qSQLPEDAGIO.Value + qSQLHOTEL.Value +
                    qSQLVALORESTACIONAMENTO.Value + qSQLALIMENTACAO.Value + qSQLOUTRASDESPESAS.Value;

  pplbValorDespesas.Caption := FormatFloat('###,###,##0.00', ValorDespesas);
end;
                               
procedure TdmRat.ppSummaryBand1BeforeGenerate(Sender: TObject);
var ValorFaturaSemImposto, ValorImposto, ValorGerencia, ValorFatura : Real;
begin
//  pplbValorTotalHoras.Caption := FormatFloat('###,###,##0.00', ValorHoras);

  pplbValorTotalHoras.Caption := pplbSubHoras.Caption;

  ValorGerencia :=  ((ValorHoras * qSQLPORCENTAGEMGERENCIAL.AsFloat) / 100);

  ValorDespesas := ValorTotalKM + ValorTotalPedagio + ValorTotalHotel +
                   ValorEstacionamento + ValorTotalOutras + ValorTotalAlimentacao;

  pplbValorTotal.Caption := FormatFloat('###,###,##0.00', ValorHoras + ValorDespesas);

  pplbValorDesconto.Caption := FormatFloat('###,###,##0.00', ValorDesconto);

  ValorFaturaSemImposto := (ValorHoras + ValorDespesas + ValorGerencia) - ValorDesconto;

  pplbPorcentagemImposto.Caption := FormatFloat('###,###,##0.00', 0);

  if qSQLREPASSAIMPOSTO.Value = 'S' then
  begin
    if qSQLREPASSEIMPOSTO.Value <> 0 then
    begin
      ValorImposto :=  (ValorFaturaSemImposto / ((100 - qSQLREPASSEIMPOSTO.Value) / 100)) - ValorFaturaSemImposto;
      pplbPorcentagemImposto.Caption := FormatFloat('###,###,##0.00', qSQLREPASSEIMPOSTO.AsFloat);
    end
    else
      ValorImposto := 0;
  end
  else
    ValorImposto := 0;

  ppLabel37.Caption := TipoPagto;

  pplbValorImposto.Caption := FormatFloat('###,###,##0.00', ValorImposto);

  pplbPorcGerencia.Caption := FormatFloat('###,##0.00', qSQLPORCENTAGEMGERENCIAL.AsFloat);
  pplbValorGerencia.Caption := FormatFloat('###,##0.00', ValorGerencia);

  ValorFatura := ValorFaturaSemImposto + ValorImposto;
  ValorFatura := ValorFatura + ((ValorFatura * RetornaValorHoraComissao(qSQLCODCOLIGADA.AsInteger, qSQLIDCRMFILIAL.AsInteger, qSQLIDCRMPROJETO.AsInteger)) / 100);

  pplbValorFatura.Caption := FormatFloat('###,###,##0.00', ValorFatura);

  if fFiltroFatura.Faturando then
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' UPDATE CRMFATURA SET VALORTOTAL = ' + StringReplace(StringReplace(FloatToStr(ValorHoras + ValorDespesas), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ', ' +
                 '                      VALORDESCONTO = ' + StringReplace(StringReplace(FloatToStr(ValorDesconto), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ', ' +
                 '                      VALORLIQUIDO = ' + StringReplace(StringReplace(FloatToStr((ValorHoras + ValorDespesas + ValorImposto) - ValorDesconto), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ', ' +
                 '                      VALORIMPOSTO = ' + StringReplace(StringReplace(FloatToStr(ValorImposto), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ', ' +
                 '                      PERCENTUALGERENCIA = ' + StringReplace(StringReplace(FloatToStr(qSQLPORCENTAGEMGERENCIAL.AsFloat), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ', ' +
                 '                      VALORGERENCIA = ' + StringReplace(StringReplace(FloatToStr(ValorGerencia), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ', ' +
                 '                      VALORFATURA = ' + StringReplace(StringReplace(FloatToStr(ValorFatura), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ', ' +
                 '                      DATAVENCIMENTO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY', DataVencimento)) +
                 '  WHERE CODCOLIGADA = ' + qSQLCODCOLIGADA.AsString +
                 '    AND IDCRMFATURA = ' + fFiltroFatura.IdFatura);
    qAux.ExecSQL;
  end;
end;

procedure TdmRat.ppDetailBand2BeforeGenerate(Sender: TObject);
var QtdHoras, ValorRat, ValorImpostoIndividual, ValorHoraIndividual, ValorDespesasIndividual : Real;
begin
  QtdHoras := 0;
  ValorRat := 0;
  ValorImpostoIndividual := 0;
  ValorHoraIndividual := 0;
  ValorDespesasIndividual := 0;

  pplbQtdHoras.Caption := FormataHorario(qSQLHORAINI.Value, qSQLALMOCO.Value, qSQLHORAFIM.Value, QtdHoras, qSQLHORARIOTRANSLADO.Value);

  TotalQtdHoras := TotalQtdHoras + QtdHoras;

  if qSQLFLAGPROJETODIARIO.AsString = 'S' then
  begin
    if qSQLFLAGVALORDIARIORATEADO.AsString = 'S' then
    begin
      ValorHoras := ValorHoras + (qSQLVALORDIARIO.AsFloat / qSQLQTDRATS.AsInteger);
      pplbValorHoras.Caption := FormatFloat('###,###,##0.00', qSQLVALORDIARIO.AsFloat / qSQLQTDRATS.AsInteger);
    end
    else
    begin
      ValorHoras := ValorHoras + qSQLVALORDIARIO.AsFloat;
      pplbValorHoras.Caption := FormatFloat('###,###,##0.00', qSQLVALORDIARIO.AsFloat);
    end;
  end
  else
  begin
    ValorHoras := ValorHoras + (QtdHoras * qSQLVALORHORA.Value);
    pplbValorHoras.Caption := FormatFloat('###,###,##0.00', QtdHoras * qSQLVALORHORA.Value);
  end;


  if fFiltroFatura.Faturando then
  begin
    ValorHoraIndividual := (QtdHoras * qSQLVALORHORA.Value);
    ValorDespesasIndividual := qSQLVLRTOTALKM.Value + qSQLPEDAGIO.Value + qSQLHOTEL.Value +
                               qSQLVALORESTACIONAMENTO.Value + qSQLALIMENTACAO.Value + qSQLOUTRASDESPESAS.Value;

    ValorRat := ValorHoraIndividual + ValorDespesasIndividual;

    ValorImpostoIndividual := (ValorRat / ((100 - qSQLREPASSEIMPOSTO.AsFloat) / 100)) - ValorRat;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' UPDATE CRMRAT SET PORCENTAGEMIMPOSTO = ' + StringReplace(StringReplace(qSQLREPASSEIMPOSTO.AsString, '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ', ' +
                 '                   VALORIMPOSTO = ' + StringReplace(StringReplace(FloatToStr(ValorImpostoIndividual), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll]) + ', ' +
                 '                   CUSTOHORA = ' + StringReplace(StringReplace(qSQLVALORHORA.AsString, '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])  + ', ' +
                 '                   VALORHORAS = ' + StringReplace(StringReplace(FloatToStr(ValorHoraIndividual), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])  + ', ' +
                 '                   VALORLIQUIDO = ' + StringReplace(StringReplace(FloatToStr(ValorRat - ValorImpostoIndividual), '.', '', [rfReplaceAll]), ',', '.', [rfReplaceAll])  +
                 '  WHERE CODCOLIGADA = ' + qSQLCODCOLIGADA.AsString +
                 '    AND IDCRMRAT = ' + IntToStr(qSQLIDCRMRAT.AsInteger));
    qAux.ExecSQL;
  end;
end;

procedure TdmRat.ppGroupFooterBand2BeforeGenerate(Sender: TObject);
begin
  pplbSubHoras.Caption := FormataHora(TotalQtdHoras);
  pplbSubValorHoras.Caption := FormatFloat('###,###,##0.00', ValorHoras);
end;

procedure TdmRat.ppGroupFooterBand3BeforeGenerate(Sender: TObject);
begin
  pplbTotalKm.Caption := FormatFloat('###0', TotalKM);
  pplbTotalValorKM.Caption := FormatFloat('###,###,##0.00', ValorTotalKM);
  pplbTotalPedagio.Caption := FormatFloat('###,###,##0.00', ValorTotalPedagio);
  pplbTotalHotel.Caption := FormatFloat('###,###,##0.00', ValorTotalHotel);
  pplbTotalEstacionamento.Caption := FormatFloat('###,###,##0.00', ValorEstacionamento);
  pplbTotalOutrasDespesas.Caption := FormatFloat('###,###,##0.00', ValorTotalOutras);
  pplbTotalRefeicao.Caption := FormatFloat('###,###,##0.00', ValorTotalAlimentacao);

  pplbTotalDespesas.Caption := FormatFloat('###,###,##0.00', ValorTotalKM +
                                                             ValorTotalPedagio +
                                                             ValorTotalHotel +
                                                             ValorEstacionamento +
                                                             ValorTotalOutras +
                                                             ValorTotalAlimentacao);
end;

procedure TdmRat.qFaturaAfterScroll(DataSet: TDataSet);
begin
  if fVisaoRat <> Nil then
    fVisaoRat.CarregaRatsFaturados;
end;

procedure TdmRat.qFaturaAfterOpen(DataSet: TDataSet);
begin
  if fVisaoRat <> Nil then
    fVisaoRat.lbTotalFatura.Caption := IntToStr(qFatura.RecordCount) + ' Fatura(s) listada(s)';
end;

procedure TdmRat.qVisaoRatFaturadoAfterOpen(DataSet: TDataSet);
var QuantidadeHoras, QuantidadeHorasTotal : Real;
    TotalHorasExibicao : String;
begin
  qVisaoRatFaturadoScroll := False;
  qVisaoRatFaturado.DisableControls;

  QuantidadeHoras := 0;
  QuantidadeHorasTotal := 0;

  while not qVisaoRatFaturado.Eof do
  begin
    FormataHorario(qVisaoRatFaturadoHORAINICIO.Value, qVisaoRatFaturadoINTERVALO.Value, qVisaoRatFaturadoHORAFIM.Value, QuantidadeHoras);

    QuantidadeHorasTotal := QuantidadeHorasTotal + QuantidadeHoras;

    qVisaoRatFaturado.Next;
  end;

  qVisaoRatFaturadoScroll := True;
  
  qVisaoRatFaturado.First;
  qVisaoRatFaturado.EnableControls;

  //if Frac(QuantidadeHorasTotal ) = 0.00 then
    //TotalHorasExibicao := FloatToStr(QuantidadeHorasTotal) + ':00'
  //else
    //TotalHorasExibicao := FloatToStr(Trunc(QuantidadeHorasTotal)) + ':30';
  TotalHorasExibicao := FormataHora(QuantidadeHorasTotal);  

  if fVisaoRat <> Nil then
  begin
    fVisaoRat.lbTotalRatFaturado.Caption := IntToStr(qVisaoRatFaturado.RecordCount) + ' Rat(s) listado(s) totalizando ' + TotalHorasExibicao + ' hora(s)';

    if qVisaoRatFaturado.IsEmpty then
      fVisaoRat.dbRatFatura.PopupMenu := Nil
    else if (UsuarioAlteraRatdeOutros = 'S') then
      fVisaoRat.dbRatFatura.PopupMenu := fVisaoRat.ppmFaturado
    else
      fVisaoRat.dbRatFatura.PopupMenu := fVisaoRat.ppmFaturado2;
  end;
end;

procedure TdmRat.ChecaEdicaoRat;
var i : Integer;
begin
  with dmRat do
  begin
    if qRatSTATUS.Value = 'F' then
    begin
      for i := 0 to Pred(qRat.FieldCount) do
        qRat.Fields[i].ReadOnly := True;

      if fCadastroRat <> Nil then
        with fCadastroRat do
        begin
          cbTipoRat.Enabled := False;

          btAumentaHoraInicio.Enabled := False;
          btDiminuiHoraInicio.Enabled := False;
          btAumentaMinutoInicio.Enabled := False;
          btDiminuiMinutoInicio.Enabled := False;

          btAumentaHoraIntervalo.Enabled := False;
          btDiminuiHoraIntervalo.Enabled := False;
          btAumentaMinutoIntervalo.Enabled := False;
          btDiminuiMinutoIntervalo.Enabled := False;

          btAumentaHoraFim.Enabled := False;
          btDiminuiHoraFim.Enabled := False;
          btAumentaMinutoFim.Enabled := False;
          btDiminuiMinutoFim.Enabled := False;

          btIncluiTarefa.Enabled := False;
          btEditaTarefa.Enabled := False;
          btExcluiTarefa.Enabled := False;
        end;
    end
    else
    begin
      for i := 0 to Pred(qRat.FieldCount) do
        qRat.Fields[i].ReadOnly := False;

      if fCadastroRat <> Nil then
        with fCadastroRat do
        begin
          cbTipoRat.Enabled := True;

          btAumentaHoraInicio.Enabled := True;
          btDiminuiHoraInicio.Enabled := True;
          btAumentaMinutoInicio.Enabled := True;
          btDiminuiMinutoInicio.Enabled := True;

          btAumentaHoraIntervalo.Enabled := True;
          btDiminuiHoraIntervalo.Enabled := True;
          btAumentaMinutoIntervalo.Enabled := True;
          btDiminuiMinutoIntervalo.Enabled := True;

          btAumentaHoraFim.Enabled := True;
          btDiminuiHoraFim.Enabled := True;
          btAumentaMinutoFim.Enabled := True;
          btDiminuiMinutoFim.Enabled := True;

          btIncluiTarefa.Enabled := True;
          btEditaTarefa.Enabled := True;
          btExcluiTarefa.Enabled := True;
        end;
    end;
  end;
end;

procedure TdmRat.qRatBeforePost(DataSet: TDataSet);
begin
  qRatUSUARIOALTERACAO.Value := fMain.Usuario;
  qRatDATAALTERACAO.Value := Now();
end;

procedure TdmRat.pprFaturaRatBeforePrint(Sender: TObject);
begin
  ValorHoras := 0;
  ValorDespesas := 0;
  TotalQtdHoras := 0;
  TotalKM := 0;
  ValorTotalKM := 0;
  ValorTotalPedagio := 0;
  ValorTotalHotel := 0;
  ValorEstacionamento := 0;
  ValorTotalOutras := 0;
  ValorTotalAlimentacao := 0;

  if (impressaoPrevisao) then
  begin
    ppLabelPREVISAO.Visible := true;
    ppLabelPREVISAO.Transparent := false;
  end
  else
  begin
    ppLabelPREVISAO.Visible := false;
    ppLabelPREVISAO.Transparent := true;
  end;
end;

procedure TdmRat.qRatAfterPost(DataSet: TDataSet);
begin
  qRat.Close;
  qRat.SQL.Clear;
  qRat.SQL.Add(SQLRat2);
  qRat.SQL.Add(' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCLIENTE = ' + IntToStr(qClienteIDCRMCLIENTE.AsInteger));
  qRat.SQL.Add(' AND DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', fVisaoRat.dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', fVisaoRat.dtFim.Date)));
  qRat.Open;
end;

procedure TdmRat.ppGroupHeaderBand3BeforeGenerate(Sender: TObject);
begin
  TotalKM := 0;
  ValorTotalKM := 0;
  ValorTotalPedagio := 0;
  ValorTotalHotel := 0;
  ValorEstacionamento := 0;
  ValorTotalOutras := 0;
  ValorTotalAlimentacao := 0;
  ValorDespesas :=  0;
end;

procedure TdmRat.ppGroupHeaderBand2BeforeGenerate(Sender: TObject);
begin
  ValorHoras := 0;
  ValorDespesas := 0;
  TotalQtdHoras := 0;
end;

procedure TdmRat.ppHeaderBand2BeforeGenerate(Sender: TObject);
begin
  if qSQLFLAGNF.Value = 'S' then
    pplbTipoFatura.Caption := 'C'
  else
    pplbTipoFatura.Caption := 'S';
end;

procedure TdmRat.dsVisaoRatDataChange(Sender: TObject; Field: TField);
begin
  if fVisaoRat <> Nil then
    if qVisaoRatRATFATURA.Value = 'N' then
    begin
      fVisaoRat.DesconsiderarRatFaturamento1.Caption := 'Considerar Rat(s)';
      fVisaoRat.DesconsiderarRatFaturamento1.ImageIndex :=  9;
      fVisaoRat.DesconsiderarRatFaturamento1.Tag := 0;
    end
    else
    begin
      fVisaoRat.DesconsiderarRatFaturamento1.Caption := 'Desconsiderar Rat(s)';
      fVisaoRat.DesconsiderarRatFaturamento1.ImageIndex :=  8;
      fVisaoRat.DesconsiderarRatFaturamento1.Tag := 1;
    end;
end;

procedure TdmRat.dsVisaoRatFaturadoDataChange(Sender: TObject;
  Field: TField);
begin
  if fVisaoRat <> Nil then
    if qVisaoRatFaturadoRATFATURA.Value = 'N' then
    begin
      fVisaoRat.DesconsiderarRatFaturamento2.Caption := 'Considerar Rat(s)';
      fVisaoRat.DesconsiderarRatFaturamento2.ImageIndex :=  9;
      fVisaoRat.DesconsiderarRatFaturamento2.Tag := 0;
    end
    else
    begin
      fVisaoRat.DesconsiderarRatFaturamento2.Caption := 'Desconsiderar Rat(s)';
      fVisaoRat.DesconsiderarRatFaturamento2.ImageIndex :=  8;
      fVisaoRat.DesconsiderarRatFaturamento2.Tag := 1;
    end;
end;

procedure TdmRat.qVisaoRatCalcFields(DataSet: TDataSet);
begin
  qVisaoRatHORASTRANSLADO.Value := FormataHora(qVisaoRatQTDHORASTRANSLADO.Value);
  qVisaoRatHORASTOTAL.Value := FormataHora(qVisaoRatQTDHORAS.Value);
end;

procedure TdmRat.qVisaoRatFaturadoCalcFields(DataSet: TDataSet);
begin
  qVisaoRatFaturadoHORASTRANSLADO.Value := FormataHora(qVisaoRatFaturadoQTDHORASTRANSLADO.Value);
  qVisaoRatFaturadoHORASTOTAL.Value := FormataHora(qVisaoRatFaturadoQTDHORAS.Value);
end;

procedure TdmRat.qProjetoAfterOpen(DataSet: TDataSet);
begin
  qResponsavelProjeto.Close;
  qResponsavelProjeto.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qResponsavelProjeto.Open;

  qResponsavelComercial.Close;
  qResponsavelComercial.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qResponsavelComercial.Open;
end;

procedure TdmRat.qRatIDCRMPROJETOChange(Sender: TField);
begin
  if fCadastroRat <> Nil then
  begin
    if (qFilial3.Locate('IDCRMFILIAL', qProjetoIDCRMFILIAL.AsInteger, [loCaseInsensitive, loPartialKey])) and (qRatIDCRMPROJETO.AsInteger <> 0) then
      fCadastroRat.lcbFilial.KeyValue := qProjetoIDCRMFILIAL.AsInteger
    else
      fCadastroRat.lcbFilial.KeyValue := -1;
  end;
end;

procedure TdmRat.qRatIDCRMCOLABORADORChange(Sender: TField);
begin
  qRatIDCRMPROJETO.Clear;
  
  qProjeto.Close;
  qProjeto.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qProjeto.ParamByName('IDCRMCLIENTE').AsInteger := qCliente2IDCRMCLIENTE.AsInteger;
  qProjeto.ParamByName('IDCRMFILIAL').AsInteger := qColaboradorIDCRMFILIAL.AsInteger;
  qProjeto.Open;
end;

end.
