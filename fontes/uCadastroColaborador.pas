unit uCadastroColaborador;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, JvExMask, JvToolEdit, JvDBControls, ComCtrls,
  ImgList, Grids, DBGrids, JvExDBGrids, JvDBGrid;

type
  TfCadastroColaborador = class(TForm)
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
    RxLabel1: TLabel;
    RxLabel3: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    dbCodigo: TDBEdit;
    dbNome: TDBEdit;
    dbCPFCNPJ: TDBEdit;
    dbTelefone: TDBEdit;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    dbSalario: TDBEdit;
    dbValorRepasse: TDBEdit;
    dtAdmissao: TJvDBDateEdit;
    lcbCodFuncao: TDBEdit;
    lcbDescFuncao: TJvDBLookupCombo;
    ImageList1: TImageList;
    cbTipoPessoa: TComboBox;
    Label7: TLabel;
    DBCheckBox2: TDBCheckBox;
    GroupBox3: TGroupBox;
    Label8: TLabel;
    DBEdit1: TDBEdit;
    JvDBLookupCombo1: TJvDBLookupCombo;
    Label9: TLabel;
    dbCodFilial: TDBEdit;
    lcbDescricaoFilial: TJvDBLookupCombo;
    Label10: TLabel;
    dbCustoMedioHora: TDBEdit;
    dbcParticipaGrafico: TDBCheckBox;
    Label11: TLabel;
    dbApelido: TDBEdit;
    TabSheet3: TTabSheet;
    gbCliente: TGroupBox;
    AdvToolBar3: TAdvToolBar;
    btExcluirProjeto: TAdvGlowButton;
    btIncluirProjeto: TAdvGlowButton;
    dbgCliente: TJvDBGrid;
    lcbCliente: TJvDBLookupCombo;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox3: TDBCheckBox;
    DBCheckBox4: TDBCheckBox;
    Label12: TLabel;
    DBEdit2: TDBComboBox;
    TabSheet4: TTabSheet;
    gbColaboradoresAgregados: TGroupBox;
    AdvToolBar4: TAdvToolBar;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    JvDBGrid1: TJvDBGrid;
    lcbColaborador: TJvDBLookupCombo;
    TabSheet5: TTabSheet;
    GroupBox4: TGroupBox;
    AdvToolBar5: TAdvToolBar;
    btExcluirHabilidade: TAdvGlowButton;
    btIncluirHabilidade: TAdvGlowButton;
    JvDBGrid2: TJvDBGrid;
    lcbHabilidade: TJvDBLookupCombo;
    Label13: TLabel;
    Label14: TLabel;
    edValorHora: TEdit;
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
    procedure cbTipoPessoaChange(Sender: TObject);
    procedure dbcComissionadoExit(Sender: TObject);
    procedure dbNomeExit(Sender: TObject);
    procedure btIncluirProjetoClick(Sender: TObject);
    procedure btExcluirProjetoClick(Sender: TObject);
    procedure AdvGlowButton2Click(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure btIncluirHabilidadeClick(Sender: TObject);
    procedure btExcluirHabilidadeClick(Sender: TObject);
    procedure edValorHoraExit(Sender: TObject);
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroColaborador: TfCadastroColaborador;

implementation

uses uDM, uMain, uFuncCustom, uVisaoColaborador, udmColaborador,
  uCadastroProjeto, udmCliente;

{$R *.dfm}

procedure TfCadastroColaborador.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmColaborador.qColaborador.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmColaborador.qColaborador.Append;
        dmColaborador.qColaboradorCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmColaborador do
        begin
          qColaborador.Cancel;

          qColaborador.Append;
          dmColaborador.qColaboradorCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmColaborador.qColaborador.Append;
        dmColaborador.qColaboradorCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;

  dbNome.SetFocus;
end;

procedure TfCadastroColaborador.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmColaborador.qColaborador.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmColaborador.qColaborador.Post;

      if fCadastroProjeto <> Nil then
      begin
        dmCliente.qColaborador.Close;
        dmCliente.qColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
        dmCliente.qColaborador.Open;
      end;

      campo:= inttostr( dmColaborador.qColaboradorIDCRMCOLABORADOR.Value );

      if FormAtivo( FVIsaoColaborador ) then
         FVIsaoColaborador.sbAtualizarClick( sender );

      dmColaborador.qVisaoColaborador.Locate('IDCRMCOLABORADOR', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmColaborador.qColaborador, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroColaborador.btCancelarClick(Sender: TObject);
begin
  if dmColaborador.qColaborador.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmColaborador.qColaborador, Self );

        dmColaborador.qColaborador.Cancel;
    end;
  end;
end;

procedure TfCadastroColaborador.btSairClick(Sender: TObject);
begin
  if dmColaborador.qColaborador.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080102.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroColaborador.Close;
      end
      else
      begin
        dmColaborador.qColaborador.Cancel;
        fCadastroColaborador.Close;
      end;
    end;
  end
  else
    fCadastroColaborador.Close;
end;

procedure TfCadastroColaborador.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmColaborador.qColaborador.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmColaborador.qColaborador.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmColaborador.qColaborador, fCadastroColaborador );
          dmColaborador.qColaborador.Cancel;
          dmColaborador.qColaborador.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmColaborador.qColaborador, fCadastroColaborador );
        dmColaborador.qColaborador.Cancel;
        dmColaborador.qColaborador.First;
      end;
    end
    else
    begin
     dmColaborador.qColaborador.First;
    end;
  end;
