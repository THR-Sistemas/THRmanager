unit udmPesquisaDinamica;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmPesquisaDinamica = class(TDataModule)
    qPesquisaDinamica: TQuery;
    dsPesquisaDinamica: TDataSource;
    qAux: TQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    SQLCliente, SQLProjeto : String;
  end;

var
  dmPesquisaDinamica: TdmPesquisaDinamica;

implementation

{$R *.dfm}

procedure TdmPesquisaDinamica.DataModuleCreate(Sender: TObject);
begin
  SQLCliente := ' SELECT A.IDCRMCLIENTE ''Código'', ' +
                '        A.NOME ''Nome'', ' +
                '        A.CNPJCPF ''CNPJ/CPF'' ' +
                '   FROM CRMCLIENTE A ' +
                '  WHERE A.CODCOLIGADA = :CODCOLIGADA ';

  SQLProjeto := ' SELECT B.NOME ''Cliente'', ' +
                '        A.NOME ''Projeto'', ' +
                '        A.IDCRMPROJETO ''Código'' ' +
                '   FROM CRMPROJETO A, CRMCLIENTE B ' +
                '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE';
end;

end.
