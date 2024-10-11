unit uCadastroEnvioMalaDireta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ComCtrls, ImgList, JvExMask, JvToolEdit,
  JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox, Grids, DBGrids,
  JvExDBGrids, JvDBGrid, Menus;

type
  TfCadastroEnvioMalaDireta = class(TForm)
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    TabSheet2: TTabSheet;
    gbCadastro: TGroupBox;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    RxLabel1: TLabel;
    RxLabel3: TLabel;
    dbCodigo: TDBEdit;
    dbDescricao: TDBEdit;
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    RxSpeedButton2: TAdvToolBarButton;
    RxSpeedButton3: TAdvToolBarButton;
    RxSpeedButton4: TAdvToolBarButton;
    RxSpeedButton5: TAdvToolBarButton;
    AdvToolBar2: TAdvToolBar;
    btNovo: TAdvGlowButton;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    ImageList1: TImageList;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    GroupBox5: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    sbGraficoHoras: TAdvGlowButton;
    DBMemo1: TDBMemo;
    DBMemo2: TDBMemo;
    DBCheckBox1: TDBCheckBox;
    GroupBox6: TGroupBox;
    AdvGlowButton1: TAdvGlowButton;
    ImgCorpoAssociada2: TImage;
    ImgAssinaturaAssociada2: TImage;
    GroupBox7: TGroupBox;
    Label1: TLabel;
    dbAssunto: TDBEdit;
    TabSheet3: TTabSheet;
    gbDestinatarios: TGroupBox;
    AdvToolBar3: TAdvToolBar;
    sbExcluiMalaDireta: TAdvGlowButton;
    sbNovoMalaDireta: TAdvGlowButton;
    dbgMalaDireta: TJvDBGrid;
    dbDestinatario: TJvDBGrid;
    Panel1: TPanel;
    Shape1: TShape;
    Label4: TLabel;
    ImgCorpoAssociada: TImage;
    ImgAssinaturaAssociada: TImage;
    PopupMenu1: TPopupMenu;
    EnviarMalaDireta1: TMenuItem;
    PopupMenu2: TPopupMenu;
    MenuItem1: TMenuItem;
    procedure btNovoClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure RxSpeedButton2Click(Sender: TObject);
    procedure RxSpeedButton3Click(Sender: TObject);
    procedure RxSpeedButton4Click(Sender: TObject);
    procedure RxSpeedButton5Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure VerificaCampos(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbCodigoChange(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure gbCadastroExit(Sender: TObject);
    procedure DBEdit4Exit(Sender: TObject);
    procedure sbGraficoHorasClick(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure dbDestinatarioDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure sbNovoMalaDiretaClick(Sender: TObject);
    procedure sbExcluiMalaDiretaClick(Sender: TObject);
    procedure EnviarMalaDireta1Click(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroEnvioMalaDireta: TfCadastroEnvioMalaDireta;

implementation

uses uDM, uMain, uFuncCustom, uVisaoEnvioMalaDireta, udmEnvioMalaDireta,
  uCadastroEnvioMalaDiretaImagem, uCadastroEnvioMalaDiretaCliente, udmSMTP;

{$R *.dfm}

procedure TfCadastroEnvioMalaDireta.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmEnvioMalaDireta.qEnvioMalaDireta.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmEnvioMalaDireta.qEnvioMalaDireta.Append;
        dmEnvioMalaDireta.qEnvioMalaDiretaCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmEnvioMalaDireta do
        begin
          qEnvioMalaDireta.Cancel;
          qEnvioMalaDireta.Append;
          dmEnvioMalaDireta.qEnvioMalaDiretaCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmEnvioMalaDireta.qEnvioMalaDireta.Append;
        dmEnvioMalaDireta.qEnvioMalaDiretaCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;
end;

procedure TfCadastroEnvioMalaDireta.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmEnvioMalaDireta.qEnvioMalaDireta.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmEnvioMalaDireta.qEnvioMalaDireta.Post;

      campo:= inttostr( dmEnvioMalaDireta.qEnvioMalaDiretaIDCRMENVIOMALADIRETA.Value );

      if FormAtivo( FVIsaoEnvioMalaDireta ) then
         FVIsaoEnvioMalaDireta.sbAtualizarClick( sender );

      dmEnvioMalaDireta.qEnvioMalaDireta.Locate('IDCRMENVIOMALADIRETA', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmEnvioMalaDireta.qEnvioMalaDireta, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroEnvioMalaDireta.btCancelarClick(Sender: TObject);
begin
  if dmEnvioMalaDireta.qEnvioMalaDireta.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmEnvioMalaDireta.qEnvioMalaDireta, Self );
        dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
    end;
  end;
end;

procedure TfCadastroEnvioMalaDireta.btSairClick(Sender: TObject);
begin
  if dmEnvioMalaDireta.qEnvioMalaDireta.State in [dsEdit, dsInsert] then
  begin
    if fMain.A090502.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroEnvioMalaDireta.Close;
      end
      else
      begin
        dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
        fCadastroEnvioMalaDireta.Close;
      end;
    end;
  end
  else
    fCadastroEnvioMalaDireta.Close;
end;

procedure TfCadastroEnvioMalaDireta.RxSpeedButton2Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmEnvioMalaDireta.qEnvioMalaDireta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090502.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmEnvioMalaDireta.qEnvioMalaDireta.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmEnvioMalaDireta.qEnvioMalaDireta, fCadastroEnvioMalaDireta );
          dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
          dmEnvioMalaDireta.qEnvioMalaDireta.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmEnvioMalaDireta.qEnvioMalaDireta, fCadastroEnvioMalaDireta );
        dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
        dmEnvioMalaDireta.qEnvioMalaDireta.First;
      end;
    end
    else
    begin
     dmEnvioMalaDireta.qEnvioMalaDireta.First;
    end;
  end;
end;

procedure TfCadastroEnvioMalaDireta.RxSpeedButton3Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmEnvioMalaDireta.qEnvioMalaDireta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090502.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmEnvioMalaDireta.qEnvioMalaDireta.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmEnvioMalaDireta.qEnvioMalaDireta, fCadastroEnvioMalaDireta );
          dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
          dmEnvioMalaDireta.qEnvioMalaDireta.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmEnvioMalaDireta.qEnvioMalaDireta, fCadastroEnvioMalaDireta );
        dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
        dmEnvioMalaDireta.qEnvioMalaDireta.Prior;
      end;
    end
    else
    begin
     dmEnvioMalaDireta.qEnvioMalaDireta.Prior;
    end;
  end;
