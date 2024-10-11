unit udmConsultaRepasse;

interface

uses
  SysUtils, Classes, DBClient, DB, DBTables;

type
  TdmConsultaRepasse = class(TDataModule)
    qAux: TQuery;
    dsRepasses: TDataSource;
    cdsRepasses: TClientDataSet;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmConsultaRepasse: TdmConsultaRepasse;

implementation

{$R *.dfm}

end.
