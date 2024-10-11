unit udmTabelaComissao;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmTabelaComissao = class(TDataModule)
    qAux: TQuery;
    qTabelaComissao: TQuery;
    dsTabelaComissao: TDataSource;
    qTabelaComissaoCODCOLIGADA: TIntegerField;
    qTabelaComissaoIDCRMTABELA: TIntegerField;
    qTabelaComissaoDESCRICAO: TStringField;
    qTabelaComissaoUSUARIOCRIACAO: TStringField;
    qTabelaComissaoDATACRIACAO: TDateTimeField;
    qTabelaComissaoUSUARIOALTERACAO: TStringField;
    qTabelaComissaoDATAALTERACAO: TDateTimeField;
    qVisaoTabelaColaborador: TQuery;
    dsVisaoTabelaColaborador: TDataSource;
    qVisaoTabelaColaboradorIDCRMCOLABORADOR: TIntegerField;
    qVisaoTabelaColaboradorNOME: TStringField;
    qColaborador: TQuery;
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
    dsColaborador: TDataSource;
    qTabelaComissaoATIVA: TStringField;
    qFaixa: TQuery;
    dsFaixa: TDataSource;
    qFaixaCODCOLIGADA: TIntegerField;
    qFaixaIDCRMTABELAFAIXA: TIntegerField;
    qFaixaIDCRMTABELA: TIntegerField;
    qFaixaFAIXAINICIAL: TFloatField;
    qFaixaFAIXAFINAL: TFloatField;
    qFaixaVALORCOMISSAO: TFloatField;
    qVisaoTabelaColaboradorCODCOLIGADA: TIntegerField;
    qVisaoTabelaColaboradorIDCRMTABELA: TIntegerField;
    qTabelaComissaoFREELANCER: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure dsTabelaComissaoDataChange(Sender: TObject; Field: TField);
    procedure qTabelaComissaoAfterInsert(DataSet: TDataSet);
    procedure qTabelaComissaoBeforePost(DataSet: TDataSet);
    procedure qFaixaAfterInsert(DataSet: TDataSet);
    procedure qFaixaBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    SQLPadrao : String;
  end;

var
  dmTabelaComissao: TdmTabelaComissao;

implementation

uses uMain, uFuncCustom;

{$R *.dfm}

procedure TdmTabelaComissao.DataModuleCreate(Sender: TObject);
begin
  SQLPadrao := ' SELECT * FROM CRMTABELA WHERE CODCOLIGADA = :CODCOLIGADA ';

  qColaborador.Close;
  qColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qColaborador.Open;

  qFaixa.Close;
  qFaixa.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFaixa.ParamByName('IDCRMTABELA').Value := 0;
  qFaixa.Open;
end;

procedure TdmTabelaComissao.dsTabelaComissaoDataChange(Sender: TObject;
  Field: TField);
begin
  qVisaoTabelaColaborador.Close;
  qVisaoTabelaColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qVisaoTabelaColaborador.ParamByName('IDCRMTABELA').Value := qTabelaComissaoIDCRMTABELA.Value;

  if not qTabelaComissao.IsEmpty then
    qVisaoTabelaColaborador.Open;

  qFaixa.Close;
  qFaixa.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFaixa.ParamByName('IDCRMTABELA').Value := qTabelaComissaoIDCRMTABELA.Value;
  qFaixa.Open;
end;

procedure TdmTabelaComissao.qTabelaComissaoAfterInsert(DataSet: TDataSet);
begin
  qTabelaComissaoIDCRMTABELA.Value := PegaProximoID('CRMTABELA', 'IDCRMTABELA');
  qTabelaComissaoCODCOLIGADA.Value := fMain.Empresa;
  qTabelaComissaoUSUARIOCRIACAO.Value := fMain.Usuario;
  qTabelaComissaoDATACRIACAO.Value := Now();
  qTabelaComissaoATIVA.Value := 'S';
end;

procedure TdmTabelaComissao.qTabelaComissaoBeforePost(DataSet: TDataSet);
begin
  if qTabelaComissao.state = dsInsert then
    qTabelaComissaoIDCRMTABELA.Value := PegaProximoID('CRMTABELA', 'IDCRMTABELA');

  qTabelaComissaoUSUARIOALTERACAO.Value := fMain.Usuario;
  qTabelaComissaoDATAALTERACAO.Value := Now();
end;

procedure TdmTabelaComissao.qFaixaAfterInsert(DataSet: TDataSet);
begin
  qFaixaIDCRMTABELAFAIXA.Value := PegaProximoID('CRMTABELAFAIXA', 'IDCRMTABELAFAIXA');
  qFaixaCODCOLIGADA.Value := fMain.Empresa;
  qFaixaIDCRMTABELA.Value := qTabelaComissaoIDCRMTABELA.Value;
  qFaixaFAIXAINICIAL.Value := 0;
  qFaixaFAIXAFINAL.Value := 0;
  qFaixaVALORCOMISSAO.Value := 0;
end;

procedure TdmTabelaComissao.qFaixaBeforePost(DataSet: TDataSet);
begin
  if qFaixa.state = dsInsert then
    qFaixaIDCRMTABELAFAIXA.Value := PegaProximoID('CRMTABELAFAIXA', 'IDCRMTABELAFAIXA');
end;

end.
