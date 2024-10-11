unit uParametrosRelatorio;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, ExtCtrls, JvStringGrid, StdCtrls, Buttons, AdvGlowButton,
  AdvToolBar;

type
  TfParametrosRelatorio = class(TForm)
    sgParametros: TStringGrid;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btCancelarClick(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure AdvGlowButton2Click(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    qtde : integer;
    { Public declarations }
  end;

var
  fParametrosRelatorio: TfParametrosRelatorio;

implementation

uses uDM, uMain, uFuncCustom;

{$R *.dfm}

procedure TfParametrosRelatorio.FormShow(Sender: TObject);
var aux : integer;
begin

  sgParametros.RowCount := qtde;
  sgParametros.ColWidths[2] := 300;

  for aux := 0 to qtde - 1 do
  begin
     sgParametros.Cells[0, aux] := fMain.campos[aux];
     if fMain.TiposCampos[aux] = '''AA''' then
        sgParametros.Cells[1, aux] := 'String'
     else if fMain.TiposCampos[aux] = '''00''' then
          sgParametros.Cells[1, aux] := 'Numérico Inteiro'
     else if fMain.TiposCampos[aux] = '''00.0''' then
          sgParametros.Cells[1, aux] := 'Numérico Real'
     else if fMain.TiposCampos[aux] = '''99/99/9999''' then
          sgParametros.Cells[1, aux] := 'Data';
  end;
end;

procedure TfParametrosRelatorio.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TfParametrosRelatorio.btCancelarClick(Sender: TObject);
begin
  fMain.flag_relatorio := false;
  Self.Close;
end;

procedure TfParametrosRelatorio.btOKClick(Sender: TObject);
var aux : integer;
begin
  for aux := 0 to qtde - 1 do
  begin
     if sgParametros.Cells[1, aux] = 'Numérico Inteiro' then
     begin
        if (IsInteger( sgParametros.Cells[2, aux] )) and (sgParametros.Cells[2, aux] <> '') then
           fMain.Valores[aux] := sgParametros.Cells[2, aux]
        else
        begin
           ShowMessage('Aviso: Valor do Campo ' + sgParametros.Cells[0, aux] + ' Inválido ou em Branco');
           exit;
        end;
     end
     else
     if sgParametros.Cells[1, aux] = 'Numérico Real' then
     begin
        if (sgParametros.Cells[2, aux] <> '') then
        begin
          try
          begin
             StrToFloat( sgParametros.Cells[2, aux] );
             fMain.Valores[aux] := sgParametros.Cells[2,aux];
          end
          except
          begin
             ShowMessage('Aviso: Valor do Campo ' + sgParametros.Cells[0, aux] + ' Inválido ou em Branco');
             exit;
          end;
          end;
        end
        else
        begin
           ShowMessage('Aviso: Valor do Campo ' + sgParametros.Cells[0, aux] + ' Inválido ou em Branco');
           exit;
        end;
     end
     else
     if sgParametros.Cells[1, aux] = 'String' then
     begin
        if sgParametros.Cells[2, aux] <> '' then
           fMain.Valores[aux] := sgParametros.Cells[2, aux]
        else
        begin
           ShowMessage('Aviso: Valor do Campo ' + sgParametros.Cells[0, aux] + ' Inválido ou em Branco');
           exit;
        end;
     end
     else
     if sgParametros.Cells[1, aux] = 'Data' then
     begin
        try
        begin
           StrToDate(sgParametros.Cells[2, aux]);
           fMain.Valores[aux] := FormatDateTime('MM/DD/YYYY', StrToDate(sgParametros.Cells[2, aux]));
        end
        except
        begin
           ShowMessage('Aviso: Valor do Campo ' + sgParametros.Cells[0, aux] + ' Inválido ou em Branco');
           exit;
        end;
     end;
  end;

  end;// for

  fParametrosRelatorio.Close;

end;

procedure TfParametrosRelatorio.AdvGlowButton2Click(Sender: TObject);
begin
  fMain.flag_relatorio := false;
  Self.Close;
end;


procedure TfParametrosRelatorio.AdvGlowButton1Click(Sender: TObject);
var aux : integer;
begin
  for aux := 0 to qtde - 1 do
  begin
     if sgParametros.Cells[1, aux] = 'Numérico Inteiro' then
     begin
        if (IsInteger( sgParametros.Cells[2, aux] )) and (sgParametros.Cells[2, aux] <> '') then
           fMain.Valores[aux] := sgParametros.Cells[2, aux]
        else
        begin
           ShowMessage('Aviso: Valor do Campo ' + sgParametros.Cells[0, aux] + ' Inválido ou em Branco');
           exit;
        end;
     end
     else
     if sgParametros.Cells[1, aux] = 'Numérico Real' then
     begin
        if (sgParametros.Cells[2, aux] <> '') then
        begin
          try
          begin
             StrToFloat( sgParametros.Cells[2, aux] );
             fMain.Valores[aux] := sgParametros.Cells[2,aux];
          end
          except
          begin
             ShowMessage('Aviso: Valor do Campo ' + sgParametros.Cells[0, aux] + ' Inválido ou em Branco');
             exit;
          end;
          end;
        end
        else
        begin
           ShowMessage('Aviso: Valor do Campo ' + sgParametros.Cells[0, aux] + ' Inválido ou em Branco');
           exit;
        end;
     end
     else
     if sgParametros.Cells[1, aux] = 'String' then
     begin
        if sgParametros.Cells[2, aux] <> '' then
           fMain.Valores[aux] := sgParametros.Cells[2, aux]
        else
        begin
           ShowMessage('Aviso: Valor do Campo ' + sgParametros.Cells[0, aux] + ' Inválido ou em Branco');
           exit;
        end;
     end
     else
     if sgParametros.Cells[1, aux] = 'Data' then
     begin
        try
        begin
           StrToDate(sgParametros.Cells[2, aux]);
           fMain.Valores[aux] := FormatDateTime('MM/DD/YYYY', StrToDate(sgParametros.Cells[2, aux]));
        end
        except
        begin
           ShowMessage('Aviso: Valor do Campo ' + sgParametros.Cells[0, aux] + ' Inválido ou em Branco');
           exit;
        end;
     end;
  end;

  end;// for

  fParametrosRelatorio.Close;

end;

end.
