unit udmProduto;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmProduto = class(TDataModule)
    qProduto: TQuery;
    dsProduto: TDataSource;
    qProdutoCODCOLIGADA: TIntegerField;
    qProdutoIDCRMPRODUTO: TIntegerField;
    qProdutoDESCRICAO: TStringField;
    qProdutoATIVO: TStringField;
    qProdutoUSUARIOCRIACAO: TStringField;
    qProdutoDATACRIACAO: TDateTimeField;
    qProdutoUSUARIOALTERACAO: TStringField;
    qProdutoDATAALTERACAO: TDateTimeField;
    procedure qProdutoAfterInsert(DataSet: TDataSet);
    procedure qProdutoBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmProduto: TdmProduto;

implementation

uses uMain, uFuncCustom;

{$R *.dfm}

procedure TdmProduto.qProdutoAfterInsert(DataSet: TDataSet);
begin
  qProdutoIDCRMPRODUTO.Value := PegaProximoID('CRMPRODUTO', 'IDCRMPRODUTO');
  qProdutoATIVO.Value := 'S';
  qProdutoUSUARIOCRIACAO.Value := fMain.Usuario;
  qProdutoDATACRIACAO.Value := Now();
end;

procedure TdmProduto.qProdutoBeforePost(DataSet: TDataSet);
begin
    if qProduto.state = dsInsert then
    qProdutoIDCRMPRODUTO.Value := PegaProximoID('CRMPRODUTO', 'IDCRMPRODUTO');

  qProdutoUSUARIOALTERACAO.Value := fMain.Usuario;
  qProdutoDATAALTERACAO.Value := Now();
end;

end.
