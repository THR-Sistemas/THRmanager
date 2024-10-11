unit udmCustoAdministrativo;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmCustoAdministrativo = class(TDataModule)
    qCustoAdministrativo: TQuery;
    qCustoAdministrativoCODCOLIGADA: TIntegerField;
    qCustoAdministrativoIDCRMCUSTOADMINISTRATIVO: TIntegerField;
    qCustoAdministrativoDESCRICAO: TStringField;
    qCustoAdministrativoVALOR: TFloatField;
    qCustoAdministrativoATIVO: TStringField;
    qCustoAdministrativoUSUARIOCRIACAO: TStringField;
    qCustoAdministrativoDATACRIACAO: TDateTimeField;
    qCustoAdministrativoUSUARIOALTERACAO: TStringField;
    qCustoAdministrativoDATAALTERACAO: TDateTimeField;
    dsCustoAdministrativo: TDataSource;
    procedure qCustoAdministrativoAfterInsert(DataSet: TDataSet);
    procedure qCustoAdministrativoBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmCustoAdministrativo: TdmCustoAdministrativo;

implementation

uses uMain, uFuncCustom;

{$R *.dfm}

procedure TdmCustoAdministrativo.qCustoAdministrativoAfterInsert(DataSet: TDataSet);
begin
  qCustoAdministrativoIDCRMCUSTOADMINISTRATIVO.Value := PegaProximoID('CRMCUSTOADMINISTRATIVO', 'IDCRMCUSTOADMINISTRATIVO');
  qCustoAdministrativoVALOR.Value := 0;
  qCustoAdministrativoATIVO.Value := 'S';
  qCustoAdministrativoUSUARIOCRIACAO.Value := fMain.Usuario;
  qCustoAdministrativoDATACRIACAO.Value := Now();
end;

procedure TdmCustoAdministrativo.qCustoAdministrativoBeforePost(DataSet: TDataSet);
begin
    if qCustoAdministrativo.state = dsInsert then
    qCustoAdministrativoIDCRMCUSTOADMINISTRATIVO.Value := PegaProximoID('CRMCUSTOADMINISTRATIVO', 'IDCRMCUSTOADMINISTRATIVO');

  qCustoAdministrativoUSUARIOALTERACAO.Value := fMain.Usuario;
  qCustoAdministrativoDATAALTERACAO.Value := Now();
end;

end.
