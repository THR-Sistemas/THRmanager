unit uSelecionaRelatorios;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons, JvExControls, JvComponent,
  JvDBLookup, DB, DBTables, AdvGlowButton, AdvToolBar;

type
  TfSelecionaRelatorios = class(TForm)
    Panel1: TPanel;
    lcbRelatorio: TJvDBLookupCombo;
    dsRelatorio: TDataSource;
    qRelatorio: TQuery;
    Label1: TLabel;
    qRelatorioFOLDER_ID: TIntegerField;
    qRelatorioITEM_NAME: TStringField;
    qRelatorioITEM_ID: TAutoIncField;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    sbOK: TAdvGlowButton;
    sbSair: TAdvGlowButton;
    procedure btOKClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure sbSairClick(Sender: TObject);
    procedure sbOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fSelecionaRelatorios: TfSelecionaRelatorios;

implementation

uses uDM, uFuncCustom, uMain;

{$R *.dfm}

procedure TfSelecionaRelatorios.btOKClick(Sender: TObject);
begin

  fMain.cNomeRelGeral := '';
  fMain.folder_idGeral := 0;

  IF lcbRelatorio.Text = '' then
  begin
    Application.MessageBox('Aviso: Nenhum Relatório Selecionado !', 'CRMi', MB_ICONHAND or MB_OK);
    exit;
  end;

  fMain.cNomeRelGeral  := qRelatorioITEM_NAME.Value;
  fMain.folder_idGeral := qRelatorioFOLDER_ID.Value;

  Self.Close;

end;

procedure TfSelecionaRelatorios.FormShow(Sender: TObject);
begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  qRelatorio.Close;
  qRelatorio.Open;
end;

procedure TfSelecionaRelatorios.btSairClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfSelecionaRelatorios.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TfSelecionaRelatorios.sbSairClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfSelecionaRelatorios.sbOKClick(Sender: TObject);
begin

  fMain.cNomeRelGeral := '';
  fMain.folder_idGeral := 0;

  IF lcbRelatorio.Text = '' then
  begin
    Application.MessageBox('Aviso: Nenhum Relatório Selecionado !', 'CRMi', MB_ICONHAND or MB_OK);
    exit;
  end;

  fMain.cNomeRelGeral  := qRelatorioITEM_NAME.Value;
  fMain.folder_idGeral := qRelatorioFOLDER_ID.Value;

  Self.Close;

end;

end.