end;

procedure TfCadastroEnvioMalaDireta.RxSpeedButton4Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmEnvioMalaDireta.qEnvioMalaDireta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090502.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmEnvioMalaDireta.qEnvioMalaDireta.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmEnvioMalaDireta.qEnvioMalaDireta, fCadastroEnvioMalaDireta );
          dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
          dmEnvioMalaDireta.qEnvioMalaDireta.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmEnvioMalaDireta.qEnvioMalaDireta, fCadastroEnvioMalaDireta );
        dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
        dmEnvioMalaDireta.qEnvioMalaDireta.Next;
      end;
    end
    else
    begin
     dmEnvioMalaDireta.qEnvioMalaDireta.Next;
    end;
  end;
end;

procedure TfCadastroEnvioMalaDireta.RxSpeedButton5Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmEnvioMalaDireta.qEnvioMalaDireta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090502.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmEnvioMalaDireta.qEnvioMalaDireta.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmEnvioMalaDireta.qEnvioMalaDireta, fCadastroEnvioMalaDireta );
          dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
          dmEnvioMalaDireta.qEnvioMalaDireta.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmEnvioMalaDireta.qEnvioMalaDireta, fCadastroEnvioMalaDireta );
        dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
        dmEnvioMalaDireta.qEnvioMalaDireta.Last;
      end;
    end
    else
    begin
     dmEnvioMalaDireta.qEnvioMalaDireta.Last;
    end;
  end;
end;

procedure TfCadastroEnvioMalaDireta.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmEnvioMalaDireta.qEnvioMalaDireta.State in [dsEdit, dsInsert] then
  begin
    if fMain.A090502.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroEnvioMalaDireta );
    fCadastroEnvioMalaDireta := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroEnvioMalaDireta.VerificaCampos(Sender: TObject);
begin
  If dbDescricao.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If dbAssunto.Text = '' then
    Erro := Erro + 'Assunto' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroEnvioMalaDireta.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroEnvioMalaDireta.FormShow(Sender: TObject);
begin
  if fMain.A090501.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A090502.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);

  dmEnvioMalaDireta.ChecaImagensAtribuidas;
  end;

procedure TfCadastroEnvioMalaDireta.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

  if key = #27 then
     self.Close;
end;

procedure TfCadastroEnvioMalaDireta.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     Application.HelpJump(HelpAcesso)
  else if Key = VK_F2 then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F3 then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroEnvioMalaDireta.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmEnvioMalaDireta.qEnvioMalaDireta, Self );
end;

