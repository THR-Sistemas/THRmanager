unit udmTipoVisita;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmTipoVisita = class(TDataModule)
    qTipoVisita: TQuery;
    dsTipoVisita: TDataSource;
    qTipoVisitaCODCOLIGADA: TIntegerField;
    qTipoVisitaIDCRMTIPOVISITA: TIntegerField;
    qTipoVisitaDESCRICAO: TStringField;
    qTipoVisitaATIVO: TStringField;
    qTipoVisitaUSUARIOCRIACAO: TStringField;
    qTipoVisitaDATACRIACAO: TDateTimeField;
    qTipoVisitaUSUARIOALTERACAO: TStringField;
    qTipoVisitaDATAALTERACAO: TDateTimeField;
    procedure qTipoVisitaAfterInsert(DataSet: TDataSet);
    procedure qTipoVisitaBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipoVisita: TdmTipoVisita;

implementation

uses uFuncCustom, uMain, uCadastroTipoVisita;

{$R *.dfm}

procedure TdmTipoVisita.qTipoVisitaAfterInsert(DataSet: TDataSet);
begin
  qTipoVisitaIDCRMTIPOVISITA.Value := PegaProximoID('CRMTIPOVISITA', 'IDCRMTIPOVISITA');
  qTipoVisitaCODCOLIGADA.Value := 0;
  qTipoVisitaATIVO.Value := 'S';
  qTipoVisitaUSUARIOCRIACAO.Value := fMain.Usuario;
  qTipoVisitaDATACRIACAO.Value := Now();
end;

procedure TdmTipoVisita.qTipoVisitaBeforePost(DataSet: TDataSet);
begin
  if qTipoVisita.state = dsInsert then
    qTipoVisitaIDCRMTIPOVISITA.Value := PegaProximoID('CRMTIPOVISITA', 'IDCRMTIPOVISITA');

  qTipoVisitaUSUARIOALTERACAO.Value := fMain.Usuario;
  qTipoVisitaDATAALTERACAO.Value := Now();
end;

end.
