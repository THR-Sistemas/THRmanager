unit udmFuncao;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmFuncao = class(TDataModule)
    qFuncao: TQuery;
    dsFuncao: TDataSource;
    qFuncaoIDCRMFUNCAO: TIntegerField;
    qFuncaoCODCOLIGADA: TIntegerField;
    qFuncaoDESCRICAO: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qFuncaoAfterInsert(DataSet: TDataSet);
    procedure qFuncaoBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmFuncao: TdmFuncao;

implementation

uses uMain, uFuncCustom;

{$R *.dfm}

procedure TdmFuncao.DataModuleCreate(Sender: TObject);
begin
  qFuncao.Close;
  qFuncao.Open;
end;

procedure TdmFuncao.qFuncaoAfterInsert(DataSet: TDataSet);
begin
  qFuncaoIDCRMFUNCAO.Value := PegaProximoID('CRMFUNCAO', 'IDCRMFUNCAO');
end;

procedure TdmFuncao.qFuncaoBeforePost(DataSet: TDataSet);
begin
  if qFuncao.state = dsInsert then
    qFuncaoIDCRMFUNCAO.Value := PegaProximoID('CRMFUNCAO', 'IDCRMFUNCAO');
end;

end.
