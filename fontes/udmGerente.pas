unit udmGerente;

interface

uses
  SysUtils, Classes, DB, DBTables, Variants;

type
  TdmGerente = class(TDataModule)
    qVisaoGerente: TQuery;
    dsVisaoGerente: TDataSource;
    qGerente: TQuery;
    dsGerente: TDataSource;
    qAux: TQuery;
    qGerenteIDCRMGERENTE: TIntegerField;
    qGerenteIDCRMCOLABORADOR: TIntegerField;
    qGerenteCODCOLIGADA: TIntegerField;
    qGerenteUSUARIOCRIACAO: TStringField;
    qGerenteDATACRIACAO: TDateTimeField;
    qGerenteUSUARIOALTERACAO: TStringField;
    qGerenteDATAALTERACAO: TDateTimeField;
    qCliente: TQuery;
    dsCliente: TDataSource;
    qColaborador: TQuery;
    dsColaborador: TDataSource;
    qClienteIDCRMCLIENTE: TIntegerField;
    qClienteCODCOLIGADA: TIntegerField;
    qClienteNOME: TStringField;
    qClienteTIPOPESSOA: TStringField;
    qClienteCNPJCPF: TStringField;
    qClienteIE: TStringField;
    qClienteTELEFONE: TStringField;
    qClienteUSUARIOCRIACAO: TStringField;
    qClienteDATACRIACAO: TDateTimeField;
    qClienteUSUARIOALTERACAO: TStringField;
    qClienteDATAALTERACAO: TDateTimeField;
    qColaboradorIDCRMCOLABORADOR: TIntegerField;
    qColaboradorCODCOLIGADA: TIntegerField;
    qColaboradorNOME: TStringField;
    qColaboradorTIPOPESSOA: TStringField;
    qColaboradorCNPJCPF: TStringField;
    qColaboradorTELEFONE: TStringField;
    qColaboradorDATAADMISSAO: TDateTimeField;
    qColaboradorCOMISSIONADO: TStringField;
    qColaboradorSALARIOFIXO: TFloatField;
    qColaboradorVALORREPASSEKM: TFloatField;
    qColaboradorIDCRMFUNCAO: TIntegerField;
    qColaboradorUSUARIOCRIACAO: TStringField;
    qColaboradorDATACRIACAO: TDateTimeField;
    qColaboradorUSUARIOALTERACAO: TStringField;
    qColaboradorDATAALTERACAO: TDateTimeField;
    qVisaoSubordinado: TQuery;
    dsSubordinado: TDataSource;
    qVisaoGerenteIDCRMGERENTE: TIntegerField;
    qVisaoGerenteIDCRMCOLABORADOR: TIntegerField;
    qVisaoGerenteCODCOLIGADA: TIntegerField;
    qVisaoGerenteUSUARIOCRIACAO: TStringField;
    qVisaoGerenteDATACRIACAO: TDateTimeField;
    qVisaoGerenteUSUARIOALTERACAO: TStringField;
    qVisaoGerenteDATAALTERACAO: TDateTimeField;
    qVisaoGerenteNOME: TStringField;
    qGerenteIDCRMCLIENTE: TIntegerField;
    qVisaoGerenteIDCRMCLIENTE: TIntegerField;
    qVisaoGerenteNOMECLIENTE: TStringField;
    qVisaoSubordinadoIDCRMCOLABORADOR: TIntegerField;
    qVisaoSubordinadoIDCRMGERENTE: TIntegerField;
    qVisaoSubordinadoIDCRMCLIENTE: TIntegerField;
    qVisaoSubordinadoCODCOLIGADA: TIntegerField;
    qVisaoSubordinadoUSUARIOCRIACAO: TStringField;
    qVisaoSubordinadoDATACRIACAO: TDateTimeField;
    qVisaoSubordinadoUSUARIOALTERACAO: TStringField;
    qVisaoSubordinadoDATAALTERACAO: TDateTimeField;
    qVisaoSubordinadoNOMECOLABORADOR: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qVisaoGerenteAfterScroll(DataSet: TDataSet);
    procedure qVisaoGerenteAfterOpen(DataSet: TDataSet);
    procedure qGerenteBeforePost(DataSet: TDataSet);
    procedure qGerenteAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    SQLPadrao : String;
  end;

var
  dmGerente: TdmGerente;

implementation

uses uMain, uFuncCustom;

{$R *.dfm}

procedure TdmGerente.DataModuleCreate(Sender: TObject);
begin
  SQLPadrao := ' SELECT A.*, ' +
               '        B.NOME, ' +
               '        C.NOME NOMECLIENTE ' +
               '   FROM CRMGERENTE A, ' +
               '        CRMCOLABORADOR B, ' +
               '        CRMCLIENTE C ' +
               '  WHERE A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ' +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = :CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
               '    AND A.IDCRMCLIENTE = C.IDCRMCLIENTE ';

  qCliente.Close;
  qCliente.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qCliente.Open;

  qColaborador.Close;
  qColaborador.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qColaborador.Open;
end;

procedure TdmGerente.qVisaoGerenteAfterScroll(DataSet: TDataSet);
begin
  qGerente.Close;
  qGerente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qGerente.Open;

  if not qVisaoGerente.IsEmpty then
    qGerente.Locate('IDCRMGERENTE;CODCOLIGADA', VarArrayOf([qVisaoGerenteIDCRMGERENTE.Value, qVisaoGerenteCODCOLIGADA.Value]), []);

  qVisaoSubordinado.Close;
  qVisaoSubordinado.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qVisaoSubordinado.ParamByName('IDCRMGERENTE').Value := qVisaoGerenteIDCRMGERENTE.Value;

  if not qVisaoGerente.IsEmpty then
    qVisaoSubordinado.Open;
end;

procedure TdmGerente.qVisaoGerenteAfterOpen(DataSet: TDataSet);
begin
  qVisaoGerenteAfterScroll(Nil);
end;

procedure TdmGerente.qGerenteBeforePost(DataSet: TDataSet);
begin
  if qGerente.state = dsInsert then
    qGerenteIDCRMGERENTE.Value := PegaProximoID('CRMGERENTE', 'IDCRMGERENTE');

  qGerenteUSUARIOALTERACAO.Value := fMain.Usuario;
  qGerenteDATAALTERACAO.Value := Now();
end;

procedure TdmGerente.qGerenteAfterInsert(DataSet: TDataSet);
begin
  qGerenteIDCRMGERENTE.Value := PegaProximoID('CRMGERENTE', 'IDCRMGERENTE');
  qGerenteUSUARIOCRIACAO.Value := fMain.Usuario;
  qGerenteDATACRIACAO.Value := Now();

  qVisaoSubordinado.Close;
end;

end.
