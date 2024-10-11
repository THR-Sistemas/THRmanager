unit uFiltroColaborador;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, CheckLst, ExtCtrls, AdvGlowButton, AdvToolBar;

type
  TfFiltroColaborador = class(TForm)
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    Panel1: TPanel;
    gbColaboradores: TGroupBox;
    chlColaborador: TCheckListBox;
    procedure CarregaLista;
    procedure ChecaFilrados;
    procedure btCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure SalvaFiltro;
    procedure btokClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure chlColaboradorClickCheck(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Tipo : String;
  end;

var
  fFiltroColaborador: TfFiltroColaborador;

implementation

uses uDM, uMain, uFuncCustom;

{$R *.dfm}

procedure TfFiltroColaborador.CarregaLista;
begin
  with DM do
  begin
    chlColaborador.Items.Clear;
    chlColaborador.Items.Append('TODOS');

    while not qColaborador.Eof do
    begin
      chlColaborador.Items.Append(FormatFloat('00', qColaborador.FieldByName('IDCRMCOLABORADOR').AsInteger) + ' - ' + qColaborador.FieldByName('NOME').AsString);

      qColaborador.Next;
    end;
  end;
end;

procedure TfFiltroColaborador.ChecaFilrados;
var Aux : String;
    i : Integer;
begin
  with DM do
  begin
    if Tipo = 'GERAL' then
      Aux := FiltroColaboradorGeral
    else if Tipo = 'COMISSIONADO' then
      Aux := FiltroColaboradorComissionado
    else if Tipo = 'GRAFICO' then
      Aux := FiltroColaboradorGrafico;

    if Trim(Aux) = '' then
      for i := 0 to Pred(chlColaborador.Items.Count) do
        chlColaborador.Checked[i] := True
    else
      for i := 1 to Pred(chlColaborador.Items.Count) do
      begin
        if Pos(',' + IntToStr(StrToInt(Trim(Copy(chlColaborador.Items.Strings[i], 1, Pos('-', chlColaborador.Items.Strings[i]) - 1)))) + ',', Aux) <> 0 then
          chlColaborador.Checked[i] := True
        else
          chlColaborador.Checked[i] := False;
      end;
  end;
end;

procedure TfFiltroColaborador.btCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TfFiltroColaborador.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fFiltroColaborador := Nil;
  Action := caFree;
end;

procedure TfFiltroColaborador.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    btCancelarClick(Nil);
end;

procedure TfFiltroColaborador.SalvaFiltro;
var Aux : String;
    i : Integer;
begin
  with DM do
  begin
    Aux := '';

    if chlColaborador.Checked[0] then
      Aux := ''
    else
      for i := 1 to Pred(chlColaborador.Items.Count) do
        if chlColaborador.Checked[i] then
          Aux := Aux + ',' + IntToStr(StrToInt(Trim(Copy(chlColaborador.Items.Strings[i], 1, Pos('-', chlColaborador.Items.Strings[i]) - 1))));

    if Trim(Aux) <> '' then
      Aux := Aux + ',';

    if Tipo = 'GERAL' then
      FiltroColaboradorGeral := Aux
    else if Tipo = 'COMISSIONADO' then
      FiltroColaboradorComissionado := Aux
    else if Tipo = 'GRAFICO' then
      FiltroColaboradorGrafico := Aux;
  end;
end;

procedure TfFiltroColaborador.btokClick(Sender: TObject);
begin
  SalvaFiltro;
  btCancelarClick(Nil);
end;

procedure TfFiltroColaborador.FormShow(Sender: TObject);
begin
  with DM do
  begin
    qColaborador.Close;
    qColaborador.SQL.Clear;
    qColaborador.SQL.Add(SQLColaborador);
  end;

  if Tipo = 'GERAL' then
  begin
    with DM do
    begin
      qColaborador.SQL.Add(' ORDER BY NOME ');
      qColaborador.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
      qColaborador.Open;

      CarregaLista;

      ChecaFilrados;
    end;
  end
  else if Tipo = 'COMISSIONADO' then
  begin
    with DM do
    begin
      qColaborador.SQL.Add(' AND COMISSIONADO = ''S'' ');
      qColaborador.SQL.Add(' ORDER BY NOME ');
      qColaborador.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
      qColaborador.Open;

      CarregaLista;

      ChecaFilrados;
    end;
  end
  else if Tipo = 'GRAFICO' then
  begin
    with DM do
    begin
      qColaborador.SQL.Add(' AND PARTICIPAGRAFICO = ''S'' ');
      qColaborador.SQL.Add(' ORDER BY NOME ');
      qColaborador.ParamByName('CODCOLIGADA').Value := fmain.Empresa;
      qColaborador.Open;

      CarregaLista;

      ChecaFilrados;
    end;
  end;
end;

procedure TfFiltroColaborador.chlColaboradorClickCheck(Sender: TObject);
begin
  ItemCheckListBox(chlColaborador);
end;

end.
