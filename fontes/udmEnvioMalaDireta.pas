unit udmEnvioMalaDireta;

interface

uses
  SysUtils, Classes, DB, DBTables, DBClient, Windows, Forms;

type
  TdmEnvioMalaDireta = class(TDataModule)
    qEnvioMalaDireta: TQuery;
    dsEnvioMalaDireta: TDataSource;
    qEnvioMalaDiretaCODCOLIGADA: TIntegerField;
    qEnvioMalaDiretaIDCRMENVIOMALADIRETA: TIntegerField;
    qEnvioMalaDiretaASSUNTO: TStringField;
    qEnvioMalaDiretaTEXTOCORPO: TMemoField;
    qEnvioMalaDiretaTEXTORODAPE: TMemoField;
    qEnvioMalaDiretaIMAGEMCORPO: TBlobField;
    qEnvioMalaDiretaIMAGEMRODAPE: TBlobField;
    qEnvioMalaDiretaFLAGENVIO: TStringField;
    qEnvioMalaDiretaUSUARIOCRIACAO: TStringField;
    qEnvioMalaDiretaDATACRIACAO: TDateTimeField;
    qEnvioMalaDiretaUSUARIOALTERACAO: TStringField;
    qEnvioMalaDiretaDATAALTERACAO: TDateTimeField;
    qEnvioMalaDiretaUSUARIOENVIO: TStringField;
    qEnvioMalaDiretaDATAENVIO: TDateTimeField;
    qEnvioMalaDiretaDESCRICAO: TStringField;
    qCliente: TQuery;
    dsCliente: TDataSource;
    qClienteCODCOLIGADA: TIntegerField;
    qClienteIDCRMENVIOMALADIRETA: TIntegerField;
    qClienteIDCRMCLIENTE: TIntegerField;
    qClienteFLAGENVIO: TStringField;
    qClienteNOMEAGENDA: TStringField;
    qClienteNOME: TStringField;
    qClienteCIDADE: TStringField;
    qClienteESTADO: TStringField;
    qDestinatarios: TQuery;
    dsDestinatarios: TDataSource;
    qDestinatariosNOME: TStringField;
    qDestinatariosEMAIL: TStringField;
    dsClienteCadastro: TDataSource;
    cdsClienteCadastro: TClientDataSet;
    qAux: TQuery;
    qDestinatariosIDCRMMALADIRETA: TIntegerField;
    qDestinatariosENVIADO: TStringField;
    procedure qEnvioMalaDiretaAfterInsert(DataSet: TDataSet);
    procedure qEnvioMalaDiretaBeforePost(DataSet: TDataSet);
    procedure ChecaImagensAtribuidas;
    procedure qEnvioMalaDiretaAfterScroll(DataSet: TDataSet);
    procedure qClienteAfterScroll(DataSet: TDataSet);
    procedure qClienteAfterOpen(DataSet: TDataSet);
    procedure CarregaClienteCadastro(IdMalaDireta: Integer);
    procedure EnviaMalaDireta(Todos: Boolean);
    function CamposNaoPreenchidos: String;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmEnvioMalaDireta: TdmEnvioMalaDireta;

implementation

uses uFuncCustom, uMain, uCadastroEnvioMalaDireta, udmSMTP;

{$R *.dfm}

procedure TdmEnvioMalaDireta.ChecaImagensAtribuidas;
begin
  if fCadastroEnvioMalaDireta = Nil then
    Exit;

  if qEnvioMalaDiretaIMAGEMCORPO.IsNull then
  begin
    fCadastroEnvioMalaDireta.ImgCorpoAssociada.Visible := True;
    fCadastroEnvioMalaDireta.ImgCorpoAssociada2.Visible := False;
  end
  else
  begin
    fCadastroEnvioMalaDireta.ImgCorpoAssociada.Visible := False;
    fCadastroEnvioMalaDireta.ImgCorpoAssociada2.Visible := True;
  end;

  if qEnvioMalaDiretaIMAGEMRODAPE.IsNull then
  begin
    fCadastroEnvioMalaDireta.ImgAssinaturaAssociada.Visible := True;
    fCadastroEnvioMalaDireta.ImgAssinaturaAssociada2.Visible := False;
  end
  else
  begin
    fCadastroEnvioMalaDireta.ImgAssinaturaAssociada.Visible := False;
    fCadastroEnvioMalaDireta.ImgAssinaturaAssociada2.Visible := True;
  end;
