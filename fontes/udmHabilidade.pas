unit udmHabilidade;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmHabilidade = class(TDataModule)
    qVisaoHabilidade: TQuery;
    dsVisaoHabilidade: TDataSource;
    dsHabilidade: TDataSource;
    qHabilidade: TQuery;
    qVisaoHabilidadeIDHABILIDADE: TStringField;
    qVisaoHabilidadeDESCRICAO: TStringField;
    qHabilidadeIDHABILIDADE: TStringField;
    qHabilidadeDESCRICAO: TStringField;
    qHabilidadeUSUARIOCRIACAO: TStringField;
    qHabilidadeDATACRIACAO: TDateTimeField;
    qHabilidadeUSUARIOALTERACAO: TStringField;
    qHabilidadeDATAALTERACAO: TDateTimeField;
    procedure qVisaoHabilidadeAfterScroll(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qHabilidadeAfterInsert(DataSet: TDataSet);
    procedure qHabilidadeBeforePost(DataSet: TDataSet);
    procedure qHabilidadeAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmHabilidade: TdmHabilidade;

implementation

uses uMain, uCadastroHabilidade;

{$R *.dfm}

procedure TdmHabilidade.qVisaoHabilidadeAfterScroll(DataSet: TDataSet);
begin
  qHabilidade.Close;
  qHabilidade.Open;

  if not qVisaoHabilidade.IsEmpty then
    qHabilidade.Locate('IDHABILIDADE', qVisaoHabilidadeIDHABILIDADE.Value, []);
end;

procedure TdmHabilidade.DataModuleCreate(Sender: TObject);
begin
  qVisaoHabilidade.Close;
  qVisaoHabilidade.Open;

  if qVisaoHabilidade.IsEmpty then
  begin
    qHabilidade.Close;
    qHabilidade.Open;
  end;
end;

procedure TdmHabilidade.qHabilidadeAfterInsert(DataSet: TDataSet);
begin
  qHabilidadeUSUARIOCRIACAO.Value := fMain.Usuario;
  qHabilidadeDATACRIACAO.Value := Now();
end;

procedure TdmHabilidade.qHabilidadeBeforePost(DataSet: TDataSet);
begin
  qHabilidadeUSUARIOALTERACAO.Value := fMain.Usuario;
  qHabilidadeDATAALTERACAO.Value := Now();
end;

procedure TdmHabilidade.qHabilidadeAfterScroll(DataSet: TDataSet);
begin
  if fCadastroHabilidade <> nil then
    fCadastroHabilidade.HabilitaDesabilitaCodigo;
end;

end.
