unit udmProposta;

interface

uses
  SysUtils, Classes, DB, DBTables, Variants;

type
  TdmProposta = class(TDataModule)
    qProposta: TQuery;
    dsProposta: TDataSource;
    qPropostaCODCOLIGADA: TIntegerField;
    qPropostaIDCRMPROPOSTA: TIntegerField;
    qPropostaIDCRMFILIAL: TIntegerField;
    qPropostaDATA: TDateTimeField;
    qPropostaSTATUS: TStringField;
    qPropostaIDCRMCLIENTE: TIntegerField;
    qPropostaAC: TStringField;
    qPropostaIDCRMPROJETO: TIntegerField;
    qPropostaUSUARIOCRIACAO: TStringField;
    qPropostaDATACRIACAO: TDateTimeField;
    qPropostaUSUARIOALTERACAO: TStringField;
    qPropostaDATAALTERACAO: TDateTimeField;
    qVisaoProposta: TQuery;
    dsVisaoProposta: TDataSource;
    qVisaoPropostaNOMEFILIAL: TStringField;
    qVisaoPropostaNOMECLIENTE: TStringField;
    qVisaoPropostaNOMEPROJETO: TStringField;
    qVisaoPropostaCODCOLIGADA: TIntegerField;
    qVisaoPropostaIDCRMPROPOSTA: TIntegerField;
    qVisaoPropostaIDCRMFILIAL: TIntegerField;
    qVisaoPropostaDATA: TDateTimeField;
    qVisaoPropostaSTATUS: TStringField;
    qVisaoPropostaIDCRMCLIENTE: TIntegerField;
    qVisaoPropostaAC: TStringField;
    qVisaoPropostaIDCRMPROJETO: TIntegerField;
    qVisaoPropostaUSUARIOCRIACAO: TStringField;
    qVisaoPropostaDATACRIACAO: TDateTimeField;
    qVisaoPropostaUSUARIOALTERACAO: TStringField;
    qVisaoPropostaDATAALTERACAO: TDateTimeField;
    qFilial2: TQuery;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField1: TStringField;
    FloatField1: TFloatField;
    StringField2: TStringField;
    DateTimeField1: TDateTimeField;
    StringField3: TStringField;
    DateTimeField2: TDateTimeField;
    dsFilial2: TDataSource;
    qFilial: TQuery;
    qFilialIDCRMFILIAL: TIntegerField;
    qFilialCODCOLIGADA: TIntegerField;
    qFilialNOME: TStringField;
    qFilialREPASSEIMPOSTO: TFloatField;
    qFilialUSUARIOCRIACAO: TStringField;
    qFilialDATACRIACAO: TDateTimeField;
    qFilialUSUARIOALTERACAO: TStringField;
    qFilialDATAALTERACAO: TDateTimeField;
    dsFilial: TDataSource;
    qCliente: TQuery;
    dsCliente: TDataSource;
    qClienteCODCOLIGADA: TIntegerField;
    qClienteIDCRMCLIENTE: TIntegerField;
    qClienteNOME: TStringField;
    qProjeto: TQuery;
    dsProjeto: TDataSource;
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
    qProjetoFINALIZADO: TStringField;
    qProjetoIDCRMPRODUTO: TIntegerField;
    qProjetoFLAGNF: TStringField;
    qProjetoIDCRMCOLABORADORREPASSE: TIntegerField;
    qProjetoVALORHORAREPASSE: TFloatField;
    procedure qPropostaAfterInsert(DataSet: TDataSet);
    procedure qPropostaBeforePost(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure dsFilialDataChange(Sender: TObject; Field: TField);
    procedure qVisaoPropostaAfterScroll(DataSet: TDataSet);
    procedure qPropostaIDCRMCLIENTEChange(Sender: TField);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlFilial, sqlProposta : String;
  end;

var
  dmProposta: TdmProposta;

implementation

uses uFuncCustom, uMain, uCadastroProposta;

{$R *.dfm}

procedure TdmProposta.qPropostaAfterInsert(DataSet: TDataSet);
begin
  qPropostaIDCRMPROPOSTA.Value := PegaProximoID('CRMPROPOSTA', 'IDCRMPROPOSTA');
  qPropostaCODCOLIGADA.Value := fMain.Empresa;
  qPropostaUSUARIOCRIACAO.Value := fMain.Usuario;
  qPropostaDATACRIACAO.Value := Now();
end;

procedure TdmProposta.qPropostaBeforePost(DataSet: TDataSet);
begin
  if qProposta.state = dsInsert then
    qPropostaIDCRMPROPOSTA.Value := PegaProximoID('CRMPROPOSTA', 'IDCRMPROPOSTA');

  qPropostaUSUARIOALTERACAO.Value := fMain.Usuario;
  qPropostaDATAALTERACAO.Value := Now();
end;

procedure TdmProposta.DataModuleCreate(Sender: TObject);
begin
  qCliente.Close;
  qCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qCliente.Open;

  qFilial2.Close;
  qFilial2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial2.Open;

  sqlFilial := ' SELECT * FROM CRMFILIAL WHERE CODCOLIGADA = :CODCOLIGADA ';

  sqlProposta := ' SELECT B.NOME NOMEFILIAL, ' +
                 '        C.NOME NOMECLIENTE, ' +
                 '        D.NOME NOMEPROJETO, ' +
                 '        A.* ' +
                 '   FROM CRMPROPOSTA A, ' +
                 '        CRMFILIAL B, ' +
                 '        CRMCLIENTE C, ' +
                 '        CRMPROJETO D ' +
                 '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                 '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                 '    AND A.IDCRMFILIAL = B.IDCRMFILIAL ' +
                 '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                 '    AND A.IDCRMCLIENTE = C.IDCRMCLIENTE ' +
                 '    AND A.CODCOLIGADA = D.CODCOLIGADA ' +
                 '    AND A.IDCRMPROJETO = D.IDCRMPROJETO ';
end;

procedure TdmProposta.dsFilialDataChange(Sender: TObject; Field: TField);
begin
//
end;

procedure TdmProposta.qVisaoPropostaAfterScroll(DataSet: TDataSet);
begin
  qProposta.Close;
  qProposta.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qProposta.Open;

  if not qVisaoProposta.IsEmpty then
    qProposta.Locate('CODCOLIGADA;IDCRMPROPOSTA', VarArrayOf([qVisaoPropostaCODCOLIGADA.Value, qVisaoPropostaIDCRMPROPOSTA.Value]), []);
end;

procedure TdmProposta.qPropostaIDCRMCLIENTEChange(Sender: TField);
begin
  qPropostaIDCRMPROJETO.AsString := '';

  qProjeto.Close;
  qProjeto.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qProjeto.ParamByName('IDCRMCLIENTE').AsInteger := qClienteIDCRMCLIENTE.Value;
  qProjeto.Open;
end;

end.
