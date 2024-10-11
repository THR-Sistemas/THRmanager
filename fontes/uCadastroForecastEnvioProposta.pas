unit uCadastroForecastEnvioProposta;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvGlowButton, AdvToolBar, StdCtrls, Mask, DBCtrls, ComCtrls, DB, DBTables,
  JvExMask, JvToolEdit, JvDBControls;

type
  TfCadastroForecastEnvioProposta = class(TForm)
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    RxLabel1: TLabel;
    RxLabel3: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    dbCodigo: TDBEdit;
    dbObservacao: TDBEdit;
    dbNumero: TDBEdit;
    TabSheet2: TTabSheet;
    gbCadastro: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btNovo: TAdvGlowButton;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    dbData: TJvDBDateEdit;
    Label7: TLabel;
    dbEmail: TDBEdit;
    procedure btokClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btNovoClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btSairClick(Sender: TObject);
  private
    erro: string;
    procedure VerificaCampos;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroForecastEnvioProposta: TfCadastroForecastEnvioProposta;

implementation

uses udmForeCast, uMain, uFuncCustom, uDM;

{$R *.dfm}

procedure TfCadastroForecastEnvioProposta.VerificaCampos;
begin
  if dbData.Text = '' then
    Erro := Erro + 'Data' + Chr(10);

  if dbEmail.Text = '' then
    Erro := Erro + 'E-mail' + Chr(10);  
  
  if Erro <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end;
end;

procedure TfCadastroForecastEnvioProposta.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroForecastEnvioProposta.FormKeyPress(Sender: TObject;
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

procedure TfCadastroForecastEnvioProposta.btNovoClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos;

  if erro = '' then
  begin
    if dmForecast.qEnvioProposta.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmForecast.qEnvioProposta.Append;
      end
      else
        with dmForecast do
        begin
          qEnvioProposta.Cancel;
          qEnvioProposta.Append;
        end;
    end
    else
      dmForecast.qEnvioProposta.Append;
  end;

  dbData.SetFocus;
end;

procedure TfCadastroForecastEnvioProposta.btCancelarClick(Sender: TObject);
begin
  if dmForecast.qEnvioProposta.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      dmForecast.qEnvioProposta.Cancel;
  end;
end;

procedure TfCadastroForecastEnvioProposta.btSalvarClick(Sender: TObject);
var
  campo: string;
begin
  erro := '';
  VerificaCampos;

  if ( dmForecast.qEnvioProposta.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmForecast.qEnvioProposta.Post;

      campo:= inttostr( dmForecast.qEnvioPropostaIDCRMENVIOPROPOSTA.Value );

      with dmForecast do
      begin
        qEnvioProposta.Close;
        qEnvioProposta.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
        qEnvioProposta.ParamByName('IDCRMFORECAST').Value := qForecastIDCRMFORECAST.Value;
        qEnvioProposta.Open;
      end;
      
      dmForecast.qEnvioProposta.Locate('IDCRMENVIOPROPOSTA', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmForecast.qEnvioProposta, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroForecastEnvioProposta.FormShow(Sender: TObject);
begin
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroForecastEnvioProposta.pgcPrincipalChange(
  Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbData.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroForecastEnvioProposta.FormKeyDown(Sender: TObject;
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

procedure TfCadastroForecastEnvioProposta.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if dmForecast.qEnvioProposta.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      btSalvarClick( sender )
    else
      dmForecast.qEnvioProposta.Cancel;
  end;

  fCadastroForecastEnvioProposta := Nil;
  Action := caFree;
end;

procedure TfCadastroForecastEnvioProposta.btSairClick(Sender: TObject);
begin
  Close;
end;

end.
