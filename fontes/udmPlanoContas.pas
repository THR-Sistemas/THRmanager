unit udmPlanoContas;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmPlanoContas = class(TDataModule)
    qPlanoContas: TQuery;
    dsPlanoContas: TDataSource;
    qPlanoContasCODCOLIGADA: TIntegerField;
    qPlanoContasIDCRMPLANOCONTAS: TIntegerField;
    qPlanoContasDESCRICAO: TStringField;
    qPlanoContasATIVO: TStringField;
    qPlanoContasTIPO: TStringField;
    qPlanoContasUSUARIOCRIACAO: TStringField;
    qPlanoContasDATACRIACAO: TDateTimeField;
    qPlanoContasUSUARIOALTERACAO: TStringField;
    qPlanoContasDATAALTERACAO: TDateTimeField;
    procedure qPlanoContasAfterInsert(DataSet: TDataSet);
    procedure qPlanoContasBeforePost(DataSet: TDataSet);
    procedure qPlanoContasAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPlanoContas: TdmPlanoContas;

implementation

uses uFuncCustom, uMain, uCadastroPlanoContas;

{$R *.dfm}

procedure TdmPlanoContas.qPlanoContasAfterInsert(DataSet: TDataSet);
begin
  qPlanoContasIDCRMPLANOCONTAS.Value := PegaProximoID('CRMPLANOCONTAS', 'IDCRMPLANOCONTAS');
  qPlanoContasCODCOLIGADA.Value := 0;
  qPlanoContasATIVO.Value := 'S';
  qPlanoContasUSUARIOCRIACAO.Value := fMain.Usuario;
  qPlanoContasDATACRIACAO.Value := Now();
end;

procedure TdmPlanoContas.qPlanoContasBeforePost(DataSet: TDataSet);
begin
  if qPlanoContas.state = dsInsert then
    qPlanoContasIDCRMPLANOCONTAS.Value := PegaProximoID('CRMPLANOCONTAS', 'IDCRMPLANOCONTAS');

  qPlanoContasUSUARIOALTERACAO.Value := fMain.Usuario;
  qPlanoContasDATAALTERACAO.Value := Now();
end;

procedure TdmPlanoContas.qPlanoContasAfterScroll(DataSet: TDataSet);
begin
  if fCadastroPlanoContas <> Nil then
    with fCadastroPlanoContas do
    begin
      if qPlanoContasTIPO.Value = 'P' then
        dbcTipo.ItemIndex := 1
      else if qPlanoContasTIPO.Value = 'R' then
        dbcTipo.ItemIndex := 2;
    end;
end;

end.
