unit udmVisita;

interface

uses
  SysUtils, Classes, DB, DBTables, Variants;

type
  TdmVisita = class(TDataModule)
    qVisita: TQuery;
    dsVisita: TDataSource;
    qVisitaCODCOLIGADA: TIntegerField;
    qVisitaIDCRMVISITA: TIntegerField;
    qVisitaIDCRMCLIENTE: TIntegerField;
    qVisitaDATA: TDateTimeField;
    qVisitaDESCRICAO: TMemoField;
    qVisitaKMDESLOCAMENTO: TFloatField;
    qVisitaVALORALIMENTACAO: TFloatField;
    qVisitaVALORPEDAGIO: TFloatField;
    qVisitaVALORHOTEL: TFloatField;
    qVisitaVALORESTACIONAMENTO: TFloatField;
    qVisitaOUTRASDESPESAS: TFloatField;
    qVisitaOBS: TStringField;
    qVisitaDATACRIACAO: TDateTimeField;
    qVisitaUSUARIOCRIACAO: TStringField;
    qVisitaDATAALTERACAO: TDateTimeField;
    qVisitaUSUARIOALTERACAO: TStringField;
    qCliente: TQuery;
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
    dsCliente: TDataSource;
    qVisaoVisita: TQuery;
    dsVisaoVisita: TDataSource;
    qVisaoVisitaCODCOLIGADA: TIntegerField;
    qVisaoVisitaIDCRMVISITA: TIntegerField;
    qVisaoVisitaIDCRMCLIENTE: TIntegerField;
    qVisaoVisitaDATA: TDateTimeField;
    qVisaoVisitaDESCRICAO: TMemoField;
    qVisaoVisitaKMDESLOCAMENTO: TFloatField;
    qVisaoVisitaVALORALIMENTACAO: TFloatField;
    qVisaoVisitaVALORPEDAGIO: TFloatField;
    qVisaoVisitaVALORHOTEL: TFloatField;
    qVisaoVisitaVALORESTACIONAMENTO: TFloatField;
    qVisaoVisitaOUTRASDESPESAS: TFloatField;
    qVisaoVisitaOBS: TStringField;
    qVisaoVisitaDATACRIACAO: TDateTimeField;
    qVisaoVisitaUSUARIOCRIACAO: TStringField;
    qVisaoVisitaDATAALTERACAO: TDateTimeField;
    qVisaoVisitaUSUARIOALTERACAO: TStringField;
    qVisaoVisitaNOME: TStringField;
    qAux: TQuery;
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
    qVisitaIDCRMCOLABORADOR: TIntegerField;
    qVisaoVisitaIDCRMCOLABORADOR: TIntegerField;
    qVisaoVisitaNOMECOLABORADOR: TStringField;
    qTipoVisita: TQuery;
    dsTipoVisita: TDataSource;
    qTipoVisitaCODCOLIGADA: TIntegerField;
    qTipoVisitaIDCRMTIPOVISITA: TIntegerField;
    qTipoVisitaDESCRICAO: TStringField;
    qTipoVisitaATIVO: TStringField;
    qTipoVisitaUSUARIOCRIACAO: TStringField;
    qTipoVisitaDATACRIACAO: TDateTimeField;
    qTipoVisitaUSUARIOALTERACAO: TStringField;
    qTipoVisitaDATAALTERACAO: TDateTimeField;
    qVisitaIDCRMTIPOVISITA: TIntegerField;
    qFilial: TQuery;
    IntegerField4: TIntegerField;
    IntegerField5: TIntegerField;
    StringField8: TStringField;
    FloatField3: TFloatField;
    StringField9: TStringField;
    DateTimeField4: TDateTimeField;
    StringField10: TStringField;
    DateTimeField5: TDateTimeField;
    dsFilial: TDataSource;
    qVisitaIDCRMFILIAL: TIntegerField;
    procedure qVisitaAfterInsert(DataSet: TDataSet);
    procedure qVisitaBeforePost(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qVisaoVisitaAfterScroll(DataSet: TDataSet);
    procedure qVisitaIDCRMCLIENTEChange(Sender: TField);
    procedure qVisitaAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlPadrao : String;
  end;

var
  dmVisita: TdmVisita;

implementation

uses uFuncCustom, uMain, uCadastroVisita;

{$R *.dfm}

procedure TdmVisita.qVisitaAfterInsert(DataSet: TDataSet);
begin
  qVisitaIDCRMVISITA.Value := PegaProximoID('CRMVISITA', 'IDCRMVISITA');
  qVisitaCODCOLIGADA.Value := fMain.Empresa;
  qVisitaDATA.Value := Date;
  qVisitaKMDESLOCAMENTO.Value := 0;
  qVisitaVALORPEDAGIO.Value := 0;
  qVisitaVALORALIMENTACAO.Value := 0;
  qVisitaVALORHOTEL.Value := 0;
  qVisitaVALORESTACIONAMENTO.Value := 0;
  qVisitaOUTRASDESPESAS.Value := 0;
  qVisitaUSUARIOCRIACAO.Value := fMain.Usuario;
  qVisitaDATACRIACAO.Value := Now();
end;

procedure TdmVisita.qVisitaBeforePost(DataSet: TDataSet);
begin
  if qVisita.state = dsInsert then
    qVisitaIDCRMVISITA.Value := PegaProximoID('CRMVISITA', 'IDCRMVISITA');

  qVisitaUSUARIOALTERACAO.Value := fMain.Usuario;
  qVisitaDATAALTERACAO.Value := Now();
end;

procedure TdmVisita.DataModuleCreate(Sender: TObject);
begin
  qVisita.Close;
  qVisita.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qVisita.Open;

  sqlPadrao := ' SELECT A.*, B.NOME, C.NOME NOMECOLABORADOR ' +
               '   FROM CRMVISITA A, ' +
               '        CRMCLIENTE B, ' +
               '        CRMCOLABORADOR C '+
               '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
               '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
               '    AND A.IDCRMCOLABORADOR = C.IDCRMCOLABORADOR ';

  qCliente.Close;
  qCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qCliente.Open;

  qColaborador.Close;
  qColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qColaborador.Open;

  qTipoVisita.Close;
  qTipoVisita.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qTipoVisita.ParamByName('IDCRMTIPOVISITA').Value := 0;
  qTipoVisita.Open;

  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;
end;

procedure TdmVisita.qVisaoVisitaAfterScroll(DataSet: TDataSet);
begin
  qVisita.Close;
  qVisita.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qVisita.ParamByName('IDCRMVISITA').Value := qVisaoVisitaIDCRMVISITA.AsInteger;
  qVisita.Open;

//  qVisita.Locate('CODCOLIGADA;IDCRMVISITA', varArrayOf([qVisaoVisitaCODCOLIGADA.Value, qVisaoVisitaIDCRMVISITA.Value]), []);
end;

procedure TdmVisita.qVisitaIDCRMCLIENTEChange(Sender: TField);
begin
  if fCadastroVisita <> Nil then
    fCadastroVisita.ChecaTipoCliente;
end;

procedure TdmVisita.qVisitaAfterScroll(DataSet: TDataSet);
begin
  if fCadastroVisita <> Nil then
    fCadastroVisita.ChecaTipoCliente;

  qTipoVisita.Close;
  qTipoVisita.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qTipoVisita.ParamByName('IDCRMTIPOVISITA').Value := qVisitaIDCRMTIPOVISITA.AsInteger;
  qTipoVisita.Open;
end;

end.
