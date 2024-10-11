unit uCadastroAcesso;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar;

type
  TfCadastroAcesso = class(TForm)
    Panel1: TPanel;
    dsUsuario: TDataSource;
    qUsuario: TQuery;
    qPerfil: TQuery;
    dsPerfil: TDataSource;
    qEmpresa: TQuery;
    dsEmpresa: TDataSource;
    RxLabel1: TLabel;
    RxLabel2: TLabel;
    RxLabel3: TLabel;
    dbCodigo: TJvDBLookupCombo;
    dbDescricao: TJvDBLookupCombo;
    lcbEmpresa: TJvDBLookupCombo;
    lcbNomeEmpresa: TJvDBLookupCombo;
    lcbNomeUsuario: TJvDBLookupCombo;
    lcbDescPerfil: TJvDBLookupCombo;
    qUsuarioCODUSUARIO: TStringField;
    qUsuarioNOME: TStringField;
    qPerfilCODCOLIGADA: TIntegerField;
    qPerfilCODPERFIL: TStringField;
    qPerfilNOME: TStringField;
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
    qEmpresaCODEMPRESA: TSmallintField;
    qEmpresaNOMEFANTASIA: TStringField;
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
    procedure lcbEmpresaChange(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbCodigoChange(Sender: TObject);
    procedure lcbEmpresaMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroAcesso: TfCadastroAcesso;

implementation

uses uDM, uMain, uVisaoAcesso, uFuncCustom;

{$R *.dfm}

procedure TfCadastroAcesso.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);
  if erro = '' then
  begin
    if DM.qAcesso.State in [dsEdit, dsInsert] then
    begin
      if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      begin
        campo := dbCodigo.Field.Value;
        DM.qAcessoAPLICACAO.Value := fMain.aplicacao;
        btSalvarClick( sender );
        DM.qAcesso.Append;
      end
      else
      begin
        DM.qAcesso.Cancel;
        DM.qAcesso.Append;
      end;
    end
    else
    begin
        DM.qAcesso.Append;
    end;
  end;
end;

procedure TfCadastroAcesso.btSalvarClick(Sender: TObject);
var campo, campo2, campo3 : string;
begin
  erro := '';
  VerificaCampos( sender);

  if dm.qAcesso.State in [dsEdit, dsinsert] then
  begin
    if erro <> '' then
       exit;

    try
      campo := dbCodigo.Field.Value;
      campo2 := dbDescricao.Field.Value;
      campo3 := CurrToStr( qEmpresaCODEMPRESA.Value );

      DM.qAcessoAPLICACAO.Value := fMain.aplicacao;
      //DM.qAcessoCODCOLIGADA.Value := qEmpresaCODCOLIGADA.Value;
      DM.qAcesso.Post;

      if FormAtivo( fVisaoAcessos ) then
         fVisaoAcessos.sbAtualizarClick( sender );

      DM.qAcesso.Locate('CODCOLIGADA;CODUSUARIO;CODPERFIL', VarArrayOf([campo3, campo, campo2]), [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( DM.qAcesso, Self );

    Except
    on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroAcesso.btCancelarClick(Sender: TObject);
begin
  if DM.qAcesso.State in [dsEdit, dsInsert] then
  begin
    if (Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    begin
        fMain.MudaFonteTiraGrifado( DM.qAcesso, Self );
        DM.qAcesso.Cancel;
    end;
  end;

end;

procedure TfCadastroAcesso.btSairClick(Sender: TObject);
var botao : integer;
begin
  if DM.qAcesso.State in [dsEdit, dsInsert] then
  begin
    if fMain.A020102.Enabled = true then
    begin
      botao := Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO);
      if botao = 6 then
      begin
        btSalvarClick( sender );
        fCadastroAcesso.Close;
      end

      else
      if botao = 7 then
      begin
        DM.qAcesso.Cancel;
        fCadastroAcesso.Close;
      end;
    end;
  end
  else
    fCadastroAcesso.Close;

end;

procedure TfCadastroAcesso.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);
  if erro = '' then
  begin
    if DM.qAcesso.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;
      if fMain.A020102.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          DM.qAcesso.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qAcesso, fCadastroAcesso );
          DM.qAcesso.Cancel;
          DM.qAcesso.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( DM.qAcesso, fCadastroAcesso );
        DM.qAcesso.Cancel;
        DM.qAcesso.First;
      end;
    end
    else
    begin
     DM.qAcesso.First;
    end;
  end;
