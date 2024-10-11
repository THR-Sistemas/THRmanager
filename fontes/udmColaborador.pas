unit udmColaborador;

interface

uses
  SysUtils, Classes, DB, DBTables, Variants;

type
  TdmColaborador = class(TDataModule)
    qVisaoColaborador: TQuery;
    dsVisaoColaborador: TDataSource;
    qAux: TQuery;
    qColaborador: TQuery;
    dsColaborador: TDataSource;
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
    qFuncao: TQuery;
    qFuncaoIDCRMFUNCAO: TIntegerField;
    qFuncaoCODCOLIGADA: TIntegerField;
    qFuncaoDESCRICAO: TStringField;
    dsFuncao: TDataSource;
    qVisaoColaboradorIDCRMCOLABORADOR: TIntegerField;
    qVisaoColaboradorCODCOLIGADA: TIntegerField;
    qVisaoColaboradorNOME: TStringField;
    qVisaoColaboradorTIPOPESSOA: TStringField;
    qVisaoColaboradorCNPJCPF: TStringField;
    qVisaoColaboradorTELEFONE: TStringField;
    qVisaoColaboradorDATAADMISSAO: TDateTimeField;
    qVisaoColaboradorCOMISSIONADO: TStringField;
    qVisaoColaboradorSALARIOFIXO: TFloatField;
    qVisaoColaboradorVALORREPASSEKM: TFloatField;
    qVisaoColaboradorIDCRMFUNCAO: TIntegerField;
    qVisaoColaboradorDESCRICAO: TStringField;
    qColaboradorUSUARIOCRIACAO: TStringField;
    qColaboradorDATACRIACAO: TDateTimeField;
    qColaboradorUSUARIOALTERACAO: TStringField;
    qColaboradorDATAALTERACAO: TDateTimeField;
    qVisaoColaboradorUSUARIOCRIACAO: TStringField;
    qVisaoColaboradorDATACRIACAO: TDateTimeField;
    qVisaoColaboradorUSUARIOALTERACAO: TStringField;
    qVisaoColaboradorDATAALTERACAO: TDateTimeField;
    qColaboradorATIVO: TStringField;
    qVisaoColaboradorATIVO: TStringField;
    qUsuario: TQuery;
    dsUsuario: TDataSource;
    qUsuarioCODUSUARIO: TStringField;
    qUsuarioNOME: TStringField;
    qUsuarioSENHA: TStringField;
    qUsuarioEMAIL: TStringField;
    qUsuarioCODRPR: TStringField;
    qUsuarioAPMENU: TSmallintField;
    qUsuarioAPSTATUS: TSmallintField;
    qUsuarioESCONDEMENU: TSmallintField;
    qColaboradorIDCRMUSUARIO: TStringField;
    qVisaoColaboradorIDCRMUSUARIO: TStringField;
    qColaboradorIDCRMFILIAL: TIntegerField;
    qColaboradorCUSTOMEDIOHORA: TFloatField;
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
    qColaboradorPARTICIPAGRAFICO: TStringField;
    qColaboradorAPELIDO: TStringField;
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
    qVisaoCliente: TQuery;
    dsVisaoCliente: TDataSource;
    qVisaoClienteIDCRMCLIENTE: TIntegerField;
    qVisaoClienteNOME: TStringField;
    qVisaoClienteCNPJCPF: TStringField;
    qVisaoClienteIDCRMCOLABORADORCLIENTE: TIntegerField;
    qVisaoClienteCODCOLIGADA: TIntegerField;
    qVisaoClienteIDCRMCOLABORADOR: TIntegerField;
    qColaboradorFLAGREPASSE: TStringField;
    qColaboradorRECEBEAGENDA: TStringField;
    qColaboradorFLAGRESUMOCOMISSAO: TStringField;
    qColaboradorTIPOCOMISSIONAMENTO: TStringField;
    qColaborador2: TQuery;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    dsColaborador2: TDataSource;
    qColaboradorAgregado: TQuery;
    StringField2: TStringField;
    dsColaboradorAgregado: TDataSource;
    qColaboradorAgregadoIDCRMCOLABORADORAGREGADO: TIntegerField;
    qColaboradorAgregadoCODCOLIGADA: TIntegerField;
    qVisaoColaboradorCUSTOMEDIOHORA: TFloatField;
    qVisaoColaboradorIDCRMFILIAL: TIntegerField;
    qVisaoColaboradorPARTICIPAGRAFICO: TStringField;
    qVisaoColaboradorAPELIDO: TStringField;
    qVisaoColaboradorFLAGREPASSE: TStringField;
    qVisaoColaboradorRECEBEAGENDA: TStringField;
    qVisaoColaboradorFLAGRESUMOCOMISSAO: TStringField;
    qVisaoColaboradorTIPOCOMISSIONAMENTO: TStringField;
    dsVisaoHabilidade: TDataSource;
    qVisaoHabilidade: TQuery;
    qVisaoHabilidadeCODCOLIGADA: TIntegerField;
    qVisaoHabilidadeIDHABILIDADE: TStringField;
    qVisaoHabilidadeIDCRMCOLABORADOR: TIntegerField;
    qVisaoHabilidadeIDCRMCOLABORADORHABILIDADE: TIntegerField;
    qVisaoHabilidadeDESCRICAO: TStringField;
    dsHabilidade: TDataSource;
    qHabilidade: TQuery;
    qHabilidadeIDHABILIDADE: TStringField;
    qHabilidadeDESCRICAO: TStringField;
    qColaboradorAgregadoVALORHORA: TBCDField;
    procedure qVisaoColaboradorAfterScroll(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qColaboradorAfterInsert(DataSet: TDataSet);
    procedure qColaboradorBeforePost(DataSet: TDataSet);
    procedure qColaboradorAfterScroll(DataSet: TDataSet);
    procedure qColaboradorTIPOPESSOAChange(Sender: TField);
  private
    { Private declarations }
  public
    { Public declarations }
    SQLPadrao : String;
  end;

var
  dmColaborador: TdmColaborador;

implementation

uses uFuncCustom, uMain, uCadastroColaborador;

{$R *.dfm}

procedure TdmColaborador.qVisaoColaboradorAfterScroll(DataSet: TDataSet);
begin
  qColaborador.Close;
  qColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qColaborador.Open;

  if not qVisaoColaborador.IsEmpty then
    qColaborador.Locate('IDCRMCOLABORADOR;CODCOLIGADA', VarArrayOf([qVisaoColaboradorIDCRMCOLABORADOR.Value, qVisaoColaboradorCODCOLIGADA.Value]), []);
end;

procedure TdmColaborador.DataModuleCreate(Sender: TObject);
begin
  SQLPadrao := ' SELECT A.*, B.DESCRICAO ' +
               '   FROM CRMCOLABORADOR A, CRMFUNCAO B ' +
               '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.IDCRMFUNCAO = B.IDCRMFUNCAO ';

  qFuncao.Close;
  qFuncao.Open;

  qUsuario.Close;
  qUsuario.Open;

  qCliente2.Close;
  qCliente2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qCliente2.Open;

  qHabilidade.Close;
  qHabilidade.Open;

  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;

  qVisaoColaborador.Close;
  qVisaoColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qVisaoColaborador.Open;

  if qVisaoColaborador.IsEmpty then
  begin
    qColaborador.Close;
    qColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qColaborador.Open;
  end;
end;

procedure TdmColaborador.qColaboradorAfterInsert(DataSet: TDataSet);
begin
  qColaboradorIDCRMCOLABORADOR.Value := PegaProximoID('CRMCOLABORADOR', 'IDCRMCOLABORADOR');
  qColaboradorTIPOPESSOA.Value := 'F';
  qColaboradorCOMISSIONADO.Value := 'N';
  qColaboradorTIPOCOMISSIONAMENTO.Value := 'NENHUM';
  qColaboradorFLAGREPASSE.Value := 'N';
  qColaboradorATIVO.Value := 'S';
  qColaboradorPARTICIPAGRAFICO.Value := 'S';
  qColaboradorVALORREPASSEKM.Value := 0;
  qColaboradorSALARIOFIXO.Value := 0;
  qColaboradorCUSTOMEDIOHORA.Value := 0;
  qColaboradorUSUARIOCRIACAO.Value := fMain.Usuario;
  qColaboradorDATACRIACAO.Value := Now();
end;

procedure TdmColaborador.qColaboradorBeforePost(DataSet: TDataSet);
begin
  if qColaborador.state = dsInsert then
    qColaboradorIDCRMCOLABORADOR.Value := PegaProximoID('CRMCOLABORADOR', 'IDCRMCOLABORADOR');

  qColaboradorUSUARIOALTERACAO.Value := fMain.Usuario;
  qColaboradorDATAALTERACAO.Value := Now();

  if qColaboradorTIPOCOMISSIONAMENTO.AsString = 'NENHUM' then
    qColaboradorCOMISSIONADO.AsString := 'N'
  else
    qColaboradorCOMISSIONADO.AsString := 'S';
end;

procedure TdmColaborador.qColaboradorAfterScroll(DataSet: TDataSet);
begin
  if fCadastroColaborador <> Nil then
  begin
    if qColaboradorTIPOPESSOA.Value = 'F' then
    begin
      fCadastroColaborador.cbTipoPessoa.ItemIndex := 0;
      qColaboradorCNPJCPF.EditMask := '999\.999\.999\-99;1;_';
    end
    else
    begin
      fCadastroColaborador.cbTipoPessoa.ItemIndex := 1;
      qColaboradorCNPJCPF.EditMask := '99\.999\.999\/9999\-99;1;_';
    end;
  end;

  qVisaoCliente.Close;
  qVisaoCliente.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qVisaoCliente.ParamByName('IDCRMCOLABORADOR').AsInteger := qColaboradorIDCRMCOLABORADOR.AsInteger;
  qVisaoCliente.Open;

  qVisaoHabilidade.Close;
  qVisaoHabilidade.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qVisaoHabilidade.ParamByName('IDCRMCOLABORADOR').AsInteger := qColaboradorIDCRMCOLABORADOR.AsInteger;
  qVisaoHabilidade.Open;

  qColaborador2.Close;
  qColaborador2.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qColaborador2.Open;

  qColaboradorAgregado.Close;
  qColaboradorAgregado.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qColaboradorAgregado.ParamByName('IDCRMCOLABORADOR').AsInteger := qColaboradorIDCRMCOLABORADOR.AsInteger;
  qColaboradorAgregado.Open;
end;

procedure TdmColaborador.qColaboradorTIPOPESSOAChange(Sender: TField);
begin
  if qColaboradorTIPOPESSOA.Value = 'F' then
    qColaboradorCNPJCPF.EditMask := '999\.999\.999\-99;1;_'
  else if qColaboradorTIPOPESSOA.Value = 'J' then
    qColaboradorCNPJCPF.EditMask := '99\.999\.999\/9999\-99;1;_';
end;

end.
