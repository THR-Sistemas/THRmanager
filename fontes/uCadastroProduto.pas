unit uCadastroProduto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ImgList, ComCtrls;

type
  TfCadastroProduto = class(TForm)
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
    GroupBox1: TGroupBox;
    RxLabel1: TLabel;
    RxLabel3: TLabel;
    dbCodigo: TDBEdit;
    dbNome: TDBEdit;
    TabSheet2: TTabSheet;
    gbCadastro: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    ImageList1: TImageList;
    dbcComissionado: TDBCheckBox;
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
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroProduto: TfCadastroProduto;

implementation

uses uDM, uMain, uFuncCustom, uVisaoProduto, udmProduto, udmColaborador,
  uCadastroColaborador;

{$R *.dfm}

procedure TfCadastroProduto.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmProduto.qProduto.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmProduto.qProduto.Append;
        dmProduto.qProdutoCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmProduto do
        begin
          qProduto.Cancel;
          qProduto.Append;
          dmProduto.qProdutoCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmProduto.qProduto.Append;
        dmProduto.qProdutoCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;
end;

procedure TfCadastroProduto.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmProduto.qProduto.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmProduto.qProduto.Post;

      campo:= inttostr( dmProduto.qProdutoIDCRMPRODUTO.Value );

      if FormAtivo( FVIsaoProduto ) then
         FVIsaoProduto.sbAtualizarClick( sender );

      dmProduto.qProduto.Locate('IDCRMPRODUTO', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmProduto.qProduto, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroProduto.btCancelarClick(Sender: TObject);
begin
  if dmProduto.qProduto.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmProduto.qProduto, Self );
        dmProduto.qProduto.Cancel;
    end;
  end;
end;

procedure TfCadastroProduto.btSairClick(Sender: TObject);
begin
  if dmProduto.qProduto.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080502.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroProduto.Close;
      end
      else
      begin
        dmProduto.qProduto.Cancel;
        fCadastroProduto.Close;
      end;
    end;
  end
  else
    fCadastroProduto.Close;
end;

procedure TfCadastroProduto.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmProduto.qProduto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080502.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmProduto.qProduto.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmProduto.qProduto, fCadastroProduto );
          dmProduto.qProduto.Cancel;
          dmProduto.qProduto.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmProduto.qProduto, fCadastroProduto );
        dmProduto.qProduto.Cancel;
        dmProduto.qProduto.First;
      end;
    end
    else
    begin
     dmProduto.qProduto.First;
    end;
  end;
end;

procedure TfCadastroProduto.RxSpeedButton3Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmProduto.qProduto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080502.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmProduto.qProduto.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmProduto.qProduto, fCadastroProduto );
          dmProduto.qProduto.Cancel;
          dmProduto.qProduto.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmProduto.qProduto, fCadastroProduto );
        dmProduto.qProduto.Cancel;
        dmProduto.qProduto.Prior;
      end;
    end
    else
    begin
     dmProduto.qProduto.Prior;
    end;
  end;
end;

procedure TfCadastroProduto.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmProduto.qProduto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080502.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmProduto.qProduto.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmProduto.qProduto, fCadastroProduto );
          dmProduto.qProduto.Cancel;
          dmProduto.qProduto.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmProduto.qProduto, fCadastroProduto );
        dmProduto.qProduto.Cancel;
        dmProduto.qProduto.Next;
      end;
    end
    else
    begin
     dmProduto.qProduto.Next;
    end;
  end;
end;

procedure TfCadastroProduto.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmProduto.qProduto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080502.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmProduto.qProduto.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmProduto.qProduto, fCadastroProduto );
          dmProduto.qProduto.Cancel;
          dmProduto.qProduto.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmProduto.qProduto, fCadastroProduto );
        dmProduto.qProduto.Cancel;
        dmProduto.qProduto.Last;
      end;
    end
    else
    begin
     dmProduto.qProduto.Last;
    end;
  end;
end;

procedure TfCadastroProduto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmProduto.qProduto.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080502.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmProduto.qProduto.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroProduto );
    fCadastroProduto := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroProduto.VerificaCampos(Sender: TObject);
begin
  If dbNome.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroProduto.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroProduto.FormShow(Sender: TObject);
begin           
  if fMain.A080501.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A080502.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroProduto.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroProduto.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroProduto.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmProduto.qProduto, Self );
end;

procedure TfCadastroProduto.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbNome.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

end.







