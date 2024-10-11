unit uCadastroVisita;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ComCtrls, ImgList, JvExMask, JvToolEdit,
  JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfCadastroVisita = class(TForm)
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
    RxLabel3: TLabel;
    dbCodigo: TDBEdit;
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
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    dbDeslocamento: TDBEdit;
    dbPedagio: TDBEdit;
    dbAlimentacao: TDBEdit;
    dbHotel: TDBEdit;
    dbOutrasDespesas: TDBEdit;
    dbObs: TDBEdit;
    dbEstacionamento: TDBEdit;
    Label8: TLabel;
    dtData: TJvDBDateEdit;
    Label9: TLabel;
    dbCliente: TDBEdit;
    lcbCliente: TJvDBLookupCombo;
    Label10: TLabel;
    dbmDescricao: TDBMemo;
    btNovoClliente: TAdvGlowButton;
    Label11: TLabel;
    dbColaborador: TDBEdit;
    lcbColaborador: TJvDBLookupCombo;
    Label12: TLabel;
    dbTipoVisita: TDBEdit;
    lcbTipoVisita: TJvDBLookupCombo;
    Label13: TLabel;
    dbCodFilial: TDBEdit;
    lcbDescricaoFilial: TJvDBLookupCombo;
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
    procedure dbmDescricaoKeyPress(Sender: TObject; var Key: Char);
    procedure btNovoCllienteClick(Sender: TObject);
    procedure ChecaTipoCliente;
    procedure dbColaboradorExit(Sender: TObject);
    procedure dbClienteExit(Sender: TObject);
    procedure dbDeslocamentoExit(Sender: TObject);
    procedure dbPedagioExit(Sender: TObject);
    procedure dbAlimentacaoExit(Sender: TObject);
    procedure dbHotelExit(Sender: TObject);
    procedure dbEstacionamentoExit(Sender: TObject);
    procedure dbOutrasDespesasExit(Sender: TObject);
    procedure ChecaMudancaoUsuario;
    procedure dtDataKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormPaint(Sender: TObject);
    procedure lcbClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lcbColaboradorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lcbTipoVisitaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroVisita: TfCadastroVisita;

implementation

uses uDM, uMain, uFuncCustom, uVisaoVisita, udmVisita, udmCliente,
  uCadastroCliente;

{$R *.dfm}

procedure TfCadastroVisita.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmVisita.qVisita.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmVisita.qVisita.Append;
        dmVisita.qVisitaCODCOLIGADA.Value := fMain.Empresa;
        ChecaMudancaoUsuario;
      end
      else
        with dmVisita do
        begin
          qVisita.Cancel;
          qVisita.Append;
          dmVisita.qVisitaCODCOLIGADA.Value := fMain.Empresa;
          ChecaMudancaoUsuario;
        end;
    end
    else
    begin
        dmVisita.qVisita.Append;
        dmVisita.qVisitaCODCOLIGADA.Value := fMain.Empresa;
        ChecaMudancaoUsuario;
    end;
  end;
end;

procedure TfCadastroVisita.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmVisita.qVisita.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmVisita.qVisita.Post;

      campo:= inttostr( dmVisita.qVisitaIDCRMVISITA.Value );

      if FormAtivo( FVIsaoVisita ) then
      begin
        if fVisaoVisita.lcbFilial.Text <> '' then
          fVisaoVisita.lcbFilial.KeyValue := dmVisita.qVisitaIDCRMFILIAL.AsInteger;
          
         FVIsaoVisita.sbAtualizarClick( sender );
      end;

      dmVisita.qVisaoVisita.Locate('IDCRMVISITA', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmVisita.qVisita, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroVisita.btCancelarClick(Sender: TObject);
begin
  if dmVisita.qVisita.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmVisita.qVisita, Self );
        dmVisita.qVisita.Cancel;
    end;
  end;
end;

procedure TfCadastroVisita.btSairClick(Sender: TObject);
begin
  if dmVisita.qVisita.State in [dsEdit, dsInsert] then
  begin
    if fMain.A090402.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroVisita.Close;
      end
      else
      begin
        dmVisita.qVisita.Cancel;
        fCadastroVisita.Close;
      end;
    end;
  end
  else
    fCadastroVisita.Close;
end;