end;

procedure TfCadastroColaborador.RxSpeedButton3Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmColaborador.qColaborador.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmColaborador.qColaborador.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmColaborador.qColaborador, fCadastroColaborador );
          dmColaborador.qColaborador.Cancel;
          dmColaborador.qColaborador.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmColaborador.qColaborador, fCadastroColaborador );
        dmColaborador.qColaborador.Cancel;
        dmColaborador.qColaborador.Prior;
      end;
    end
    else
    begin
     dmColaborador.qColaborador.Prior;
    end;
  end;
end;

procedure TfCadastroColaborador.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmColaborador.qColaborador.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmColaborador.qColaborador.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmColaborador.qColaborador, fCadastroColaborador );
          dmColaborador.qColaborador.Cancel;
          dmColaborador.qColaborador.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmColaborador.qColaborador, fCadastroColaborador );
        dmColaborador.qColaborador.Cancel;
        dmColaborador.qColaborador.Next;
      end;
    end
    else
    begin
     dmColaborador.qColaborador.Next;
    end;
  end;
end;

procedure TfCadastroColaborador.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmColaborador.qColaborador.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmColaborador.qColaborador.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmColaborador.qColaborador, fCadastroColaborador );
          dmColaborador.qColaborador.Cancel;
          dmColaborador.qColaborador.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmColaborador.qColaborador, fCadastroColaborador );
        dmColaborador.qColaborador.Cancel;
        dmColaborador.qColaborador.Last;
      end;
    end
    else
    begin
     dmColaborador.qColaborador.Last;
    end;
  end;
end;

procedure TfCadastroColaborador.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmColaborador.qColaborador.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080102.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
      begin
        dmColaborador.qColaborador.Cancel;
      end;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroColaborador );
    fCadastroColaborador := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroColaborador.VerificaCampos(Sender: TObject);
begin
  If dbNome.Text = '' then
    Erro := Erro + 'Nome' + Chr(10);

  If dbApelido.Text = '' then
    Erro := Erro + 'Apelido' + Chr(10);

  If lcbDescricaoFilial.Text = '' then
    Erro := Erro + 'Filial' + Chr(10);

  If lcbDescFuncao.Text = '' then
    Erro := Erro + 'Função' + Chr(10);

  If dbCustoMedioHora.Text = '' then
    Erro := Erro + 'Custo Médio Hora' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroColaborador.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroColaborador.FormShow(Sender: TObject);
begin           
  if fMain.A080101.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A080102.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);

  dmColaborador.qColaboradorAfterScroll(Nil);
end;

procedure TfCadastroColaborador.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroColaborador.FormKeyDown(Sender: TObject; var Key: Word;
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
  end
  else if Key = VK_F4 then
  begin
    pgcPrincipal.ActivePageIndex := 2;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F5 then
  begin
    pgcPrincipal.ActivePageIndex := 3;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F6 then
  begin
    pgcPrincipal.ActivePageIndex := 4;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroColaborador.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmColaborador.qColaborador, Self );
end;

procedure TfCadastroColaborador.FormPaint(Sender: TObject);
begin
  if Tag = 0 then
    fCadastroColaborador.Top := fCadastroColaborador.Top - 75;

  Tag := 1;
end;

