unit uVisaoComissao;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Buttons, Grids, DBGrids, JvExDBGrids,
  JvDBGrid, ExtCtrls, AdvGlowButton, AdvToolBar;

type
  TfVisaoComissao = class(TForm)
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btSair: TAdvGlowButton;
    Panel1: TPanel;
    gbProjetos: TGroupBox;
    AdvToolBar2: TAdvToolBar;
    btExcluirProjeto: TAdvGlowButton;
    dbProjeto: TJvDBGrid;
    Panel3: TPanel;
    Panel4: TPanel;
    pnl01: TPanel;
    pnl02: TPanel;
    pnl03: TPanel;
    pnl04: TPanel;
    pnl05: TPanel;
    pnl06: TPanel;
    pnl07: TPanel;
    pnl08: TPanel;
    pnl09: TPanel;
    pnl10: TPanel;
    pnl11: TPanel;
    pnl12: TPanel;
    Panel5: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    pnlAno: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    dsComissao: TDataSource;
    qComissao: TQuery;
    qComissaoCODCOLIGADA: TIntegerField;
    qComissaoIDCRMCOMISSAO: TIntegerField;
    qComissaoANO: TIntegerField;
    qComissaoMES: TIntegerField;
    qComissaoIDCRMCOLABORADOR: TIntegerField;
    qComissaoIDCRMTABELA: TIntegerField;
    qComissaoIDCRMTABELAFAIXA: TIntegerField;
    qComissaoVALOR: TFloatField;
    qComissaoNOMECOLABORADOR: TStringField;
    qComissaoNOMETABELA: TStringField;
    qComissaoFAIXA: TStringField;
    qAux: TQuery;
    qComissaoPERIODOINICIAL: TDateTimeField;
    qComissaoPERIODOFINAL: TDateTimeField;
    qComissaoQTDHORASTOTAL: TStringField;
    qComissaoQTDHORAS: TFloatField;
    lbTotalComissao: TLabel;
    Label1: TLabel;
    edFiltroColaborador: TEdit;
    btFiltroColaborador: TAdvGlowButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ChecaBotaoMes(Sender: TPanel);
    procedure pnl01Click(Sender: TObject);
    procedure pnl02Click(Sender: TObject);
    procedure pnl03Click(Sender: TObject);
    procedure pnl04Click(Sender: TObject);
    procedure pnl05Click(Sender: TObject);
    procedure pnl06Click(Sender: TObject);
    procedure pnl07Click(Sender: TObject);
    procedure pnl08Click(Sender: TObject);
    procedure pnl09Click(Sender: TObject);
    procedure pnl10Click(Sender: TObject);
    procedure pnl11Click(Sender: TObject);
    procedure pnl12Click(Sender: TObject);
    procedure CarregaComissoes(Ano: String; Mes: String);
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btExcluirProjetoClick(Sender: TObject);
    procedure qComissaoCalcFields(DataSet: TDataSet);
    procedure btFiltroColaboradorClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    var_Ano, var_Mes : String;
  end;

var
  fVisaoComissao: TfVisaoComissao;

implementation

uses uMain, uFuncCustom, uFiltroColaborador, uDM;

{$R *.dfm}

