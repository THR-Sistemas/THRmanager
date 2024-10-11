unit uCadastroUsuario;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, LbCipher, LbClass, ComCtrls, GridsEh, DBGridEh, JvMemoryDataset,
  JvDBCheckBox, JvExStdCtrls, JvDBCombobox, AdvGlowButton, AdvToolBar,
  Menus, JvCombobox, JvExControls, JvDBLookup;

type
  TfCadastroUsuario = class(TForm)
    Pass: TLbBlowfish;
    PageControl1: TPageControl;
    tsIdentificacao: TTabSheet;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    dbCodigo: TDBEdit;
    dbDescricao: TDBEdit;
    meSenha1: TMaskEdit;
    meSenha2: TMaskEdit;
    dbSenha: TDBEdit;
    dbEmail: TDBEdit;
    Panel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btNovo: TAdvGlowButton;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    GroupBox1: TGroupBox;
    Label6: TLabel;
    JvDBComboBox1: TJvDBComboBox;
    Label7: TLabel;
    JvDBComboBox2: TJvDBComboBox;
    dbcAlteraRat: TDBCheckBox;
    dbcEmiteFatura: TDBCheckBox;
    dbcPermiteFaturamento: TDBCheckBox;
    DBCheckBox1: TDBCheckBox;
    GroupBox2: TGroupBox;
    Label8: TLabel;
    dbCodFilial: TDBEdit;
    lcbDescricaoFilial: TJvDBLookupCombo;
    procedure btNovoClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btokClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btSairClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroUsuario: TfCadastroUsuario;

implementation

uses  uDM, uMain, uFuncCustom;

{$R *.dfm}

procedure TfCadastroUsuario.btNovoClick(Sender: TObject);
var campo : string;
begin
  if DM.qUsuario.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
      campo := dbCodigo.Field.Value;
      btSalvarClick( sender );
      DM.qUsuario.Append;
      PageControl1.ActivePage := tsIdentificacao;
      dbCodigo.SetFocus();
    end
    else
    begin
      DM.qUsuario.Cancel;
      DM.qUsuario.Append;
      PageControl1.ActivePage := tsIdentificacao;
      dbCodigo.SetFocus();
    end;
  end
  else
  begin
      DM.qUsuario.Append;
      PageControl1.ActivePage := tsIdentificacao;
      dbCodigo.SetFocus();
  end;
end;

procedure TfCadastroUsuario.btSalvarClick(Sender: TObject);
var campo : string;
begin
  if not ( dm.qUsuario.State in [dsEdit, dsInsert] ) then
  begin
    dm.qUsuario.Edit;
  end;

  PageControl1.ActivePage := tsIdentificacao;
  
  if ( meSenha1.Text <> meSenha2.Text ) then
  begin
    ShowMessage('Aviso: Senhas Incorretas, Favor Redigitá-las');
  end
  else
  begin
    if ( meSenha1.Text <> '' ) then
    begin

      Pass.GenerateKey('Usuario da Customizacao');
      dbSenha.Field.Value := Pass.EncryptString(meSenha1.Text);
      try
        campo := dbCodigo.Field.Value;
        fMain.MudaFonteTiraGrifado( DM.qUsuario, Self );
        DM.qUsuario.Post;
        DM.qUsuario.Close;
        DM.qUsuario.Open;
        DM.qUsuario.Locate('CODUSUARIO', campo, [loCaseInsensitive, loPartialKey]);
      except
      end;
    end
    else
    begin
      try
        campo := dbCodigo.Field.Value;
        fMain.MudaFonteTiraGrifado( DM.qUsuario, Self );
        DM.qUsuario.Post;
        DM.qUsuario.Close;
        DM.qUsuario.Open;
        DM.qUsuario.Locate('CODUSUARIO', campo, [loCaseInsensitive, loPartialKey]);
      except
      end;
    end;
  end;
end;

procedure TfCadastroUsuario.btCancelarClick(Sender: TObject);
begin
  if DM.qUsuario.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
        fMain.MudaFonteTiraGrifado( DM.qUsuario, Self );
        DM.qUsuario.Cancel;
    end;
  end;
end;

procedure TfCadastroUsuario.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
   fMain.DeletaMenu( fCadastroUsuario );
    fCadastroUsuario := nil;
    Action := caFree;
end;

procedure TfCadastroUsuario.btokClick(Sender: TObject);
begin
  btSairClick( sender );
end;

procedure TfCadastroUsuario.FormShow(Sender: TObject);
begin
  if fMain.A020301.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A020302.Enabled = false then
     btSalvar.Enabled := false;

  PageControl1.ActivePage := tsIdentificacao;
end;

procedure TfCadastroUsuario.FormKeyPress(Sender: TObject; var Key: Char);
begin
   fmain.flag_comp := false;
   fmain.flag_comp_enter := false;

   AchaComponente( Self );

  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

  if (key = #27) and not ( fmain.flag_comp ) then
     btSairClick( sender );
end;

procedure TfCadastroUsuario.btSairClick(Sender: TObject);
begin
  Self.close;
end;

procedure TfCadastroUsuario.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     Application.HelpJump(HelpUsuario);
end;

procedure TfCadastroUsuario.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qFilial.Close;
    qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFilial.Open;
  end;
end;

end.