procedure TfCadastroColaborador.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbNome.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    lcbCliente.SetFocus
  else if pgcPrincipal.ActivePageIndex = 2 then
    lcbColaborador.SetFocus
  else if pgcPrincipal.ActivePageIndex = 3 then
    lcbHabilidade.SetFocus
  else if pgcPrincipal.ActivePageIndex = 4 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroColaborador.cbTipoPessoaChange(Sender: TObject);
begin
  if not (dmColaborador.qColaborador.State in [dsEdit, dsInsert]) then
    dmColaborador.qColaborador.Edit;

  if cbTipoPessoa.ItemIndex = 0 then
    dmColaborador.qColaboradorTIPOPESSOA.Value := 'F'
  else
    dmColaborador.qColaboradorTIPOPESSOA.Value := 'J';
end;

procedure TfCadastroColaborador.dbcComissionadoExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroColaborador.dbNomeExit(Sender: TObject);
begin
  if (Trim(dmColaborador.qColaboradorAPELIDO.AsString) = '') and (dmColaborador.qColaborador.State <> dsBrowse) then
    dmColaborador.qColaboradorAPELIDO.Value := dmColaborador.qColaboradorNOME.Value;
end;

procedure TfCadastroColaborador.btIncluirProjetoClick(Sender: TObject);
begin
  if Trim(lcbCliente.Text) = '' then
  begin
    Application.MessageBox('Favor informar o Cliente!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  with dmColaborador do
  begin
    if qVisaoCliente.Locate('CODCOLIGADA;IDCRMCOLABORADOR;IDCRMCLIENTE', VarArrayOf([fMain.Empresa, qColaboradorIDCRMCOLABORADOR.Value,lcbCliente.KeyValue]), []) then
    begin
      Application.MessageBox('Cliente já cadastrado!', 'CRMi', MB_ICONWARNING);
      Exit;
    end;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' INSERT INTO CRMCOLABORADORCLIENTE(CODCOLIGADA, IDCRMCOLABORADORCLIENTE, IDCRMCLIENTE, IDCRMCOLABORADOR) ' +
                 ' VALUES( ' + IntToStr(fMain.Empresa) + ', '  + IntToStr(PegaProximoID('CRMCOLABORADORCLIENTE', 'IDCRMCOLABORADORCLIENTE')) + ', ' + lcbCliente.KeyValue + ', ' +  IntToStr(qColaboradorIDCRMCOLABORADOR.Value) + ')');
    qAux.ExecSQL;

    lcbCliente.KeyValue := -1;

    qVisaoCliente.Close;
    qVisaoCliente.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
    qVisaoCliente.ParamByName('IDCRMCOLABORADOR').AsInteger := qColaboradorIDCRMCOLABORADOR.AsInteger;
    qVisaoCliente.Open;
  end;
end;

