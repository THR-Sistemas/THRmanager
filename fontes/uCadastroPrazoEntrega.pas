unit uCadastroPrazoEntrega;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ComCtrls, ImgList, JvExMask, JvToolEdit,
  JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfCadastroPrazoEntrega = class(TForm)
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
  fCadastroPrazoEntrega: TfCadastroPrazoEntrega;

implementation

uses uDM, uMain, uFuncCustom, uVisaoPrazoEntrega, udmPrazoEntrega;

{$R *.dfm}

procedure TfCadastroPrazoEntrega.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmPrazoEntrega.qPrazoEntrega.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmPrazoEntrega.qPrazoEntrega.Append;
        dmPrazoEntrega.qPrazoEntregaCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmPrazoEntrega do
        begin
          qPrazoEntrega.Cancel;
          qPrazoEntrega.Append;
          dmPrazoEntrega.qPrazoEntregaCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmPrazoEntrega.qPrazoEntrega.Append;
        dmPrazoEntrega.qPrazoEntregaCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;
end;

procedure TfCadastroPrazoEntrega.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmPrazoEntrega.qPrazoEntrega.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmPrazoEntrega.qPrazoEntrega.Post;

      campo:= inttostr( dmPrazoEntrega.qPrazoEntregaIDCRMPRAZOENTREGA.Value );

      if FormAtivo( FVIsaoPrazoEntrega ) then
         FVIsaoPrazoEntrega.sbAtualizarClick( sender );

      dmPrazoEntrega.qPrazoEntrega.Locate('IDCRMPRAZOENTREGA', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmPrazoEntrega.qPrazoEntrega, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroPrazoEntrega.btCancelarClick(Sender: TObject);
begin
  if dmPrazoEntrega.qPrazoEntrega.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmPrazoEntrega.qPrazoEntrega, Self );
        dmPrazoEntrega.qPrazoEntrega.Cancel;
    end;
  end;
end;

procedure TfCadastroPrazoEntrega.btSairClick(Sender: TObject);
begin
  if dmPrazoEntrega.qPrazoEntrega.State in [dsEdit, dsInsert] then
  begin
    if fMain.A081002.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroPrazoEntrega.Close;
      end
      else
      begin
        dmPrazoEntrega.qPrazoEntrega.Cancel;
        fCadastroPrazoEntrega.Close;
      end;
    end;
  end
  else
    fCadastroPrazoEntrega.Close;
end;

procedure TfCadastroPrazoEntrega.RxSpeedButton2Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmPrazoEntrega.qPrazoEntrega.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081002.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmPrazoEntrega.qPrazoEntrega.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmPrazoEntrega.qPrazoEntrega, fCadastroPrazoEntrega );
          dmPrazoEntrega.qPrazoEntrega.Cancel;
          dmPrazoEntrega.qPrazoEntrega.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmPrazoEntrega.qPrazoEntrega, fCadastroPrazoEntrega );
        dmPrazoEntrega.qPrazoEntrega.Cancel;
        dmPrazoEntrega.qPrazoEntrega.First;
      end;
    end
    else
    begin
     dmPrazoEntrega.qPrazoEntrega.First;
    end;
  end;
end;

procedure TfCadastroPrazoEntrega.RxSpeedButton3Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmPrazoEntrega.qPrazoEntrega.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081002.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmPrazoEntrega.qPrazoEntrega.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmPrazoEntrega.qPrazoEntrega, fCadastroPrazoEntrega );
          dmPrazoEntrega.qPrazoEntrega.Cancel;
          dmPrazoEntrega.qPrazoEntrega.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmPrazoEntrega.qPrazoEntrega, fCadastroPrazoEntrega );
        dmPrazoEntrega.qPrazoEntrega.Cancel;
        dmPrazoEntrega.qPrazoEntrega.Prior;
      end;
    end
    else
    begin
     dmPrazoEntrega.qPrazoEntrega.Prior;
    end;
  end;
end;

procedure TfCadastroPrazoEntrega.RxSpeedButton4Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmPrazoEntrega.qPrazoEntrega.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081002.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmPrazoEntrega.qPrazoEntrega.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmPrazoEntrega.qPrazoEntrega, fCadastroPrazoEntrega );
          dmPrazoEntrega.qPrazoEntrega.Cancel;
          dmPrazoEntrega.qPrazoEntrega.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmPrazoEntrega.qPrazoEntrega, fCadastroPrazoEntrega );
        dmPrazoEntrega.qPrazoEntrega.Cancel;
        dmPrazoEntrega.qPrazoEntrega.Next;
      end;
    end
    else
    begin
     dmPrazoEntrega.qPrazoEntrega.Next;
    end;
  end;
end;

procedure TfCadastroPrazoEntrega.RxSpeedButton5Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmPrazoEntrega.qPrazoEntrega.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081002.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmPrazoEntrega.qPrazoEntrega.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmPrazoEntrega.qPrazoEntrega, fCadastroPrazoEntrega );
          dmPrazoEntrega.qPrazoEntrega.Cancel;
          dmPrazoEntrega.qPrazoEntrega.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmPrazoEntrega.qPrazoEntrega, fCadastroPrazoEntrega );
        dmPrazoEntrega.qPrazoEntrega.Cancel;
        dmPrazoEntrega.qPrazoEntrega.Last;
      end;
    end
    else
    begin
     dmPrazoEntrega.qPrazoEntrega.Last;
    end;
  end;
end;

procedure TfCadastroPrazoEntrega.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmPrazoEntrega.qPrazoEntrega.State in [dsEdit, dsInsert] then
  begin
    if fMain.A081002.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmPrazoEntrega.qPrazoEntrega.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroPrazoEntrega );
    fCadastroPrazoEntrega := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroPrazoEntrega.VerificaCampos(Sender: TObject);
begin
  If dbDescricao.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroPrazoEntrega.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroPrazoEntrega.FormShow(Sender: TObject);
begin
  if fMain.A081001.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A081002.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroPrazoEntrega.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroPrazoEntrega.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroPrazoEntrega.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmPrazoEntrega.qPrazoEntrega, Self );
end;

procedure TfCadastroPrazoEntrega.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbDescricao.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroPrazoEntrega.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroPrazoEntrega.DBEdit4Exit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

end.







