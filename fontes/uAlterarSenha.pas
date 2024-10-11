unit uAlterarSenha;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Mask, Buttons, LbCipher, LbClass, DB, DBTables,
  AdvGlowButton, AdvToolBar;

type
  TfAlteraSenha = class(TForm)
    Label1: TLabel;
    eUsuario: TEdit;
    Label2: TLabel;
    mePass: TMaskEdit;
    Label3: TLabel;
    meConfPass: TMaskEdit;
    Pass: TLbBlowfish;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btCancelarClick(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure mePassKeyPress(Sender: TObject; var Key: Char);
    procedure meConfPassKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fAlteraSenha: TfAlteraSenha;

implementation

uses uMain, uDM;

{$R *.dfm}

procedure TfAlteraSenha.FormShow(Sender: TObject);
begin
  eUsuario.Text := fmain.Usuario;
  mePass.SetFocus;
end;

procedure TfAlteraSenha.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TfAlteraSenha.btCancelarClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfAlteraSenha.btOKClick(Sender: TObject);
var qUpdate : TQuery;
begin

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.virux.DatabaseName;
  qUpdate.Close;
  qUpdate.SQL.Clear;

  if mePass.Text <> meConfPass.Text then
  begin
    Application.MessageBox('[00136] - Aviso: Senha Não Conferem !', 'CRMi', MB_ICONHAND or MB_OK);
    exit;
  end;

  Pass.GenerateKey('Usuario da Customizacao');

  qUpdate.SQL.Add( ' UPDATE CRMUSUARIO SET SENHA = ' + QuotedStr(Pass.EncryptString(mePass.Text)) );
  qUpdate.SQL.Add( ' WHERE CODUSUARIO = ' + QuotedStr(fMain.Usuario) );
  try
  begin
    qUpdate.ExecSQL;
    Application.MessageBox('[00137] - Aviso: Senha Alterada com Sucesso !', 'CRMi', MB_ICONHAND or MB_OK);
    btCancelarClick( sender );
  end
  Except
  on E: Exception do
    ShowMessage('[00138] - Erro: ' + e.Message);
  end;
end;

procedure TfAlteraSenha.mePassKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

end;

procedure TfAlteraSenha.meConfPassKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) then
  begin
    Key := #0;
    btOKClick( sender );
  end;
end;

end.
