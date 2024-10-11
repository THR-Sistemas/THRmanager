unit udmForeCast;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmForecast = class(TDataModule)
    dsForecast: TDataSource;
    qForecast: TQuery;
    qForecastIDCRMFORECAST: TIntegerField;
    qForecastCODCOLIGADA: TIntegerField;
    qForecastIDCRMCOLABORADOR: TIntegerField;
    qForecastIDCRMCLIENTE: TIntegerField;
    qForecastIDCRMPRODUTO: TIntegerField;
    qForecastNOMECONTATO: TStringField;
    qForecastNOMEDECISOR: TStringField;
    qForecastTIPO: TStringField;
    qForecastMESPREVISAOFECHAMENTO: TSmallintField;
    qForecastANOPREVISAOFECHAMENTO: TIntegerField;
    qForecastOBSERVACAO: TStringField;
    qForecastUSUARIOCRIACAO: TStringField;
    qForecastDATACRIACAO: TDateTimeField;
    qForecastUSUARIOALTERACAO: TStringField;
    qForecastDATAALTERACAO: TDateTimeField;
    dsItem: TDataSource;
    qItem: TQuery;
    dsEnvioProposta: TDataSource;
    qEnvioProposta: TQuery;
    qItemCODCOLIGADA: TIntegerField;
    qItemIDCRMFORECAST: TIntegerField;
    qItemIDCRMFORECASTITEM: TIntegerField;
    qItemIDHABILIDADE: TStringField;
    qItemIDCRMFILIAL: TIntegerField;
    qEnvioPropostaCODCOLIGADA: TIntegerField;
    qEnvioPropostaIDCRMFORECAST: TIntegerField;
    qEnvioPropostaIDCRMENVIOPROPOSTA: TIntegerField;
    qEnvioPropostaOBSERVACAO: TStringField;
    qEnvioPropostaDATA: TDateTimeField;
    qEnvioPropostaNUMERO: TStringField;
    dsProduto: TDataSource;
    qProduto: TQuery;
    qProdutoIDCRMPRODUTO: TIntegerField;
    qProdutoDESCRICAO: TStringField;
    dsColaborador: TDataSource;
    qColaborador: TQuery;
    qColaboradorIDCRMCOLABORADOR: TIntegerField;
    qColaboradorNOME: TStringField;
    qCliente: TQuery;
    qClienteIDCRMCLIENTE: TIntegerField;
    qClienteNOME: TStringField;
    dsCliente: TDataSource;
    dsHabilidade: TDataSource;
    qHabilidade: TQuery;
    qHabilidadeIDHABILIDADE: TStringField;
    qHabilidadeDESCRICAO: TStringField;
    dsFilial: TDataSource;
    qFilial: TQuery;
    qFilialIDCRMFILIAL: TIntegerField;
    qFilialNOME: TStringField;
    qForecastVALORHORA: TBCDField;
    qForecastVALORLICENCA: TBCDField;
    qForecastVALORMANUTENCAO: TBCDField;
    qItemQTDEHORAS: TBCDField;
    qItemUSUARIOCRIACAO: TStringField;
    qItemDATACRIACAO: TDateTimeField;
    qItemUSUARIOALTERACAO: TStringField;
    qItemDATAALTERACAO: TDateTimeField;
    qEnvioPropostaUSUARIOCRIACAO: TStringField;
    qEnvioPropostaDATACRIACAO: TDateTimeField;
    qEnvioPropostaUSUARIOALTERACAO: TStringField;
    qEnvioPropostaDATAALTERACAO: TDateTimeField;
    qForecastDESCRICAO: TStringField;
    qForecastIMPOSTO: TIntegerField;
    dsTotalForecast: TDataSource;
    qTotalForecast: TQuery;
    qItemTOTALITEM: TBCDField;
    dsVisaoItem: TDataSource;
    qVisaoItem: TQuery;
    qVisaoItemCODCOLIGADA: TIntegerField;
    qVisaoItemIDCRMFORECAST: TIntegerField;
    qVisaoItemIDCRMFORECASTITEM: TIntegerField;
    qVisaoItemIDHABILIDADE: TStringField;
    qVisaoItemIDCRMFILIAL: TIntegerField;
    qVisaoItemUSUARIOCRIACAO: TStringField;
    qVisaoItemDATACRIACAO: TDateTimeField;
    qVisaoItemUSUARIOALTERACAO: TStringField;
    qVisaoItemDATAALTERACAO: TDateTimeField;
    qVisaoItemHABILIDADE: TStringField;
    qVisaoItemFILIAL: TStringField;
    qVisaoItemTOTALITEM: TBCDField;
    qVisaoItemQTDEHORAS: TBCDField;
    qEnvioPropostaEMAIL: TStringField;
    dsVisaoForecast: TDataSource;
    qVisaoForecast: TQuery;
    qVisaoForecastIDCRMFORECAST: TIntegerField;
    qVisaoForecastCODCOLIGADA: TIntegerField;
    qVisaoForecastIDCRMCOLABORADOR: TIntegerField;
    qVisaoForecastIDCRMCLIENTE: TIntegerField;
    qVisaoForecastIDCRMPRODUTO: TIntegerField;
    qVisaoForecastNOMECONTATO: TStringField;
    qVisaoForecastNOMEDECISOR: TStringField;
    qVisaoForecastTIPO: TStringField;
    qVisaoForecastMESPREVISAOFECHAMENTO: TSmallintField;
    qVisaoForecastANOPREVISAOFECHAMENTO: TIntegerField;
    qVisaoForecastOBSERVACAO: TStringField;
    qVisaoForecastUSUARIOCRIACAO: TStringField;
    qVisaoForecastDATACRIACAO: TDateTimeField;
    qVisaoForecastUSUARIOALTERACAO: TStringField;
    qVisaoForecastDATAALTERACAO: TDateTimeField;
    qVisaoForecastDESCRICAO: TStringField;
    qVisaoForecastIMPOSTO: TIntegerField;
    qVisaoForecastCOLABORADOR: TStringField;
    qVisaoForecastCLIENTE: TStringField;
    qVisaoForecastPRODUTO: TStringField;
    qVisaoForecastDESCTIPO: TStringField;
    qVisaoForecastVALORHORA: TBCDField;
    qVisaoForecastVALORLICENCA: TBCDField;
    qVisaoForecastVALORMANUTENCAO: TBCDField;
    dsVisaoCliente: TDataSource;
    qVisaoCliente: TQuery;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    dsTotalGeral: TDataSource;
    qTotalGeral: TQuery;
    qTotalGeralTOTALHORAS: TBCDField;
    qTotalGeralVALORTOTAL: TBCDField;
    qTotalGeralTOTALICENCA: TBCDField;
    qTotalGeralTOTALMANUTENCAO: TBCDField;
    qVisaoForecastTOTALHORAS: TBCDField;
    qTotalForecastTOTALHORAS: TBCDField;
    qTotalForecastVALORTOTALHORAS: TBCDField;
    qTotalForecastVALORPROPOSTA: TBCDField;
    qVisaoForecastVALORTOTALHORAS: TBCDField;
    qVisaoForecastVALORPROPOSTA: TBCDField;
    qTotalGeralTOTALPROPOSTA: TBCDField;
    qAux: TQuery;
    qAux2: TQuery;
    procedure qForecastAfterInsert(DataSet: TDataSet);
    procedure qForecastBeforePost(DataSet: TDataSet);
    procedure qItemAfterInsert(DataSet: TDataSet);
    procedure qEnvioPropostaAfterInsert(DataSet: TDataSet);
    procedure qItemBeforePost(DataSet: TDataSet);
    procedure qEnvioPropostaBeforePost(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qForecastAfterScroll(DataSet: TDataSet);
    procedure qForecastAfterPost(DataSet: TDataSet);
    procedure qItemAfterDelete(DataSet: TDataSet);
    procedure qItemAfterPost(DataSet: TDataSet);
    procedure qItemCalcFields(DataSet: TDataSet);
    procedure qVisaoItemAfterScroll(DataSet: TDataSet);
    procedure qVisaoItemCalcFields(DataSet: TDataSet);
    procedure qVisaoForecastAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
    function CalculaTotalProposta: Real;
    procedure AbreVisaoItem;
    procedure LocalizaItem;
  public
    { Public declarations }
    SQLPadrao: string;
    function CopiaForeCast(Coligada,IdForecast: Integer): integer;
  end;

var
  dmForecast: TdmForecast;

implementation

uses uMain, uFuncCustom, uCadastroForecast, uVisaoForecast;

{$R *.dfm}

procedure TdmForecast.qForecastAfterInsert(DataSet: TDataSet);
begin
  qForecastIDCRMFORECAST.Value := PegaProximoID('CRMFORECAST', 'IDCRMFORECAST');
  qForecastUSUARIOCRIACAO.Value := fMain.Usuario;
  qForecastDATACRIACAO.Value := Now();
  qForecastIMPOSTO.Value := 0;
  if fCadastroForecast <> nil then
    fCadastroForecast.rgTipo.ItemIndex := - 1;
end;

procedure TdmForecast.qForecastBeforePost(DataSet: TDataSet);
begin
  if qForecast.state = dsInsert then
    qForecastIDCRMFORECAST.Value := PegaProximoID('CRMFORECAST', 'IDCRMFORECAST');

  if (fCadastroForecast <> nil) and (fCadastroForecast.rgTipo.ItemIndex > -1) then
    qForecastTIPO.AsInteger := fCadastroForecast.rgTipo.ItemIndex + 1;

  qForecastUSUARIOALTERACAO.Value := fMain.Usuario;
  qForecastDATAALTERACAO.Value := Now();

end;

procedure TdmForecast.qItemAfterInsert(DataSet: TDataSet);
begin
  qItemIDCRMFORECASTITEM.Value := PegaProximoID('CRMFORECASTITEM', 'IDCRMFORECASTITEM');
  qItemIDCRMFORECAST.Value := qForecastIDCRMFORECAST.Value;
  qItemCODCOLIGADA.Value := fMain.Empresa;
  qItemUSUARIOCRIACAO.AsString := fMain.Usuario;
  qItemDATACRIACAO.AsDateTime  := Now;
end;

procedure TdmForecast.qEnvioPropostaAfterInsert(DataSet: TDataSet);
begin
  qEnvioPropostaIDCRMENVIOPROPOSTA.Value := PegaProximoID('CRMFORECASTENVIOPROPOSTA', 'IDCRMENVIOPROPOSTA');
  qEnvioPropostaIDCRMFORECAST.Value := qForecastIDCRMFORECAST.Value;
  qEnvioPropostaCODCOLIGADA.Value := fMain.Empresa;
  qEnvioPropostaUSUARIOCRIACAO.AsString := fMain.Usuario;
  qEnvioPropostaDATACRIACAO.AsDateTime := Now;
end;

procedure TdmForecast.qItemBeforePost(DataSet: TDataSet);
begin
  if qItem.state = dsInsert then
    qItemIDCRMFORECASTITEM.Value := PegaProximoID('CRMFORECASTITEM', 'IDCRMFORECASTITEM');
  qItemUSUARIOALTERACAO.AsString := fMain.Usuario;
  qItemDATAALTERACAO.AsDateTime  := Now;  
end;

procedure TdmForecast.qEnvioPropostaBeforePost(DataSet: TDataSet);
begin
  if qEnvioProposta.state = dsInsert then
    qEnvioPropostaIDCRMENVIOPROPOSTA.Value := PegaProximoID('CRMFORECASTENVIOPROPOSTA', 'IDCRMENVIOPROPOSTA');
  qEnvioPropostaUSUARIOALTERACAO.AsString := fMain.Usuario;
  qEnvioPropostaDATAALTERACAO.AsDateTime := Now;
end;

procedure TdmForecast.DataModuleCreate(Sender: TObject);
begin
  SQLPadrao := ' SELECT * FROM ( ' +
               ' SELECT A.*, ' +
               '        B.NOME COLABORADOR, ' +
               '        C.NOME CLIENTE, ' +
               '        D.DESCRICAO PRODUTO, ' +
               '        CASE A.TIPO ' +
               '          WHEN 1 THEN ''CONSERVADOR'' ' +
               '          WHEN 2 THEN ''OTIMISTA'' ' +
               '          WHEN 3 THEN ''EM CASA'' ' +
               '        END DESCTIPO, ' +
               '        ISNULL((Select SUM(ISNULL(QTDEHORAS,0)) FROM CRMFORECASTITEM E WHERE E.CODCOLIGADA = A.CODCOLIGADA AND E.IDCRMFORECAST = A.IDCRMFORECAST),0) TOTALHORAS, ' +
               '        ISNULL((Select SUM(ISNULL(QTDEHORAS,0))* ISNULL(VALORHORA,0) FROM CRMFORECASTITEM E WHERE E.CODCOLIGADA = A.CODCOLIGADA AND E.IDCRMFORECAST = A.IDCRMFORECAST),0) VALORTOTALHORAS, ' +
               '        ISNULL((Select SUM(ISNULL(QTDEHORAS,0))* ISNULL(VALORHORA,0) FROM CRMFORECASTITEM E WHERE E.CODCOLIGADA = A.CODCOLIGADA AND E.IDCRMFORECAST = A.IDCRMFORECAST),0) + VALORLICENCA VALORPROPOSTA ' +
               ' FROM CRMFORECAST A ' +
               ' LEFT OUTER JOIN CRMCOLABORADOR B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR ' +
               ' LEFT OUTER JOIN CRMCLIENTE C ON C.CODCOLIGADA = A.CODCOLIGADA AND C.IDCRMCLIENTE = A.IDCRMCLIENTE ' +
               ' LEFT OUTER JOIN CRMPRODUTO D ON D.CODCOLIGADA = A.CODCOLIGADA AND D.IDCRMPRODUTO = A.IDCRMPRODUTO ' +
               ' ) X ' +
               ' WHERE CODCOLIGADA = :CODCOLIGADA ';

  qProduto.Close;
  qProduto.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qProduto.Open;

  qColaborador.Close;
  qColaborador.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qColaborador.Open;

  qCliente.Close;
  qCliente.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qCliente.Open;

  qVisaoCliente.Close;
  qVisaoCliente.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qVisaoCliente.Open;

  qHabilidade.Close;
  qHabilidade.Open;

  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qFilial.Open;

end;

procedure TdmForecast.qForecastAfterScroll(DataSet: TDataSet);
begin
  {if fCadastroForecast <> nil then
  begin
    qVisaoForecast.AfterScroll := nil;
    qVisaoForecast.Locate('IDCRMFORECAST', qForecastIDCRMFORECAST.AsInteger, []);
    qVisaoForecast.AfterScroll := qVisaoForecastAfterScroll;
  end;}

  AbreVisaoItem;

  qEnvioProposta.Close;
  qEnvioProposta.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qEnvioProposta.ParamByName('IDCRMFORECAST').Value := qForecastIDCRMFORECAST.Value;
  qEnvioProposta.Open;

  CalculaTotalProposta;

  if fCadastroForecast <> nil then
  begin
    fCadastroForecast.ChecaMudancaUsuario;
    if not qForecastTipo.IsNull then
    begin
      fCadastroForecast.rgTipo.OnClick := nil;
      fCadastroForecast.rgTipo.ItemIndex := (qForecastTIPO.AsInteger - 1);
      fCadastroForecast.rgTipo.OnClick := fCadastroForecast.rgTipoClick;
    end;
  end;
end;

procedure TdmForecast.qForecastAfterPost(DataSet: TDataSet);
begin
  CalculaTotalProposta;
  LocalizaItem;
end;

function TdmForecast.CalculaTotalProposta: Real;
begin
  qTotalForecast.Close;
  qTotalForecast.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qTotalForecast.ParamByName('IDCRMFORECAST').Value := qForecastIDCRMFORECAST.Value;
  qTotalForecast.Open;
  result := qTotalForecastVALORPROPOSTA.AsFloat;
end;

procedure TdmForecast.qItemAfterDelete(DataSet: TDataSet);
begin
  CalculaTotalProposta;
  AbreVisaoItem;
end;

procedure TdmForecast.qItemAfterPost(DataSet: TDataSet);
begin
  CalculaTotalProposta;
  LocalizaItem;
end;

procedure TdmForecast.qItemCalcFields(DataSet: TDataSet);
begin
  qItemTOTALITEM.AsFloat := qItemQTDEHORAS.AsFloat * qForecastVALORHORA.AsFloat;
end;

procedure TdmForecast.qVisaoItemAfterScroll(DataSet: TDataSet);
begin
  qItem.Close;
  qItem.ParamByName('CODCOLIGADA').AsInteger := DataSet.FieldByName('CODCOLIGADA').AsInteger;
  qItem.ParamByName('IDCRMFORECAST').AsInteger := DataSet.FieldByName('IDCRMFORECAST').AsInteger;
  qItem.ParamByName('IDCRMFORECASTITEM').AsInteger := DataSet.FieldByName('IDCRMFORECASTITEM').AsInteger;
  qItem.Open;
  if not qVisaoItem.IsEmpty then
    qItem.Locate('IDCRMFORECASTITEM', qVisaoItemIDCRMFORECASTITEM.Value, []);
end;

procedure TdmForecast.qVisaoItemCalcFields(DataSet: TDataSet);
begin
  qVisaoItemTOTALITEM.AsFloat := qVisaoItemQTDEHORAS.AsFloat * qForecastVALORHORA.AsFloat;
end;

procedure TdmForecast.LocalizaItem;
var
  id: integer;
begin
  id := qVisaoItemIDCRMFORECASTITEM.AsInteger;
  AbreVisaoItem;
  qVisaoItem.Locate('IDCRMFORECASTITEM', id, []);
end;

procedure TdmForecast.AbreVisaoItem;
begin
  qVisaoItem.Close;
  qVisaoItem.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qVisaoItem.ParamByName('IDCRMFORECAST').Value := qForecastIDCRMFORECAST.Value;
  qVisaoItem.Open;
end;

procedure TdmForecast.qVisaoForecastAfterScroll(DataSet: TDataSet);
begin
  qForecast.Close;
  qForecast.ParamByName('CODCOLIGADA').AsInteger := qVisaoForecastCODCOLIGADA.AsInteger;
  qForecast.ParamByName('IDCRMFORECAST').AsInteger := qVisaoForecastIDCRMFORECAST.AsInteger;
  qForecast.Open;
end;

function TdmForecast.CopiaForeCast(Coligada,IdForecast: Integer): integer;
var
  novoIdForecast: Integer;
begin
  result := -1;
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * FROM CRMFORECAST ');
  qAux.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(Coligada));
  qAux.SQL.Add('   AND IDCRMFORECAST  = ' + IntToStr(IdForecast));
  qAux.Open;

  if not qAux.Eof then
  begin
    qAux2.Close;
    qAux2.SQL.Clear;
    qAux2.SQL.Add(' INSERT INTO CRMFORECAST ( ');
    qAux2.SQL.Add('                         IDCRMFORECAST, ' );
    qAux2.SQL.Add('                         CODCOLIGADA, ');
    qAux2.SQL.Add('                         IDCRMCOLABORADOR, ');
    qAux2.SQL.Add('                         IDCRMCLIENTE, ');
    qAux2.SQL.Add('                         IDCRMPRODUTO, ');
    qAux2.SQL.Add('                         NOMECONTATO, ');
    qAux2.SQL.Add('                         NOMEDECISOR, ');
    qAux2.SQL.Add('                         TIPO, ');
    qAux2.SQL.Add('                         MESPREVISAOFECHAMENTO, ');
    qAux2.SQL.Add('                         ANOPREVISAOFECHAMENTO, ');
    qAux2.SQL.Add('                         VALORHORA, ');
    qAux2.SQL.Add('                         VALORLICENCA, ');
    qAux2.SQL.Add('                         VALORMANUTENCAO, ');
    qAux2.SQL.Add('                         OBSERVACAO, ');
    qAux2.SQL.Add('                         USUARIOCRIACAO, ');
    qAux2.SQL.Add('                         DATACRIACAO, ');
    qAux2.SQL.Add('                         USUARIOALTERACAO, ');
    qAux2.SQL.Add('                         DATAALTERACAO, ');
    qAux2.SQL.Add('                         DESCRICAO, ');
    qAux2.SQL.Add('                         IMPOSTO ) ');
    qAux2.SQL.Add(' VALUES ( ');
    novoIdForecast := PegaProximoID('CRMFORECAST', 'IDCRMFORECAST');
    qAux2.SQL.Add(IntToStr(novoIdForecast) + ', ');
    qAux2.SQL.Add(IntToStr(Coligada) + ', ');
    qAux2.SQL.Add(IntToStr(qAux.FieldByName('IDCRMCOLABORADOR').AsInteger) + ', ' );
    qAux2.SQL.Add(IntToStr(qAux.FieldByName('IDCRMCLIENTE').AsInteger) + ', ');
    qAux2.SQL.Add(IntToStr(qAux.FieldByName('IDCRMPRODUTO').AsInteger) + ', ');
    qAux2.SQL.Add(QuotedStr(qAux.FieldByName('NOMECONTATO').AsString) + ', ');
    qAux2.SQL.Add(QuotedStr(qAux.FieldByName('NOMEDECISOR').AsString) + ', ');
    qAux2.SQL.Add(IntToStr(qAux.FieldByName('TIPO').AsInteger) + ', ');
    qAux2.SQL.Add(IntToStr(qAux.FieldByName('MESPREVISAOFECHAMENTO').AsInteger) + ', ');
    qAux2.SQL.Add(IntToStr(qAux.FieldByName('ANOPREVISAOFECHAMENTO').AsInteger) + ', ');
    qAux2.SQL.Add(QuotedStr(FormataFloatSQL(qAux.FieldByName('VALORHORA').AsFloat)) + ', ');
    qAux2.SQL.Add(QuotedStr(FormataFloatSQL(qAux.FieldByName('VALORLICENCA').AsFloat)) + ', ');
    qAux2.SQL.Add(QuotedStr(FormataFloatSQL(qAux.FieldByName('VALORMANUTENCAO').AsFloat)) + ', ');
    qAux2.SQL.Add(QuotedStr(qAux.FieldByName('OBSERVACAO').AsString) + ', ');
    qAux2.SQL.Add(QuotedStr(fMain.Usuario) + ', ');
    qAux2.SQL.Add(QuotedStr(FormatDateTime('dd/mm/yyyy hh:mm:ss',Now)) + ', ');
    qAux2.SQL.Add(QuotedStr(fMain.Usuario) + ', ');
    qAux2.SQL.Add(QuotedStr(FormatDateTime('dd/mm/yyyy hh:mm:ss',Now)) + ', ');
    qAux2.SQL.Add(QuotedStr(qAux.FieldByName('DESCRICAO').AsString) + ', ');
    qAux2.SQL.Add(IntToStr(qAux.FieldByName('IMPOSTO').AsInteger) + ' ) ');
    qAux2.ExecSQL;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMFORECASTITEM ' );
    qAux.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(Coligada));
    qAux.SQL.Add('   AND IDCRMFORECAST = ' + IntToStr(IdForecast));
    qAux.Open;

    if not qAux.EOF then
    begin
      while not qAux.EOF do
      begin
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' INSERT INTO CRMFORECASTITEM ( ');
        qAux2.SQL.Add('                            CODCOLIGADA, ' );
        qAux2.SQL.Add('                            IDCRMFORECAST, ');
        qAux2.SQL.Add('                            IDCRMFORECASTITEM, ');
        qAux2.SQL.Add('                            IDHABILIDADE, ');
        qAux2.SQL.Add('                            IDCRMFILIAL, ');
        qAux2.SQL.Add('                            QTDEHORAS, ');
        qAux2.SQL.Add('                            USUARIOCRIACAO, ');
        qAux2.SQL.Add('                            DATACRIACAO, ');
        qAux2.SQL.Add('                            USUARIOALTERACAO, ');
        qAux2.SQL.Add('                            DATAALTERACAO ) ');
        qAux2.SQL.Add(' VALUES ( ');
        qAux2.SQL.Add(IntToStr(Coligada) + ', ');
        qAux2.SQL.Add(IntToStr(novoIdForecast) + ', ');
        qAux2.SQL.Add(IntToStr(PegaProximoID('CRMFORECASTITEM', 'IDCRMFORECASTITEM')) + ', ');
        qAux2.SQL.Add(QuotedStr(qAux.FieldByName('IDHABILIDADE').AsString) + ', ');
        qAux2.SQL.Add(IntToStr(qAux.FieldByName('IDCRMFILIAL').AsInteger) + ', ');
        qAux2.SQL.Add(QuotedStr(FormataFloatSQL(qAux.FieldByName('QTDEHORAS').AsFloat)) + ', ');
        qAux2.SQL.Add(QuotedStr(fMain.Usuario) + ', ');
        qAux2.SQL.Add(QuotedStr(FormatDateTime('dd/mm/yyyy hh:mm:ss',Now)) + ', ');
        qAux2.SQL.Add(QuotedStr(fMain.Usuario) + ', ');
        qAux2.SQL.Add(QuotedStr(FormatDateTime('dd/mm/yyyy hh:mm:ss',Now)) + ' ) ');
        qAux2.ExecSQL;

        qAux.Next;
      end;

    end;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMFORECASTENVIOPROPOSTA ' );
    qAux.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(Coligada));
    qAux.SQL.Add('   AND IDCRMFORECAST = ' + IntToStr(IdForecast));
    qAux.Open;

    if not qAux.EOF then
    begin
      while not qAux.EOF do
      begin
        qAux2.Close;
        qAux2.SQL.Clear;
        qAux2.SQL.Add(' INSERT INTO CRMFORECASTENVIOPROPOSTA ( ');
        qAux2.SQL.Add('                                        CODCOLIGADA, ');
        qAux2.SQL.Add('                                        IDCRMFORECAST, ');
        qAux2.SQL.Add('                                        IDCRMENVIOPROPOSTA, ');
        qAux2.SQL.Add('                                        OBSERVACAO, ');
        qAux2.SQL.Add('                                        DATA, ');
        qAux2.SQL.Add('                                        NUMERO, ');
        qAux2.SQL.Add('                                        USUARIOCRIACAO, ');
        qAux2.SQL.Add('                                        DATACRIACAO, ');
        qAux2.SQL.Add('                                        USUARIOALTERACAO, ');
        qAux2.SQL.Add('                                        DATAALTERACAO, ');
        qAux2.SQL.Add('                                        EMAIL ) ');
        qAux2.SQL.Add(' VALUES ( ');
        qAux2.SQL.Add(IntToStr(Coligada) + ', ');
        qAux2.SQL.Add(IntToStr(novoIdForecast) + ', ');
        qAux2.SQL.Add(IntToStr(PegaProximoID('CRMFORECASTENVIOPROPOSTA', 'IDCRMENVIOPROPOSTA')) + ', ');
        qAux2.SQL.Add(QuotedStr(qAux.FieldByName('OBSERVACAO').AsString) + ', ');
        qAux2.SQL.Add(QuotedStr(FormatDateTime('dd/mm/yyyy', qAux.FieldByName('DATA').AsDateTime)) + ', ');
        qAux2.SQL.Add(QuotedStr(qAux.FieldByName('NUMERO').AsString) + ', ');
        qAux2.SQL.Add(QuotedStr(fMain.Usuario) + ', ');
        qAux2.SQL.Add(QuotedStr(FormatDateTime('dd/mm/yyyy hh:mm:ss',Now)) + ', ');
        qAux2.SQL.Add(QuotedStr(fMain.Usuario) + ', ');
        qAux2.SQL.Add(QuotedStr(FormatDateTime('dd/mm/yyyy hh:mm:ss',Now)) + ', ');
        qAux2.SQL.Add(QuotedStr(qAux.FieldByName('EMAIL').AsString) + ' ) ');
        qAux2.ExecSQL;

        qAux.Next;
      end;
    end;
    result := novoIdForecast;
  end;

end;

end.
