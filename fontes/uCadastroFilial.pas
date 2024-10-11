unit uCadastroFilial;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ImgList, ComCtrls;

type
  TfCadastroFilial = class(TForm)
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
    Label1: TLabel;
    dbCodigo: TDBEdit;
    dbNome: TDBEdit;
    dbRepasseImposto: TDBEdit;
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
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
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
  fCadastroFilial: TfCadastroFilial;

implementation

uses uDM, uMain, uFuncCustom, uVisaoFilial, udmFilial, udmColaborador,
  uCadastroColaborador;

{$R *.dfm}

procedure TfCadastroFilial.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFilial.qFilial.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmFilial.qFilial.Append;
        dmFilial.qFilialCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmFilial do
        begin
          qFilial.Cancel;
          qFilial.Append;
          dmFilial.qFilialCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmFilial.qFilial.Append;
        dmFilial.qFilialCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;
end;

procedure TfCadastroFilial.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmFilial.qFilial.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmFilial.qFilial.Post;

      campo:= inttostr( dmFilial.qFilialIDCRMFILIAL.Value );

      if FormAtivo( FVIsaoFilial ) then
         FVIsaoFilial.sbAtualizarClick( sender );

      dmFilial.qFilial.Locate('IDCRMFILIAL', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmFilial.qFilial, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroFilial.btCancelarClick(Sender: TObject);
begin
  if dmFilial.qFilial.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmFilial.qFilial, Self );
        dmFilial.qFilial.Cancel;
    end;
  end;
end;

procedure TfCadastroFilial.btSairClick(Sender: TObject);
begin
  if dmFilial.qFilial.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080302.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroFilial.Close;
      end
      else
      begin
        dmFilial.qFilial.Cancel;
        fCadastroFilial.Close;
      end;
    end;
  end
  else
    fCadastroFilial.Close;
end;

procedure TfCadastroFilial.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFilial.qFilial.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFilial.qFilial.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFilial.qFilial, fCadastroFilial );
          dmFilial.qFilial.Cancel;
          dmFilial.qFilial.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFilial.qFilial, fCadastroFilial );
        dmFilial.qFilial.Cancel;
        dmFilial.qFilial.First;
      end;
    end
    else
    begin
     dmFilial.qFilial.First;
    end;
  end;
end;

procedure TfCadastroFilial.RxSpeedButton3Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFilial.qFilial.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFilial.qFilial.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFilial.qFilial, fCadastroFilial );
          dmFilial.qFilial.Cancel;
          dmFilial.qFilial.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFilial.qFilial, fCadastroFilial );
        dmFilial.qFilial.Cancel;
        dmFilial.qFilial.Prior;
      end;
    end
    else
    begin
     dmFilial.qFilial.Prior;
    end;
  end;
end;

procedure TfCadastroFilial.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFilial.qFilial.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFilial.qFilial.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFilial.qFilial, fCadastroFilial );
          dmFilial.qFilial.Cancel;
          dmFilial.qFilial.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFilial.qFilial, fCadastroFilial );
        dmFilial.qFilial.Cancel;
        dmFilial.qFilial.Next;
      end;
    end
    else
    begin
     dmFilial.qFilial.Next;
    end;
  end;
end;

procedure TfCadastroFilial.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFilial.qFilial.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A080302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFilial.qFilial.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFilial.qFilial, fCadastroFilial );
          dmFilial.qFilial.Cancel;
          dmFilial.qFilial.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFilial.qFilial, fCadastroFilial );
        dmFilial.qFilial.Cancel;
        dmFilial.qFilial.Last;
      end;
    end
    else
    begin
     dmFilial.qFilial.Last;
    end;
  end;
end;

procedure TfCadastroFilial.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmFilial.qFilial.State in [dsEdit, dsInsert] then
  begin
    if fMain.A080302.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmFilial.qFilial.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroFilial );
    fCadastroFilial := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroFilial.VerificaCampos(Sender: TObject);
begin
  If dbNome.Text = '' then
    Erro := Erro + 'Nome' + Chr(10);

  If dbRepasseImposto.Text = '' then
    Erro := Erro + '% Repasse Imposto' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroFilial.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroFilial.FormShow(Sender: TObject);
begin           
  if fMain.A080301.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A080302.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroFilial.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroFilial.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroFilial.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmFilial.qFilial, Self );
end;

procedure TfCadastroFilial.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbNome.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

end.







