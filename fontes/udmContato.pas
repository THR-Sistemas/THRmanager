unit udmContato;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmContato = class(TDataModule)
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
    procedure qContatoAfterInsert(DataSet: TDataSet);
    procedure qContatoBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmContato: TdmContato;

implementation

uses uFuncCustom, uMain, uCadastroContato;

{$R *.dfm}

procedure TdmContato.qContatoAfterInsert(DataSet: TDataSet);
begin
  qContatoIDCRMCONTATO.Value := PegaProximoID('CRMCONTATO', 'IDCRMCONTATO');
  qContatoCODCOLIGADA.Value := fMain.Empresa;
  qContatoATIVO.Value := 'S';
  qContatoUSUARIOCRIACAO.Value := fMain.Usuario;
  qContatoDATACRIACAO.Value := Now();
end;

procedure TdmContato.qContatoBeforePost(DataSet: TDataSet);
begin
  if qContato.state = dsInsert then
    qContatoIDCRMCONTATO.Value := PegaProximoID('CRMCONTATO', 'IDCRMCONTATO');

  qContatoUSUARIOALTERACAO.Value := fMain.Usuario;
  qContatoDATAALTERACAO.Value := Now();
end;

end.