procedure TfCadastroVisita.RxSpeedButton2Click(Sender: TObject);
begin
  dtData.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmVisita.qVisita.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmVisita.qVisaoVisita.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmVisita.qVisita, fCadastroVisita );
          dmVisita.qVisita.Cancel;
          dmVisita.qVisaoVisita.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmVisita.qVisita, fCadastroVisita );
        dmVisita.qVisita.Cancel;
        dmVisita.qVisaoVisita.First;
      end;
    end
    else
    begin
     dmVisita.qVisaoVisita.First;
    end;
  end;
end;

procedure TfCadastroVisita.RxSpeedButton3Click(Sender: TObject);
begin
  dtData.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmVisita.qVisita.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmVisita.qVisaoVisita.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmVisita.qVisita, fCadastroVisita );
          dmVisita.qVisita.Cancel;
          dmVisita.qVisaoVisita.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmVisita.qVisita, fCadastroVisita );
        dmVisita.qVisita.Cancel;
        dmVisita.qVisaoVisita.Prior;
      end;
    end
    else
    begin
     dmVisita.qVisaoVisita.Prior;
    end;
  end;
end;

procedure TfCadastroVisita.RxSpeedButton4Click(Sender: TObject);
begin
  dtData.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmVisita.qVisita.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmVisita.qVisaoVisita.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmVisita.qVisita, fCadastroVisita );
          dmVisita.qVisita.Cancel;
          dmVisita.qVisaoVisita.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmVisita.qVisita, fCadastroVisita );
        dmVisita.qVisita.Cancel;
        dmVisita.qVisaoVisita.Next;
      end;
    end
    else
    begin
     dmVisita.qVisaoVisita.Next;
    end;
  end;
end;

procedure TfCadastroVisita.RxSpeedButton5Click(Sender: TObject);
begin
  dtData.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmVisita.qVisita.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmVisita.qVisaoVisita.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmVisita.qVisita, fCadastroVisita );
          dmVisita.qVisita.Cancel;
          dmVisita.qVisaoVisita.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmVisita.qVisita, fCadastroVisita );
        dmVisita.qVisita.Cancel;
        dmVisita.qVisaoVisita.Last;
      end;
    end
    else
    begin
     dmVisita.qVisaoVisita.Last;
    end;
  end;
end;

procedure TfCadastroVisita.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmVisita.qVisita.State in [dsEdit, dsInsert] then
  begin
    if fMain.A090402.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmVisita.qVisita.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroVisita );
    fCadastroVisita := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroVisita.VerificaCampos(Sender: TObject);
begin
  If dtData.Date = 0 then
    Erro := Erro + 'Data' + Chr(10);

  If lcbCliente.Text = '' then
    Erro := Erro + 'Cliente' + Chr(10);

  If lcbColaborador.Text = '' then
    Erro := Erro + 'Colaborador' + Chr(10);

  If lcbTipoVisita.Text = '' then
    Erro := Erro + 'Tipo Visita' + Chr(10);

  If lcbDescricaoFilial.Text = '' then
    Erro := Erro + 'Filial' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroVisita.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroVisita.FormShow(Sender: TObject);
begin
  if fMain.A090401.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A090402.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);

  ChecaTipoCliente;

  ChecaMudancaoUsuario;

  dtData.SetFocus;
end;

procedure TfCadastroVisita.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
(*  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;
*)
  if key = #27 then
     self.Close;
end;

procedure TfCadastroVisita.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroVisita.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmVisita.qVisita, Self );
end;

procedure TfCadastroVisita.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dtData.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroVisita.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroVisita.DBEdit4Exit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroVisita.dbmDescricaoKeyPress(Sender: TObject;
  var Key: Char);
begin
  Key := AnsiUpperCase(Key)[Length(Key)];
end;

procedure TfCadastroVisita.btNovoCllienteClick(Sender: TObject);
begin
  Application.CreateForm(TdmCliente, dmCliente);

  with dmCliente do
  begin
    qCliente.Close;
    qCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qCliente.Open;

    qCliente.Insert;
    qClienteMODALIDADE.Value := 'P';
    qClienteCODCOLIGADA.Value := fMain.Empresa;
  end;

  Application.CreateForm(TfCadastroCliente, fCadastroCliente);

  with fCadastroCliente do
  begin
    CadastroExterno := True;
    FormChamou := fCadastroVisita.Name;

    RxSpeedButton2.Enabled := False;
    RxSpeedButton3.Enabled := False;
    RxSpeedButton4.Enabled := False;
    RxSpeedButton5.Enabled := False;

    rbNormal.Enabled := False;
    rbProspeccao.Enabled := False;

    btNovo.Enabled := False;
    btok.Enabled := False;
    btSair.Enabled := False;
  end;
