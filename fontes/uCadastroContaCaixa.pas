unit uCadastroContaCaixa;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ComCtrls, ImgList, JvExMask, JvToolEdit,
  JvDBControls;

type
  TfCadastroContaCaixa = class(TForm)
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
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dbCodigo: TDBEdit;
    dbDescricao: TDBEdit;
    dbBanco: TDBEdit;
    dbAgencia: TDBEdit;
    dbConta: TDBEdit;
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
    Label4: TLabel;
    dbCNPJ: TDBEdit;
    ImageList1: TImageList;
    GroupBox2: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    Label5: TLabel;
    DBEdit1: TDBEdit;
    DBEdit4: TJvDBDateEdit;
    DBCheckBox1: TDBCheckBox;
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
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroContaCaixa: TfCadastroContaCaixa;

implementation

uses uDM, uMain, uFuncCustom, uVisaoContaCaixa, udmContaCaixa;

{$R *.dfm}

procedure TfCadastroContaCaixa.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmContaCaixa.qContaCaixa.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmContaCaixa.qContaCaixa.Append;
        dmContaCaixa.qContaCaixaCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmContaCaixa do
        begin
          qContaCaixa.Cancel;
          qContaCaixa.Append;
          dmContaCaixa.qContaCaixaCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmContaCaixa.qContaCaixa.Append;
        dmContaCaixa.qContaCaixaCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;
end;

procedure TfCadastroContaCaixa.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmContaCaixa.qContaCaixa.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmContaCaixa.qContaCaixa.Post;

      campo:= inttostr( dmContaCaixa.qContaCaixaIDCRMCONTACAIXA.Value );

      if FormAtivo( FVIsaoContaCaixa ) then
         FVIsaoContaCaixa.sbAtualizarClick( sender );

      dmContaCaixa.qContaCaixa.Locate('IDCRMCONTACAIXA', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmContaCaixa.qContaCaixa, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroContaCaixa.btCancelarClick(Sender: TObject);
begin
  if dmContaCaixa.qContaCaixa.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmContaCaixa.qContaCaixa, Self );
        dmContaCaixa.qContaCaixa.Cancel;
    end;
  end;
end;

procedure TfCadastroContaCaixa.btSairClick(Sender: TObject);
begin
  if dmContaCaixa.qContaCaixa.State in [dsEdit, dsInsert] then
  begin
    if fMain.A070202.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroContaCaixa.Close;
      end
      else
      begin
        dmContaCaixa.qContaCaixa.Cancel;
        fCadastroContaCaixa.Close;
      end;
    end;
  end
  else
    fCadastroContaCaixa.Close;
end;

procedure TfCadastroContaCaixa.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmContaCaixa.qContaCaixa.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070202.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmContaCaixa.qContaCaixa.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmContaCaixa.qContaCaixa, fCadastroContaCaixa );
          dmContaCaixa.qContaCaixa.Cancel;
          dmContaCaixa.qContaCaixa.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmContaCaixa.qContaCaixa, fCadastroContaCaixa );
        dmContaCaixa.qContaCaixa.Cancel;
        dmContaCaixa.qContaCaixa.First;
      end;
    end
    else
    begin
     dmContaCaixa.qContaCaixa.First;
    end;
  end;
end;

procedure TfCadastroContaCaixa.RxSpeedButton3Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmContaCaixa.qContaCaixa.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070202.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmContaCaixa.qContaCaixa.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmContaCaixa.qContaCaixa, fCadastroContaCaixa );
          dmContaCaixa.qContaCaixa.Cancel;
          dmContaCaixa.qContaCaixa.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmContaCaixa.qContaCaixa, fCadastroContaCaixa );
        dmContaCaixa.qContaCaixa.Cancel;
        dmContaCaixa.qContaCaixa.Prior;
      end;
    end
    else
    begin
     dmContaCaixa.qContaCaixa.Prior;
    end;
  end;
end;

procedure TfCadastroContaCaixa.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmContaCaixa.qContaCaixa.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070202.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmContaCaixa.qContaCaixa.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmContaCaixa.qContaCaixa, fCadastroContaCaixa );
          dmContaCaixa.qContaCaixa.Cancel;
          dmContaCaixa.qContaCaixa.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmContaCaixa.qContaCaixa, fCadastroContaCaixa );
        dmContaCaixa.qContaCaixa.Cancel;
        dmContaCaixa.qContaCaixa.Next;
      end;
    end
    else
    begin
     dmContaCaixa.qContaCaixa.Next;
    end;
  end;
end;

procedure TfCadastroContaCaixa.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmContaCaixa.qContaCaixa.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070202.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmContaCaixa.qContaCaixa.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmContaCaixa.qContaCaixa, fCadastroContaCaixa );
          dmContaCaixa.qContaCaixa.Cancel;
          dmContaCaixa.qContaCaixa.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmContaCaixa.qContaCaixa, fCadastroContaCaixa );
        dmContaCaixa.qContaCaixa.Cancel;
        dmContaCaixa.qContaCaixa.Last;
      end;
    end
    else
    begin
     dmContaCaixa.qContaCaixa.Last;
    end;
  end;
end;

procedure TfCadastroContaCaixa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmContaCaixa.qContaCaixa.State in [dsEdit, dsInsert] then
  begin
    if fMain.A070202.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmContaCaixa.qContaCaixa.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroContaCaixa );
    fCadastroContaCaixa := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroContaCaixa.VerificaCampos(Sender: TObject);
begin
  If dbDescricao.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If dbBanco.Text = '' then
    Erro := Erro + 'Banco' + Chr(10);

  If dbAgencia.Text = '' then
    Erro := Erro + 'Agência' + Chr(10);

  If dbConta.Text = '' then
    Erro := Erro + 'Conta' + Chr(10);

  If dbCNPJ.Text = '' then
    Erro := Erro + 'CNPF / CNPJ' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroContaCaixa.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroContaCaixa.FormShow(Sender: TObject);
begin           
  if fMain.A070201.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A070202.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroContaCaixa.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroContaCaixa.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroContaCaixa.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmContaCaixa.qContaCaixa, Self );
end;

procedure TfCadastroContaCaixa.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbDescricao.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroContaCaixa.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroContaCaixa.DBEdit4Exit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

end.







