unit udmConsultaContato;

interface

uses
  SysUtils, Classes, DB, DBTables, ppDB, ppDBPipe, ppDBBDE, ppParameter,
  ppCtrls, ppBands, ppClass, ppVar, Graphics, ppPrnabl, ppCache, ppComm,
  ppRelatv, ppProd, ppReport;

type
  TdmConsultaContato = class(TDataModule)
    qContato: TQuery;
    dsContato: TDataSource;
    qContatoCODCOLIGADA: TIntegerField;
    qContatoIDCRMCONTATO: TIntegerField;
    qContatoNOME: TStringField;
    qContatoEMAIL: TStringField;
    qContatoSKYPE: TStringField;
    qContatoIDRADIO: TStringField;
    qContatoCELULAR: TStringField;
    qContatoDATACRIACAO: TDateTimeField;
    qContatoUSUARIOCRIACAO: TStringField;
    qContatoDATAALTERACAO: TDateTimeField;
    qContatoUSUARIOALTERACAO: TStringField;
    qContatoATIVO: TStringField;
    pprContato: TppReport;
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
    ppDBText1: TppDBText;
    ppDBText2: TppDBText;
    ppDBText4: TppDBText;
    ppDBText5: TppDBText;
    ppDBText6: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppLabel15: TppLabel;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppLine4: TppLine;
    ppLabel6: TppLabel;
    ppLine5: TppLine;
    ppLine6: TppLine;
    ppLabel2: TppLabel;
    ppLine1: TppLine;
    ppLabel4: TppLabel;
    ppLabel5: TppLabel;
    ppLabel7: TppLabel;
    ppLabel8: TppLabel;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLine7: TppLine;
    ppLine8: TppLine;
    ppLine9: TppLine;
    ppParameterList1: TppParameterList;
    ppbdContato: TppBDEPipeline;
    ppShape1: TppShape;
    ppLabel3: TppLabel;
    ppDBCalc1: TppDBCalc;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmConsultaContato: TdmConsultaContato;

implementation

uses uFuncCustom, uMain, uCadastroContato;

{$R *.dfm}

end.
