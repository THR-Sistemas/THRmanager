unit udmConsultaHoras;

interface

uses
  SysUtils, Classes, DBClient, DB, DBTables;

type
  TdmConsultaHoras = class(TDataModule)
    qAux: TQuery;
    dsHoras: TDataSource;
    cdsHoras: TClientDataSet;
    qFilial: TQuery;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField1: TStringField;
    FloatField1: TFloatField;
    StringField2: TStringField;
    DateTimeField1: TDateTimeField;
    StringField3: TStringField;
    DateTimeField2: TDateTimeField;
    dsFilial: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmConsultaHoras: TdmConsultaHoras;

implementation

uses uMain;

{$R *.dfm}

procedure TdmConsultaHoras.DataModuleCreate(Sender: TObject);
begin
  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;
end;

end.
