unit uCadastroGerente;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, JvExMask, JvToolEdit, JvDBControls, ComCtrls,
  ImgList, Grids, DBGrids, JvExDBGrids, JvDBGrid, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel;

type
  TfCadastroGerente = class(TForm)
    Panel1: TPanel;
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
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    gbCadastro: TGroupBox;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    ImageList1: TImageList;
    Label1: TLabel;
    dbColaborador: TDBEdit;
    lcbColaborador: TJvDBLookupCombo;
    AdvToolBar3: TAdvToolBar;
    btExcluirProjeto: TAdvGlowButton;
    btIncluirProjeto: TAdvGlowButton;
    dbgSubordinado: TJvDBGrid;
    Label2: TLabel;
    dbCliente: TDBEdit;
    lcbCliente: TJvDBLookupCombo;
    pnlSubordinado: TJvCaptionPanel;
    Label3: TLabel;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar4: TAdvToolBar;
    btOkSubordinado: TAdvGlowButton;
    btSairSubordinado: TAdvGlowButton;
    lcbSubordinado: TJvDBLookupCombo;
    edtSubordinado: TEdit;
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
    procedure FormPaint(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure btIncluirProjetoClick(Sender: TObject);
    procedure btSairSubordinadoClick(Sender: TObject);
    procedure lcbSubordinadoChange(Sender: TObject);
    procedure edtSubordinadoExit(Sender: TObject);
    procedure btExcluirProjetoClick(Sender: TObject);
    procedure btOkSubordinadoClick(Sender: TObject);
    procedure lcbColaboradorExit(Sender: TObject);
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroGerente: TfCadastroGerente;

implementation

uses uDM, uMain, uFuncCustom, uVisaoGerente, udmGerente, uCadastroProjeto;

{$R *.dfm}

procedure TfCadastroGerente.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmGerente.qGerente.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmGerente.qGerente.Append;
        dmGerente.qGerenteCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmGerente do
        begin
          qGerente.Cancel;

          qGerente.Append;
          dmGerente.qGerenteCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmGerente.qGerente.Append;
        dmGerente.qGerenteCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;

  dbCliente.SetFocus;
end;

procedure TfCadastroGerente.btSalvarClick(Sender: TObject);
var campo: string;

  function ExisteGerenteCliente : Boolean;
  begin
    Result := False;

    with dmGerente do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('SELECT * FROM CRMGERENTE WHERE IDCRMCOLABORADOR = ' + lcbColaborador.KeyValue + ' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue +  ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux.Open;

      Result := not qAux.IsEmpty;
    end;
  end;

  function ExisteSubordinadoCliente : Boolean;
  begin
    Result := False;

    with dmGerente do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add('SELECT * FROM CRMSUBORDINADO WHERE IDCRMCOLABORADOR = ' + lcbColaborador.KeyValue + ' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue +  ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux.Open;

      Result := not qAux.IsEmpty;
    end;
  end;
begin
  erro := '';
  VerificaCampos( sender);

  if (dmGerente.qGerente.State = dsInsert) and (ExisteGerenteCliente) then
  begin
    Application.MessageBox('Atenção, Gerente já cadastrado para este Cliente!', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if ExisteSubordinadoCliente then
  begin
    Application.MessageBox('Atenção, Gerente já cadastrado como Subordinado para este Cliente!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  if ( dmGerente.qGerente.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmGerente.qGerente.Post;

      if fCadastroProjeto <> Nil then
      begin
        dmGerente.qGerente.Close;
        dmGerente.qGerente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
        dmGerente.qGerente.Open;
      end;

      campo:= inttostr( dmGerente.qGerenteIDCRMGERENTE.Value );

      if FormAtivo( FVIsaoGerente ) then
         FVIsaoGerente.sbAtualizarClick( sender );

      dmGerente.qVisaoGerente.Locate('IDCRMGERENTE;CODCOLIGADA', VarArrayOf([campo, FMain.Empresa]), [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmGerente.qGerente, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroGerente.btCancelarClick(Sender: TObject);
begin
  if dmGerente.qGerente.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmGerente.qGerente, Self );

        dmGerente.qGerente.Cancel;
    end;
  end;
end;

procedure TfCadastroGerente.btSairClick(Sender: TObject);
begin
  if dmGerente.qGerente.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080402.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroGerente.Close;
      end
      else
      begin
        dmGerente.qGerente.Cancel;
        fCadastroGerente.Close;
      end;
    end;
  end
  else
    fCadastroGerente.Close;
end;

procedure TfCadastroGerente.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmGerente.qGerente.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmGerente.qGerente.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmGerente.qGerente, fCadastroGerente );
          dmGerente.qGerente.Cancel;
          dmGerente.qGerente.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmGerente.qGerente, fCadastroGerente );
        dmGerente.qGerente.Cancel;
        dmGerente.qGerente.First;
      end;
    end
    else
    begin
     dmGerente.qGerente.First;
    end;
  end;
end;

procedure TfCadastroGerente.RxSpeedButton3Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmGerente.qGerente.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmGerente.qGerente.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmGerente.qGerente, fCadastroGerente );
          dmGerente.qGerente.Cancel;
          dmGerente.qGerente.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmGerente.qGerente, fCadastroGerente );
        dmGerente.qGerente.Cancel;
        dmGerente.qGerente.Prior;
      end;
    end
    else
    begin
     dmGerente.qGerente.Prior;
    end;
  end;
end;

procedure TfCadastroGerente.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmGerente.qGerente.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmGerente.qGerente.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmGerente.qGerente, fCadastroGerente );
          dmGerente.qGerente.Cancel;
          dmGerente.qGerente.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmGerente.qGerente, fCadastroGerente );
        dmGerente.qGerente.Cancel;
        dmGerente.qGerente.Next;
      end;
    end
    else
    begin
     dmGerente.qGerente.Next;
    end;
  end;
