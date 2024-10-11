unit udmTipoDocumento;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmTipoDocumento = class(TDataModule)
    qTipoDocumento: TQuery;
    dsTipoDocumento: TDataSource;
    qTipoDocumentoCODCOLIGADA: TIntegerField;
    qTipoDocumentoIDCRMTIPODOCUMENTO: TIntegerField;
    qTipoDocumentoDESCRICAO: TStringField;
    qTipoDocumentoATIVO: TStringField;
    qTipoDocumentoTIPO: TStringField;
    qTipoDocumentoUSUARIOCRIACAO: TStringField;
    qTipoDocumentoDATACRIACAO: TDateTimeField;
    qTipoDocumentoUSUARIOALTERACAO: TStringField;
    qTipoDocumentoDATAALTERACAO: TDateTimeField;
    procedure qTipoDocumentoAfterInsert(DataSet: TDataSet);
    procedure qTipoDocumentoBeforePost(DataSet: TDataSet);
    procedure qTipoDocumentoAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipoDocumento: TdmTipoDocumento;

implementation

uses uFuncCustom, uMain, uCadastroTipoDocumento;

{$R *.dfm}

procedure TdmTipoDocumento.qTipoDocumentoAfterInsert(DataSet: TDataSet);
begin
  qTipoDocumentoIDCRMTIPODOCUMENTO.Value := PegaProximoID('CRMTIPODOCUMENTO', 'IDCRMTIPODOCUMENTO');
  qTipoDocumentoCODCOLIGADA.Value := 0;
  qTipoDocumentoATIVO.Value := 'S';
  qTipoDocumentoUSUARIOCRIACAO.Value := fMain.Usuario;
  qTipoDocumentoDATACRIACAO.Value := Now();
end;

procedure TdmTipoDocumento.qTipoDocumentoBeforePost(DataSet: TDataSet);
begin
  if qTipoDocumento.state = dsInsert then
    qTipoDocumentoIDCRMTIPODOCUMENTO.Value := PegaProximoID('CRMTIPODOCUMENTO', 'IDCRMTIPODOCUMENTO');

  qTipoDocumentoUSUARIOALTERACAO.Value := fMain.Usuario;
  qTipoDocumentoDATAALTERACAO.Value := Now();
end;

procedure TdmTipoDocumento.qTipoDocumentoAfterScroll(DataSet: TDataSet);
begin
  if fCadastroTipoDocumento <> Nil then
    with fCadastroTipoDocumento do
    begin
      if qTipoDocumentoTIPO.Value = 'P' then
        dbcTipo.ItemIndex := 1
      else if qTipoDocumentoTIPO.Value = 'R' then
        dbcTipo.ItemIndex := 2;
    end;
end;

end.