procedure TfCadastroEnvioMalaDireta.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbDescricao.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbDestinatarios.SetFocus
  else if pgcPrincipal.ActivePageIndex = 2 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroEnvioMalaDireta.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroEnvioMalaDireta.DBEdit4Exit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroEnvioMalaDireta.sbGraficoHorasClick(Sender: TObject);
begin
  if dmEnvioMalaDireta.qEnvioMalaDireta.State <> dsBrowse then
  begin
    erro := '';
    VerificaCampos( sender);

    btSalvarClick(Nil);
  end;

  Application.CreateForm(TfCadastroEnvioMalaDiretaImagem, fCadastroEnvioMalaDiretaImagem);
  fCadastroEnvioMalaDiretaImagem.TipoImagem := 'CORPO';
  fCadastroEnvioMalaDiretaImagem.ShowModal;

  dmEnvioMalaDireta.ChecaImagensAtribuidas;
end;

procedure TfCadastroEnvioMalaDireta.AdvGlowButton1Click(Sender: TObject);
begin
  if dmEnvioMalaDireta.qEnvioMalaDireta.State <> dsBrowse then
  begin
    erro := '';
    VerificaCampos( sender);

    btSalvarClick(Nil);
  end;

  Application.CreateForm(TfCadastroEnvioMalaDiretaImagem, fCadastroEnvioMalaDiretaImagem);
  fCadastroEnvioMalaDiretaImagem.TipoImagem := 'RODAPÉ';
  fCadastroEnvioMalaDiretaImagem.ShowModal;

  dmEnvioMalaDireta.ChecaImagensAtribuidas;
end;

procedure TfCadastroEnvioMalaDireta.dbDestinatarioDrawColumnCell(
  Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmEnvioMalaDireta.qDestinatarios.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'ENVIADO' then
  begin
    if dmEnvioMalaDireta.qDestinatariosENVIADO.Value = 'S' then
    begin
      dbDestinatario.Canvas.FillRect(Rect);
      ImageList1.Draw(dbDestinatario.Canvas, Rect.Left + 15 , Rect.Top + 1, 10);
    end
    else
    begin
      dbDestinatario.Canvas.FillRect(Rect);
      ImageList1.Draw(dbDestinatario.Canvas, Rect.Left + 15 , Rect.Top + 1, 9);
    end;
  end;
end;

procedure TfCadastroEnvioMalaDireta.sbNovoMalaDiretaClick(Sender: TObject);
begin
  if dmEnvioMalaDireta.qEnvioMalaDireta.State <> dsBrowse then
  begin
    erro := '';
    VerificaCampos( sender);

    btSalvarClick(Nil);
  end;

  Application.CreateForm(TfCadastroEnvioMalaDiretaCliente, fCadastroEnvioMalaDiretaCliente);
  dmEnvioMalaDireta.CarregaClienteCadastro(dmEnvioMalaDireta.qEnvioMalaDiretaIDCRMENVIOMALADIRETA.AsInteger);
  fCadastroEnvioMalaDiretaCliente.ShowModal;
end;

procedure TfCadastroEnvioMalaDireta.sbExcluiMalaDiretaClick(
  Sender: TObject);
begin
  if dmEnvioMalaDireta.qCliente.IsEmpty then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
  begin
    try
      with dmEnvioMalaDireta do
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' DELETE FROM CRMENVIOMALADIRETAITEM WHERE CODCOLIGADA = ' + IntToStr(qClienteCODCOLIGADA.AsInteger) +
                     ' AND IDCRMCLIENTE = ' + IntToStr(qClienteIDCRMCLIENTE.AsInteger));
        qAux.ExecSQL;

        qCliente.Close;
        qCliente.Params[0].AsInteger := qEnvioMalaDiretaCODCOLIGADA.AsInteger;
        qCliente.Params[1].AsInteger := qEnvioMalaDiretaIDCRMENVIOMALADIRETA.AsInteger;
        qCliente.Open;
      end;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
  end;
end;

procedure TfCadastroEnvioMalaDireta.EnviarMalaDireta1Click(
  Sender: TObject);
var
  sCorpo, sAssinatura, Campos: string;
  Registro: TBookMark;
