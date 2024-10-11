unit uCadastroMalaDireta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ComCtrls, ImgList, JvExMask, JvToolEdit,
  JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfCadastroMalaDireta = class(TForm)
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
    dbEmail: TDBEdit;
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
  fCadastroMalaDireta: TfCadastroMalaDireta;

implementation

uses uDM, uMain, uFuncCustom, udmCliente, uCadastroCliente;

{$R *.dfm}

procedure TfCadastroMalaDireta.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qMalaDireta.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmCliente.qMalaDireta.Append;
        dmCliente.qMalaDiretaCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmCliente do
        begin
          qMalaDireta.Cancel;
          qMalaDireta.Append;
          dmCliente.qMalaDiretaCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmCliente.qMalaDireta.Append;
        dmCliente.qMalaDiretaCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;

  dbNome.SetFocus;
end;

procedure TfCadastroMalaDireta.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmCliente.qMalaDireta.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmCliente.qMalaDireta.Post;

      campo:= inttostr( dmCliente.qMalaDiretaIDCRMMALADIRETA.Value );

      dmCliente.qMalaDireta.Close;
      dmCliente.qMalaDireta.Params[0].AsInteger := dmCliente.qClienteCODCOLIGADA.AsInteger;
      dmCliente.qMalaDireta.Params[1].AsInteger := dmCliente.qClienteIDCRMCLIENTE.AsInteger;
      dmCliente.qMalaDireta.Open;

      dmCliente.qMalaDireta.Locate('IDCRMMALADIRETA', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmCliente.qMalaDireta, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroMalaDireta.btCancelarClick(Sender: TObject);
begin
  if dmCliente.qMalaDireta.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmCliente.qMalaDireta, Self );
        dmCliente.qMalaDireta.Cancel;
    end;
  end;
end;

procedure TfCadastroMalaDireta.btSairClick(Sender: TObject);
begin
  if dmCliente.qMalaDireta.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      btSalvarClick( sender );
      fCadastroMalaDireta.Close;
    end
    else
    begin
      dmCliente.qMalaDireta.Cancel;
      fCadastroMalaDireta.Close;
    end;
  end
  else
    fCadastroMalaDireta.Close;
end;

procedure TfCadastroMalaDireta.RxSpeedButton2Click(Sender: TObject);
begin
  dbNome.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qMalaDireta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmCliente.qMalaDireta.First;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qMalaDireta, fCadastroMalaDireta );
        dmCliente.qMalaDireta.Cancel;
        dmCliente.qMalaDireta.First;
      end;
    end
    else
    begin
     dmCliente.qMalaDireta.First;
    end;
  end;
end;

procedure TfCadastroMalaDireta.RxSpeedButton3Click(Sender: TObject);
begin
  dbNome.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qMalaDireta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmCliente.qMalaDireta.Prior;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qMalaDireta, fCadastroMalaDireta );
        dmCliente.qMalaDireta.Cancel;
        dmCliente.qMalaDireta.Prior;
      end;
    end
    else
    begin
     dmCliente.qMalaDireta.Prior;
    end;
  end;
end;

procedure TfCadastroMalaDireta.RxSpeedButton4Click(Sender: TObject);
begin
  dbNome.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qMalaDireta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmCliente.qMalaDireta.Next;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qMalaDireta, fCadastroMalaDireta );
        dmCliente.qMalaDireta.Cancel;
        dmCliente.qMalaDireta.Next;
      end;
    end
    else
    begin
     dmCliente.qMalaDireta.Next;
    end;
  end;
end;

procedure TfCadastroMalaDireta.RxSpeedButton5Click(Sender: TObject);
begin
  dbNome.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qMalaDireta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmCliente.qMalaDireta.Last;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qMalaDireta, fCadastroMalaDireta );
        dmCliente.qMalaDireta.Cancel;
        dmCliente.qMalaDireta.Last;
      end;
    end
    else
    begin
     dmCliente.qMalaDireta.Last;
    end;
  end;
end;

procedure TfCadastroMalaDireta.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmCliente.qMalaDireta.State in [dsEdit, dsInsert] then
  begin
//    if fMain.A080802.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmCliente.qMalaDireta.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroMalaDireta );
    fCadastroMalaDireta := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroMalaDireta.VerificaCampos(Sender: TObject);
begin
  If dbNome.Text = '' then
    Erro := Erro + 'Nome' + Chr(10);

  If dbEmail.Text = '' then
    Erro := Erro + 'Email' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroMalaDireta.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroMalaDireta.FormShow(Sender: TObject);
begin
  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroMalaDireta.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroMalaDireta.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroMalaDireta.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmCliente.qMalaDireta, Self );
end;

procedure TfCadastroMalaDireta.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbNome.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroMalaDireta.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroMalaDireta.dbcTipoEnter(Sender: TObject);
begin
  if dmCliente.qMalaDireta.State = dsBrowse then
    dmCliente.qMalaDireta.Edit;
end;

procedure TfCadastroMalaDireta.dbSkypeExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

end.