end;

procedure TfCadastroGerente.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmGerente.qGerente.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmGerente.qGerente.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmGerente.qGerente, fCadastroGerente );
          dmGerente.qGerente.Cancel;
          dmGerente.qGerente.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmGerente.qGerente, fCadastroGerente );
        dmGerente.qGerente.Cancel;
        dmGerente.qGerente.Last;
      end;
    end
    else
    begin
     dmGerente.qGerente.Last;
    end;
  end;
end;

procedure TfCadastroGerente.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmGerente.qGerente.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080402.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
      begin
        dmGerente.qGerente.Cancel;
      end;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroGerente );
    fCadastroGerente := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroGerente.VerificaCampos(Sender: TObject);
begin
  If lcbCliente.Text = '' then
    Erro := Erro + 'Cliente' + Chr(10);

  If lcbColaborador.Text = '' then
    Erro := Erro + 'Colaborador Gerente' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroGerente.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroGerente.FormShow(Sender: TObject);
begin           
  if fMain.A080401.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A080402.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroGerente.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) and (not pnlSubordinado.Visible) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

  if (key = #27) and (pnlSubordinado.Visible) then
    btSairSubordinadoClick(Nil)
  else
    self.Close;
end;

procedure TfCadastroGerente.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if pnlSubordinado.Visible then
    Abort;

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

procedure TfCadastroGerente.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmGerente.qGerente, Self );
end;

procedure TfCadastroGerente.FormPaint(Sender: TObject);
begin
  if Tag = 0 then
    fCadastroGerente.Top := fCadastroGerente.Top - 75;

  Tag := 1;
end;

procedure TfCadastroGerente.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbCliente.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroGerente.btIncluirProjetoClick(Sender: TObject);
begin
  if dmGerente.qGerente.State in [dsInsert] then
    btSalvarClick(Nil)
  else
    VerificaCampos(Nil);

  lcbSubordinado.KeyValue := -1;
  edtSubordinado.Clear;

  pnlSubordinado.Top := Round(fCadastroGerente.Height / 2) - Round(pnlSubordinado.Height / 2);
  pnlSubordinado.Left := Round(fCadastroGerente.Width / 2) - Round(pnlSubordinado.Width / 2);
  pnlSubordinado.Visible := true;
  edtSubordinado.SetFocus;

  Panel2.Enabled := false;
  pgcPrincipal.Enabled := false;
end;

procedure TfCadastroGerente.btSairSubordinadoClick(Sender: TObject);
begin
  pnlSubordinado.Visible := False;

  Panel2.Enabled := True;
  pgcPrincipal.Enabled := True;
end;

