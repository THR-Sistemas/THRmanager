unit udmFilial;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmFilial = class(TDataModule)
    qFilial: TQuery;
    dsFilial: TDataSource;
    qFilialIDCRMFILIAL: TIntegerField;
    qFilialCODCOLIGADA: TIntegerField;
    qFilialNOME: TStringField;
    qFilialREPASSEIMPOSTO: TFloatField;
    qFilialUSUARIOCRIACAO: TStringField;
    qFilialDATACRIACAO: TDateTimeField;
    qFilialUSUARIOALTERACAO: TStringField;
    qFilialDATAALTERACAO: TDateTimeField;
    qFilialFLAGAGENDA: TStringField;
    qFilialFLAGGRAFICOHORAS: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qFilialAfterInsert(DataSet: TDataSet);
    procedure qFilialBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmFilial: TdmFilial;

implementation

uses uMain, uFuncCustom;

{$R *.dfm}

procedure TdmFilial.DataModuleCreate(Sender: TObject);
begin
  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := FMain.Empresa;
  qFilial.Open;
end;

procedure TdmFilial.qFilialAfterInsert(DataSet: TDataSet);
begin
  qFilialIDCRMFILIAL.Value := PegaProximoID('CRMFILIAL', 'IDCRMFILIAL');
  qFilialREPASSEIMPOSTO.Value := 0;
  qFilialFLAGAGENDA.Value := 'S';
  qFilialUSUARIOCRIACAO.Value := fMain.Usuario;
  qFilialDATACRIACAO.Value := Now();
end;

procedure TdmFilial.qFilialBeforePost(DataSet: TDataSet);
begin
  if qFilial.state = dsInsert then
    qFilialIDCRMFILIAL.Value := PegaProximoID('CRMFILIAL', 'IDCRMFILIAL');

  qFilialUSUARIOALTERACAO.Value := fMain.Usuario;
  qFilialDATAALTERACAO.Value := Now();
end;

end.
