unit uParametrosGerais;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, DBCtrls, Mask, ExtCtrls, Buttons, db, DBTables,
  DBCtrlsEh, DBLookupEh, Menus, ToolEdit, RxLookup, RxDBComb, RxRichEd,
  DBRichEd, FormatButtons, RXCtrls, DBGridEh, LbCipher, LbClass,
  JvExControls, JvComponent, JvDBLookup, JvExStdCtrls, JvDBCombobox,
  AdvToolBar, AdvGlowButton, ImgList;

type
  TfParametrosGerais = class(TForm)
    PageControl1: TPageControl;
    tsGerais: TTabSheet;
    cbEnterComoTab: TDBCheckBox;
    DBCheckBox1: TDBCheckBox;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btOK: TAdvGlowButton;
    btSair: TAdvGlowButton;
    qRel: TQuery;
    qRelITEM_ID: TAutoIncField;
    qRelITEM_NAME: TStringField;
    dsRel: TDataSource;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtHost: TDBEdit;
    edtUsuario: TDBEdit;
    edtSenha: TDBEdit;
    edtPorta: TDBEdit;
    chkAutenticar: TDBCheckBox;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    edtPara: TEdit;
    edtAssunto: TEdit;
    edtDe: TDBEdit;
    edtCopia: TDBEdit;
    edtCopiaOculta: TDBEdit;
    ImageList1: TImageList;
    Label10: TLabel;
    GroupBox3: TGroupBox;
    Label14: TLabel;
    DBEdit3: TDBEdit;
    GroupBox4: TGroupBox;
    Label12: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    DBEdit2: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit1: TDBEdit;
    GroupBox5: TGroupBox;
    Label11: TLabel;
    dtpHoraInicio: TDateTimePicker;
    procedure btSairClick(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cbEnterComoTabMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure cbEnterComoTabClick(Sender: TObject);
    procedure lcbCodTmvOrdemturnoMouseMove(Sender: TObject;
      Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure ChecaCampoObrigatorioEmail;
    procedure dtpHoraInicioEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fParametrosGerais: TfParametrosGerais;

implementation

uses uDM, Math, uFuncCustom, uMain;

{$R *.dfm}

procedure TfParametrosGerais.btSairClick(Sender: TObject);
var SalvaAlteracoes : Boolean;
begin
  if (Application.MessageBox('Aviso: Salvar as Alterações dos Parâmetros?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    SalvaAlteracoes := True
  else
    SalvaAlteracoes := False;

  if DM.qParametro.State in [dsEdit, dsInsert] then
  begin
    if (SalvaAlteracoes) then
    begin
      DM.qParametroCODCOLIGADA.Value := fMain.Empresa;
      DM.qParametro.Post;
    end
    else
      DM.qParametro.Cancel;
  end;

  if DM.qEmail.State in [dsEdit, dsInsert] then
  begin
    if (SalvaAlteracoes) then
    begin
      ChecaCampoObrigatorioEmail;

      if DM.qEmail.State = dsInsert then
        DM.qEmailIDCRMEMAIL.Value := PegaProximoID('CRMEMAIL', 'IDCRMEMAIL');

      DM.qEmailCODCOLIGADA.Value := fMain.Empresa;
      DM.qEmail.Post;
    end
    else
      DM.qParametro.Cancel;
  end;

  fParametrosGerais.Close;
end;

procedure TfParametrosGerais.btOKClick(Sender: TObject);
begin
  if DM.qParametro.State in [dsEdit, dsInsert] then
  begin
    DM.qParametroCODCOLIGADA.Value := fMain.Empresa;
    DM.qParametroHORARIOINICIALENVIOEMAIL.Value := dtpHoraInicio.Time;
    DM.qParametro.Post;
  end;

  if DM.qEmail.State in [dsEdit, dsInsert] then
  begin
    ChecaCampoObrigatorioEmail;

    if DM.qEmail.State = dsInsert then
      DM.qEmailIDCRMEMAIL.Value := PegaProximoID('CRMEMAIL', 'IDCRMEMAIL');

    DM.qEmailCODCOLIGADA.Value := fMain.Empresa;
    DM.qEmail.Post;
  end;

  fParametrosGerais.Close;
end;

procedure TfParametrosGerais.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fParametrosGerais );
  fParametrosGerais := nil;
  Action := caFree;

end;

procedure TfParametrosGerais.FormShow(Sender: TObject);
begin
  DM.qParametro.Close;
  DM.qParametro.Params[0].Value := fMain.Empresa;
  DM.qParametro.Open;

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  qRel.Close;
  qRel.Open;

  PageControl1.ActivePage := tsGerais;

  Ajustatela( fParametrosGerais );

  dtpHoraInicio.Time := DM.qParametroHORARIOINICIALENVIOEMAIL.AsDateTime;
end;

procedure TfParametrosGerais.cbEnterComoTabMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm( fParametrosGerais, DM.qParametro, TCheckBox(Sender).Name, TCheckBox(Sender).Hint );
end;

procedure TfParametrosGerais.FormKeyPress(Sender: TObject; var Key: Char);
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
  begin
    if DM.qParametro.State in [dsedit, dsInsert] then
    begin
       if (Application.MessageBox('Aviso: Cancelar as Alterções nos Parâmentros gerais?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
       begin
          DM.qParametro.Cancel;
          Self.Close;
       end;
    end
    else
      Self.Close;
  end;
end;

procedure TfParametrosGerais.cbEnterComoTabClick(Sender: TObject);
begin
  fMain.MudaFonteGrifa( DM.qParametro, Self );
end;

procedure TfParametrosGerais.lcbCodTmvOrdemturnoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  NomeCampoForm( fParametrosGerais, DM.qParametro, TJvDBLookupCombo(Sender).Name, TJvDBLookupCombo(Sender).Hint );
end;


procedure TfParametrosGerais.FormCreate(Sender: TObject);
begin
  DM.qEmail.Close;
  DM.qEmail.Params[0].Value := fMain.Empresa;
  DM.qEmail.Open;
end;

procedure TfParametrosGerais.ChecaCampoObrigatorioEmail;
begin
  with DM do
    begin
    if Trim(qEmailSERVIDORSMTP.AsString) = '' then
    begin
      Application.MessageBox('Aviso: Servidor SMTP em branco!', 'CRMi', MB_ICONWARNING);
      PageControl1.ActivePageIndex := 1;
      edtHost.SetFocus;
      Abort;
    end
    else if Trim(qEmailPORTA.AsString) = '' then
    begin
      Application.MessageBox('Aviso: Campo Porta SMTP em branco!', 'CRMi', MB_ICONWARNING);
      PageControl1.ActivePageIndex := 1;
      edtPorta.SetFocus;
      Abort;
    end
    else if Trim(qEmailUSUARIO.AsString) = '' then
    begin
      Application.MessageBox('Aviso: Campo Usuário em branco!', 'CRMi', MB_ICONWARNING);
      PageControl1.ActivePageIndex := 1;
      edtUsuario.SetFocus;
      Abort;
    end
    else if Trim(qEmailSENHA.AsString) = '' then
    begin
      Application.MessageBox('Aviso: Campo Senha em branco!', 'CRMi', MB_ICONWARNING);
      PageControl1.ActivePageIndex := 1;
      edtSenha.SetFocus;
      Abort;
    end
    else if Trim(qEmailDE.AsString) = '' then
    begin
      Application.MessageBox('Aviso: Campo De em branco!', 'CRMi', MB_ICONWARNING);
      PageControl1.ActivePageIndex := 1;
      edtDe.SetFocus;
      Abort;
    end;
  end;
end;

procedure TfParametrosGerais.dtpHoraInicioEnter(Sender: TObject);
begin
  if not (DM.qParametro.State in [dsEdit, dsInsert]) then
    DM.qParametro.Edit;
end;

end.

