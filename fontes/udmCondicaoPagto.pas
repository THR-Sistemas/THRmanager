unit udmCondicaoPagto;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmCondicaoPagto = class(TDataModule)
    qCondicaoPagto: TQuery;
    dsCondicaoPagto: TDataSource;
    qCondicaoPagtoCODCOLIGADA: TIntegerField;
    qCondicaoPagtoIDCRMCONDICAOPAGTO: TIntegerField;
    qCondicaoPagtoDESCRICAO: TStringField;
    qCondicaoPagtoATIVO: TStringField;
    qCondicaoPagtoUSUARIOCRIACAO: TStringField;
    qCondicaoPagtoDATACRIACAO: TDateTimeField;
    qCondicaoPagtoUSUARIOALTERACAO: TStringField;
    qCondicaoPagtoDATAALTERACAO: TDateTimeField;
    procedure qCondicaoPagtoAfterInsert(DataSet: TDataSet);
    procedure qCondicaoPagtoBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmCondicaoPagto: TdmCondicaoPagto;

implementation

uses uFuncCustom, uMain, uCadastroCondicaoPagto;

{$R *.dfm}

procedure TdmCondicaoPagto.qCondicaoPagtoAfterInsert(DataSet: TDataSet);
begin
  qCondicaoPagtoIDCRMCONDICAOPAGTO.Value := PegaProximoID('CRMCONDICAOPAGTO', 'IDCRMCONDICAOPAGTO');
  qCondicaoPagtoCODCOLIGADA.Value := fMain.Empresa;
  qCondicaoPagtoATIVO.Value := 'S';
  qCondicaoPagtoUSUARIOCRIACAO.Value := fMain.Usuario;
  qCondicaoPagtoDATACRIACAO.Value := Now();
end;

procedure TdmCondicaoPagto.qCondicaoPagtoBeforePost(DataSet: TDataSet);
begin
  if qCondicaoPagto.state = dsInsert then
    qCondicaoPagtoIDCRMCONDICAOPAGTO.Value := PegaProximoID('CRMCONDICAOPAGTO', 'IDCRMCONDICAOPAGTO');

  qCondicaoPagtoUSUARIOALTERACAO.Value := fMain.Usuario;
  qCondicaoPagtoDATAALTERACAO.Value := Now();
end;

end.
