unit uCadastroProposta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ComCtrls, ImgList, JvExMask, JvToolEdit,
  JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfCadastroProposta = class(TForm)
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
    dbAC: TDBEdit;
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
    Label3: TLabel;
    dbFilial: TDBEdit;
    lcbFilial: TJvDBLookupCombo;
    Label4: TLabel;
    dtData: TJvDBDateEdit;
    Label5: TLabel;
    dbCliente: TDBEdit;
    lcbCliente: TJvDBLookupCombo;
    Label6: TLabel;
    dbStatus: TDBEdit;
    Label7: TLabel;
    dbProjeto: TDBEdit;
    lcProjeto: TJvDBLookupCombo;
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
  fCadastroProposta: TfCadastroProposta;

implementation

uses uDM, uMain, uFuncCustom, uVisaoProposta, udmProposta;

{$R *.dfm}

procedure TfCadastroProposta.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmProposta.qProposta.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmProposta.qProposta.Append;
        dmProposta.qPropostaCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmProposta do
        begin
          qProposta.Cancel;
          qProposta.Append;
          dmProposta.qPropostaCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmProposta.qProposta.Append;
        dmProposta.qPropostaCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;
end;

procedure TfCadastroProposta.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmProposta.qProposta.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmProposta.qProposta.Post;

      campo:= inttostr( dmProposta.qPropostaIDCRMPROPOSTA.Value );

      if FormAtivo( FVIsaoProposta ) then
         FVIsaoProposta.sbAtualizarClick( sender );

      dmProposta.qProposta.Locate('IDCRMPROPOSTA', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmProposta.qProposta, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroProposta.btCancelarClick(Sender: TObject);
begin
  if dmProposta.qProposta.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmProposta.qProposta, Self );
        dmProposta.qProposta.Cancel;
    end;
  end;
end;

procedure TfCadastroProposta.btSairClick(Sender: TObject);
begin
  if dmProposta.qProposta.State in [dsEdit, dsInsert] then
  begin
    if fMain.A090302.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroProposta.Close;
      end
      else
      begin
        dmProposta.qProposta.Cancel;
        fCadastroProposta.Close;
      end;
    end;
  end
  else
    fCadastroProposta.Close;
end;

procedure TfCadastroProposta.RxSpeedButton2Click(Sender: TObject);
begin
  dbAC.SetFocus;

  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmProposta.qProposta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmProposta.qProposta.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmProposta.qProposta, fCadastroProposta );
          dmProposta.qProposta.Cancel;
          dmProposta.qProposta.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmProposta.qProposta, fCadastroProposta );
        dmProposta.qProposta.Cancel;
        dmProposta.qProposta.First;
      end;
    end
    else
    begin
     dmProposta.qProposta.First;
    end;
  end;
end;

procedure TfCadastroProposta.RxSpeedButton3Click(Sender: TObject);
begin
  dbAC.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmProposta.qProposta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmProposta.qProposta.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmProposta.qProposta, fCadastroProposta );
          dmProposta.qProposta.Cancel;
          dmProposta.qProposta.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmProposta.qProposta, fCadastroProposta );
        dmProposta.qProposta.Cancel;
        dmProposta.qProposta.Prior;
      end;
    end
    else
    begin
     dmProposta.qProposta.Prior;
    end;
  end;
end;

procedure TfCadastroProposta.RxSpeedButton4Click(Sender: TObject);
begin
  dbAC.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmProposta.qProposta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmProposta.qProposta.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmProposta.qProposta, fCadastroProposta );
          dmProposta.qProposta.Cancel;
          dmProposta.qProposta.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmProposta.qProposta, fCadastroProposta );
        dmProposta.qProposta.Cancel;
        dmProposta.qProposta.Next;
      end;
    end
    else
    begin
     dmProposta.qProposta.Next;
    end;
  end;
end;

procedure TfCadastroProposta.RxSpeedButton5Click(Sender: TObject);
begin
  dbAC.SetFocus;
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmProposta.qProposta.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmProposta.qProposta.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmProposta.qProposta, fCadastroProposta );
          dmProposta.qProposta.Cancel;
          dmProposta.qProposta.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmProposta.qProposta, fCadastroProposta );
        dmProposta.qProposta.Cancel;
        dmProposta.qProposta.Last;
      end;
    end
    else
    begin
     dmProposta.qProposta.Last;
    end;
  end;
end;

procedure TfCadastroProposta.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmProposta.qProposta.State in [dsEdit, dsInsert] then
  begin
    if fMain.A090302.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmProposta.qProposta.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroProposta );
    fCadastroProposta := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroProposta.VerificaCampos(Sender: TObject);
begin
  If dbAC.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroProposta.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroProposta.FormShow(Sender: TObject);
begin
  if fMain.A090301.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A090302.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroProposta.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroProposta.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroProposta.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmProposta.qProposta, Self );
end;

procedure TfCadastroProposta.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dtData.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroProposta.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroProposta.DBEdit4Exit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

end.







