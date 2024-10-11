unit uCadastroClienteContato;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, ImgList, Mask, ComCtrls, AdvGlowButton,
  AdvToolBar, DB;

type
  TfCadastroClienteContato = class(TForm)
    Panel2: TAdvDockPanel;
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
    Label2: TLabel;
    dbCodigo: TDBEdit;
    dbNome: TDBEdit;
    dbTelefone: TDBEdit;
    dbFuncao: TDBEdit;
    TabSheet2: TTabSheet;
    gbCadastro: TGroupBox;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    ImageList1: TImageList;
    dbcAssinatura: TDBCheckBox;
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure btNovoClick(Sender: TObject);
    procedure VerificaCampos;
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure AutoCompletarFuncao;
    procedure dbFuncaoChange(Sender: TObject);
    procedure dbFuncaoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);

  private
    { Private declarations }
    Erro : String;
  public
    { Public declarations }
  end;

var
  fCadastroClienteContato: TfCadastroClienteContato;

implementation

uses udmCliente, uFuncCustom, uMain, uDM;

{$R *.dfm}

procedure TfCadastroClienteContato.btSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfCadastroClienteContato.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if dmCliente.qContato.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      btSalvarClick( sender )
    else
      dmCliente.qContato.Cancel;
  end;

  fCadastroClienteContato := Nil;
  Action := caFree;
end;

procedure TfCadastroClienteContato.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_F1 then
     Application.HelpJump(HelpAcesso)
  else if Key = VK_F2 then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end
  else if (Key = VK_F3) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroClienteContato.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbNome.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroClienteContato.FormShow(Sender: TObject);
begin
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroClienteContato.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos;

  if ( dmCliente.qContato.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmCliente.qContato.Post;

      campo:= inttostr( dmCliente.qContatoIDCRMCLIENTECONTATO.Value );

      with dmCliente do
      begin
        qContato.Close;
        qContato.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
        qContato.ParamByName('IDCRMCLIENTE').Value := qClienteIDCRMCLIENTE.Value;
        qContato.Open;
      end;
      
      dmCliente.qContato.Locate('IDCRMCLIENTECONTATO', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmCliente.qContato, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroClienteContato.btCancelarClick(Sender: TObject);
begin
  if dmCliente.qContato.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      dmCliente.qContato.Cancel;
  end;
end;

procedure TfCadastroClienteContato.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroClienteContato.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos;

  if erro = '' then
  begin
    if dmCliente.qContato.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmCliente.qContato.Append;
      end
      else
        with dmCliente do
        begin
          qContato.Cancel;
          qContato.Append;
        end;
    end
    else
      dmCliente.qContato.Append;
  end;

  dbNome.SetFocus;
end;

procedure TfCadastroClienteContato.VerificaCampos;
begin
  if dbNome.Text = '' then
    Erro := Erro + 'Nome' + Chr(10);

  if dbFuncao.Text = '' then
    Erro := Erro + 'Função' + Chr(10);

  if Trim(StringReplace(StringReplace(StringReplace(dbTelefone.Text, '(', '', [rfReplaceAll]), ')', '', [rfReplaceAll]), '-', '', [rfReplaceAll])) = '' then
    Erro := Erro + 'Telefone' + Chr(10);

  if Erro <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end;
end;

procedure TfCadastroClienteContato.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

  if key = #27 then
     self.Close;
end;

procedure TfCadastroClienteContato.AutoCompletarFuncao;
var Aux : Integer;
    Posicao : Integer;
    Descricao : String;
begin
  try
    with dmCliente do
    begin
      dbFuncao.OnChange := Nil;
      qAux.Close;
      qAux.SQL.Clear;

      if Trim(dbFuncao.Text) <> '' then
      begin
        qAux.SQL.Add('SELECT DISTINCT(FUNCAO) FUNCAO FROM CRMCLIENTECONTATO ' +
                     ' WHERE FUNCAO LIKE ' + QuotedStr(dbFuncao.Text + '%') + ' ORDER BY FUNCAO ');
        qAux.Open;

        if qAux.FieldByName('FUNCAO').AsString <> '' then
        begin
          Posicao := Length(dbFuncao.Text);

          for Aux := Length(dbFuncao.Text) + 1 to Length(qAux.FieldByName('FUNCAO').AsString) do
            dbFuncao.Text := dbFuncao.Text + qAux.FieldByName('FUNCAO').AsString[Aux];

          dbFuncao.SelStart := Posicao;

          dbFuncao.SelLength := length(dbFuncao.Text);
        end;
      end;

      dbFuncao.OnChange := dbFuncaoChange;
    end;
  except
  end;
end;

procedure TfCadastroClienteContato.dbFuncaoChange(Sender: TObject);
begin
  AutoCompletarFuncao;
end;

procedure TfCadastroClienteContato.dbFuncaoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_BACK) or (Key = VK_DELETE) then
    dbFuncao.OnChange := Nil
  else
    dbFuncao.OnChange := dbFuncaoChange;
end;

end.
