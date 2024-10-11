unit uCadastroForecastItem;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, JvExControls, JvDBLookup, AdvGlowButton, AdvToolBar, StdCtrls,
  Mask, DBCtrls, ComCtrls, DB, DBTables;

type
  TfCadastroForecastItem = class(TForm)
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    RxLabel1: TLabel;
    RxLabel3: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    dbCodigo: TDBEdit;
    dbHabilidade: TDBEdit;
    dbFilial: TDBEdit;
    dbQtdeHoras: TDBEdit;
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
    lcbHabilidade: TJvDBLookupCombo;
    lcbFilial: TJvDBLookupCombo;
    Label7: TLabel;
    dbTotalItem: TDBEdit;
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
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    erro: string;
    procedure VerificaCampos;
  public
    { Public declarations }
  end;

var
  fCadastroForecastItem: TfCadastroForecastItem;

implementation

uses udmForeCast, uMain, uDM, uFuncCustom, uVisaoForecast;

{$R *.dfm}

procedure TfCadastroForecastItem.btSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfCadastroForecastItem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (dmForecast.qItem.State in [dsEdit, dsInsert]) then
  begin
    if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      btSalvarClick( sender )
    else
      dmForecast.qItem.Cancel;
  end;

  fCadastroForecastItem := Nil;
  Action := caFree;
end;

procedure TfCadastroForecastItem.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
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

procedure TfCadastroForecastItem.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbHabilidade.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroForecastItem.FormShow(Sender: TObject);
begin
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroForecastItem.btSalvarClick(Sender: TObject);
var
  campo, campoForecast: string;
begin
  erro := '';
  VerificaCampos;

  if ( dmForecast.qItem.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      campo:= inttostr( dmForecast.qItemIDCRMFORECASTITEM.Value );
      campoForecast := inttostr( dmForecast.qForecastIDCRMFORECAST.Value );

      dmForecast.qItem.Post;

      if FormAtivo( fVisaoForecast ) then
        fVisaoForecast.sbAtualizarClick( sender );

      with dmForecast do
      begin
        qItem.Close;
        qItem.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
        qItem.ParamByName('IDCRMFORECAST').Value := qForecastIDCRMFORECAST.Value;
        qItem.Open;
      end;

      dmForecast.qVisaoForecast.Locate('IDCRMFORECAST', campoForecast, [loCaseInsensitive, loPartialKey]);
      dmForecast.qVisaoItem.Locate('IDCRMFORECASTITEM', campo, [loCaseInsensitive, loPartialKey]);
      dmForecast.qItem.Locate('IDCRMFORECASTITEM', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmForecast.qItem, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroForecastItem.btCancelarClick(Sender: TObject);
begin
  if dmForecast.qItem.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      dmForecast.qItem.Cancel;
  end;
end;

procedure TfCadastroForecastItem.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroForecastItem.btNovoClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos;

  if erro = '' then
  begin
    if dmForecast.qItem.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmForecast.qItem.Append;
      end
      else
        with dmForecast do
        begin
          qItem.Cancel;
          qItem.Append;
        end;
    end
    else
      dmForecast.qItem.Append;
  end;

  dbHabilidade.SetFocus;
end;

procedure TfCadastroForecastItem.VerificaCampos;
begin
  if dbHabilidade.Text = '' then
    Erro := Erro + 'Habilidade' + Chr(10);

  if dbFilial.Text = '' then
    Erro := Erro + 'Filial' + Chr(10);

  if dbQtdeHoras.Text = '' then
    Erro := Erro + 'Qtde. Horas' + Chr(10);

  if Erro <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end;
end;

procedure TfCadastroForecastItem.FormKeyPress(Sender: TObject; var Key: Char);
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

end.
