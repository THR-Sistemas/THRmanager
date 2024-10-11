unit uFiltroFilial;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvGlowButton, AdvToolBar, JvExControls, JvDBLookup, StdCtrls,
  ExtCtrls, DB, DBTables;

type
  TfFiltroFilial = class(TForm)
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    lcbFilial: TJvDBLookupCombo;
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    dsFilial: TDataSource;
    qFilial: TQuery;
    qFilialIDCRMFILIAL: TIntegerField;
    qFilialNOMEFILIAL: TStringField;
    procedure btCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure btokClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Modulo : String;
  end;

var
  fFiltroFilial: TfFiltroFilial;

implementation

uses uMain, uVisaoLancamentoFinanceiro, uFuncCustom;

{$R *.dfm}

procedure TfFiltroFilial.btCancelarClick(Sender: TObject);
begin
  Close;
end;

procedure TfFiltroFilial.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  qFilial.Close;

  fFiltroFilial := Nil;
  Action := caFree
end;

procedure TfFiltroFilial.FormCreate(Sender: TObject);
begin
  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;
end;

procedure TfFiltroFilial.btokClick(Sender: TObject);
begin
  if Trim(lcbFilial.Text) = '' then
  begin
    Application.MessageBox('Favor informar a Filial!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  Exit;
  
  if Modulo = 'LANCFIN' then
  begin
    if fVisaoLancamentoFinanceiro = Nil then
    begin
      fFiltroFilial.Close;
      Application.CreateForm(TfVisaoLancamentoFinanceiro, fVisaoLancamentoFinanceiro);
      fMain.AdicionaMenu( fVisaoLancamentoFinanceiro );
    end
    else
      fVisaoLancamentoFinanceiro.Show;
  end;
end;

end.