procedure TfVisaoComissao.CarregaComissoes(Ano, Mes: String);
var Valor : Real;
begin
  qComissao.Close;
  qComissao.SQL.Clear;
  qComissao.SQL.Add(' SELECT A.*, ' +
                    '        B.NOME NOMECOLABORADOR, ' +
                    '        C.DESCRICAO NOMETABELA, ' +
                    '        CAST(D.FAIXAINICIAL AS VARCHAR) + '' À '' + CAST(D.FAIXAFINAL AS VARCHAR) FAIXA ' +
                    '   FROM CRMCOMISSAO A LEFT OUTER JOIN CRMTABELAFAIXA D ON A.CODCOLIGADA = D.CODCOLIGADA AND A.IDCRMTABELAFAIXA = D.IDCRMTABELAFAIXA, ' +
                    '        CRMCOLABORADOR B, ' +
                    '        CRMTABELA C ' +
                    '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                    '    AND A.ANO = :ANO ' +
                    '    AND A.MES = :MES ' +
                    '    AND A.CODCOLIGADA = B.CODCOLIGADA ' +
                    '    AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ' +
                    '    AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                    '    AND A.IDCRMTABELA = C.IDCRMTABELA ');

  if Trim(DM.FiltroColaboradorGeral) <> '' then
    qComissao.SQL.Add(' AND A.IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGeral), 2, Length(Trim(DM.FiltroColaboradorGeral)) - 2) + ')');

  qComissao.SQL.Add(' ORDER BY A.CODCOLIGADA, B.NOME, A.PERIODOINICIAL ');

  qComissao.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;
  qComissao.ParamByName('ANO').AsInteger := StrToInt(Ano);
  qComissao.ParamByName('MES').AsInteger := StrToInt(Mes);
  qComissao.Open;

  qComissao.DisableControls;

  Valor := 0;

  while not qComissao.Eof do
  begin
    Valor := Valor + qComissaoVALOR.AsFloat;

    qComissao.Next;
  end;

  qComissao.First;
  qComissao.EnableControls;

  lbTotalComissao.Caption := 'Total de Comissões R$ ' + FormatFloat('###,###,##0.00', Valor);
end;

procedure TfVisaoComissao.ChecaBotaoMes(Sender: TPanel);
begin
  pnl01.BevelOuter := bvRaised;
  pnl01.Font.Color := $00003300;
  pnl02.BevelOuter := bvRaised;
  pnl02.Font.Color := $00003300;
  pnl03.BevelOuter := bvRaised;
  pnl03.Font.Color := $00003300;
  pnl04.BevelOuter := bvRaised;
  pnl04.Font.Color := $00003300;
  pnl05.BevelOuter := bvRaised;
  pnl05.Font.Color := $00003300;
  pnl06.BevelOuter := bvRaised;
  pnl06.Font.Color := $00003300;
  pnl07.BevelOuter := bvRaised;
  pnl07.Font.Color := $00003300;
  pnl08.BevelOuter := bvRaised;
  pnl08.Font.Color := $00003300;
  pnl09.BevelOuter := bvRaised;
  pnl09.Font.Color := $00003300;
  pnl10.BevelOuter := bvRaised;
  pnl10.Font.Color := $00003300;
  pnl11.BevelOuter := bvRaised;
  pnl11.Font.Color := $00003300;
  pnl12.BevelOuter := bvRaised;
  pnl12.Font.Color := $00003300;

  Sender.BevelOuter := bvLowered;
  Sender.Font.Color := $001DC921;
end;

procedure TfVisaoComissao.FormCreate(Sender: TObject);
begin
  var_Ano := FormatDateTime('YYYY', Date);
  var_Mes := FormatDateTime('MM', Date);
end;

procedure TfVisaoComissao.FormShow(Sender: TObject);
begin
  pnlAno.Caption := var_Ano;

  if var_Mes = '01' Then
    ChecaBotaoMes(pnl01)
  else if var_Mes = '02' then
    ChecaBotaoMes(pnl02)
  else if var_Mes = '03' then
    ChecaBotaoMes(pnl03)
  else if var_Mes = '04' then
    ChecaBotaoMes(pnl04)
  else if var_Mes = '05' then
    ChecaBotaoMes(pnl05)
  else if var_Mes = '06' then
    ChecaBotaoMes(pnl06)
  else if var_Mes = '07' then
    ChecaBotaoMes(pnl07)
  else if var_Mes = '08' then
    ChecaBotaoMes(pnl08)
  else if var_Mes = '09' then
    ChecaBotaoMes(pnl09)
  else if var_Mes = '10' then
    ChecaBotaoMes(pnl10)
  else if var_Mes = '11' then
    ChecaBotaoMes(pnl11)
  else if var_Mes = '12' then
    ChecaBotaoMes(pnl12);

  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl01Click(Sender: TObject);
begin
  var_Mes := '01';
  ChecaBotaoMes(pnl01);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl02Click(Sender: TObject);
begin
  var_Mes := '02';
  ChecaBotaoMes(pnl02);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl03Click(Sender: TObject);
begin
  var_Mes := '03';
  ChecaBotaoMes(pnl03);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl04Click(Sender: TObject);
begin
  var_Mes := '04';
  ChecaBotaoMes(pnl04);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl05Click(Sender: TObject);
begin
  var_Mes := '05';
  ChecaBotaoMes(pnl05);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl06Click(Sender: TObject);
begin
  var_Mes := '06';
  ChecaBotaoMes(pnl06);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl07Click(Sender: TObject);
begin
  var_Mes := '07';
  ChecaBotaoMes(pnl07);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl08Click(Sender: TObject);
begin
  var_Mes := '08';
  ChecaBotaoMes(pnl08);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl09Click(Sender: TObject);
begin
  var_Mes := '09';
  ChecaBotaoMes(pnl09);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl10Click(Sender: TObject);
begin
  var_Mes := '10';
  ChecaBotaoMes(pnl10);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl11Click(Sender: TObject);
begin
  var_Mes := '11';
  ChecaBotaoMes(pnl11);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.pnl12Click(Sender: TObject);
begin
  var_Mes := '12';
  ChecaBotaoMes(pnl12);
  CarregaComissoes(var_Ano, var_Mes);
end;

procedure TfVisaoComissao.btSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfVisaoComissao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  DM.FiltroColaboradorGeral := '';

  fVisaoComissao := Nil;
  Action := caFree;
end;

procedure TfVisaoComissao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
   btSairClick(Nil);
end;

procedure TfVisaoComissao.btExcluirProjetoClick(Sender: TObject);
begin
  if qComissao.IsEmpty then
    Exit;

  if Application.MessageBox('Deseja excluir esta comissão?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' DELETE FROM CRMCOMISSAO WHERE CODCOLIGADA = ' + IntToStr(qComissaoCODCOLIGADA.AsInteger) + ' AND IDCRMCOMISSAO = ' + IntToStr(qComissaoIDCRMCOMISSAO.AsInteger));
    qAux.ExecSQL;

    CarregaComissoes(var_Ano,var_Mes);
  end;
end;

procedure TfVisaoComissao.qComissaoCalcFields(DataSet: TDataSet);
begin
  qComissaoQTDHORASTOTAL.AsString := FormataHora(qComissaoQTDHORAS.AsFloat);
end;

procedure TfVisaoComissao.btFiltroColaboradorClick(Sender: TObject);
begin
  Application.CreateForm(TfFiltroColaborador, fFiltroColaborador);
  fFiltroColaborador.Tipo := 'GERAL';
  fFiltroColaborador.ShowModal;

  if Trim(DM.FiltroColaboradorGeral) <> '' then
    edFiltroColaborador.Text := 'Filtro Ativo'
  else
    edFiltroColaborador.Text := 'Todos';

  CarregaComissoes(var_Ano, var_Mes);
end;

end.
