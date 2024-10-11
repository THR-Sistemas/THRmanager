unit uCadastroEnvioMalaDiretaImagem;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBCtrls, StdCtrls, ExtCtrls, AdvGlowButton, AdvToolBar, LbCipher, Jpeg,
  ExtDlgs, DB, DBTables;

type
  TfCadastroEnvioMalaDiretaImagem = class(TForm)
    Panel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btSalvar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    DBImage1: TDBImage;
    btnVerFiltro: TAdvGlowButton;
    btnExcluir: TAdvGlowButton;
    OpenPictureDialog1: TOpenPictureDialog;
    procedure btnVerFiltroClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    Alterado : Boolean;
  public
    { Public declarations }
    TipoImagem : String;
  end;

var
  fCadastroEnvioMalaDiretaImagem: TfCadastroEnvioMalaDiretaImagem;

implementation

uses udmEnvioMalaDireta, uCadastroMalaDireta;

{$R *.dfm}

procedure TfCadastroEnvioMalaDiretaImagem.btnVerFiltroClick(
  Sender: TObject);
var Imagem : TBitmap;
    ImagemAux : TJPEGImage;
begin
  try
    Alterado := True;
    OpenPictureDialog1.Execute;

    if OpenPictureDialog1.FilterIndex = 5 then
    begin
      { BMP }
      Imagem := TBitmap.Create;
      Imagem.LoadFromFile(OpenPictureDialog1.FileName);
    end
    else
    begin
      { JPEG }
      ImagemAux := TJPEGImage.Create;
      ImagemAux.LoadFromFile(OpenPictureDialog1.FileName);

      Imagem := TBitmap.Create;
      Imagem.Assign(ImagemAux);
    end;

    if dmEnvioMalaDireta.qEnvioMalaDireta.State = dsBrowse then
      dmEnvioMalaDireta.qEnvioMalaDireta.Edit;

    if TipoImagem = 'CORPO' then
      dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMCORPO.Assign(Imagem)
    else
      dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMRODAPE.Assign(Imagem);
  except
    if dmEnvioMalaDireta.qEnvioMalaDireta.State = dsBrowse then
      dmEnvioMalaDireta.qEnvioMalaDireta.Edit;

    if TipoImagem = 'CORPO' then
      dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMCORPO.Assign(Nil)
    else
      dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMRODAPE.Assign(Nil);
  end;
end;

procedure TfCadastroEnvioMalaDiretaImagem.btnExcluirClick(Sender: TObject);
begin
  Alterado := True;

  if dmEnvioMalaDireta.qEnvioMalaDireta.State = dsBrowse then
    dmEnvioMalaDireta.qEnvioMalaDireta.Edit;

  if TipoImagem = 'CORPO' then
    dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMCORPO.Assign(Nil)
  else
    dmEnvioMalaDireta.qEnvioMalaDiretaIMAGEMRODAPE.Assign(Nil);
end;

procedure TfCadastroEnvioMalaDiretaImagem.btSairClick(Sender: TObject);
var SalvaAlteracoes : Boolean;
begin
  if (Alterado) and (Application.MessageBox('Deseja Salvar as Alterações de Imagem?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
    SalvaAlteracoes := True
  else
    SalvaAlteracoes := False;

  if dmEnvioMalaDireta.qEnvioMalaDireta.State in [dsEdit, dsInsert] then
  begin
    if (SalvaAlteracoes) then
      dmEnvioMalaDireta.qEnvioMalaDireta.Post
    else
      dmEnvioMalaDireta.qEnvioMalaDireta.Cancel;
  end;

  Close;
end;

procedure TfCadastroEnvioMalaDiretaImagem.FormShow(Sender: TObject);
begin
  Alterado := False;

  if TipoImagem = 'CORPO' then
    DBImage1.DataField := 'IMAGEMCORPO'
  else
    DBImage1.DataField := 'IMAGEMRODAPE';
end;

procedure TfCadastroEnvioMalaDiretaImagem.FormCreate(Sender: TObject);
begin
  TipoImagem := '';
end;

procedure TfCadastroEnvioMalaDiretaImagem.btSalvarClick(Sender: TObject);
begin
  if dmEnvioMalaDireta.qEnvioMalaDireta.State in [dsEdit, dsInsert] then
    dmEnvioMalaDireta.qEnvioMalaDireta.Post;

  Close;
end;

procedure TfCadastroEnvioMalaDiretaImagem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
  fCadastroEnvioMalaDiretaImagem := Nil;
end;

procedure TfCadastroEnvioMalaDiretaImagem.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    btSairClick(Nil);
end;

end.
