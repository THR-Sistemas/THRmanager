unit uCadastroCondicaoPagto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ComCtrls, ImgList, JvExMask, JvToolEdit,
  JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfCadastroCondicaoPagto = class(TForm)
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
  fCadastroCondicaoPagto: TfCadastroCondicaoPagto;

implementation

uses uDM, uMain, uFuncCustom, uVisaoCondicaoPagto, udmCondicaoPagto;

{$R *.dfm}

procedure TfCadastroCondicaoPagto.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCondicaoPagto.qCondicaoPagto.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmCondicaoPagto.qCondicaoPagto.Append;
        dmCondicaoPagto.qCondicaoPagtoCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmCondicaoPagto do
        begin
          qCondicaoPagto.Cancel;
          qCondicaoPagto.Append;
          dmCondicaoPagto.qCondicaoPagtoCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmCondicaoPagto.qCondicaoPagto.Append;
        dmCondicaoPagto.qCondicaoPagtoCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;
end;

procedure TfCadastroCondicaoPagto.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmCondicaoPagto.qCondicaoPagto.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmCondicaoPagto.qCondicaoPagto.Post;

      campo:= inttostr( dmCondicaoPagto.qCondicaoPagtoIDCRMCONDICAOPAGTO.Value );

      if FormAtivo( FVIsaoCondicaoPagto ) then
         FVIsaoCondicaoPagto.sbAtualizarClick( sender );

      dmCondicaoPagto.qCondicaoPagto.Locate('IDCRMCONDICAOPAGTO', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmCondicaoPagto.qCondicaoPagto, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroCondicaoPagto.btCancelarClick(Sender: TObject);
begin
  if dmCondicaoPagto.qCondicaoPagto.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmCondicaoPagto.qCondicaoPagto, Self );
        dmCondicaoPagto.qCondicaoPagto.Cancel;
    end;
  end;
end;

procedure TfCadastroCondicaoPagto.btSairClick(Sender: TObject);
begin
  if dmCondicaoPagto.qCondicaoPagto.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080902.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroCondicaoPagto.Close;
      end
      else
      begin
        dmCondicaoPagto.qCondicaoPagto.Cancel;
        fCadastroCondicaoPagto.Close;
      end;
    end;
  end
  else
    fCadastroCondicaoPagto.Close;
end;

procedure TfCadastroCondicaoPagto.RxSpeedButton2Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCondicaoPagto.qCondicaoPagto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080902.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCondicaoPagto.qCondicaoPagto.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCondicaoPagto.qCondicaoPagto, fCadastroCondicaoPagto );
          dmCondicaoPagto.qCondicaoPagto.Cancel;
          dmCondicaoPagto.qCondicaoPagto.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCondicaoPagto.qCondicaoPagto, fCadastroCondicaoPagto );
        dmCondicaoPagto.qCondicaoPagto.Cancel;
        dmCondicaoPagto.qCondicaoPagto.First;
      end;
    end
    else
    begin
     dmCondicaoPagto.qCondicaoPagto.First;
    end;
  end;
end;

procedure TfCadastroCondicaoPagto.RxSpeedButton3Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCondicaoPagto.qCondicaoPagto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080902.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCondicaoPagto.qCondicaoPagto.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCondicaoPagto.qCondicaoPagto, fCadastroCondicaoPagto );
          dmCondicaoPagto.qCondicaoPagto.Cancel;
          dmCondicaoPagto.qCondicaoPagto.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCondicaoPagto.qCondicaoPagto, fCadastroCondicaoPagto );
        dmCondicaoPagto.qCondicaoPagto.Cancel;
        dmCondicaoPagto.qCondicaoPagto.Prior;
      end;
    end
    else
    begin
     dmCondicaoPagto.qCondicaoPagto.Prior;
    end;
  end;
end;

procedure TfCadastroCondicaoPagto.RxSpeedButton4Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCondicaoPagto.qCondicaoPagto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080902.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCondicaoPagto.qCondicaoPagto.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCondicaoPagto.qCondicaoPagto, fCadastroCondicaoPagto );
          dmCondicaoPagto.qCondicaoPagto.Cancel;
          dmCondicaoPagto.qCondicaoPagto.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCondicaoPagto.qCondicaoPagto, fCadastroCondicaoPagto );
        dmCondicaoPagto.qCondicaoPagto.Cancel;
        dmCondicaoPagto.qCondicaoPagto.Next;
      end;
    end
    else
    begin
     dmCondicaoPagto.qCondicaoPagto.Next;
    end;
  end;
end;

procedure TfCadastroCondicaoPagto.RxSpeedButton5Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCondicaoPagto.qCondicaoPagto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080902.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCondicaoPagto.qCondicaoPagto.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCondicaoPagto.qCondicaoPagto, fCadastroCondicaoPagto );
          dmCondicaoPagto.qCondicaoPagto.Cancel;
          dmCondicaoPagto.qCondicaoPagto.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCondicaoPagto.qCondicaoPagto, fCadastroCondicaoPagto );
        dmCondicaoPagto.qCondicaoPagto.Cancel;
        dmCondicaoPagto.qCondicaoPagto.Last;
      end;
    end
    else
    begin
     dmCondicaoPagto.qCondicaoPagto.Last;
    end;
  end;
end;

procedure TfCadastroCondicaoPagto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmCondicaoPagto.qCondicaoPagto.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080902.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmCondicaoPagto.qCondicaoPagto.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroCondicaoPagto );
    fCadastroCondicaoPagto := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroCondicaoPagto.VerificaCampos(Sender: TObject);
begin
  If dbDescricao.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroCondicaoPagto.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroCondicaoPagto.FormShow(Sender: TObject);
begin
  if fMain.A080901.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A080902.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroCondicaoPagto.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroCondicaoPagto.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroCondicaoPagto.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmCondicaoPagto.qCondicaoPagto, Self );
end;

procedure TfCadastroCondicaoPagto.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbDescricao.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroCondicaoPagto.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroCondicaoPagto.DBEdit4Exit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

end.