begin
  if Application.MessageBox('Confirma envio de mala direta' + #13 +
                            'para o destinatário selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit;

  Campos := dmEnvioMalaDireta.CamposNaoPreenchidos;

  if (Trim(Campos) <> '') and (Application.MessageBox(PChar('Deseja enviar mesmo sem os campos abaixo?' + #13 + #13 + Campos + #13), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  // salva imagens do e-mail para arquivos temporários
  if not dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMCORPO.IsNull then
  begin
    sCorpo := ExtractFilePath(Application.ExeName) +  'corpo.png';
    dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMCORPO.SaveToFile(sCorpo);
  end
  else
    sCorpo := '';
  if not dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMRODAPE.IsNull then
  begin
    sAssinatura := ExtractFilePath(Application.ExeName) +  'assinatura.png';
    dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMRODAPE.SaveToFile(sAssinatura);
  end
  else
    sAssinatura := '';

  // rotina de e-mail
  with dmEnvioMalaDireta do
  begin
    if qDestinatariosEMAIL.AsString <> '' then
      dmSMTP.MandaEmailMalaDireta(qEnvioMalaDiretaASSUNTO.AsString, // assunto
                                  qDestinatariosEMAIL.AsString, // destinatário
                                  '', // cópia
                                  '', // cópia oculta
                                  qEnvioMalaDiretaTEXTOCORPO.AsString, // cabeçalho
                                  qEnvioMalaDiretaTEXTORODAPE.AsString, // rodapé
                                  sCorpo, // imagem do corpo da mensagem
                                  sAssinatura,// imagem da assinatura
                                  qDestinatariosIDCRMMALADIRETA.AsInteger,
                                  qEnvioMalaDiretaIDCRMENVIOMALADIRETA.AsInteger,
                                  qClienteIDCRMCLIENTE.AsInteger
                                  );
  end;

  // apaga arquivos temporários
  if sCorpo <> '' then
    DeleteFile(sCorpo);
  if sAssinatura <> '' then
    DeleteFile(sAssinatura);

  Registro := dmEnvioMalaDireta.qDestinatarios.GetBookmark;
  dmEnvioMalaDireta.qClienteAfterScroll(Nil);
  dmEnvioMalaDireta.qDestinatarios.GotoBookmark(Registro);

  Application.MessageBox('Processo de envio finalizado!', 'CRMi', MB_ICONINFORMATION);
end;

procedure TfCadastroEnvioMalaDireta.MenuItem1Click(Sender: TObject);
var
  sCorpo, sAssinatura, Campos:string;
  Registro: TBookMark;
begin
  if Application.MessageBox('Confirma envio de mala direta para os' + #13 +
                            'destinatários cadastrados do cliente selecionado?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit;

  Campos := dmEnvioMalaDireta.CamposNaoPreenchidos;

  if (Trim(Campos) <> '') and (Application.MessageBox(PChar('Deseja enviar mesmo sem os campos abaixo?' + #13 + #13 + Campos + #13), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  // salva imagens do e-mail para arquivos temporários
  if not dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMCORPO.IsNull then
  begin
    sCorpo := ExtractFilePath(Application.ExeName) +  'corpo.png';
    dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMCORPO.SaveToFile(sCorpo);
  end
  else
    sCorpo := '';
  if not dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMRODAPE.IsNull then
  begin
    sAssinatura := ExtractFilePath(Application.ExeName) +  'assinatura.png';
    dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMRODAPE.SaveToFile(sAssinatura);
  end
  else
    sAssinatura := '';

  // rotina de e-mail
  with dmEnvioMalaDireta do
  begin
    qDestinatarios.First;
    while not qDestinatarios.EOF do
    begin
      if qDestinatariosEMAIL.AsString <> '' then
        dmSMTP.MandaEmailMalaDireta(qEnvioMalaDiretaASSUNTO.AsString, // assunto
                                    qDestinatariosEMAIL.AsString, // destinatário
                                    '', // cópia
                                    '', // cópia oculta
                                    qEnvioMalaDiretaTEXTOCORPO.AsString, // cabeçalho
                                    qEnvioMalaDiretaTEXTORODAPE.AsString, // rodapé
                                    sCorpo, // imagem do corpo da mensagem
                                    sAssinatura,// imagem da assinatura
                                    qDestinatariosIDCRMMALADIRETA.AsInteger,
                                    qEnvioMalaDiretaIDCRMENVIOMALADIRETA.AsInteger,
                                    qClienteIDCRMCLIENTE.AsInteger
                                    );
      qDestinatarios.Next;
    end;

    qDestinatarios.First;
    qDestinatarios.EnableControls;
  end;

  // apaga arquivos temporários
  if sCorpo <> '' then
    DeleteFile(sCorpo);
  if sAssinatura <> '' then
    DeleteFile(sAssinatura);

  Registro := dmEnvioMalaDireta.qDestinatarios.GetBookmark;
  dmEnvioMalaDireta.qClienteAfterScroll(Nil);
  dmEnvioMalaDireta.qDestinatarios.GotoBookmark(Registro);

  Application.MessageBox('Processo de envio finalizado!', 'CRMi', MB_ICONINFORMATION);
end;

end.