end;

procedure TdmEnvioMalaDireta.qEnvioMalaDiretaAfterInsert(DataSet: TDataSet);
begin
  qEnvioMalaDiretaIDCRMENVIOMALADIRETA.Value := PegaProximoID('CRMENVIOMALADIRETA', 'IDCRMENVIOMALADIRETA');
  qEnvioMalaDiretaCODCOLIGADA.Value := fMain.Empresa;
  qEnvioMalaDiretaFLAGENVIO.Value := 'N';
  qEnvioMalaDiretaUSUARIOCRIACAO.Value := fMain.Usuario;
  qEnvioMalaDiretaDATACRIACAO.Value := Now();
end;

procedure TdmEnvioMalaDireta.qEnvioMalaDiretaBeforePost(DataSet: TDataSet);
begin
  if qEnvioMalaDireta.state = dsInsert then
    qEnvioMalaDiretaIDCRMENVIOMALADIRETA.Value := PegaProximoID('CRMENVIOMALADIRETA', 'IDCRMENVIOMALADIRETA');

  qEnvioMalaDiretaUSUARIOALTERACAO.Value := fMain.Usuario;
  qEnvioMalaDiretaDATAALTERACAO.Value := Now();
end;

procedure TdmEnvioMalaDireta.qEnvioMalaDiretaAfterScroll(
  DataSet: TDataSet);
begin
  dmEnvioMalaDireta.ChecaImagensAtribuidas;

  qCliente.Close;
  qCliente.Params[0].AsInteger := qEnvioMalaDiretaCODCOLIGADA.AsInteger;
  qCliente.Params[1].AsInteger := qEnvioMalaDiretaIDCRMENVIOMALADIRETA.AsInteger;
  qCliente.Open;
end;

procedure TdmEnvioMalaDireta.qClienteAfterScroll(DataSet: TDataSet);
begin
  qDestinatarios.Close;
  qDestinatarios.Params[0].AsInteger := qClienteCODCOLIGADA.AsInteger;
  qDestinatarios.Params[1].AsInteger := qEnvioMalaDiretaIDCRMENVIOMALADIRETA.AsInteger;
  qDestinatarios.Params[2].AsInteger := qClienteIDCRMCLIENTE.AsInteger;
  qDestinatarios.Params[3].AsInteger := qClienteCODCOLIGADA.AsInteger;
  qDestinatarios.Params[4].AsInteger := qClienteIDCRMCLIENTE.AsInteger;
  qDestinatarios.Open;
end;

procedure TdmEnvioMalaDireta.qClienteAfterOpen(DataSet: TDataSet);
begin
  qClienteAfterScroll(Nil);
end;

