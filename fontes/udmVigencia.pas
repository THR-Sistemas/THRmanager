unit udmVigencia;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmVigencia = class(TDataModule)
    qVigencia: TQuery;
    dsVigencia: TDataSource;
    qVigenciaCODCOLIGADA: TIntegerField;
    qVigenciaDATAINICIAL: TDateTimeField;
    qVigenciaDATAFINAL: TDateTimeField;
    qVigenciaDIAINICIOMETA: TIntegerField;
    qVigenciaDIAFIMMETA: TIntegerField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qVigenciaAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmVigencia: TdmVigencia;

implementation

uses uMain;

{$R *.dfm}

procedure TdmVigencia.DataModuleCreate(Sender: TObject);
begin
  qVigencia.Close;
  qVigencia.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qVigencia.Open;

  if qVigencia.IsEmpty then
    qVigencia.Append;
end;

procedure TdmVigencia.qVigenciaAfterInsert(DataSet: TDataSet);
begin
  qVigenciaCODCOLIGADA.Value := fMain.Empresa;
  qVigenciaDATAINICIAL.Value := Date();
  qVigenciaDATAFINAL.Value := Date();
end;

end.
