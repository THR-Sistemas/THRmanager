unit uVisaoRatEnvioEmail;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AdvGlowButton, AdvToolBar, StdCtrls;

type
  TfVisaoRatEnvioEmail = class(TForm)
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    Panel1: TPanel;
    edDestinatario: TEdit;
    Label1: TLabel;
    edCopia: TEdit;
    Label2: TLabel;
    edCopiaOculta: TEdit;
    Label3: TLabel;
    procedure btCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btokClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDestinatarioKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoRatEnvioEmail: TfVisaoRatEnvioEmail;

implementation

uses udmRat, uMain, udmSMTP, uVisaoRat, uFuncCustom;

{$R *.dfm}

procedure TfVisaoRatEnvioEmail.btCancelarClick(Sender: TObject);
begin
  fVisaoRatEnvioEmail.Close;;
end;

procedure TfVisaoRatEnvioEmail.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fVisaoRatEnvioEmail := Nil;
  Action := caFree;
end;

procedure TfVisaoRatEnvioEmail.btokClick(Sender: TObject);
var AuxRatsSelecionados : String;
begin
  if Trim(edDestinatario.Text) = '' then
  begin
    Application.MessageBox('Favor informar o(s) destinatário(s)!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;


  if Application.MessageBox('Confirma o envio do(s) Rat(s) selecionado(s) via email?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = IDYES then
  begin
    if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'Anexos\Rat') then
      CreateDir(ExtractFilePath(Application.ExeName) + 'Anexos\Rat');

    if fVisaoRat.pgcPrincipal.ActivePageIndex = 0 then
    begin
      if fVisaoRat.dbRat.SelectedRows.Count = 0 then
        Application.MessageBox('Favor selecionar o(s) Rat(s) para envio!', 'CRMi', MB_ICONINFORMATION)
      else
      begin
        AuxRatsSelecionados := fVisaoRat.RetornaRatsSelecionados;

      with dmRat do
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' SELECT * FROM CRMRAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                     ' AND FLAGENVIOEMAILMANUAL = ''S'' AND IDCRMRAT IN (' + AuxRatsSelecionados + ')');
        qAux.Open;

        if (not qAux.IsEmpty) and (Application.MessageBox('Existe(m) rat(s) selecionado(s) já' + #13 +
                                    'enviado(s), deseja enviar novamente?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
          Exit;
      end;

        if (UsuarioAlteraRatdeOutros <> 'S') and (fVisaoRat.RatConsultorDiferenteSelecionado) and (not ColaboradorAgregado(RetornaColaboradorUsuario, dmRat.qVisaoRatIDCRMCOLABORADOR.AsInteger)) then
        begin
          Application.MessageBox('Atenção, você não tem permissão para' + #13 +
                                 'enviar rats de outros consultores!', 'CRMi', MB_ICONWARNING);
          Abort;
        end;

        with dmRat do
        begin
          qRelRat.Close;
          qRelRat.SQL.Clear;
          qRelRat.SQL.Add('  SELECT A.*, ' +
                          '         ISNULL(A.HORARIOTRANSLADO, 0) TRANSLADO, ' +
                          '         C.DESCRICAO, ' +
                          '         CASE ' +
                          '           WHEN A.TIPO = ''I'' THEN ' +
                          '             ''INTERNO'' ' +
                          '           ELSE ' +
                          '             ''EXTERNO'' ' +
                          '         END TIPORATEI, ' +
                          '         CAST(A.IDCRMRAT AS VARCHAR) + ''/'' + CAST(YEAR(A.DATA) AS VARCHAR) NUMERORAT, ' +
                          '         (SELECT B.NOME FROM CRMCLIENTE B WHERE B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMCLIENTE = A.IDCRMCLIENTE) NOMECLIENTE, ' +
                          '         (SELECT D.NOME FROM CRMCOLABORADOR D WHERE D.CODCOLIGADA = A.CODCOLIGADA AND D.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR) NOMECOLABORADOR, ' +
                          '         (SELECT NOME FROM CRMPROJETO WHERE CODCOLIGADA = A.CODCOLIGADA AND IDCRMPROJETO = A.IDCRMPROJETO) NOMEPROJETO ' +
                          '  FROM CRMRAT A LEFT OUTER JOIN CRMRATITEM C ON A.IDCRMRAT = C.IDCRMRAT AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                          ' WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                          ' AND A.IDCRMRAT IN (' + AuxRatsSelecionados + ')');
          qRelRat.Open;

          if not qRelRat.IsEmpty then
            try
  //            pprRat.PrintReport;
              DeleteFile(ExtractFilePath(Application.ExeName) + 'Anexos\Rat\' + qRelRatIDCRMRAT.AsString + '_RAT.PDF');
              pprRat.TextFileName := ExtractFilePath(Application.ExeName) + 'Anexos\Rat\' + qRelRatIDCRMRAT.AsString + '_RAT.PDF';

              try
                pprRat.DeviceType := 'PDF';
                pprRat.ShowPrintDialog := False;
                pprRat.ShowCancelDialog := False;

                pprRat.Print;

                pprRat.DeviceType := 'Screen';
                pprRat.ShowPrintDialog := True;
                pprRat.ShowCancelDialog := True;
              except on e: exception do
                Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
              end;

              if FileExists(ExtractFilePath(Application.ExeName) + 'Anexos\Rat\' + qRelRatIDCRMRAT.AsString + '_RAT.PDF') then
                dmSMTP.MandaEmailRat(Trim(edDestinatario.Text), Trim(edCopia.Text), Trim(edCopiaOculta.Text), ExtractFilePath(Application.ExeName) + 'Anexos\Rat\' + qRelRatIDCRMRAT.AsString + '_RAT.PDF');

              qAux.Close;
              qAux.SQL.Clear;
              qAux.SQL.Add(' UPDATE CRMRAT SET FLAGENVIOEMAILMANUAL = ''S'' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +  ' AND IDCRMRAT IN (' + AuxRatsSelecionados + ')');
              qAux.ExecSQL;

              DeleteFile(ExtractFilePath(Application.ExeName) + 'Anexos\Rat\' + qRelRatIDCRMRAT.AsString + '_RAT.PDF');
              
              Application.MessageBox('Processo finalizado!', 'CRMi', MB_ICONINFORMATION);
              btCancelarClick(Nil);
            except on e: exception do
              Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
            end;
        end;
      end;
    end
    else if fVisaoRat.pgcPrincipal.ActivePageIndex = 1 then
    begin
      if fVisaoRat.dbRatFatura.SelectedRows.Count = 0 then
        Application.MessageBox('Favor selecionar o(s) Rat(s) para envio!', 'CRMi', MB_ICONINFORMATION)
      else
      begin
        AuxRatsSelecionados := fVisaoRat.RetornaRatsSelecionados;

        if (UsuarioAlteraRatdeOutros <> 'S') and (fVisaoRat.RatConsultorDiferenteSelecionado) and (not ColaboradorAgregado(RetornaColaboradorUsuario, dmRat.qVisaoRatIDCRMCOLABORADOR.AsInteger)) then
        begin
          Application.MessageBox('Atenção, você não tem permissão para' + #13 +
                                 'enviar rats de outros consultores!', 'CRMi', MB_ICONWARNING);
          Abort;
        end;

        with dmRat do
        begin
          qAux.Close;
          qAux.SQL.Clear;
          qAux.SQL.Add(' SELECT * FROM CRMRAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                       ' AND FLAGENVIOEMAILMANUAL = ''S'' AND IDCRMRAT IN (' + AuxRatsSelecionados + ')');
          qAux.Open;

          if (not qAux.IsEmpty) and (Application.MessageBox('Existe(m) rat(s) selecionado(s) já' + #13 +
                                      'enviado(s), deseja enviar novamente?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
            Exit;

          qRelRat.Close;
          qRelRat.SQL.Clear;
          qRelRat.SQL.Add('  SELECT A.*, C.DESCRICAO, ' +
                          '         ISNULL(A.HORARIOTRANSLADO, 0) TRANSLADO, ' +
                          '         CASE ' +
                          '           WHEN A.TIPO = ''I'' THEN ' +
                          '             ''INTERNO'' ' +
                          '           ELSE ' +
                          '             ''EXTERNO'' ' +
                          '         END TIPORATEI, ' +
                          '         CAST(A.IDCRMRAT AS VARCHAR) + ''/'' + CAST(YEAR(A.DATA) AS VARCHAR) NUMERORAT, ' +
                          '         (SELECT B.NOME FROM CRMCLIENTE B WHERE B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMCLIENTE = A.IDCRMCLIENTE) NOMECLIENTE, ' +
                          '         (SELECT D.NOME FROM CRMCOLABORADOR D WHERE D.CODCOLIGADA = A.CODCOLIGADA AND D.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR) NOMECOLABORADOR, ' +
                          '         (SELECT NOME FROM CRMPROJETO WHERE CODCOLIGADA = A.CODCOLIGADA AND IDCRMPROJETO = A.IDCRMPROJETO) NOMEPROJETO ' +
                          '  FROM CRMRAT A LEFT OUTER JOIN CRMRATITEM C ON A.IDCRMRAT = C.IDCRMRAT AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                          ' WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                          ' AND A.IDCRMRAT IN (' + AuxRatsSelecionados + ')');
          qRelRat.Open;

          if not qRelRat.IsEmpty then
            try
  //            pprRat.PrintReport;
              DeleteFile(ExtractFilePath(Application.ExeName) + 'Anexos\Rat\' + qRelRatIDCRMRAT.AsString + '_RAT.PDF');
              pprRat.TextFileName := ExtractFilePath(Application.ExeName) + 'Anexos\Rat\' + qRelRatIDCRMRAT.AsString + '_RAT.PDF';

              try
                pprRat.DeviceType := 'PDF';
                pprRat.ShowPrintDialog := False;
                pprRat.ShowCancelDialog := False;

                pprRat.Print;

                pprRat.DeviceType := 'Screen';
                pprRat.ShowPrintDialog := True;
                pprRat.ShowCancelDialog := True;
              except on e: exception do
                Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
              end;

              if FileExists(ExtractFilePath(Application.ExeName) + 'Anexos\Rat\' + qRelRatIDCRMRAT.AsString + '_RAT.PDF') then
                dmSMTP.MandaEmailRat(Trim(edDestinatario.Text), Trim(edCopia.Text), Trim(edCopiaOculta.Text), ExtractFilePath(Application.ExeName) + 'Anexos\Rat\' + qRelRatIDCRMRAT.AsString + '_RAT.PDF');

              qAux.Close;
              qAux.SQL.Clear;
              qAux.SQL.Add(' UPDATE CRMRAT SET FLAGENVIOEMAILMANUAL = ''S'' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +  ' AND IDCRMRAT IN (' + AuxRatsSelecionados + ')');
              qAux.ExecSQL;

              DeleteFile(ExtractFilePath(Application.ExeName) + 'Anexos\Rat\' + qRelRatIDCRMRAT.AsString + '_RAT.PDF');

              Application.MessageBox('Processo finalizado!', 'CRMi', MB_ICONINFORMATION);
              btCancelarClick(Nil);
            except on e: exception do
              Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
            end;
        end;
      end;
    end;
  end;
end;

procedure TfVisaoRatEnvioEmail.FormCreate(Sender: TObject);
begin
  edDestinatario.Clear;
  edCopia.Clear;
  edCopiaOculta.Clear;
end;

procedure TfVisaoRatEnvioEmail.FormShow(Sender: TObject);
begin
  edDestinatario.SetFocus;
end;

procedure TfVisaoRatEnvioEmail.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    btCancelarClick(Nil);
end;

procedure TfVisaoRatEnvioEmail.edDestinatarioKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    btokClick(Nil);
end;

end.