procedure TdmEnvioMalaDireta.CarregaClienteCadastro(IdMalaDireta: Integer);
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT * ' +
               '   FROM CRMCLIENTE ' +
               '  WHERE FLAGATIVO = ''S'' ' +
               '    AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
               '    AND IDCRMCLIENTE NOT IN (SELECT IDCRMCLIENTE FROM CRMENVIOMALADIRETAITEM WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
               '    AND IDCRMENVIOMALADIRETA = ' + IntToStr(IdMalaDireta) + ') ');
  qAux.Open;

  cdsClienteCadastro.EmptyDataSet;
  cdsClienteCadastro.DisableControls;

  while not qAux.Eof do
  begin
    cdsClienteCadastro.Append;
    cdsClienteCadastro.FieldByName('SELECIONADO').AsString := 'N';
    cdsClienteCadastro.FieldByName('CODCOLIGADA').AsInteger := qAux.FieldByName('CODCOLIGADA').AsInteger;
    cdsClienteCadastro.FieldByName('IDCRMCLIENTE').AsInteger := qAux.FieldByName('IDCRMCLIENTE').AsInteger;
    cdsClienteCadastro.FieldByName('NOME').AsString := qAux.FieldByName('NOME').AsString;
    cdsClienteCadastro.FieldByName('CIDADE').AsString := qAux.FieldByName('CIDADE').AsString;
    cdsClienteCadastro.FieldByName('ESTADO').AsString := qAux.FieldByName('ESTADO').AsString;
    cdsClienteCadastro.Post;

    qAux.Next;
  end;

  cdsClienteCadastro.Filtered := False;
  cdsClienteCadastro.First;
  cdsClienteCadastro.EnableControls
end;

procedure TdmEnvioMalaDireta.EnviaMalaDireta(Todos: Boolean);
var
  sCorpo,sAssinatura:string;
begin
  // salva imagens do e-mail para arquivos temporários
  if not qEnvioMalaDiretaIMAGEMCORPO.IsNull then
  begin
    sCorpo := ExtractFilePath(Application.ExeName) +  'corpo.png';
    qEnvioMalaDiretaIMAGEMCORPO.SaveToFile(sCorpo);
  end
  else
    sCorpo := '';
  if not qEnvioMalaDiretaIMAGEMRODAPE.IsNull then
  begin
    sAssinatura := ExtractFilePath(Application.ExeName) +  'assinatura.png';
    qEnvioMalaDiretaIMAGEMRODAPE.SaveToFile(sAssinatura);
  end
  else
    sAssinatura := '';

  qCliente.First;

  while not qCliente.Eof do
  begin
    while not qDestinatarios.Eof do
    begin
      if (Todos) or (qDestinatariosENVIADO.AsString = 'N') then
        if qDestinatariosEMAIL.AsString <> '' then
          dmSMTP.MandaEmailMalaDireta(qEnvioMalaDiretaASSUNTO.AsString, // assunto
                                      qDestinatariosEMAIL.AsString, // destinatário
                                      '', // cópia
                                      '', // cópia oculta
                                      qEnvioMalaDiretaTEXTOCORPO.AsString, // cabeçalho
                                      qEnvioMalaDiretaTEXTORODAPE.AsString, // rodapé
                                      sCorpo, // imagem do corpo da mensagem
                                      sAssinatura, // imagem da assinatura
                                      qDestinatariosIDCRMMALADIRETA.AsInteger,
                                      qEnvioMalaDiretaIDCRMENVIOMALADIRETA.AsInteger,
                                      qClienteIDCRMCLIENTE.AsInteger
                                      );
      qDestinatarios.Next;
    end;

    qCliente.Next;
  end;

  qCliente.First;

  // apaga arquivos temporários
  if sCorpo <> '' then
    DeleteFile(PChar(sCorpo));
  if sAssinatura <> '' then
    DeleteFile(PChar(sAssinatura));
end;

function TdmEnvioMalaDireta.CamposNaoPreenchidos: String;
begin
  if Trim(qEnvioMalaDiretaTEXTOCORPO.AsString) = '' then
    Result := 'Texto Cabeçalho' + #13;

  if Trim(qEnvioMalaDiretaTEXTORODAPE.AsString) = '' then
    Result := Result + 'Texto Rodapé' + #13;

  if qEnvioMalaDiretaIMAGEMCORPO.IsNull then
    Result := Result + 'Imagem Corpo' + #13;

  if qEnvioMalaDiretaIMAGEMRODAPE.IsNull then
    Result := Result + 'Imagem Rodapé' + #13;

  Result := Trim(Result);
end;

end.