procedure TfCadastroColaborador.btExcluirProjetoClick(Sender: TObject);
begin
  if dmColaborador.qVisaoCliente.IsEmpty then
    Exit;

  with dmColaborador do
  begin
    if Application.MessageBox('Confirma a exclusão deste registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' DELETE FROM CRMCOLABORADORCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCOLABORADORCLIENTE = ' + IntToStr(qVisaoClienteIDCRMCOLABORADORCLIENTE.Value));
      qAux.ExecSQL;

      qVisaoCliente.Close;
      qVisaoCliente.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
      qVisaoCliente.ParamByName('IDCRMCOLABORADOR').AsInteger := qColaboradorIDCRMCOLABORADOR.AsInteger;
      qVisaoCliente.Open;
    end;
  end;
end;

procedure TfCadastroColaborador.AdvGlowButton2Click(Sender: TObject);
begin
  if Trim(lcbColaborador.Text) = '' then
  begin
    Application.MessageBox('Favor informar o Colaborador!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  with dmColaborador do
  begin
    if qColaboradorAgregado.Locate('CODCOLIGADA;IDCRMCOLABORADORAGREGADO', VarArrayOf([fMain.Empresa, lcbColaborador.KeyValue]), []) then
    begin
      Application.MessageBox('Colaborador já agregado!', 'CRMi', MB_ICONWARNING);
      Exit;
    end;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' INSERT INTO CRMCOLABORADORAGREGADO(CODCOLIGADA, IDCRMCOLABORADOR, IDCRMCOLABORADORAGREGADO, VALORHORA) ' +
                 ' VALUES( ' + IntToStr(fMain.Empresa) + ', '  +  qColaboradorIDCRMCOLABORADOR.AsString + ', ' +  lcbColaborador.KeyValue + ', ' + FormataFloatSQL(StrToFloat(edValorHora.Text)) + ')');
    qAux.ExecSQL;

    lcbColaborador.KeyValue := -1;
    edValorHora.Text := '0,00';

    qColaborador2.Close;
    qColaborador2.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
    qColaborador2.Open;

    qColaboradorAgregado.Close;
    qColaboradorAgregado.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
    qColaboradorAgregado.ParamByName('IDCRMCOLABORADOR').AsInteger := qColaboradorIDCRMCOLABORADOR.AsInteger;
    qColaboradorAgregado.Open;
  end;
end;

procedure TfCadastroColaborador.AdvGlowButton1Click(Sender: TObject);
begin
  if dmColaborador.qColaborador2.IsEmpty then
    Exit;

  with dmColaborador do
  begin
    if Application.MessageBox('Confirma a exclusão deste registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' DELETE FROM CRMCOLABORADORAGREGADO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCOLABORADORAGREGADO = ' + IntToStr(qColaboradorAgregadoIDCRMCOLABORADORAGREGADO.AsInteger) +
                   ' AND IDCRMCOLABORADOR = ' + qColaboradorIDCRMCOLABORADOR.AsString);
      qAux.ExecSQL;

      qColaborador2.Close;
      qColaborador2.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
      qColaborador2.Open;

      qColaboradorAgregado.Close;
      qColaboradorAgregado.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
      qColaboradorAgregado.ParamByName('IDCRMCOLABORADOR').AsInteger := qColaboradorIDCRMCOLABORADOR.AsInteger;
      qColaboradorAgregado.Open;
    end;
  end;
end;

procedure TfCadastroColaborador.btIncluirHabilidadeClick(Sender: TObject);
begin
  if dmColaborador.qColaborador.State = dsInsert then
    Exit;

  if Trim(lcbHabilidade.Text) = '' then
  begin
    Application.MessageBox('Favor informar a Habilidade!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  with dmColaborador do
  begin
    if qVisaoHabilidade.Locate('CODCOLIGADA;IDCRMCOLABORADOR;IDHABILIDADE', VarArrayOf([fMain.Empresa, qColaboradorIDCRMCOLABORADOR.Value,lcbHabilidade.KeyValue]), []) then
    begin
      Application.MessageBox('Habilidade já cadastrada!', 'CRMi', MB_ICONWARNING);
      Exit;
    end;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' INSERT INTO CRMCOLABORADORHABILIDADE(CODCOLIGADA, IDCRMCOLABORADORHABILIDADE, IDHABILIDADE, IDCRMCOLABORADOR) ' +
                 ' VALUES( ' + IntToStr(fMain.Empresa) + ', '  + IntToStr(PegaProximoID('CRMCOLABORADORHABILIDADE', 'IDCRMCOLABORADORHABILIDADE')) + ', ' + QuotedStr(lcbHabilidade.KeyValue) + ', ' +  IntToStr(qColaboradorIDCRMCOLABORADOR.Value) + ')');
    qAux.ExecSQL;

    lcbHabilidade.KeyValue := '';

    qVisaoHabilidade.Close;
    qVisaoHabilidade.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
    qVisaoHabilidade.ParamByName('IDCRMCOLABORADOR').AsInteger := qColaboradorIDCRMCOLABORADOR.AsInteger;
    qVisaoHabilidade.Open;
  end;
end;

procedure TfCadastroColaborador.btExcluirHabilidadeClick(Sender: TObject);
begin
  if dmColaborador.qVisaoHabilidade.IsEmpty then
    Exit;

  with dmColaborador do
  begin
    if Application.MessageBox('Confirma a exclusão deste registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' DELETE FROM CRMCOLABORADORHABILIDADE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCOLABORADORHABILIDADE = ' + IntToStr(qVisaoHabilidadeIDCRMCOLABORADORHABILIDADE.Value));
      qAux.ExecSQL;

      qVisaoHabilidade.Close;
      qVisaoHabilidade.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
      qVisaoHabilidade.ParamByName('IDCRMCOLABORADOR').AsInteger := qColaboradorIDCRMCOLABORADOR.AsInteger;
      qVisaoHabilidade.Open;
    end;
  end;
end;

procedure TfCadastroColaborador.edValorHoraExit(Sender: TObject);
begin
  try
    edValorHora.Text := FormatFloat('###0.00', StrToFloat(edValorHora.Text));
  except
    edValorHora.Text := FormatFloat('###0.00', 0);
  end;
end;

end.
