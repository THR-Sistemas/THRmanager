unit udmSMTP;

interface

uses
  SysUtils, Classes, Controls, Variants, IdSMTP, IdMessage, Forms, Windows, DB, DBTables,
  Dialogs, IdBaseComponent, IdComponent, IdTCPServer, IdSMTPServer,
  IdTCPConnection, IdTCPClient, IdMessageClient;

type
  TdmSMTP = class(TDataModule)
    qAux: TQuery;
    qAux2: TQuery;
    qAuxColaborador: TQuery;
    procedure ConectaSMTP;
    procedure DesconectaSMTP;
    procedure MandaEmailRat(Destinatario: String; Copia: String; CopiaOculta: String; Anexo: String);
    procedure MandaEmailMalaDireta(Assunto: String; Destinatario: String; Copia: String; CopiaOculta: String; Cabecalho, Rodape, ImgCabecalho, ImgRodape: String; IdMalaCliente: Integer; IdMalaEnvio: Integer; IdCliente: Integer);
    procedure MandaEmailDespesas(Colaborador: Integer; Anexo: String);
    procedure MandaEmailComissoes(Colaborador: Integer; Anexo: String);
    procedure MandaEmailRepasses(Colaborador: Integer; Anexo: String);
    procedure MandaEmailAgenda(IdAgenda: Integer);
    procedure MandaEmailDesconsideracaoRat(IdRat: Integer);
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
    EmailSupervisor : String;
  public
    { Public declarations }
    SMTP : TIdSMTP;
    MSG  : Tidmessage;
    ServidorConectado, Supervisor, EmailDesconsideracaoNaoEnviado : Boolean;
    Assunto : String;
  end;

var
  dmSMTP: TdmSMTP;

implementation

uses uMain, uRelatorioDespesas, udmRelatorioDespesas, uFuncCustom,
  uRelatorioComissao, udmRelatorioComissao, uRelatorioRepasse,
  udmRelatorioRepasse, uVisaoAgenda, StdCtrls, udmAgenda, IdEMailAddress,
  udmEnvioMalaDireta;

{$R *.dfm}

{ TdmSMTP }

