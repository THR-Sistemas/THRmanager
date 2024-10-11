unit uCadastroEnvioMalaDiretaCliente;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, StdCtrls, ExtCtrls,
  AdvGlowButton, AdvToolBar, ImgList;

type
  TfCadastroEnvioMalaDiretaCliente = class(TForm)
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btSalvar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    Panel1: TPanel;
    gbContatos: TGroupBox;
    dbgCliente: TJvDBGrid;
    Label1: TLabel;
    edtCliente: TEdit;
    btPesquisaCliente: TAdvGlowButton;
    Label2: TLabel;
    Edit1: TEdit;
    Label3: TLabel;
    Edit2: TEdit;
    ImageList1: TImageList;
    cbTodos: TCheckBox;
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgClienteDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dbgClienteDblClick(Sender: TObject);
    procedure dbgClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbTodosClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroEnvioMalaDiretaCliente: TfCadastroEnvioMalaDiretaCliente;

implementation

uses udmEnvioMalaDireta, uMain;

{$R *.dfm}

procedure TfCadastroEnvioMalaDiretaCliente.btSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfCadastroEnvioMalaDiretaCliente.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
  fCadastroEnvioMalaDiretaCliente := Nil;
end;

procedure TfCadastroEnvioMalaDiretaCliente.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    btSairClick(Nil);
end;

procedure TfCadastroEnvioMalaDiretaCliente.dbgClienteDrawColumnCell(
  Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmEnvioMalaDireta.cdsClienteCadastro.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'SELECIONADO' then
  begin
    if dmEnvioMalaDireta.cdsClienteCadastro.FieldByName('SELECIONADO').AsString = 'S' then
    begin
      dbgCliente.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgCliente.Canvas, Rect.Left + 11 , Rect.Top + 1, 10);
    end
    else
    begin
      dbgCliente.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgCliente.Canvas, Rect.Left + 11 , Rect.Top + 1, 9);
    end;
  end;
end;

procedure TfCadastroEnvioMalaDiretaCliente.dbgClienteDblClick(
  Sender: TObject);
begin
  dmEnvioMalaDireta.cdsClienteCadastro.Edit;

  if dmEnvioMalaDireta.cdsClienteCadastro.FieldByName('SELECIONADO').AsString = 'S' then
    dmEnvioMalaDireta.cdsClienteCadastro.FieldByName('SELECIONADO').AsString := 'N'
  else
    dmEnvioMalaDireta.cdsClienteCadastro.FieldByName('SELECIONADO').AsString := 'S';

  dmEnvioMalaDireta.cdsClienteCadastro.Post;
end;

procedure TfCadastroEnvioMalaDiretaCliente.dbgClienteKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_SPACE then
    dbgClienteDblClick(Nil);
end;

procedure TfCadastroEnvioMalaDiretaCliente.cbTodosClick(Sender: TObject);
begin
  with dmEnvioMalaDireta do
  begin
    cdsClienteCadastro.DisableControls;
    cdsClienteCadastro.First;

    while not cdsClienteCadastro.Eof do
    begin
      cdsClienteCadastro.Edit;

      if cbTodos.Checked then
        cdsClienteCadastro.FieldByName('SELECIONADO').AsString := 'S'
      else
        cdsClienteCadastro.FieldByName('SELECIONADO').AsString := 'N';

      cdsClienteCadastro.Post;

      cdsClienteCadastro.Next;
    end;

    cdsClienteCadastro.First;
    cdsClienteCadastro.EnableControls;
  end;
end;

procedure TfCadastroEnvioMalaDiretaCliente.btSalvarClick(Sender: TObject);
begin
  with dmEnvioMalaDireta do
  begin
    cdsClienteCadastro.DisableControls;
    cdsClienteCadastro.First;

    while not cdsClienteCadastro.Eof do
    begin
      if cdsClienteCadastro.FieldByName('SELECIONADO').AsString = 'S' then
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' INSERT INTO CRMENVIOMALADIRETAITEM(CODCOLIGADA, IDCRMENVIOMALADIRETA, IDCRMCLIENTE, FLAGENVIO) '+
                     ' VALUES (' + IntToStr(fMain.Empresa) + ', ' + IntToStr(qEnvioMalaDiretaIDCRMENVIOMALADIRETA.AsInteger) + ', ' + cdsClienteCadastro.FieldByName('IDCRMCLIENTE').AsString + ', ''N'')');
        qAux.ExecSQL;
      end;

      cdsClienteCadastro.Next;
    end;

    cdsClienteCadastro.First;
    cdsClienteCadastro.EnableControls;

    qCliente.Close;
    qCliente.Params[0].AsInteger := qEnvioMalaDiretaCODCOLIGADA.AsInteger;
    qCliente.Params[1].AsInteger := qEnvioMalaDiretaIDCRMENVIOMALADIRETA.AsInteger;
    qCliente.Open;
  end;

  btSairClick(Nil);
end;

end.
