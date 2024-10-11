unit uParametroIntervaloPesquisa;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvGlowButton, AdvToolBar, StdCtrls, ExtCtrls;

type
  TfParametroIntervaloPesquisa = class(TForm)
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    Panel1: TPanel;
    gbInicio: TGroupBox;
    Label2: TLabel;
    edIncrementoInicial: TEdit;
    btAumentaHoraInicio: TAdvGlowButton;
    btDiminuiHoraInicio: TAdvGlowButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    edIncrementoFinal: TEdit;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    cbIntervaloMensal: TCheckBox;
    procedure btCancelarClick(Sender: TObject);
    procedure edIncrementoInicialKeyPress(Sender: TObject; var Key: Char);
    procedure edIncrementoFinalKeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
    procedure btAumentaHoraInicioClick(Sender: TObject);
    procedure btDiminuiHoraInicioClick(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
    procedure AdvGlowButton2Click(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure AtualizaCampos;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edIncrementoInicialExit(Sender: TObject);
    procedure edIncrementoFinalExit(Sender: TObject);
  private
    { Private declarations }
    IncrementoInicial, IncrementoFinal : Integer;
  public
    { Public declarations }
    Formulario, IdData : String;
  end;

var
  fParametroIntervaloPesquisa: TfParametroIntervaloPesquisa;

implementation

uses uDM, uMain, DB;

{$R *.dfm}

procedure TfParametroIntervaloPesquisa.btCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TfParametroIntervaloPesquisa.edIncrementoInicialKeyPress(
  Sender: TObject; var Key: Char);
begin
  if not (Key in ['-', '0'..'9', #35, #36, #37, #38, #13, #8]) then
    Abort;
end;

procedure TfParametroIntervaloPesquisa.edIncrementoFinalKeyPress(Sender: TObject;
  var Key: Char);
begin
  if not (Key in ['-', '0'..'9', #35, #36, #37, #38, #13, #8]) then
    Abort;
end;

procedure TfParametroIntervaloPesquisa.FormCreate(Sender: TObject);
begin
  Formulario := '';
  IdData := '';
end;

procedure TfParametroIntervaloPesquisa.btAumentaHoraInicioClick(
  Sender: TObject);
begin
  if IncrementoInicial = 365 then
    Exit;

  Inc(IncrementoInicial);
  edIncrementoInicial.Text := FormatFloat('0', IncrementoInicial);
end;

procedure TfParametroIntervaloPesquisa.btDiminuiHoraInicioClick(
  Sender: TObject);
begin
  if IncrementoInicial = -365 then
    Exit;

  Dec(IncrementoInicial);
  edIncrementoInicial.Text := FormatFloat('0', IncrementoInicial);
end;

procedure TfParametroIntervaloPesquisa.AdvGlowButton1Click(
  Sender: TObject);
begin
  if IncrementoFinal = 365 then
    Exit;

  Inc(IncrementoFinal);
  edIncrementoFinal.Text := FormatFloat('0', IncrementoFinal);
end;

procedure TfParametroIntervaloPesquisa.AdvGlowButton2Click(
  Sender: TObject);
begin
  if IncrementoFinal = -365 then
    Exit;

  Dec(IncrementoFinal);
  edIncrementoFinal.Text := FormatFloat('0', IncrementoFinal);
end;

procedure TfParametroIntervaloPesquisa.btokClick(Sender: TObject);
var IntervaloMensal : String;
begin
  try
    IncrementoInicial := StrToInt(edIncrementoInicial.Text);

    if IncrementoInicial > 365 then
      IncrementoInicial := 365
    else if IncrementoInicial < -365 then
      IncrementoInicial := -365;

    edIncrementoInicial.Text := FormatFloat('0', IncrementoInicial);
  except
    IncrementoInicial := 0;
    edIncrementoInicial.Text := FormatFloat('0', IncrementoInicial);
  end;

  try
    IncrementoFinal := StrToInt(edIncrementoFinal.Text);

    if IncrementoFinal > 365 then
      IncrementoFinal := 365
    else if IncrementoFinal < -365 then
      IncrementoFinal := -365;

    edIncrementoFinal.Text := FormatFloat('0', IncrementoFinal);
  except
    IncrementoFinal := 0;
    edIncrementoFinal.Text := FormatFloat('0', IncrementoFinal);
  end;

  if cbIntervaloMensal.Checked then
    IntervaloMensal := 'S'
  else
    IntervaloMensal := 'N';

  try
    with DM do
    begin
      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' DELETE FROM CRMINTERVALODATA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND FORM = ' + QuotedStr(Formulario) +
                   '    AND DATA = ' + QuotedStr(IdData) + ' AND USUARIO = ' + QuotedStr(fMain.Usuario));
      QAux.ExecSQL;
    end;
  except
  end;

  try
    with DM do
    begin
      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' INSERT INTO CRMINTERVALODATA(CODCOLIGADA, FORM, DATA, INCREMENTODATAINICIAL, INCREMENTODATAFINAL, INTERVALOMENSAL, USUARIO) ' +
                   '                           VALUES(' + IntToStr(fMain.Empresa) + ', ' + QuotedStr(Formulario) + ', ' + QuotedStr(IdData) + ', ' +
                                                          IntToStr(IncrementoInicial) + ', ' + IntToStr(IncrementoFinal) + ', ' + QuotedStr(IntervaloMensal) + ', ' + QuotedStr(fMain.Usuario) + ')');
      QAux.ExecSQL;
    end;
  except
  end;

  btCancelarClick(Nil);
end;

procedure TfParametroIntervaloPesquisa.FormShow(Sender: TObject);
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT * FROM CRMINTERVALODATA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND FORM = ' + QuotedStr(Formulario) +
                 ' AND DATA = ' + QuotedStr(IdData) +
                 ' AND USUARIO = ' + QuotedStr(fMain.Usuario));
    QAux.Open;

    IncrementoInicial := QAux.FieldByName('INCREMENTODATAINICIAL').AsInteger;
    IncrementoFinal := QAux.FieldByName('INCREMENTODATAFINAL').AsInteger;

    cbIntervaloMensal.Checked := QAux.FieldByName('INTERVALOMENSAL').AsString = 'S';

    AtualizaCampos;
  end;
end;

procedure TfParametroIntervaloPesquisa.AtualizaCampos;
begin
  edIncrementoInicial.Text := FormatFloat('0', IncrementoInicial);
  edIncrementoFinal.Text := FormatFloat('0', IncrementoFinal);
end;

procedure TfParametroIntervaloPesquisa.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    btCancelarClick(Nil);
end;

procedure TfParametroIntervaloPesquisa.edIncrementoInicialExit(
  Sender: TObject);
begin
  try
    IncrementoInicial := StrToInt(edIncrementoInicial.Text);

    if IncrementoInicial > 365 then
      IncrementoInicial := 365
    else if IncrementoInicial < -365 then
      IncrementoInicial := -365;

    edIncrementoInicial.Text := FormatFloat('0', IncrementoInicial);
  except
    IncrementoInicial := 0;
    edIncrementoInicial.Text := FormatFloat('0', IncrementoInicial);
  end;
end;

procedure TfParametroIntervaloPesquisa.edIncrementoFinalExit(
  Sender: TObject);
begin
  try
    IncrementoFinal := StrToInt(edIncrementoFinal.Text);

    if IncrementoFinal > 365 then
      IncrementoFinal := 365
    else if IncrementoFinal < -365 then
      IncrementoFinal := -365;

    edIncrementoFinal.Text := FormatFloat('0', IncrementoFinal);
  except
    IncrementoFinal := 0;
    edIncrementoFinal.Text := FormatFloat('0', IncrementoFinal);
  end;
end;

end.
