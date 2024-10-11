unit udmPrazoEntrega;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmPrazoEntrega = class(TDataModule)
    qPrazoEntrega: TQuery;
    dsPrazoEntrega: TDataSource;
    qPrazoEntregaCODCOLIGADA: TIntegerField;
    qPrazoEntregaIDCRMPRAZOENTREGA: TIntegerField;
    qPrazoEntregaDESCRICAO: TStringField;
    qPrazoEntregaATIVO: TStringField;
    qPrazoEntregaUSUARIOCRIACAO: TStringField;
    qPrazoEntregaDATACRIACAO: TDateTimeField;
    qPrazoEntregaUSUARIOALTERACAO: TStringField;
    qPrazoEntregaDATAALTERACAO: TDateTimeField;
    procedure qPrazoEntregaAfterInsert(DataSet: TDataSet);
    procedure qPrazoEntregaBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPrazoEntrega: TdmPrazoEntrega;

implementation

uses uFuncCustom, uMain, uCadastroPrazoEntrega;

{$R *.dfm}

procedure TdmPrazoEntrega.qPrazoEntregaAfterInsert(DataSet: TDataSet);
begin
  qPrazoEntregaIDCRMPRAZOENTREGA.Value := PegaProximoID('CRMPRAZOENTREGA', 'IDCRMPRAZOENTREGA');
  qPrazoEntregaCODCOLIGADA.Value := fMain.Empresa;
  qPrazoEntregaATIVO.Value := 'S';
  qPrazoEntregaUSUARIOCRIACAO.Value := fMain.Usuario;
  qPrazoEntregaDATACRIACAO.Value := Now();
end;

procedure TdmPrazoEntrega.qPrazoEntregaBeforePost(DataSet: TDataSet);
begin
  if qPrazoEntrega.state = dsInsert then
    qPrazoEntregaIDCRMPRAZOENTREGA.Value := PegaProximoID('CRMPRAZOENTREGA', 'IDCRMPRAZOENTREGA');

  qPrazoEntregaUSUARIOALTERACAO.Value := fMain.Usuario;
  qPrazoEntregaDATAALTERACAO.Value := Now();
end;

end.
