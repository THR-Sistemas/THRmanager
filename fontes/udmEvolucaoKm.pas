unit udmEvolucaoKm;

interface

uses
  SysUtils, Classes, DBClient, DB, DBTables;

type
  TdmEvolucaoKm = class(TDataModule)
    qAux: TQuery;
    dsKm: TDataSource;
    cdsKm: TClientDataSet;
    qColaborador: TQuery;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    DateTimeField1: TDateTimeField;
    StringField5: TStringField;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    IntegerField3: TIntegerField;
    StringField6: TStringField;
    DateTimeField2: TDateTimeField;
    StringField7: TStringField;
    DateTimeField3: TDateTimeField;
    dsColaborador: TDataSource;
    dsKmGeral: TDataSource;
    cdsKmGeral: TClientDataSet;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmEvolucaoKm: TdmEvolucaoKm;

implementation

uses uMain;

{$R *.dfm}

procedure TdmEvolucaoKm.DataModuleCreate(Sender: TObject);
begin
  qColaborador.Close;
  qColaborador.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qColaborador.Open;
end;

end.