procedure TdmSMTP.ConectaSMTP;
begin
  if ServidorConectado then
    Exit;

  try
    if SMTP.Connected then
      SMTP.Disconnect;

    { Busca as Informações de Envio do Email nos Parâmetros }
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT * ' +
                 '  FROM CRMEMAIL A ' +
                 ' WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    if qAux.IsEmpty then
    begin
      Application.MessageBox('Favor configurar os Parâmetros de envio de email!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end;

    EmailSupervisor := Trim(qAux.FieldByName('EMAILSUPERVISOR').AsString);

//    MSG.From.Name    := 'CRM Intelligence Services';
//    MSG.From.Address := qAux.FieldByName('DE').AsString;

    MSG.From.Name    := qAux.FieldByName('DE').AsString;
    MSG.From.Address := qAux.FieldByName('USUARIO').AsString;

    //Copias
    if Trim(qAux.FieldByName('COPIA').AsString) <> '' then
      MSG.CCList.Add.Address := qAux.FieldByName('COPIA').AsString;

    //Copias ocultas
    if Trim(qAux.FieldByName('COPIAOCULTA').AsString) <> '' then
      MSG.BccList.Add.Address := qAux.FieldByName('COPIAOCULTA').AsString;

    SMTP.Username := qAux.FieldByName('USUARIO').AsString;
    SMTP.Password := qAux.FieldByName('SENHA').AsString;

    SMTP.Host := qAux.FieldByName('SERVIDORSMTP').AsString;//IP Address of SMTP server
    SMTP.Port := qAux.FieldByName('PORTA').AsInteger;//Port address of SMTP service (usually 25)

    //Metodo de autenticacao
    If qAux.FieldByName('UTILIZAAUTENTICACAO').AsString = 'S' then
      smtp.AuthenticationType := atLogin
    else
      smtp.AuthenticationType := atNone;

    SMTP.Connect;
    ServidorConectado := True;
  except on e:exception do
    begin
      MSG.Free;
      SMTP.Free;
      ServidorConectado := False;
      Application.MessageBox(PChar('Atenção! Erro ao conectar ao Servidor SMTP!' + #13 + 'Erro - ' + e.Message), 'CRMi', mb_ICONERROR);
    end;
  end;
end;

procedure TdmSMTP.DesconectaSMTP;
begin
  ServidorConectado := False;
  
  if SMTP.Connected then
    SMTP.Disconnect;
end;

procedure TdmSMTP.MandaEmailDespesas(Colaborador: Integer; Anexo: String);
var CorpoMsg, CodigoColaborador, NomeColaborador, Destinatario : String;
  procedure BuscaInfoColaborador(IdColaborador: Integer);
  begin
    with dmSMTP do
    begin
      Destinatario := '';
      CodigoColaborador := '';
      NomeColaborador := '';

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT A.EMAIL, ' +
                   '        B.IDCRMCOLABORADOR, ' +
                   '        B.NOME ' +
                   '  FROM CRMUSUARIO A, ' +
                   '       CRMCOLABORADOR B ' +
                   '  WHERE A.CODUSUARIO = B.IDCRMUSUARIO ' +
                   '    AND B.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '    AND B.IDCRMCOLABORADOR = ' + IntToStr(IdColaborador));
      qAux.Open;

      if not qAux.IsEmpty then
      begin
        Destinatario := qAux.FieldByName('EMAIL').AsString;
        CodigoColaborador := qAux.FieldByName('IDCRMCOLABORADOR').AsString;
        NomeColaborador := qAux.FieldByName('NOME').AsString;
      end;
    end;
  end;
begin
  try
    MSG.ContentType := 'text' ;
    MSG.Recipients.Clear;
    MSG.Subject      := 'Reembolso de Despesas';

    BuscaInfoColaborador(Colaborador);

//    Destinatario := 'leonardo.costa@crmservices.com.br'; { UTILIZADO PARA TESTES NA CRM }

    if Trim(Destinatario) = '' then
    begin
      try
        if fRelatorioDespesas <> Nil then
          fRelatorioDespesas.memDetalhes.Lines.Add('Relatório de Reembolso não enviado ao colaborador ' + CodigoColaborador + ' - ' + NomeColaborador + '  [ Problema - Ausência de Email no Cadastro ]');
      except
      end;

      Exit;
    end;

    CorpoMsg := 'Prezado(a) ' + FormataNome(NomeColaborador) + '.' + #13 + #13 +
                'Segue em anexo Relatorio de Reembolso de Despesas referente ao Periodo de ' + dmRelatorioDespesas.Periodo + ' para conferencia.' + #13 + #13 + #13 +
                'CRM Intelligence Services';

    MSG.Body.Text    := CorpoMsg;//'<Message Body>';

    MSG.MessageParts.Clear;

    { Anexos }
    TIdAttachment.Create(MSG.MessageParts, Anexo);

    with MSG.Recipients.Add do
    begin
      Name    := Destinatario; //'<Name of recipient>';
      Address := Destinatario; //'<Email address of recipient>'
    end;

    SMTP.Send(MSG);

    Sleep(1000);
  except on e: exception do
    begin
      try
        if fRelatorioDespesas <> Nil then
          fRelatorioDespesas.memDetalhes.Lines.Add('Falha ao enviar Relatório de Reembolso ao colaborador ' + CodigoColaborador + ' - ' + NomeColaborador + '      [ Erro - ' + Trim(e.Message) + ' ]');
      except
      end;
    end;
  end;
end;

procedure TdmSMTP.DataModuleCreate(Sender: TObject);
begin
  Supervisor := False;
  EmailSupervisor := '';

  SMTP := TIdSMTP.Create(Self);
  MSG := TIdMessage.Create(Self);
end;

procedure TdmSMTP.DataModuleDestroy(Sender: TObject);
begin
  if (ServidorConectado) then //(SMTP <> Nil) and (SMTP.Connected) then
  begin
    SMTP.Disconnect;

    SMTP.Free;
    MSG.Free;
  end;
end;

procedure TdmSMTP.MandaEmailComissoes(Colaborador: Integer; Anexo: String);
var CorpoMsg, CodigoColaborador, NomeColaborador, Destinatario : String;
  procedure BuscaInfoColaborador(IdColaborador: Integer);
  begin
    with dmSMTP do
    begin
      Destinatario := '';
      CodigoColaborador := '';
      NomeColaborador := '';

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT A.EMAIL, ' +
                   '        B.IDCRMCOLABORADOR, ' +
                   '        B.NOME ' +
                   '  FROM CRMUSUARIO A, ' +
                   '       CRMCOLABORADOR B ' +
                   '  WHERE A.CODUSUARIO = B.IDCRMUSUARIO ' +
                   '    AND B.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '    AND B.IDCRMCOLABORADOR = ' + IntToStr(IdColaborador));
      qAux.Open;

      if not qAux.IsEmpty then
      begin
        Destinatario := qAux.FieldByName('EMAIL').AsString;
        CodigoColaborador := qAux.FieldByName('IDCRMCOLABORADOR').AsString;
        NomeColaborador := qAux.FieldByName('NOME').AsString;
      end;
    end;
  end;
begin
  try
    MSG.ContentType := 'text' ;
    MSG.Recipients.Clear;
    MSG.Subject      := 'Pagamento de Comissão';

    BuscaInfoColaborador(Colaborador);

    if Supervisor then
      Destinatario := EmailSupervisor;

//    Destinatario := 'leonardo.costa@crmservices.com.br'; { UTILIZADO PARA TESTES NA CRM }

    if Trim(Destinatario) = '' then
    begin
      try
        if fRelatorioComissao <> Nil then
        begin
          if not Supervisor then
            fRelatorioComissao.memDetalhes.Lines.Add('Relatório de Comissão não enviado ao colaborador ' + CodigoColaborador + ' - ' + NomeColaborador + '  [ Problema - Ausência de Email no Cadastro ]')
          else
            fRelatorioComissao.memDetalhes.Lines.Add('Relatório de Comissão do colaborador ' + CodigoColaborador + ' - ' + NomeColaborador + ' não enviado ao Supervisor  [ Problema - Ausência de Email nos Parâmetros ]');
        end;
      except
      end;

      Exit;
    end;

    if not Supervisor then
      CorpoMsg := 'Prezado(a) ' + FormataNome(NomeColaborador) + '.' + #13 + #13 +
                  'Segue em anexo Relatorio de Comissao referente ao Periodo de ' + dmRelatorioComissao.Periodo + ' para conferencia.' + #13 + #13 + #13 +
                  'CRM Intelligence Services'
    else
    begin
      if dmRelatorioComissao.IdLote <> 0 then
        CorpoMsg := 'Prezado(a) Supervisor.' + #13 + #13 +
                    'Segue em anexo Relatorio de Comissao do colaborador ' + FormataNome(NomeColaborador) + ' referente ao Periodo de ' + dmRelatorioComissao.Periodo + ' para conferencia.' + #13 + #13 + #13 +
                    'Lote - ' + IntToStr(dmRelatorioComissao.IdLote) + #13 + #13 + #13 +
                    'CRM Intelligence Services'
      else
        CorpoMsg := 'Prezado(a) Supervisor.' + #13 + #13 +
                    'Segue em anexo Relatorio de Comissao do colaborador ' + FormataNome(NomeColaborador) + ' referente ao Periodo de ' + dmRelatorioComissao.Periodo + ' para conferencia.' + #13 + #13 + #13 +
                    'CRM Intelligence Services';
    end;

    MSG.Body.Text    := CorpoMsg;//'<Message Body>';

    MSG.MessageParts.Clear;

    { Anexos }
    TIdAttachment.Create(MSG.MessageParts, Anexo);

    with MSG.Recipients.Add do
    begin
      Name    := Destinatario; //'<Name of recipient>';
      Address := Destinatario; //'<Email address of recipient>'
    end;

    SMTP.Send(MSG);

    Sleep(1000);
  except on e: exception do
    begin
      try
        if fRelatorioComissao <> Nil then
        begin
          if not Supervisor then
            fRelatorioComissao.memDetalhes.Lines.Add('Falha ao enviar Relatório de Comissão ao colaborador ' + CodigoColaborador + ' - ' + NomeColaborador + '      [ Erro - ' + Trim(e.Message) + ' ]')
          else
            fRelatorioComissao.memDetalhes.Lines.Add('Falha ao enviar Relatório de Comissão do colaborador ' + CodigoColaborador + ' - ' + NomeColaborador + ' ao Supervisor      [ Erro - ' + Trim(e.Message) + ' ]');
        end
      except
      end;
    end;
  end;
end;

procedure TdmSMTP.MandaEmailRepasses(Colaborador: Integer; Anexo: String);
var CorpoMsg, CodigoColaborador, NomeColaborador, Destinatario : String;
  procedure BuscaInfoColaborador(IdColaborador: Integer);
  begin
    with dmSMTP do
    begin
      Destinatario := '';
      CodigoColaborador := '';
      NomeColaborador := '';

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT A.EMAIL, ' +
                   '        B.IDCRMCOLABORADOR, ' +
                   '        B.NOME ' +
                   '  FROM CRMUSUARIO A, ' +
                   '       CRMCOLABORADOR B ' +
                   '  WHERE A.CODUSUARIO = B.IDCRMUSUARIO ' +
                   '    AND B.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '    AND B.IDCRMCOLABORADOR = ' + IntToStr(IdColaborador));
      qAux.Open;

      if not qAux.IsEmpty then
      begin
        Destinatario := qAux.FieldByName('EMAIL').AsString;
        CodigoColaborador := qAux.FieldByName('IDCRMCOLABORADOR').AsString;
        NomeColaborador := qAux.FieldByName('NOME').AsString;
      end;
    end;
  end;
begin
  try
    MSG.ContentType := 'text' ;
    MSG.Recipients.Clear;
    MSG.Subject      := 'Pagamento de Repasse';

    BuscaInfoColaborador(Colaborador);

    if Supervisor then
      Destinatario := EmailSupervisor;

//    Destinatario := 'leonardo.costa@crmservices.com.br'; { UTILIZADO PARA TESTES NA CRM }

    if Trim(Destinatario) = '' then
    begin
      try
        if fRelatorioRepasse <> Nil then
        begin
          if not Supervisor then
            fRelatorioRepasse.memDetalhes.Lines.Add('Relatório de Repasses não enviado ao colaborador ' + CodigoColaborador + ' - ' + NomeColaborador + '  [ Problema - Ausência de Email no Cadastro ]')
          else
            fRelatorioRepasse.memDetalhes.Lines.Add('Relatório de Repasses do colaborador ' + CodigoColaborador + ' - ' + NomeColaborador + ' não enviado ao Supervisor  [ Problema - Ausência de Email nos Parâmetros ]');
        end;
      except
      end;

      Exit;
    end;

    if not Supervisor then
      CorpoMsg := 'Prezado(a) ' + FormataNome(NomeColaborador) + '.' + #13 + #13 +
                  'Segue em anexo Relatorio de Repasses referente ao Periodo de ' + dmRelatorioRepasse.Periodo + ' para conferencia.' + #13 + #13 + #13 +
                  'CRM Intelligence Services'
    else
    begin
      if dmRelatorioRepasse.IdLote <> 0 then
        CorpoMsg := 'Prezado(a) Supervisor.' + #13 + #13 +
                    'Segue em anexo Relatorio de Repasses do colaborador ' + FormataNome(NomeColaborador) + ' referente ao Periodo de ' + dmRelatorioRepasse.Periodo + ' para conferencia.' + #13 + #13 + #13 +
                    'Lote - ' + IntToStr(dmRelatorioRepasse.IdLote) + #13 + #13 + #13 +
                    'CRM Intelligence Services'
      else
        CorpoMsg := 'Prezado(a) Supervisor.' + #13 + #13 +
                    'Segue em anexo Relatorio de Repasses do colaborador ' + FormataNome(NomeColaborador) + ' referente ao Periodo de ' + dmRelatorioRepasse.Periodo + ' para conferencia.' + #13 + #13 + #13 +
                    'CRM Intelligence Services';
    end;

    MSG.Body.Text    := CorpoMsg;//'<Message Body>';

    MSG.MessageParts.Clear;

    { Anexos }
    TIdAttachment.Create(MSG.MessageParts, Anexo);

    with MSG.Recipients.Add do
    begin
      Name    := Destinatario; //'<Name of recipient>';
      Address := Destinatario; //'<Email address of recipient>'
    end;

    SMTP.Send(MSG);

    Sleep(1000);
  except on e: exception do
    begin
      try
        if fRelatorioRepasse <> Nil then
        begin
          if not Supervisor then
            fRelatorioRepasse.memDetalhes.Lines.Add('Falha ao enviar Relatório de Repasses ao colaborador ' + CodigoColaborador + ' - ' + NomeColaborador + '      [ Erro - ' + Trim(e.Message) + ' ]')
          else
            fRelatorioRepasse.memDetalhes.Lines.Add('Falha ao enviar Relatório de Repasses do colaborador ' + CodigoColaborador + ' - ' + NomeColaborador + ' ao Supervisor      [ Erro - ' + Trim(e.Message) + ' ]');
        end
      except
      end;
    end;
  end;
end;

procedure TdmSMTP.MandaEmailDesconsideracaoRat(IdRat: Integer);
var CorpoMsg, CodigoColaborador, NomeColaborador, Destinatario : String;
  procedure BuscaInfoColaborador(IdColaborador: Integer);
  begin
    with dmSMTP do
    begin
      Destinatario := '';
      CodigoColaborador := '';
      NomeColaborador := '';

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT A.EMAIL, ' +
                   '        B.IDCRMCOLABORADOR, ' +
                   '        B.NOME ' +
                   '  FROM CRMUSUARIO A, ' +
                   '       CRMCOLABORADOR B ' +
                   '  WHERE A.CODUSUARIO = B.IDCRMUSUARIO ' +
                   '    AND B.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '    AND B.IDCRMCOLABORADOR = ' + IntToStr(IdColaborador));
      qAux.Open;

      if not qAux.IsEmpty then
      begin
        Destinatario := qAux.FieldByName('EMAIL').AsString;
        CodigoColaborador := qAux.FieldByName('IDCRMCOLABORADOR').AsString;
        NomeColaborador := qAux.FieldByName('NOME').AsString;
      end;
    end;
  end;
begin
  try
    MSG.ContentType := 'text' ;
    MSG.Recipients.Clear;
    MSG.Subject      := 'Desconsideração de Rat';

    qAux2.Close;
    qAux2.SQL.Clear;
    qAux2.SQL.Add(' SELECT A.IDCRMCOLABORADOR, A.DATA, A.MOTIVODESCONSIDERACAO, B.NOME ' +
                  '  FROM CRMRAT A, CRMCLIENTE B ' +
                  '  WHERE A.CODCOLIGADA = B.CODCOLIGADA ' +
                  '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ' +
                  '    AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                  '    AND A.IDCRMRAT = ' + IntToStr(IdRat));
    qAux2.Open;

    BuscaInfoColaborador(qAux2.FieldByName('IDCRMCOLABORADOR').AsInteger);

//    Destinatario := 'leonardo.costa@crmservices.com.br'; { UTILIZADO PARA TESTES NA CRM }

    if not Supervisor then
      CorpoMsg := 'Prezado(a) ' + FormataNome(NomeColaborador) + '.' + #13 + #13 +
                  'Informamos que o Rat detalhado abaixo foi desconsiderado para seu fechamento de horas.' + #13 + #13 +
                  'Rat nº ' + IntToStr(IdRat) + '.' + #13 +
                  'Data - ' + FormatDateTime('DD/MM/YYYY', qAux2.FieldByName('DATA').AsDateTime) + '.' + #13 +
                  'Cliente - ' + qAux2.FieldByName('NOME').AsString + '.' + #13 + #13 +
                  'Motivo: ' + Trim(qAux2.FieldByName('MOTIVODESCONSIDERACAO').AsString) + #13 + #13 + #13 +
                  'CRM Intelligence Services';

    MSG.Body.Text    := CorpoMsg;//'<Message Body>';

    MSG.MessageParts.Clear;

    if Trim(EmailSupervisor) <> '' then
      MSG.CCList.Add.Address := Trim(EmailSupervisor);

    { Anexos }
//    TIdAttachment.Create(MSG.MessageParts, Anexo);

    with MSG.Recipients.Add do
    begin
      Name    := Destinatario; //'<Name of recipient>';
      Address := Destinatario; //'<Email address of recipient>'
    end;

    if Trim(Destinatario) <> '' then
      SMTP.Send(MSG)
    else
      EmailDesconsideracaoNaoEnviado := True;

    Sleep(1000);
  except on e: exception do
//    Application.MessageBox(PChar(e.Message), 'CRMi', MB_ICONERROR);
  end;
end;

procedure TdmSMTP.MandaEmailAgenda(IdAgenda: Integer);

  function Feriado(Data: TDate): Boolean;
  begin
    with dmAgenda do
    begin
      Result := False;

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('SELECT * FROM CRMFERIADO WHERE DATA = ' + QuotedStr(FormatDateTime('YYYY-MM-DD', Data)));
      qAux.Open;

      if qAux.IsEmpty then
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add('SELECT * FROM CRMFERIADO WHERE FERIADOANUAL = ''S'' ');
        qAux.Open;

        while not QAux.Eof do
        begin
          if FormatDateTime('MM-DD', Data) = FormatDateTime('MM-DD', QAux.FieldByName('DATA').Value) then
          begin
            Result := True;
            Break;
          end;

          QAux.Next;
        end;
      end
      else
        Result := True;
    end;
  end;

var Assunto, Destinatario, CodigoColaborador : String;
    Dia, i : Integer;
    Erro : Boolean;
    DataInicioAux : TDateTime;
    DestinatariosCopia : String;
begin
  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT A.*, ' +
               '        B.DESCRICAO ' +
               '   FROM CRMAGENDA A, ' +
               '        CRMAGENDASEMANA B ' +
               '  WHERE A.IDCRMAGENDASEMANA = ' + IntToStr(IdAgenda) +
               '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
               '    AND A.IDCRMAGENDASEMANA = B.IDCRMAGENDASEMANA ' +
               '    AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa));
  qAux.Open;

  Assunto := qAux.FieldByName('DESCRICAO').AsString;

  MSG.ContentType := 'text/html' ;

  MSG.Body.Text := ' <br/> ' +
                   ' <br/> ' +
                   ' <table width="1043" border="0" align="center" cellpadding="0" cellspacing="0" style="font-family:Verdana, Geneva, sans-serif; font-size:16px; color:#F00"> ' +
                   '  <tr> ' +
                   '   <td>' + Assunto + '</td> ' +
                   '   </tr> ' +
                   ' </table> ' +
                   ' <table> </table> ' +
                   ' <table width="1043" border="0" align="center" cellpadding="2" cellspacing="1" bgcolor="#666666" style="font-family:Verdana, Geneva, sans-serif; font-size:12px;"> ' +
                   '   <tr> ' +
                   '     <td width="150" align="center" valign="top" bgcolor="#009900" style="color:#000000;"><strong>Colaboradores</strong></td> ' +
                   '     <td width="170" align="center" valign="middle" bgcolor="#FFA042" style="color:#000000;"><strong>Segunda Feira</strong></td> ' +
                   '     <td width="170" align="center" valign="middle" bgcolor="#FFA042" style="color:#000000;"><strong>Terça Feira</strong></td> ' +
                   '     <td width="170" align="center" valign="middle" bgcolor="#FFA042" style="color:#000000;"><strong>Quarta Feira</strong></td> ' +
                   '     <td width="170" align="center" valign="middle" bgcolor="#FFA042" style="color:#000000;"><strong>Quinta Feira</strong></td> ' +
                   '     <td width="170" align="center" valign="middle" bgcolor="#FFA042" style="color:#000000;"><strong>Sexta Feira</strong></td> ' +
                   '   </tr> ';

  qAux.Close;
  qAux.SQL.Clear;
  qAux.SQL.Add(' SELECT A.* ' +
               '   FROM CRMCOLABORADOR A ' +
               '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
               '    AND A.ATIVO = ''S'' ' +
               '    AND A.RECEBEAGENDA = ''S'' ' +
               ' ORDER BY A.APELIDO ');
  qAux.Open;

  qAux2.Close;
  qAux2.SQL.Clear;
  qAux2.SQL.Add(' SELECT DATAINICIO FROM CRMAGENDASEMANA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMAGENDASEMANA = ' + IntToStr(IdAgenda));
  qAux2.Open;

  DataInicioAux := qAux2.FieldByName('DATAINICIO').AsDateTime;

  while not qAux.Eof do
  begin
    MSG.Body.Text := MSG.Body.Text + '  <tr> ' +
                                     '    <td width="150" align="left" valign="top" bgcolor="#CCEECC" style="color:#060;">' + qAux.FieldByName('APELIDO').AsString + '</td> ';

    for Dia := 1 to 5 do
    begin
      qAux2.Close;
      qAux2.SQL.Clear;
      qAux2.SQL.Add(' SELECT B.NOMEAGENDA, ' +
                    '        A.TIPO ' +
                    '   FROM CRMAGENDA A, ' +
                    '        CRMCLIENTE B ' +
                    '  WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                    '    AND A.DIA = ' + IntToStr(Dia) +
                    '    AND A.IDCRMCOLABORADOR = ' + IntToStr(qAux.FieldByName('IDCRMCOLABORADOR').AsInteger) +
                    '    AND A.IDCRMAGENDASEMANA = ' + IntToStr(IdAgenda) +
                    '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                    '    AND A.IDCRMCLIENTE = B.IDCRMCLIENTE ');
      qAux2.Open;

      if not qAux2.IsEmpty then
        MSG.Body.Text := MSG.Body.Text + '    <td width="170" align="left" valign="middle" bgcolor="#FFDCB9" style="color:#C60;">' + qAux2.FieldByName('NOMEAGENDA').AsString + ' - [' + qAux2.FieldByName('TIPO').AsString + ']</td> '
      else
      begin
        if (Feriado(DataInicioAux + (Dia - 1))) then
          MSG.Body.Text := MSG.Body.Text + '    <td width="170" align="center" valign="middle" bgcolor="#FFDCB9" style="color:#C60;">  F     E     R     I     A     D     O  </td> '
        else
          MSG.Body.Text := MSG.Body.Text + '    <td width="170" align="left" valign="middle" bgcolor="#FFDCB9" style="color:#C60;"></td> ';
      end;
    end;

    MSG.Body.Text := MSG.Body.Text + '  </tr> ';

    qAux.Next;
  end;

  MSG.Body.Text := MSG.Body.Text + '  </table> ';

  MSG.Body.Text := MSG.Body.Text + '  <table> </table> ';
  MSG.Body.Text := MSG.Body.Text + '  <table> </table> ';
  MSG.Body.Text := MSG.Body.Text + '  <table> </table> ';

  for i := 0 to Pred(fVisaoAgenda.memEmail.Lines.Count) do
  begin
    if Trim (fVisaoAgenda.memEmail.Lines[i]) <> '' then
      MSG.Body.Text := MSG.Body.Text + ' <table width="1043" border="0" align="center" cellpadding="0" cellspacing="0" style="font-family:Verdana, Geneva, sans-serif; font-size:12px"> ' +
                                       '   <tr> ' +
                                       '     <td>' + fVisaoAgenda.memEmail.Lines[i] + '</td> ' +
                                       '   </tr> ' +
                                       ' </table> '
    else
      MSG.Body.Text := MSG.Body.Text + '  <table> </table> ';
  end;

  qAuxColaborador.Close;
  qAuxColaborador.SQL.Clear;
  qAuxColaborador.SQL.Add(' SELECT DISTINCT(A.IDCRMCOLABORADOR), A.APELIDO ' +
                          '   FROM CRMCOLABORADOR A ' +
                          '            WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                          '            AND A.ATIVO = ''S'' ' +
                          '            AND ((ISNULL(A.RECEBEAGENDA, ''S'') = ''S'') OR ' +
                          '                 (IDCRMUSUARIO IN (SELECT CODUSUARIO FROM CRMUSUARIO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ALTERARATUSUARIO = ''S''))) ' +
                          '            ORDER BY A.APELIDO ');

  qAuxColaborador.Open;

  Erro := False;

  while not qAuxColaborador.Eof do
  begin
    try
      qAux2.Close;
      qAux2.SQL.Clear;
      qAux2.SQL.Add(' SELECT A.EMAIL ' +
                    '  FROM CRMUSUARIO A, ' +
                    '       CRMCOLABORADOR B ' +
                    '  WHERE A.CODUSUARIO = B.IDCRMUSUARIO ' +
                    '    AND B.ATIVO = ''S'' ' +
                    '    AND B.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                    '    AND B.IDCRMCOLABORADOR = ' + qAuxColaborador.FieldByName('IDCRMCOLABORADOR').AsString);
      qAux2.Open;

      if not qAux2.IsEmpty then
        Destinatario := qAux2.FieldByName('EMAIL').AsString
      else
        Destinatario := '';

      MSG.Recipients.Clear;
      MSG.Subject      := Assunto;

//      Destinatario := 'leonardo.costa@crmservices.com.br'; { UTILIZADO PARA TESTES NA CRM }

      with MSG.Recipients.Add do
      begin
        Name    := Destinatario; //'<Name of recipient>';
        Address := Destinatario; //'<Email address of recipient>'
      end;

      if not SMTP.Connected then
        ConectaSMTP;

      if Trim(Destinatario) <> '' then
        SMTP.Send(MSG);

      Sleep(1000);
    except on e: exception do
      begin
        Erro := True;
        ShowMessage(e.Message);
      end;
    end;

    qAuxColaborador.Next;
  end;

  if not Erro then
    Application.MessageBox('Agenda enviada com sucesso!', 'CRMi', MB_ICONINFORMATION);

  DesconectaSMTP;
end;

procedure TdmSMTP.MandaEmailRat(Destinatario, Copia, CopiaOculta, Anexo: String);
var CorpoMsg : String;
begin
  try
    MSG.ContentType := 'text' ;
    MSG.Recipients.Clear;
    MSG.Subject      := 'RAT - CRM Intelligence Services';

    CorpoMsg := 'Prezado Cliente.' + #13 + #13 +
                'Segue, em anexo, Relatorio de Atendimento Tecnico (RAT) referente aos servicos prestados para seu acompanhamento.' + #13 + #13 + #13 +
                'CRM Intelligence Services';

    MSG.Body.Text    := CorpoMsg;//'<Message Body>';

    MSG.MessageParts.Clear;

    { Anexos }
    TIdAttachment.Create(MSG.MessageParts, Anexo);

    with MSG.Recipients.Add do
    begin
      Name    := Destinatario; //'<Name of recipient>';
      Address := Destinatario; //'<Email address of recipient>'
    end;

    if Trim(Copia) <> '' then
      MSG.CCList.Add.Address := Copia;

    if Trim(CopiaOculta) <> '' then
      MSG.BccList.Add.Address := CopiaOculta;

    if not SMTP.Connected then
      ConectaSMTP;

    SMTP.Send(MSG);

    DesconectaSMTP;

    Sleep(1000);
  except on e: Exception do
    ShowMessage(e.Message);
  end;
end;

procedure TdmSMTP.MandaEmailMalaDireta(Assunto, Destinatario, Copia, CopiaOculta, Cabecalho, Rodape,
  ImgCabecalho, ImgRodape: String; IdMalaCliente, IdMalaEnvio, IdCliente: Integer);

var
  text :TIdText;
  AnexoEmail : TIdAttachment;
begin
  try
    MSG.Recipients.Clear;
    MSG.MessageParts.Clear;

    MSG.Subject := Assunto;
    MSG.CharSet := 'ISO-8859-1';
    //MSG.ContentType := 'text/html';
    MSG.ContentType := 'multipart/mixed';

//    Destinatario := 'leonardo.costa@crmservices.com.br'; { UTILIZADO PARA TESTES NA CRM }
    
    //define o tipo de conteudo da mensagem
    //cria a parte texto em html
    text := TIdText.Create(MSG.MessageParts);
    text.ContentType := 'text/html';
    text.Body.Add('<HTML><BODY>');
    //text.Body.Add('<H2>Hotel:</H2>'+'123456789');

    // cabeçalho
    if Cabecalho <> '' then
      text.Body.Add('<H3>'+Cabecalho+'</H3>');

    // imagem do cabeçalho
    if imgCabecalho <> '' then
    begin
      //text.Body.Add('<img>imagem1<img>');
      text.Body.Add('<BR><BR>');
      text.Body.Add('<img style="margin:1px 1px 1px 0px;"');
      text.Body.Add('<IMG SRC="cid:corpo.png">');
    end;

    // rodapé
    if Rodape <> '' then
    begin
      text.Body.Add('<BR><BR>');
      text.Body.Add('<H4>'+Rodape+'<H4>');
    end;

    // imagem do rodapé
    if imgRodape <> '' then
    begin
      text.Body.Add('<BR><BR>');
      text.Body.Add('<img style="margin:1px 1px 1px 0px;"');
      text.Body.Add('<IMG SRC="cid:assinatura.png">');
    end;

    text.Body.Add('</BODY><HTML>');

    text := TIdText.Create(MSG.MessageParts);
    text.ContentType := 'text/plain';

    text.Body.SaveToFile('C:\teste.html');

    //anexa as imagens que vai no email
    if imgCabecalho <> '' then
    begin
      anexoEmail := TIdAttachment.Create(MSG.MessageParts, imgCabecalho);
      anexoEmail.ExtraHeaders.Values['content-ID'] := 'corpo.png';
    end;

    if imgRodape <> '' then
    begin
      anexoEmail := TIdAttachment.Create(MSG.MessageParts, imgRodape);
      anexoEmail.ExtraHeaders.Values['content-ID'] := 'assinatura.png';
    end;

    with MSG.Recipients.Add do
    begin
      Name    := Destinatario; //'<Name of recipient>';
      Address := Destinatario; //'<Email address of recipient>'
    end;

//    if Trim(Copia) <> '' then
//      MSG.CCList.Add.Address := Copia;

//    if Trim(CopiaOculta) <> '' then
//      MSG.BccList.Add.Address := CopiaOculta;

    if not SMTP.Connected then
      ConectaSMTP;

    SMTP.Send(MSG);

    with dmEnvioMalaDireta do
    begin
      try
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' INSERT INTO CRMMALADIRETAENVIADOS(CODCOLIGADA, IDCRMMALADIRETAENVIO, IDCRMMALADIRETA, IDCRMCLIENTE) VALUES (' +
                     IntToStr(fMain.Empresa) + ', ' +
                     IntToStr(IdMalaEnvio) + ', ' +
                     IntToStr(IdMalaCliente) + ', ' +
                     IntToStr(IdCliente) +
                     ')');
        qAux.ExecSQL;
      except
      end;
    end;

    DesconectaSMTP;

    Sleep(1000);
  except on e: Exception do
//    ShowMessage(e.Message);
  end;
end;

end.