end;

procedure TfCadastroVisita.ChecaTipoCliente;
begin
  with dmVisita do                                
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT * FROM CRMCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCLIENTE = ' + IntToStr(dmVisita.qVisitaIDCRMCLIENTE.AsInteger));
    qAux.Open;

    if qAux.FieldByName('MODALIDADE').AsString = 'N' then
      Label9.Caption := 'Cliente'
    else 
      Label9.Caption := 'Prospect'
  end;
end;

procedure TfCadastroVisita.dbColaboradorExit(Sender: TObject);
begin
  if lcbColaborador.Text = '' then
    dmVisita.qVisitaIDCRMCOLABORADOR.Clear;
end;

procedure TfCadastroVisita.dbClienteExit(Sender: TObject);
begin
  if lcbCliente.Text = '' then
    dmVisita.qVisitaIDCRMCLIENTE.Clear;
end;

procedure TfCadastroVisita.dbDeslocamentoExit(Sender: TObject);
begin
  if (Trim(dbDeslocamento.Text) = '') and (dmVisita.qVisita.State <> dsBrowse) then
    dmVisita.qVisitaKMDESLOCAMENTO.Value := 0;
end;

procedure TfCadastroVisita.dbPedagioExit(Sender: TObject);
begin
  if (Trim(dbPedagio.Text) = '') and (dmVisita.qVisita.State <> dsBrowse) then
    dmVisita.qVisitaVALORPEDAGIO.Value := 0;
end;

procedure TfCadastroVisita.dbAlimentacaoExit(Sender: TObject);
begin
  if (Trim(dbAlimentacao.Text) = '') and (dmVisita.qVisita.State <> dsBrowse) then
    dmVisita.qVisitaVALORALIMENTACAO.Value := 0;
end;

procedure TfCadastroVisita.dbHotelExit(Sender: TObject);
begin
  if (Trim(dbHotel.Text) = '') and (dmVisita.qVisita.State <> dsBrowse) then
    dmVisita.qVisitaVALORHOTEL.Value := 0;
end;

procedure TfCadastroVisita.dbEstacionamentoExit(Sender: TObject);
begin
  if (Trim(dbEstacionamento.Text) = '') and (dmVisita.qVisita.State <> dsBrowse) then
    dmVisita.qVisitaVALORESTACIONAMENTO.Value := 0;
end;

procedure TfCadastroVisita.dbOutrasDespesasExit(Sender: TObject);
begin
  if (Trim(dbOutrasDespesas.Text) = '') and (dmVisita.qVisita.State <> dsBrowse) then
    dmVisita.qVisitaOUTRASDESPESAS.Value := 0;
end;

procedure TfCadastroVisita.ChecaMudancaoUsuario;
var Usuario : Integer;
begin
  with dmVisita do
  begin
    Usuario := RetornaColaboradorUsuario;

    if Usuario <> -1 then
    begin
      if qVisita.State = dsInsert then
        qVisitaIDCRMCOLABORADOR.Value := Usuario;

      if fCadastroVisita <> Nil then
      begin
        with fCadastroVisita do
        begin
          if UsuarioAlteraRatdeOutros = 'N' then
          begin
            lcbColaborador.ReadOnly := True;
            dbColaborador.ReadOnly := True;
          end;
        end;
      end;
    end
    else
    begin
      if fCadastroVisita <> Nil then
      begin
        with fCadastroVisita do
        begin
          if UsuarioAlteraRatdeOutros = 'S' then
          begin
            lcbColaborador.ReadOnly := False;
            dbColaborador.ReadOnly := False;
          end;
        end;
      end;
    end;
  end;
end;

procedure TfCadastroVisita.dtDataKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    Perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TfCadastroVisita.FormPaint(Sender: TObject);
begin
  if Tag = 0 then
    fCadastroVisita.Top := fCadastroVisita.Top - 30;

  Tag := 1;
end;

procedure TfCadastroVisita.lcbClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (not lcbCliente.IsDropDown) then
    Perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TfCadastroVisita.lcbColaboradorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (not lcbColaborador.IsDropDown) then
    Perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TfCadastroVisita.lcbTipoVisitaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (not lcbTipoVisita.IsDropDown) then
    Perform(WM_NEXTDLGCTL, 0, 0);
end;

end.







