unit uCadastroTipoDocumento;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ComCtrls, ImgList, JvExMask, JvToolEdit,
  JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfCadastroTipoDocumento = class(TForm)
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
    Label2: TLabel;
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
    dbcTipo: TComboBox;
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
    procedure dbcTipoEnter(Sender: TObject);
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroTipoDocumento: TfCadastroTipoDocumento;

implementation

uses uDM, uMain, uFuncCustom, uVisaoTipoDocumento, udmTipoDocumento;

{$R *.dfm}

procedure TfCadastroTipoDocumento.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmTipoDocumento.qTipoDocumento.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmTipoDocumento.qTipoDocumento.Append;
        dbcTipo.ItemIndex := 0;
        dmTipoDocumento.qTipoDocumentoCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmTipoDocumento do
        begin
          qTipoDocumento.Cancel;
          qTipoDocumento.Append;
          dbcTipo.ItemIndex := 0;
          dmTipoDocumento.qTipoDocumentoCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmTipoDocumento.qTipoDocumento.Append;
        dbcTipo.ItemIndex := 0;
        dmTipoDocumento.qTipoDocumentoCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;
end;

procedure TfCadastroTipoDocumento.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmTipoDocumento.qTipoDocumento.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      if dbcTipo.ItemIndex = 1 then
        dmTipoDocumento.qTipoDocumentoTIPO.Value := 'P'
      else
        dmTipoDocumento.qTipoDocumentoTIPO.Value := 'R';

      dmTipoDocumento.qTipoDocumento.Post;

      campo:= inttostr( dmTipoDocumento.qTipoDocumentoIDCRMTIPODOCUMENTO.Value );

      if FormAtivo( FVIsaoTipoDocumento ) then
         FVIsaoTipoDocumento.sbAtualizarClick( sender );

      dmTipoDocumento.qTipoDocumento.Locate('IDCRMTIPODOCUMENTO', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmTipoDocumento.qTipoDocumento, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroTipoDocumento.btCancelarClick(Sender: TObject);
begin
  if dmTipoDocumento.qTipoDocumento.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmTipoDocumento.qTipoDocumento, Self );
        dmTipoDocumento.qTipoDocumento.Cancel;
    end;
  end;
end;

procedure TfCadastroTipoDocumento.btSairClick(Sender: TObject);
begin
  if dmTipoDocumento.qTipoDocumento.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080802.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroTipoDocumento.Close;
      end
      else
      begin
        dmTipoDocumento.qTipoDocumento.Cancel;
        fCadastroTipoDocumento.Close;
      end;
    end;
  end
  else
    fCadastroTipoDocumento.Close;
end;

procedure TfCadastroTipoDocumento.RxSpeedButton2Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmTipoDocumento.qTipoDocumento.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080802.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmTipoDocumento.qTipoDocumento.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTipoDocumento.qTipoDocumento, fCadastroTipoDocumento );
          dmTipoDocumento.qTipoDocumento.Cancel;
          dmTipoDocumento.qTipoDocumento.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmTipoDocumento.qTipoDocumento, fCadastroTipoDocumento );
        dmTipoDocumento.qTipoDocumento.Cancel;
        dmTipoDocumento.qTipoDocumento.First;
      end;
    end
    else
    begin
     dmTipoDocumento.qTipoDocumento.First;
    end;
  end;
end;

procedure TfCadastroTipoDocumento.RxSpeedButton3Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmTipoDocumento.qTipoDocumento.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080802.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmTipoDocumento.qTipoDocumento.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTipoDocumento.qTipoDocumento, fCadastroTipoDocumento );
          dmTipoDocumento.qTipoDocumento.Cancel;
          dmTipoDocumento.qTipoDocumento.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmTipoDocumento.qTipoDocumento, fCadastroTipoDocumento );
        dmTipoDocumento.qTipoDocumento.Cancel;
        dmTipoDocumento.qTipoDocumento.Prior;
      end;
    end
    else
    begin
     dmTipoDocumento.qTipoDocumento.Prior;
    end;
  end;
end;

procedure TfCadastroTipoDocumento.RxSpeedButton4Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmTipoDocumento.qTipoDocumento.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080802.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmTipoDocumento.qTipoDocumento.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTipoDocumento.qTipoDocumento, fCadastroTipoDocumento );
          dmTipoDocumento.qTipoDocumento.Cancel;
          dmTipoDocumento.qTipoDocumento.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmTipoDocumento.qTipoDocumento, fCadastroTipoDocumento );
        dmTipoDocumento.qTipoDocumento.Cancel;
        dmTipoDocumento.qTipoDocumento.Next;
      end;
    end
    else
    begin
     dmTipoDocumento.qTipoDocumento.Next;
    end;
  end;
end;

procedure TfCadastroTipoDocumento.RxSpeedButton5Click(Sender: TObject);
begin
  dbDescricao.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmTipoDocumento.qTipoDocumento.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080802.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmTipoDocumento.qTipoDocumento.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmTipoDocumento.qTipoDocumento, fCadastroTipoDocumento );
          dmTipoDocumento.qTipoDocumento.Cancel;
          dmTipoDocumento.qTipoDocumento.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmTipoDocumento.qTipoDocumento, fCadastroTipoDocumento );
        dmTipoDocumento.qTipoDocumento.Cancel;
        dmTipoDocumento.qTipoDocumento.Last;
      end;
    end
    else
    begin
     dmTipoDocumento.qTipoDocumento.Last;
    end;
  end;
end;

procedure TfCadastroTipoDocumento.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmTipoDocumento.qTipoDocumento.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080802.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmTipoDocumento.qTipoDocumento.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroTipoDocumento );
    fCadastroTipoDocumento := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroTipoDocumento.VerificaCampos(Sender: TObject);
begin
  If dbDescricao.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If dbcTipo.ItemIndex = 0 then
    Erro := Erro + 'Tipo' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroTipoDocumento.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroTipoDocumento.FormShow(Sender: TObject);
begin
  with dmTipoDocumento do
  begin
    if qTipoDocumentoTIPO.Value = 'P' then
      dbcTipo.ItemIndex := 1
    else if qTipoDocumentoTIPO.Value = 'R' then
      dbcTipo.ItemIndex := 2
    else
      dbcTipo.ItemIndex := 0;
  end;

  if fMain.A080801.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A080802.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroTipoDocumento.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroTipoDocumento.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroTipoDocumento.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmTipoDocumento.qTipoDocumento, Self );
end;

procedure TfCadastroTipoDocumento.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbDescricao.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroTipoDocumento.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroTipoDocumento.DBEdit4Exit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroTipoDocumento.dbcTipoEnter(Sender: TObject);
begin
  if dmTipoDocumento.qTipoDocumento.State = dsBrowse then
    dmTipoDocumento.qTipoDocumento.Edit;
end;

end.







