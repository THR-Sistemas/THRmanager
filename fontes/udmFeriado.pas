unit udmFeriado;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmFeriado = class(TDataModule)
    qFeriado: TQuery;
    dsFeriado: TDataSource;
    qFeriadoDATA: TDateTimeField;
    qFeriadoUSUARIOCRIACAO: TStringField;
    qFeriadoDATACRIACAO: TDateTimeField;
    qFeriadoUSUARIOALTERACAO: TStringField;
    qFeriadoDATAALTERACAO: TDateTimeField;
    qAux: TQuery;
    qFeriadoFERIADOANUAL: TStringField;
    qFeriadoDESCRICAO: TStringField;
    procedure qFeriadoAfterInsert(DataSet: TDataSet);
    procedure qFeriadoBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmFeriado: TdmFeriado;

implementation

uses uMain, uFuncCustom, uCadastroProjeto, udmCliente;

{$R *.dfm}

procedure TdmFeriado.qFeriadoAfterInsert(DataSet: TDataSet);
begin
  qFeriadoUSUARIOCRIACAO.Value := fMain.Usuario;
  qFeriadoDATACRIACAO.Value := Now();
  qFeriadoFERIADOANUAL.Value := 'N';
end;

procedure TdmFeriado.qFeriadoBeforePost(DataSet: TDataSet);
begin
  qFeriadoUSUARIOALTERACAO.Value := fMain.Usuario;
  qFeriadoDATAALTERACAO.Value := Now();
end;

end.
