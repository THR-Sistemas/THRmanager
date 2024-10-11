unit udmAgenda;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmAgenda = class(TDataModule)
    qColaborador: TQuery;
    qSemana: TQuery;
    dsSemana: TDataSource;
    qSemanaCODCOLIGADA: TIntegerField;
    qSemanaIDCRMAGENDASEMANA: TIntegerField;
    qSemanaDESCRICAO: TStringField;
    qSemanaFLAGATIVA: TStringField;
    qSemanaUSUARIOCRIACAO: TStringField;
    qSemanaDATACRIACAO: TDateTimeField;
    qSemanaUSUARIOALTERACAO: TStringField;
    qSemanaDATAALTERACAO: TDateTimeField;
    qSemanaDATAINICIO: TDateTimeField;
    qAux: TQuery;
    qAux2: TQuery;
    qColaborador2: TQuery;
    dsColaborador2: TDataSource;
    qColaborador2IDCRMCOLABORADOR: TIntegerField;
    qColaborador2CODCOLIGADA: TIntegerField;
    qColaborador2NOME: TStringField;
    qColaborador2TIPOPESSOA: TStringField;
    qColaborador2CNPJCPF: TStringField;
    qColaborador2TELEFONE: TStringField;
    qColaborador2DATAADMISSAO: TDateTimeField;
    qColaborador2COMISSIONADO: TStringField;
    qColaborador2SALARIOFIXO: TFloatField;
    qColaborador2VALORREPASSEKM: TFloatField;
    qColaborador2IDCRMFUNCAO: TIntegerField;
    qColaborador2USUARIOCRIACAO: TStringField;
    qColaborador2DATACRIACAO: TDateTimeField;
    qColaborador2USUARIOALTERACAO: TStringField;
    qColaborador2DATAALTERACAO: TDateTimeField;
    qColaborador2ATIVO: TStringField;
    qColaborador2IDCRMUSUARIO: TStringField;
    qColaborador2CUSTOMEDIOHORA: TFloatField;
    qColaborador2IDCRMFILIAL: TIntegerField;
    qColaborador2PARTICIPAGRAFICO: TStringField;
    qColaborador2APELIDO: TStringField;
    qColaborador2FLAGREPASSE: TStringField;
    qCliente2: TQuery;
    qCliente2IDCRMCLIENTE: TIntegerField;
    qCliente2CODCOLIGADA: TIntegerField;
    qCliente2NOME: TStringField;
    qCliente2TIPOPESSOA: TStringField;
    qCliente2CNPJCPF: TStringField;
    qCliente2IE: TStringField;
    qCliente2TELEFONE: TStringField;
    qCliente2USUARIOCRIACAO: TStringField;
    qCliente2DATACRIACAO: TDateTimeField;
    qCliente2USUARIOALTERACAO: TStringField;
    qCliente2DATAALTERACAO: TDateTimeField;
    dsCliente2: TDataSource;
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
    qCliente2REPASSAIMPOSTO: TStringField;
    qCliente2TIPO: TStringField;
    qCliente2MODALIDADE: TStringField;
    qCliente2ESTADO: TStringField;
    qCliente2CIDADE: TStringField;
    qCliente2ISENTOFATURAMENTO: TStringField;
    qCliente2CONTATO: TStringField;
    qCliente2NOMEAGENDA: TStringField;
    qCliente2PERMITEDESPESASMULTIPLAS: TStringField;
    qCliente2NOMEAGENDACOMBO2: TStringField;
    qProjeto: TQuery;
    qProjetoIDCRMPROJETO: TIntegerField;
    qProjetoCODCOLIGADA: TIntegerField;
    qProjetoIDCRMCLIENTE: TIntegerField;
    qProjetoNOME: TStringField;
    qProjetoVALORHORA: TFloatField;
    qProjetoVALORKM: TFloatField;
    qProjetoQTDHORASPROJETO: TFloatField;
    qProjetoKMDESLOCAMENTO: TFloatField;
    qProjetoPEDAGIODESLOCAMENTO: TFloatField;
    qProjetoIDCRMCOLABORADOR: TIntegerField;
    qProjetoUSUARIOCRIACAO: TStringField;
    qProjetoDATACRIACAO: TDateTimeField;
    qProjetoUSUARIOALTERACAO: TStringField;
    qProjetoDATAALTERACAO: TDateTimeField;
    dsProjeto: TDataSource;
    qFuncao: TQuery;
    qFuncaoIDCRMFUNCAO: TIntegerField;
    qFuncaoCODCOLIGADA: TIntegerField;
    qFuncaoDESCRICAO: TStringField;
    dsFuncao: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
    function RetornaNomeAgenda(IdCliente: Integer): String;
    function DiadeJogoBrasil(Data: TDateTime): Boolean;
  private
    { Private declarations }
  public
    { Public declarations }
    sqlSemana : String;
    IdAgenda, IdAgendaSemana, IdColaboradorAtual, ValorDiaSemana : Integer;
  end;

var
  dmAgenda: TdmAgenda;


implementation

uses uMain;

const DiasJogosBrasil : array[1..10] of string = ('2018-06-17', '2018-06-22', '2018-06-27', '2018-07-02', '2018-07-06', '2018-06-27', '2018-06-27', '2018-06-27', '2018-06-27', '2018-06-27');

{$R *.dfm}

procedure TdmAgenda.DataModuleCreate(Sender: TObject);
begin
  sqlSemana := ' SELECT * ' +
               '   FROM CRMAGENDASEMANA ' +
               '  WHERE CODCOLIGADA = :CODCOLIGADA ';

  qColaborador2.Close;
  qColaborador2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qColaborador2.Open;

  qFuncao.Close;
  qFuncao.Open;

  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;

  qCliente2.Close;
  qCliente2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qCliente2.Open;

  qProjeto.Close;
  qProjeto.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qProjeto.ParamByName('IDCRMCLIENTE').AsInteger := 0;
  qProjeto.Open;
end;

function TdmAgenda.DiadeJogoBrasil(Data: TDateTime): Boolean;
var i : Integer;
begin
  Result := False;

  for i := 1 to 10 do
    if FormatDateTime('YYYY-MM-DD', Data) = DiasJogosBrasil[i] then
    begin
      Result := True;
      Break;
    end;
end;

function TdmAgenda.RetornaNomeAgenda(IdCliente: Integer): String;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT NOMEAGENDA FROM CRMCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCLIENTE = ' + IntToStr(IdCliente));
  qAux.Open;

  Result := Trim(qAux.FieldByName('NOMEAGENDA').AsString);
end;

end.
