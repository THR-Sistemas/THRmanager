unit uCadastroFiltro;

{[F00236]}

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, ExtCtrls, StdCtrls, Buttons, DB, DBTables,
  DBGridEh, GridsEh, AdvGlowButton, AdvToolBar;

type
  TfCadastroFiltro = class(TForm)
    QCondicao: TQuery;
    dtsCondicao: TDataSource;
    QUlt: TQuery;
    QUltOrd: TQuery;
    dbgCondicao: TDBGridEh;
    QUltULTIMO: TIntegerField;
    QCondicaoCODCOLIGADA: TSmallintField;
    QCondicaoIDFILTRO: TIntegerField;
    QCondicaoID: TIntegerField;
    QCondicaoOPERADOR: TStringField;
    QCondicaoVALOR: TStringField;
    QCondicaoOPERADORLOGICO: TStringField;
    QCondicaoORDEM: TIntegerField;
    QCondicaoOPERADOR2: TStringField;
    QCondicaoVALOR2: TStringField;
    QCondicaoCAMPO: TStringField;
    QCondicaoTITULO: TSmallintField;
    QCondicaoTOTAL: TSmallintField;
    QCondicaoAVANCAPAGINA: TSmallintField;
    QCondicaoQUEBRA: TStringField;
    QUltOrdULTIMO: TIntegerField;
    Panel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btnNovo: TAdvGlowButton;
    btnSalvar: TAdvGlowButton;
    btnok: TAdvGlowButton;
    btnCancelar: TAdvGlowButton;
    btnSair: TAdvGlowButton;
    btnExcluir: TAdvGlowButton;
    btnDesfazer: TAdvGlowButton;
    btnAjuda: TAdvGlowButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnDesfazerClick(Sender: TObject);
    procedure dtsCondicaoStateChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btnAjudaClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    cCampos : TStrings;
  end;

var
  fCadastroFiltro: TfCadastroFiltro;

implementation

uses  umain, uSelecionaFiltro, uFuncCustom;

{$R *.dfm}

procedure TfCadastroFiltro.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

   QCondicao.Close;

   Action := caFree;
   fCadastroFiltro := nil;

end;

procedure TfCadastroFiltro.btnOKClick(Sender: TObject);
begin
   fCadastroFiltro.Close;
end;

procedure TfCadastroFiltro.btnCancelarClick(Sender: TObject);
begin
   fCadastroFiltro.Close;
end;

procedure TfCadastroFiltro.btnNovoClick(Sender: TObject);
begin

   QCondicao.Append;
   QCondicao.FieldByName( 'CODCOLIGADA' ).AsInteger   := fmain.Empresa;
   QCondicao.FieldByName( 'IDFILTRO' ).AsInteger      :=
                         fSelecionaFiltro.QFil.FieldByName( 'ID' ).AsInteger;
   QCondicao.FieldByName( 'OPERADORLOGICO' ).AsString := 'E';

   QUlt.Close;
   QUlt.ParamByName( 'V_CODCOLIGADA' ).AsInteger := fmain.Empresa;
   QUlt.Open;

   QUltOrd.Close;
   QUltOrd.ParamByName( 'V_CODCOLIGADA' ).AsInteger := fmain.Empresa;
   QUltOrd.ParamByName( 'V_IDFILTRO' ).AsInteger :=
                               fSelecionaFiltro.QFil.FieldByName( 'ID' ).AsInteger;
   QUltOrd.Open;

   QCondicao.FieldByName( 'ID' ).AsInteger    := QUlt.FieldByName( 'ULTIMO' ).AsInteger + 1;
   QCondicao.FieldByName( 'ORDEM' ).AsInteger := QUltOrd.FieldByName( 'ULTIMO' ).AsInteger + 1;

   QUlt.Close; QUltOrd.Close;

   dbgCondicao.SetFocus;


end;

procedure TfCadastroFiltro.btnSalvarClick(Sender: TObject);
begin

   QCondicao.Post;
   QCondicao.Close;
   QCondicao.Open;

end;

procedure TfCadastroFiltro.btnExcluirClick(Sender: TObject);
begin
   QCondicao.Delete;
end;

procedure TfCadastroFiltro.btnDesfazerClick(Sender: TObject);
begin
    QCondicao.Cancel;
end;

procedure TfCadastroFiltro.dtsCondicaoStateChange(Sender: TObject);
begin

  if QCondicao.Active then
  begin

     btnNovo.Enabled := not ( QCondicao.State in [ dsEdit, dsInsert ] ) ;
     btnExcluir.Enabled := ( not ( QCondicao.State in [ dsEdit, dsInsert ] ) ) and
                           ( QCondicao.RecordCount > 0 ) ;
     btnSalvar.Enabled := ( QCondicao.State in [ dsEdit, dsInsert ] );
     btnDesfazer.Enabled := ( QCondicao.State in [ dsEdit, dsInsert ] );
     btnOK.Enabled := not ( QCondicao.State in [ dsEdit, dsInsert ] );
     btnCancelar.Enabled := not ( QCondicao.State in [ dsEdit, dsInsert ] );

  end;

end;

procedure TfCadastroFiltro.FormShow(Sender: TObject);
var i : Integer;
begin

    dbgCondicao.Columns[1].PickList.Clear;
    for i := 0 to cCampos.Count - 1 do
       dbgCondicao.Columns[1].PickList.Add( cCampos[i] );

    if QCondicao.RecordCount = 0 then btnNovoClick(Self);
           
end;

procedure TfCadastroFiltro.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then btnCancelarClick(Self);
end;

procedure TfCadastroFiltro.btnAjudaClick(Sender: TObject);
begin
  //Application.HelpJump(HelpFiltro);
end;

procedure TfCadastroFiltro.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     btnAjudaClick( sender );
end;

end.
