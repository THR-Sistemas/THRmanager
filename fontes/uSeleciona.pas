unit uSeleciona;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, ImgList, Menus, ShellApi, ExtCtrls, DB,
  DBTables, Grids, DBGridEh, StdCtrls, DBGrids, ActnList, LbCipher, LbClass, Mask,
  JvExControls, JvComponent, JvSpeedButton, jpeg, dxGDIPlusClasses;

type
  TfSeleciona = class(TForm)
    Pop: TPopupMenu;
    Panel1: TPanel;
    meUsuario: TEdit;
    lbAliasSel: TLabel;
    Pass: TLbBlowfish;
    Session: TSession;
    Image1: TImage;
    mSettings: TMemo;
    qVersoes: TQuery;
    qVersoesVERSAO: TStringField;
    RxSpeedButton1: TJvSpeedButton;
    sbCancelar: TJvSpeedButton;
    JvSpeedButton1: TJvSpeedButton;
    mePass: TEdit;
    Image2: TImage;
    Image3: TImage;
    imageOK: TImage;
    procedure FormShow(Sender: TObject);
    procedure EscolheAlias;
    procedure menuClick(Sender: TObject);
    procedure RxSpeedButton1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sbCancelarClick(Sender: TObject);
    procedure mePassKeyPress(Sender: TObject; var Key: Char);
    procedure meUsuarioKeyPress(Sender: TObject; var Key: Char);
    procedure VerificaVersao;
    procedure JvSpeedButton1Click(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure mePassKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Image4Click(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure imageOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fSeleciona: TfSeleciona;
  flag_versao : boolean;

implementation

uses uDM , uMain, uSelecaoEmpresa, uFuncCustom;

{$R *.dfm}

procedure TfSeleciona.FormShow(Sender: TObject);
begin
  try
     mSettings.Lines.LoadFromFile( ExtractFilePath(Application.ExeName) + 'CRMCONFIG.TXT');
  except
  end;
  if mSettings.Lines.Count > 0 then
  begin
    meUsuario.Text      := mSettings.Lines.Strings[0];
    lbAliasSel.Caption := mSettings.Lines.Strings[1];
    mePass.SetFocus;
  end
  else
    meUsuario.SetFocus;

  EscolheAlias;
  //eUsuario.SetFocus;
  mePass.SetFocus;
  //eUsuario.Text := 'MESTRE';
  //mePass.Text   := 'gestao';
end;

procedure TfSeleciona.EscolheAlias;
var StrList : TStringList;
    Menu    : TMenuItem;
    I,j : Integer;

begin
  StrList := TStringList.Create;
  try
    Session.GetAliasNames(StrList);
    { fill a list box with alias names for the user to select from }
    StrList.Sort;
    j := 0;
    for I := 0 to StrList.Count - 1 do
    begin
      If LowerCase(copy (StrList[I],1,9)) = 'corporerm' then
      begin
        Menu := TMenuItem.Create(Self);
        pop.Items.Insert(j,Menu);
//         cbAlias.items.add(StrList[I]);

        Menu.OnClick    := MenuClick;
        Menu.Caption    := StrList[I];
        Menu.RadioItem  := true;
        Menu.GroupIndex := 0;

        If j = 0 then
           Menu.Checked := true;

        j := j + 1;
      end;
    end;
    finally
    StrList.Free;
  end;
  meUsuario.SetFocus;
end;

procedure TfSeleciona.menuClick(Sender: TObject);
begin
  lbAliasSel.Caption := (Sender as TMenuItem).Caption;
  (Sender as TMenuItem).Checked := true;
end;

procedure TfSeleciona.RxSpeedButton1Click(Sender: TObject);
begin
  If (Screen.Width = 1280) and (Screen.Height = 800) then
  begin
    pop.Popup(737,427);
  end
  else If (Screen.Width = 1024) and (Screen.Height = 768) then
  begin
    pop.Popup(600,410);
  end
  else If (Screen.Width = 1440) and (Screen.Height = 900) then
  begin
    pop.Popup(940,347);
  end
  Else If (Screen.Width = 1152) and (Screen.Height = 864) then
  begin
    pop.Popup(670,460);
  end
  else
  begin
    pop.Popup(377,357);
  end;
end;

procedure TfSeleciona.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if DM.qUser.IsEmpty then
  begin
    if (Application.MessageBox('Deseja Sair do Sistema sem Validar?','Aviso', MB_YESNO+MB_ICONQUESTION)=mrYes) then
        Application.Terminate
    else
        Action := caNone;
  end
  else begin
  Action := caFree; end;
end;

procedure TfSeleciona.sbCancelarClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfSeleciona.mePassKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then imageOKClick( sender );
end;

procedure TfSeleciona.meUsuarioKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end
end;

procedure TfSeleciona.VerificaVersao;
begin
   qVersoes.Close;
   qVersoes.DatabaseName := DM.virux.DatabaseName;
   qVersoes.Open;
   
   if qVersoesVERSAO.Value = fMain.versao_aplicativo then
      flag_versao := true
   else
      flag_versao := false;
end;

procedure TfSeleciona.JvSpeedButton1Click(Sender: TObject);
begin
  meUsuario.Clear;
  mePass.Clear;

  meUsuario.SetFocus;
end;

procedure TfSeleciona.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #27 then
    sbCancelarClick(Nil);
end;

procedure TfSeleciona.FormCreate(Sender: TObject);
begin
  meUsuario.Text := '';
  mePass.Text := '';
end;

procedure TfSeleciona.mePassKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    imageOKClick(Nil);
end;

procedure TfSeleciona.Image4Click(Sender: TObject);
begin
  ShellExecute(Handle,'open',PAnsiChar('www.crmservices.com.br'),nil,nil,SW_SHOWNORMAL); 
end;

procedure TfSeleciona.FormPaint(Sender: TObject);
begin
  if fSeleciona.Tag = 0 then
  begin
    fSeleciona.Tag := 1;
    fSeleciona.Top := fSeleciona.Top + 50;
  end;
end;

procedure TfSeleciona.imageOKClick(Sender: TObject);
var Senha : string;
    x : integer;
begin

  fMain.Usuario := meUsuario.Text;

  try
    mSettings.Clear;
    mSettings.Lines.Add( meUsuario.Text );
    mSettings.Lines.Add( lbAliasSel.Caption );
    mSettings.Lines.SaveToFile( ExtractFilePath(Application.ExeName) + 'CRMCONFIG.TXT' );
  except
  end;

  fMain.aplicacao := 'R';

  DM.virux.Connected := False;
  DM.virux.LoginPrompt := False;
  DM.virux.AliasName := lbAliasSel.Caption ;
  DM.virux.Connected := True;

  VerificaVersao;

  if not flag_versao then
  begin
    Application.MessageBox('Aviso: Versão do Aplicativo Diferente da Versão do Banco de Dados !', 'CRMi', MB_ICONHAND or MB_OK);
    exit;
  end;

  DM.qUser.Close;
  DM.qUser.ParamByName('P_CODUSUARIO').AsString := meUsuario.Text;
  DM.qUser.Open;


  if ( DM.qUser.RecordCount = 0 ) then
    ShowMessage('Aviso: Usuário Inválido!')
  else
  begin

    Pass.GenerateKey('Usuario da Customizacao');
    Senha := Pass.DecryptString(DM.qUserSENHA.Value);


    if ( senha = mePass.Text ) then
    begin
       x := 1;
       if x = 1 then
       begin
          fMain.AliasName := lbAliasSel.Caption;
          FSeleciona.Close;
          fmain.MudaCor;
          Application.CreateForm(TfSelecaoEmpresa, fSelecaoEmpresa);
          fSelecaoEmpresa.ShowModal;
       end
       else
       begin
          FSeleciona.Close;
          fmain.Close;
       end;
    end
    else
    begin
      ShowMessage('Aviso: Senha Inválida!');
      mePass.SetFocus;
    end;
  end;
end;

end.