procedure TfCadastroGerente.lcbSubordinadoChange(Sender: TObject);
begin
  if lcbSubordinado.Text <> '' then
    edtSubordinado.Text := IntToStr(lcbSubordinado.KeyValue)
  else
    edtSubordinado.Clear;
end;

procedure TfCadastroGerente.edtSubordinadoExit(Sender: TObject);
begin
  if Trim(edtSubordinado.Text) <> '' then
    lcbSubordinado.KeyValue := StrToInt(edtSubordinado.Text)
  else
    lcbSubordinado.KeyValue := -1;

  if lcbSubordinado.Text = '' then
    edtSubordinado.Clear;
end;

procedure TfCadastroGerente.btExcluirProjetoClick(Sender: TObject);
begin
  if Application.MessageBox('Confirma exclusão deste registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Abort;

  with dmGerente do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('DELETE FROM CRMSUBORDINADO WHERE IDCRMCOLABORADOR = ' + qVisaoSubordinadoIDCRMCOLABORADOR.AsString + ' AND IDCRMGERENTE = ' + qVisaoGerenteIDCRMGERENTE.AsString + ' AND CODCOLIGADA = ' + qVisaoGerenteCODCOLIGADA.AsString);
    qAux.ExecSQL;

    qVisaoSubordinado.Close;
    qVisaoSubordinado.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qVisaoSubordinado.ParamByName('IDCRMGERENTE').Value := qVisaoGerenteIDCRMGERENTE.Value;
    qVisaoSubordinado.Open;
  end;
end;

procedure TfCadastroGerente.btOkSubordinadoClick(Sender: TObject);

  function ExisteSubordinado : Boolean;
  begin
    Result := False;

    with dmGerente do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT * FROM CRMSUBORDINADO WHERE IDCRMGERENTE = ' + qVisaoGerenteIDCRMGERENTE.AsString +
                   ' AND IDCRMCOLABORADOR = ' + lcbSubordinado.KeyValue +
                   ' AND IDCRMCLIENTE = ' + qVisaoGerenteIDCRMCLIENTE.AsString +
                   ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux.Open;

      Result := not qAux.IsEmpty;
    end;
  end;

  function ExisteGerenteCliente : Boolean;
  begin
    Result := False;

    with dmGerente do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT * FROM CRMGERENTE WHERE IDCRMCOLABORADOR = ' + lcbSubordinado.KeyValue +
                   ' AND IDCRMCLIENTE = ' + qVisaoGerenteIDCRMCLIENTE.AsString +
                   ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux.Open;

      Result := not qAux.IsEmpty;
    end;
  end;
begin
  if lcbSubordinado.Text = '' then
  begin
    Application.MessageBox(PChar('Atenção, favor informar o Subordinado!'), 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  if ExisteGerenteCliente then
  begin
    Application.MessageBox('Atenção, Colaborador já definido como Gerente para este Cliente!', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if ExisteSubordinado then
  begin
    Application.MessageBox('Atenção, Colaborador já cadastrado como Subordinado!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  with dmGerente do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' INSERT INTO CRMSUBORDINADO(IDCRMCOLABORADOR, IDCRMGERENTE, IDCRMCLIENTE, CODCOLIGADA, USUARIOCRIACAO, DATACRIACAO, USUARIOALTERACAO, DATAALTERACAO) ' +
            '                     VALUES(' + IntToStr(lcbSubordinado.KeyValue) + ', ' + qVisaoGerenteIDCRMGERENTE.AsString + ', ' + qVisaoGerenteIDCRMCLIENTE.AsString  + ', ' + IntToStr(fMain.Empresa) + ', ' +
                                             QuotedStr(fMain.Usuario) + ', ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:NN:SS', Now())) + ', ' + QuotedStr(fMain.Usuario) + ', ' + QuotedStr(FormatDateTime('MM/DD/YYYY HH:NN:SS', Now())) + ')');
    qAux.ExecSQL;

    qVisaoSubordinado.Close;
    qVisaoSubordinado.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qVisaoSubordinado.ParamByName('IDCRMGERENTE').Value := qVisaoGerenteIDCRMGERENTE.Value;
    qVisaoSubordinado.Open;
  end;

  edtSubordinado.Clear;
  lcbSubordinado.KeyValue := -1;
end;

procedure TfCadastroGerente.lcbColaboradorExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

end.







