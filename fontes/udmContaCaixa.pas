unit udmContaCaixa;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmContaCaixa = class(TDataModule)
    qContaCaixa: TQuery;
    dsContaCaixa: TDataSource;
    qContaCaixaCODCOLIGADA: TIntegerField;
    qContaCaixaIDCRMCONTACAIXA: TIntegerField;
    qContaCaixaDESCRICAO: TStringField;
    qContaCaixaBANCO: TStringField;
    qContaCaixaAGENCIA: TStringField;
    qContaCaixaCONTA: TStringField;
    qContaCaixaCNPJ: TStringField;
    qContaCaixaUSUARIOCRIACAO: TStringField;
    qContaCaixaDATACRIACAO: TDateTimeField;
    qContaCaixaUSUARIOALTERACAO: TStringField;
    qContaCaixaDATAALTERACAO: TDateTimeField;
    qContaCaixaDATABASECC: TDateTimeField;
    qContaCaixaSALDOINICIAL: TFloatField;
    qContaCaixaSALDONAOCOMPENSADO: TFloatField;
    qContaCaixaSALDOINSTANTANEO: TFloatField;
    qContaCaixaFLAGATIVO: TStringField;
    procedure qContaCaixaAfterInsert(DataSet: TDataSet);
    procedure qContaCaixaBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmContaCaixa: TdmContaCaixa;

implementation

uses uFuncCustom, uMain;

{$R *.dfm}

procedure TdmContaCaixa.qContaCaixaAfterInsert(DataSet: TDataSet);
begin
  qContaCaixaIDCRMCONTACAIXA.Value := PegaProximoID('CRMCONTACAIXA', 'IDCRMCONTACAIXA');
  qContaCaixaCODCOLIGADA.Value := 0;
  qContaCaixaUSUARIOCRIACAO.Value := fMain.Usuario;
  qContaCaixaDATACRIACAO.Value := Now();
end;

procedure TdmContaCaixa.qContaCaixaBeforePost(DataSet: TDataSet);
begin
  if qContaCaixa.state = dsInsert then
    qContaCaixaIDCRMCONTACAIXA.Value := PegaProximoID('CRMCONTACAIXA', 'IDCRMCONTACAIXA');

  qContaCaixaUSUARIOALTERACAO.Value := fMain.Usuario;
  qContaCaixaDATAALTERACAO.Value := Now();
end;

end.
