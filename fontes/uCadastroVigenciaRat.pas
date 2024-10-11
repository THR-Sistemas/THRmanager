unit uCadastroVigenciaRat;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, JvExMask, JvToolEdit, JvDBControls;

type
  TfCadastroVigenciaRat = class(TForm)
    Panel1: TPanel;
    Panel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    dtInicio: TJvDBDateEdit;
    dtFim: TJvDBDateEdit;
    GroupBox2: TGroupBox;
    Label4: TLabel;
    Label3: TLabel;
    dbDiaIni: TDBEdit;
    dbDiaFim: TDBEdit;
    procedure btSalvarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure VerificaCampos(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbCodigoChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroVigenciaRat: TfCadastroVigenciaRat;

implementation

uses uDM, uMain, uFuncCustom, udmVigencia, udmColaborador,
  uCadastroColaborador;

{$R *.dfm}

procedure TfCadastroVigenciaRat.btSalvarClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmVigencia.qVigencia.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmVigencia.qVigencia.Post;
      fMain.MudaFonteTiraGrifado( dmVigencia.qVigencia, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroVigenciaRat.btCancelarClick(Sender: TObject);
begin
  if dmVigencia.qVigencia.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmVigencia.qVigencia, Self );
        dmVigencia.qVigencia.Cancel;
    end;
  end;
end;

procedure TfCadastroVigenciaRat.btSairClick(Sender: TObject);
begin
  if dmVigencia.qVigencia.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      btSalvarClick( sender );
      fCadastroVigenciaRat.Close;
    end
    else
    begin
      dmVigencia.qVigencia.Cancel;
      fCadastroVigenciaRat.Close;
    end;
  end
  else
    fCadastroVigenciaRat.Close;
end;

procedure TfCadastroVigenciaRat.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';

  if dmVigencia.qVigencia.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      btSalvarClick( sender )
    else
      dmVigencia.qVigencia.Cancel;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroVigenciaRat );
    fCadastroVigenciaRat := Nil;
    FreeAndNil(dmVigencia);
    Action := caFree;
  end;
end;

procedure TfCadastroVigenciaRat.VerificaCampos(Sender: TObject);
begin
  If dtInicio.Date = 0 then
    Erro := Erro + 'Data Inicial' + Chr(10);

  If dtFim.Date = 0 then
    Erro := Erro + 'Data Final' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroVigenciaRat.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroVigenciaRat.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroVigenciaRat.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     Application.HelpJump(HelpAcesso);
end;

procedure TfCadastroVigenciaRat.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmVigencia.qVigencia, Self );
end;

procedure TfCadastroVigenciaRat.FormCreate(Sender: TObject);
begin
  Application.CreateForm(TdmVigencia, dmVigencia);
end;

end.