end;

procedure TfCadastroAcesso.RxSpeedButton3Click(Sender: TObject);
begin

  erro := '';
  VerificaCampos( sender);
  if erro = '' then
  begin
    if DM.qAcesso.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;
      if fMain.A020102.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          DM.qAcesso.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qAcesso, fCadastroAcesso );
          DM.qAcesso.Cancel;
          DM.qAcesso.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( DM.qAcesso, fCadastroAcesso );
        DM.qAcesso.Cancel;
        DM.qAcesso.Prior;
      end;
    end
    else
    begin
     DM.qAcesso.Prior;
    end;
  end;
end;

procedure TfCadastroAcesso.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);
  if erro = '' then
  begin
    if DM.qAcesso.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;
      if fMain.A020102.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          DM.qAcesso.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qAcesso, fCadastroAcesso );
          DM.qAcesso.Cancel;
          DM.qAcesso.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( DM.qAcesso, fCadastroAcesso );
        DM.qAcesso.Cancel;
        DM.qAcesso.Next;
      end;
    end
    else
    begin
     DM.qAcesso.Next;
    end;
  end;
end;

procedure TfCadastroAcesso.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);
  if erro = '' then
  begin
    if DM.qAcesso.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;
      if fMain.A020102.Enabled = true then
      begin
        if (Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
        begin
          btSalvarClick( sender );
          DM.qAcesso.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( DM.qAcesso, fCadastroAcesso );
          DM.qAcesso.Cancel;
          DM.qAcesso.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( DM.qAcesso, fCadastroAcesso );
        DM.qAcesso.Cancel;
        DM.qAcesso.Last;
      end;
    end
    else
    begin
     DM.qAcesso.Last;
    end;
  end;
end;

procedure TfCadastroAcesso.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroAcesso );
  fCadastroAcesso := nil;
  Action := caFree;
end;

procedure TfCadastroAcesso.VerificaCampos(Sender: TObject);
begin
  If lcbEmpresa.Text  = '' then Erro := Erro + 'Coligada' + Chr(10);
  If dbCodigo.Text    = '' then Erro := Erro + 'Usuário' + Chr(10);
  If dbDescricao.Text = '' then Erro := Erro + 'Perfil' + Chr(10);

  If Erro <> '' Then
  Begin
     Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
     lcbEmpresa.SetFocus;
  end
end;


procedure TfCadastroAcesso.lcbEmpresaChange(Sender: TObject);
begin
  qPerfil.Close;
  qPerfil.Params[0].Value := fMain.aplicacao;
  qPerfil.Params[1].Value := qEmpresaCODEMPRESA.Value;
  qPerfil.Open;

  fMain.MudaFonteGrifa( DM.qAcesso, Self );
end;

procedure TfCadastroAcesso.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroAcesso.FormShow(Sender: TObject);
begin

  if fMain.A020101.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A020102.Enabled = false then
     btSalvar.Enabled := false;

  qEmpresa.Close;
  qEmpresa.Open;

  qUsuario.Close;
  qUsuario.Open;

  qPerfil.Close;
  qPerfil.Params[0].Value := fMain.aplicacao;
  qPerfil.Params[1].Value := fMain.Empresa;
  qPerfil.Open;


end;

procedure TfCadastroAcesso.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then
     self.Close;
end;

procedure TfCadastroAcesso.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     Application.HelpJump(HelpAcesso);
end;

procedure TfCadastroAcesso.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( DM.qAcesso, Self );
end;

procedure TfCadastroAcesso.lcbEmpresaMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm(Self, DM.qAcesso, TJvDBLookupCombo(Sender).Name, TJvDBLookupCombo(Sender).Hint);
end;

end.
