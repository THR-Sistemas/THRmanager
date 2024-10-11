unit uCadastroContato;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ComCtrls, ImgList, JvExMask, JvToolEdit,
  JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfCadastroContato = class(TForm)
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
    dbNome: TDBEdit;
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
    DBCheckBox1: TDBCheckBox;
    Label1: TLabel;
    dbID: TDBEdit;
    Label2: TLabel;
    dbCelular: TDBEdit;
    Label3: TLabel;
    dbEmail: TDBEdit;
    Label4: TLabel;
    dbSkype: TDBEdit;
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
    procedure dbcTipoEnter(Sender: TObject);
    procedure dbSkypeExit(Sender: TObject);
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroContato: TfCadastroContato;

implementation

uses uDM, uMain, uFuncCustom, uVisaoContato, udmContato;

{$R *.dfm}

procedure TfCadastroContato.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmContato.qContato.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmContato.qContato.Append;
        dmContato.qContatoCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmContato do
        begin
          qContato.Cancel;
          qContato.Append;
          dmContato.qContatoCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmContato.qContato.Append;
        dmContato.qContatoCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;

  dbNome.SetFocus;
end;

procedure TfCadastroContato.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmContato.qContato.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmContato.qContato.Post;

      campo:= inttostr( dmContato.qContatoIDCRMCONTATO.Value );

      if FormAtivo( FVIsaoContato ) then
         FVIsaoContato.sbAtualizarClick( sender );

      dmContato.qContato.Locate('IDCRMCONTATO', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmContato.qContato, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroContato.btCancelarClick(Sender: TObject);
begin
  if dmContato.qContato.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmContato.qContato, Self );
        dmContato.qContato.Cancel;
    end;
  end;
end;

procedure TfCadastroContato.btSairClick(Sender: TObject);
begin
  if dmContato.qContato.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080802.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroContato.Close;
      end
      else
      begin
        dmContato.qContato.Cancel;
        fCadastroContato.Close;
      end;
    end;
  end
  else
    fCadastroContato.Close;
end;

procedure TfCadastroContato.RxSpeedButton2Click(Sender: TObject);
begin
  dbNome.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmContato.qContato.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080802.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmContato.qContato.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmContato.qContato, fCadastroContato );
          dmContato.qContato.Cancel;
          dmContato.qContato.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmContato.qContato, fCadastroContato );
        dmContato.qContato.Cancel;
        dmContato.qContato.First;
      end;
    end
    else
    begin
     dmContato.qContato.First;
    end;
  end;
end;

procedure TfCadastroContato.RxSpeedButton3Click(Sender: TObject);
begin
  dbNome.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmContato.qContato.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080802.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmContato.qContato.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmContato.qContato, fCadastroContato );
          dmContato.qContato.Cancel;
          dmContato.qContato.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmContato.qContato, fCadastroContato );
        dmContato.qContato.Cancel;
        dmContato.qContato.Prior;
      end;
    end
    else
    begin
     dmContato.qContato.Prior;
    end;
  end;
end;

procedure TfCadastroContato.RxSpeedButton4Click(Sender: TObject);
begin
  dbNome.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmContato.qContato.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080802.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmContato.qContato.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmContato.qContato, fCadastroContato );
          dmContato.qContato.Cancel;
          dmContato.qContato.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmContato.qContato, fCadastroContato );
        dmContato.qContato.Cancel;
        dmContato.qContato.Next;
      end;
    end
    else
    begin
     dmContato.qContato.Next;
    end;
  end;
end;

procedure TfCadastroContato.RxSpeedButton5Click(Sender: TObject);
begin
  dbNome.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmContato.qContato.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080802.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmContato.qContato.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmContato.qContato, fCadastroContato );
          dmContato.qContato.Cancel;
          dmContato.qContato.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmContato.qContato, fCadastroContato );
        dmContato.qContato.Cancel;
        dmContato.qContato.Last;
      end;
    end
    else
    begin
     dmContato.qContato.Last;
    end;
  end;
end;

procedure TfCadastroContato.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmContato.qContato.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080802.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmContato.qContato.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroContato );
    fCadastroContato := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroContato.VerificaCampos(Sender: TObject);
begin
  If dbNome.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroContato.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroContato.FormShow(Sender: TObject);
begin
  if fMain.A081201.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A081202.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroContato.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroContato.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroContato.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmContato.qContato, Self );
end;

procedure TfCadastroContato.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbNome.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroContato.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroContato.dbcTipoEnter(Sender: TObject);
begin
  if dmContato.qContato.State = dsBrowse then
    dmContato.qContato.Edit;
end;

procedure TfCadastroContato.dbSkypeExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

end.







