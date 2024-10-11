unit uVisaoRat;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, StdCtrls, Mask, JvExMask,
  JvToolEdit, AdvToolBar, ExtCtrls, JvExExtCtrls, JvNetscapeSplitter,
  AdvGlowButton, DBTables, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, ImgList, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxImageComboBox, JvExControls, JvDBLookup, ComCtrls, Menus,
  JvExtComponent, JvCaptionPanel, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue;

type
  TfVisaoRat = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    Panel1: TPanel;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer2: TAdvToolBarContainer;
    ImageList1: TImageList;
    Label6: TLabel;
    Label1: TLabel;
    dtInicio: TJvDateEdit;
    Label2: TLabel;
    dtFim: TJvDateEdit;
    Label12: TLabel;
    edtCliente: TEdit;
    btPesquisar: TAdvGlowButton;
    AdvToolBarContainer1: TAdvToolBarContainer;
    sbAlteraColuna: TAdvGlowButton;
    sbExcluir: TAdvGlowButton;
    sbEditar: TAdvGlowButton;
    sbNovo: TAdvGlowButton;
    sbImprimirFatura: TAdvGlowButton;
    sbImprimirRat: TAdvGlowButton;
    Label11: TLabel;
    cbTipo: TcxImageComboBox;
    AdvToolBarContainer3: TAdvToolBarContainer;
    sbFaturarRat: TAdvGlowButton;
    sbGraficoHoras: TAdvGlowButton;
    Label10: TLabel;
    edtProjeto: TEdit;
    btPesquisaCliente: TAdvGlowButton;
    btPesquisaProjeto: TAdvGlowButton;
    sbEstornarRat: TAdvGlowButton;
    pgcPrincipal: TPageControl;
    tsRat: TTabSheet;
    Panel2: TPanel;
    jvsDetalhes: TJvNetscapeSplitter;
    Panel3: TPanel;
    Panel4: TPanel;
    Shape1: TShape;
    Label3: TLabel;
    dbRat: TJvDBGrid;
    panelInferior: TPanel;
    Shape3: TShape;
    lbTotalRat: TLabel;
    Image3: TImage;
    Image4: TImage;
    Label4: TLabel;
    Label7: TLabel;
    lbTotalRatSelecionado: TLabel;
    Panel7: TPanel;
    dbCliente: TJvDBGrid;
    Panel8: TPanel;
    Shape4: TShape;
    Label13: TLabel;
    Panel6: TPanel;
    lbTotalCliente: TLabel;
    lbAvisoFaturamento: TLabel;
    tsFatura: TTabSheet;
    Panel9: TPanel;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Panel10: TPanel;
    Panel11: TPanel;
    Shape5: TShape;
    Label14: TLabel;
    dbRatFatura: TJvDBGrid;
    Panel12: TPanel;
    Shape6: TShape;
    lbTotalRatFaturado: TLabel;
    Image7: TImage;
    Image8: TImage;
    Label18: TLabel;
    Label19: TLabel;
    Panel13: TPanel;
    dbFatura: TJvDBGrid;
    Panel14: TPanel;
    Shape8: TShape;
    Label21: TLabel;
    Panel15: TPanel;
    lbTotalFatura: TLabel;
    AdvGlowButton1: TAdvGlowButton;
    edFiltroColaborador: TEdit;
    btFiltroColaborador: TAdvGlowButton;
    Timer1: TTimer;
    Label5: TLabel;
    lcbFilial: TJvDBLookupCombo;
    ppmNaoFaturado: TPopupMenu;
    DesconsiderarRatFaturamento1: TMenuItem;
    ppmFaturado: TPopupMenu;
    DesconsiderarRatFaturamento2: TMenuItem;
    pnlMotivo: TJvCaptionPanel;
    AdvDockPanel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    Memo1: TMemo;
    N1: TMenuItem;
    EnviarRatviaemail1: TMenuItem;
    N2: TMenuItem;
    EnviarRatviaemail2: TMenuItem;
    ppmNaoFaturado2: TPopupMenu;
    MenuItem3: TMenuItem;
    ppmFaturado2: TPopupMenu;
    MenuItem4: TMenuItem;
    Label8: TLabel;
    cbHorasProjetos: TComboBox;
    cbCalculaResumoHoras: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure btPesquisarClick(Sender: TObject);
    procedure CarregaClientes;
    procedure CarregaFaturas;
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CarregaRats;
    procedure CarregaRatsFaturados;
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure sbNovoClick(Sender: TObject);
    procedure sbEditarClick(Sender: TObject);
    procedure sbExcluirClick(Sender: TObject);
    procedure dbRatDblClick(Sender: TObject);
    procedure dbRatDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    function RetornaRatsSelecionados: String;
    function RetornaRatsFaturasSelecionadas: String;
    procedure dbRatTitleClick(Column: TColumn);
    procedure dbClienteTitleClick(Column: TColumn);
    procedure sbImprimirFaturaClick(Sender: TObject);
    procedure sbImprimirRatClick(Sender: TObject);
    procedure sbFaturarRatClick(Sender: TObject);
    procedure edtProjetoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btPesquisaClienteClick(Sender: TObject);
    procedure btPesquisaProjetoClick(Sender: TObject);
    procedure dbRatCellClick(Column: TColumn);
    procedure sbEstornarRatClick(Sender: TObject);
    procedure dbRatKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    function RetornaRatsFatura(IdFatura: Integer): String;
    procedure dbRatFaturaDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure HabilitaFiltros;
    procedure dbClienteCellClick(Column: TColumn);
    procedure dbClienteKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbFaturaTitleClick(Column: TColumn);
    procedure dbRatFaturaTitleClick(Column: TColumn);
    procedure dbFaturaCellClick(Column: TColumn);
    procedure dbFaturaKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btFiltroColaboradorClick(Sender: TObject);
    procedure edFiltroColaboradorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Timer1Timer(Sender: TObject);
    procedure DesconsiderarRatFaturamento1Click(Sender: TObject);
    procedure DesconsiderarRatFaturamento2Click(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure Memo1KeyPress(Sender: TObject; var Key: Char);
    procedure Label1DblClick(Sender: TObject);
    procedure EnviarRatviaemail1Click(Sender: TObject);
    procedure EnviarRatviaemail2Click(Sender: TObject);
  private
    { Private declarations }
    Motivo : String;
    RatDiarioFaturando : Boolean;
  public
    { Public declarations }
    SqlWhere, SQLOrderCliente, SQLOrderRat, SQLOrderRatFatura, SQLOrderFatura : String;
    FlagCliente, FlagRat, FlagRatFatura, FlagFatura : Integer;
    DiferencaFilialRatSelecionada, DiferencaProjetoRatSelecionado,
    FiltradoCliente, FiltradoProjeto, Calcula, RatConsultorDiferenteSelecionado : Boolean;
  end;

var
  fVisaoRat: TfVisaoRat;
  cOrdem : String;

implementation

uses  uDM, uMain, uFuncCustom, DB, DateUtils, udmRat, uConfiguraColuna,
  uCadastroRat, uSelecionaFiltro, uFiltroFatura, uPesquisaDinamica,
  ActnList, uFiltroColaborador, udmSMTP, uRelatorioComissao,
  uRelatorioDespesas, uRelatorioRepasse, uParametroIntervaloPesquisa,
  uVisaoRatEnvioEmail;

{$R *.dfm}

procedure TfVisaoRat.FormCreate(Sender: TObject);
begin
  pgcPrincipal.ActivePageIndex := 0;
  lbAvisoFaturamento.Caption := '';
  Calcula := False;

  RatDiarioFaturando := False;
  RatConsultorDiferenteSelecionado := False;

  dtInicio.Date := Now;
  dtFim.Date := Now;

  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;

  Application.CreateForm(TdmRat, dmRat);
  Application.CreateForm(TdmSMTP, dmSMTP);
end;

procedure TfVisaoRat.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fVisaoRat );

  FreeAndNil(dmRat);

  if (fRelatorioRepasse = Nil) and (fRelatorioComissao = Nil) and (fRelatorioDespesas = Nil) then
    FreeAndNil(dmSMTP);

  fVisaoRat := nil;
  Action := caFree;
end;

procedure TfVisaoRat.FormShow(Sender: TObject);
var campo, ExibeInfoFaturamento : string;
    Inicio, Fim : TDate;
    i : Integer;
begin
  ExibeInfoFaturamento := UsuarioPermiteFaturamento;

  for i := 0 to Pred(dbFatura.Columns.Count) do
  begin
    if UpperCase(dbFatura.Columns[i].FieldName) = 'VALORTOTAL' then
      dbFatura.Columns[i].Visible := ExibeInfoFaturamento = 'S'
    else if UpperCase(dbFatura.Columns[i].FieldName) = 'VALORDESCONTO' then
      dbFatura.Columns[i].Visible := ExibeInfoFaturamento = 'S'
    else if UpperCase(dbFatura.Columns[i].FieldName) = 'VALORLIQUIDO' then
      dbFatura.Columns[i].Visible := ExibeInfoFaturamento = 'S';
  end;

  if Trim(DM.FiltroColaboradorGeral) <> '' then
    edFiltroColaborador.Text := 'Filtro Ativo'
  else
    edFiltroColaborador.Text := 'Todos';

  Ajustatela( fVisaoRat );

  CarregaGridj( dbRat );
  CarregaGridj( dbRatFatura );

//  cOrdem := OrdemGridj( dbVenda );

  sbNovo.Caption         := '';
  sbEditar.Caption       := '';
  sbExcluir.Caption      := '';
  sbAlteraColuna.Caption := '';

  sbImprimirFatura.Caption := 'Fatura';
  sbImprimirFatura.Enabled := UsuarioEmiteFatura = 'S';

  sbImprimirRat.Caption := 'Rat';

  sbFaturarRat.Caption := 'Faturar Rat(s)';
  sbEstornarRat.Caption := 'Estornar Fatura(s)';

//  btPesquisarClick( sender );

  DefineIntervaloPesquisa('F00028', 'PERIODORAT', Inicio, Fim, fMain.Usuario);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;

  pgcPrincipalChange(Nil);

  dtInicio.SetFocus;
end;

procedure TfVisaoRat.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_F5 then
     btPesquisarClick( sender )
  else if Key = VK_F2 then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F3 then
  begin
    if tsFatura.TabVisible then
    begin
      pgcPrincipal.ActivePageIndex := 1;
      pgcPrincipalChange(Nil);
    end;
  end
end;

procedure TfVisaoRat.FormKeyPress(Sender: TObject;
  var Key: Char);
begin
  if key = #27 then
  begin
    if pnlMotivo.Visible then
      btCancelarClick(Nil)
    else
      Self.Close;
  end;
end;

procedure TfVisaoRat.btPesquisarClick(Sender: TObject);
begin
  CarregaClientes;

  CarregaFaturas;
end;

procedure TfVisaoRat.CarregaClientes;
begin
  with dmRat do
  begin
    qCliente.Close;
    qCliente.SQL.Clear;

    FiltradoCliente := False;

    if Trim(edtCliente.Text) <> '' then
    begin
      qCliente.SQL.Add(' SELECT * FROM CRMCLIENTE WHERE 1 = 1 AND NOME LIKE ''%' + Trim(edtCliente.Text) + '%'' ');
      FiltradoCliente := True;
    end
    else
      qCliente.SQL.Add(' SELECT * FROM CRMCLIENTE WHERE 1 = 1 ');

    if Trim(edtCliente.Text) <> '%' then
      qCliente.SQL.Add(' AND IDCRMCLIENTE IN (SELECT IDCRMCLIENTE FROM CRMRAT WHERE DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)) + ' AND STATUS = ''N'' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ')');

    if lcbFilial.Text <> '' then
      qCliente.SQL.Add(' AND IDCRMCLIENTE IN (SELECT A.IDCRMCLIENTE FROM CRMRAT A WHERE A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)) + ' AND A.STATUS = ''N'' AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                       '                        AND A.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE IDCRMFILIAL = ' + lcbFilial.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '))');

    if Trim(DM.FiltroColaboradorGeral) <> '' then
      qCliente.SQL.Add(' AND IDCRMCLIENTE IN (SELECT IDCRMCLIENTE FROM CRMRAT WHERE DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)) + ' AND STATUS = ''N'' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                       ' AND IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGeral), 2, Length(Trim(DM.FiltroColaboradorGeral)) - 2) + ')' + ')');

//    if lcbFilial.Text <> '' then
//      qCliente.SQL.Add(' AND IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE IDCRMFILIAL = ' + lcbFilial.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '');

    if Trim(DM.FiltroColaboradorCliente) <> '' then
      qCliente.SQL.Add(' AND IDCRMCLIENTE IN (' + DM.FiltroColaboradorCliente + ')');

    if SQLOrderCliente = '' then
      qCliente.SQL.Add(' ORDER BY IDCRMCLIENTE ')
    else
      qCliente.SQL.Add(SQLOrderCliente);

    qCliente.Open;

    if (qCliente.IsEmpty) and (Trim(edtCliente.Text) <> '') then
    begin
      qCliente.Close;
      qCliente.SQL.Clear;

      FiltradoCliente := False;

      if Trim(edtCliente.Text) <> '' then
      begin
        qCliente.SQL.Add(' SELECT * FROM CRMCLIENTE WHERE 1 = 1 AND NOME LIKE ''%' + Trim(edtCliente.Text) + '%'' ');
        FiltradoCliente := True;
      end
      else
        qCliente.SQL.Add(' SELECT * FROM CRMCLIENTE WHERE 1 = 1 ');

      if Trim(DM.FiltroColaboradorGeral) <> '' then
        qCliente.SQL.Add(' AND IDCRMCLIENTE IN (SELECT IDCRMCLIENTE FROM CRMRAT WHERE DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)) + ' AND STATUS = ''N'' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                         ' AND IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGeral), 2, Length(Trim(DM.FiltroColaboradorGeral)) - 2) + ')' + ')');

      if lcbFilial.Text <> '' then
        qCliente.SQL.Add(' AND IDCRMCLIENTE IN (SELECT A.IDCRMCLIENTE FROM CRMRAT A WHERE A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)) + ' AND A.STATUS = ''N'' AND A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                         '                        AND A.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE IDCRMFILIAL = ' + lcbFilial.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + '))');

      if Trim(DM.FiltroColaboradorCliente) <> '' then
        qCliente.SQL.Add(' AND IDCRMCLIENTE IN (' + DM.FiltroColaboradorCliente + ')');

//      if lcbFilial.Text <> '' then
//        qCliente.SQL.Add(' AND IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE IDCRMFILIAL = ' + lcbFilial.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ')');

      if SQLOrderCliente = '' then
        qCliente.SQL.Add(' ORDER BY IDCRMCLIENTE ')
      else
        qCliente.SQL.Add(SQLOrderCliente);

      qCliente.Open;
    end;

    if qCliente.IsEmpty then    
      qClienteAfterScroll(Nil);
  end;
end;

procedure TfVisaoRat.edtClienteKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    btPesquisarClick(Nil);
end;

procedure TfVisaoRat.CarregaRats;
begin
  with dmRat do
  begin
    qVisaoRat.Close;
    qVisaoRat.SQL.Clear;
    qVisaoRat.SQL.Add(SQLRat);

    qVisaoRat.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));

    if Trim(DM.FiltroColaboradorGeral) <> '' then
      qVisaoRat.SQL.Add(' AND A.IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGeral), 2, Length(Trim(DM.FiltroColaboradorGeral)) - 2) + ')');

    if lcbFilial.Text <> '' then
      qVisaoRat.SQL.Add(' AND A.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE IDCRMFILIAL = ' + lcbFilial.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ')');

    if Trim(qClienteIDCRMCLIENTE.AsString) <> '' then
      qVisaoRat.SQL.Add(' AND A.IDCRMCLIENTE = ' + qClienteIDCRMCLIENTE.AsString);

    qVisaoRat.SQL.Add(' AND A.STATUS = ''N'' ');

    if cbTipo.ItemIndex = 1 then
      qVisaoRat.SQL.Add(' AND A.TIPO = ''E'' ')
    else if cbTipo.ItemIndex = 2 then
      qVisaoRat.SQL.Add(' AND A.TIPO = ''I'' ');

   if cbHorasProjetos.ItemIndex = 1 then
     qVisaoRat.SQL.Add(' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )' )
   else if cbHorasProjetos.ItemIndex = 2 then
     qVisaoRat.SQL.Add(' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )' );

    FiltradoProjeto := False;
    
    if Trim(edtProjeto.Text) <> '' then
    begin
      FiltradoProjeto := True;
      qVisaoRat.SQL.Add(' AND D.NOME LIKE ''%' + Trim(edtProjeto.Text) + '%'' ');
    end;

    if ( SqlWhere <> '' ) then
      qVisaoRat.SQL.Add( 'AND ' + SqlWhere );

    if ( qCliente.IsEmpty ) then
      qVisaoRat.SQL.Add( 'AND 1 = 2 ' );

    if (Pos('KMDESLOCAMENTO', SqlOrderRat) <> 0) and (Pos('DESC', SqlOrderRat) <> 0) then
      SqlOrderRat := 'ORDER BY A.KMDESLOCAMENTO DESC'
    else if (Pos('KMDESLOCAMENTO', SqlOrderRat) <> 0) then
      SqlOrderRat := 'ORDER BY A.KMDESLOCAMENTO';

    if ( SqlOrderRat <> '' ) then
      qVisaoRat.SQL.Add( SqlOrderRat );

    qVisaoRat.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qVisaoRat.Open;

    if qVisaoRat.IsEmpty then
      qVisaoRatAfterScroll(Nil);
  end;

  lbTotalRatSelecionado.Caption := '0 Rat(s) selecionado(s) totalizando 00:00 hora(s)';
end;

procedure TfVisaoRat.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbRat;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoRat.sbNovoClick(Sender: TObject);
begin
  if fCadastroRat = nil then
  begin
    dmRat.qRat.Append;
    Application.CreateForm(TfCadastroRat, fCadastroRat);
    fCadastroRat.Show;
    fMain.AdicionaMenu( fCadastroRat );
  end
  else
    fCadastroRat.Show;
end;

procedure TfVisaoRat.sbEditarClick(Sender: TObject);
begin
  with dmRat do
  begin
    if qVisaoRat.IsEmpty then
      Exit;
  end;

  if ((UpperCase(dmRat.qVisaoRatUSUARIOCRIACAO.Value) <> UpperCase(fMain.Usuario)) and (UsuarioAlteraRatdeOutros = 'N') and (not ColaboradorAgregado(RetornaColaboradorUsuario, dmRat.qVisaoRatIDCRMCOLABORADOR.AsInteger))) then
  begin
    Application.MessageBox('Atenção, usuário sem permissão' + #13 +
                           'para alterar Rat de outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if fCadastroRat = nil then
  begin
    dmRat.qRat.Edit;
    Application.CreateForm(TfCadastroRat, fCadastroRat);
    fCadastroRat.Show;
    fMain.AdicionaMenu( fCadastroRat );
  end
  else
    fCadastroRat.Show;
end;

procedure TfVisaoRat.sbExcluirClick(Sender: TObject);
var Registro : TBookmark;
begin
  if dmRat.qVisaoRat.Eof then
    Exit;

  if ((UpperCase(dmRat.qVisaoRatUSUARIOCRIACAO.Value) <> UpperCase(fMain.Usuario)) and (UsuarioAlteraRatdeOutros = 'N') and (not ColaboradorAgregado(RetornaColaboradorUsuario, dmRat.qVisaoRatIDCRMCOLABORADOR.AsInteger))) then
  begin
    Application.MessageBox('Atenção, usuário sem permissão' + #13 +
                           'para excluir Rat de outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      with dmRat do
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add('DELETE FROM CRMRATITEM WHERE CODCOLIGADA = ' + qVisaoRatCODCOLIGADA.AsString + ' AND IDCRMRAT = ' + qVisaoRatIDCRMRAT.AsString);
        qAux.ExecSQL;

        qRat.Delete;

        Registro := qCliente.GetBookmark;
      end;

      btPesquisarClick(Nil);

      dmRat.qCliente.GotoBookmark(Registro);
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoRat.dbRatDblClick(Sender: TObject);
begin
  if (fMain.A090104.Enabled) then
    sbEditarClick(Nil);
end;

procedure TfVisaoRat.dbRatDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmRat.qVisaoRat.IsEmpty then
    Exit;

  if (dmRat.qVisaoRatRATFATURA.Value = 'N') and (UsuarioAlteraRatdeOutros = 'S') then
  begin
    dbRat.Canvas.Brush.Color := $004A4AFF;
    dbRat.Canvas.Font.Color := clBlack;

    dbRat.DefaultDrawDataCell(Rect, dbRat.columns[datacol].field, State);
  end;

  if UpperCase(Column.Field.FieldName) = 'TIPO' then
  begin
    if dmRat.qVisaoRat.FieldByName('TIPO').AsString = 'I' then
    begin
      dbRat.Canvas.FillRect(Rect);
      ImageList1.Draw(dbRat.Canvas, Rect.Left + 7 , Rect.Top + 1, 7);
    end
    else if dmRat.qVisaoRat.FieldByName('TIPO').AsString = 'E' then
    begin
      dbRat.Canvas.FillRect(Rect);
      ImageList1.Draw(dbRat.Canvas, Rect.Left + 7 , Rect.Top + 1, 6);
    end;
  end;
end;

function TfVisaoRat.RetornaRatsSelecionados: String;
var i : Integer;
begin
  RatDiarioFaturando := False;
  RatConsultorDiferenteSelecionado := False;

  with dmRat do
  begin
    if pgcPrincipal.ActivePageIndex = 0 then
    begin
      for i := 0 to Pred(dbRat.SelectedRows.Count) do
      begin
        qVisaoRat.GotoBookmark(Pointer(dbRat.SelectedRows.Items[i]));

        if FormatDateTime('DD/MM/YYYY', qVisaoRatDATA.AsDateTime) = FormatDateTime('DD/MM/YYYY', Now) then
          RatDiarioFaturando := True;

        if RetornaColaboradorUsuario <> qVisaoRatIDCRMCOLABORADOR.AsInteger then
          RatConsultorDiferenteSelecionado := True;

        if Result = '' then
          Result := qVisaoRatIDCRMRAT.AsString
        else
          Result := Result + ', ' + qVisaoRatIDCRMRAT.AsString;
      end;
    end
    else if pgcPrincipal.ActivePageIndex = 1 then
    begin
      for i := 0 to Pred(dbRatFatura.SelectedRows.Count) do
      begin
        qVisaoRatFaturado.GotoBookmark(Pointer(dbRatFatura.SelectedRows.Items[i]));

        if FormatDateTime('DD/MM/YYYY', qVisaoRatFaturadoDATA.AsDateTime) = FormatDateTime('DD/MM/YYYY', Now) then
          RatDiarioFaturando := True;

        if RetornaColaboradorUsuario <> qVisaoRatFaturadoIDCRMCOLABORADOR.AsInteger then
          RatConsultorDiferenteSelecionado := True;

        if Result = '' then
          Result := qVisaoRatFaturadoIDCRMRAT.AsString
        else
          Result := Result + ', ' + qVisaoRatFaturadoIDCRMRAT.AsString;
      end;
    end;
  end;
end;

procedure TfVisaoRat.dbRatTitleClick(Column: TColumn);
var i, idColuna: integer;
    Campo : String;
begin
  //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;

   Campo := Column.FieldName;

   if UpperCase(Campo) = 'TIPO' then
     Campo := 'A.' + Campo
   else if UpperCase(Campo) = 'HORASTOTAL' then
     Campo := 'A.QTDHORAS'
   else if UpperCase(Campo) = 'HORASTRANSLADO' then
     Campo := 'A.QTDHORASTRANSLADO';

   if flagRat = 1 then
   begin
     with dmRat do
     begin
       sqlOrderRat := ' ORDER BY ' + Campo;
       flagRat:= 0;
     end;
   end
   else
   if flagRat = 0 then
   begin
     with dmRat do
     begin
       sqlOrderRat := ' ORDER BY ' + Campo + ' DESC';
       flagRat := 1;
     end;
   end;

   For i := 0 to dbRat.Columns.Count -1 do
     dbRat.Columns[i].Title.Font.Color := clNavy;

   dbRat.Columns[IdColuna].Title.Font.Color := clRed;

   CarregaRats;
end;

procedure TfVisaoRat.dbClienteTitleClick(Column: TColumn);
var i, idColuna: integer;
begin
  //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;

   if flagCliente = 1 then
   begin
     with dmRat do
     begin
       sqlOrderCliente := ' ORDER BY ' + Column.FieldName;
       flagCliente := 0;
     end;
   end
   else
   if flagCliente = 0 then
   begin
     with dmRat do
     begin
       sqlOrderCliente := ' ORDER BY ' + Column.FieldName + ' DESC';
       flagCliente := 1;
     end;
   end;

   For i := 0 to dbCliente.Columns.Count -1 do
     dbCliente.Columns[i].Title.Font.Color := clNavy;

   dbCliente.Columns[IdColuna].Title.Font.Color := clRed;

   CarregaClientes;

   SalvaGridj( dbCliente, true, flagCliente );
end;

procedure TfVisaoRat.sbImprimirFaturaClick(Sender: TObject);
begin
  if UsuarioPermiteFaturamento <> 'S' then
    Exit;

  dmRat.impressaoPrevisao := True;

  if pgcPrincipal.ActivePageIndex = 0 then
  begin
    if dbRat.SelectedRows.Count = 0 then
      Application.MessageBox('Favor selecionar o(s) Rat(s) para impressão!', 'CRMi', MB_ICONINFORMATION)
    else
    begin
      Application.CreateForm(TfFiltroFatura, fFiltroFatura);

      try
        fFiltroFatura.edDesconto.Text := FormatFloat('###,###,##0.00', fFiltroFatura.RetornaDespesasNaoRepassadas(RetornaRatsSelecionados));
      except
        fFiltroFatura.edDesconto.Text := '0';
      end;

      fFiltroFatura.ShowModal;
    end;
  end
  else if pgcPrincipal.ActivePageIndex = 1 then
  begin
    if dbFatura.SelectedRows.Count = 0 then
      Application.MessageBox('Favor selecionar a(s) Fatura(s) para impressão!', 'CRMi', MB_ICONINFORMATION)
    else
    begin
      Application.CreateForm(TfFiltroFatura, fFiltroFatura);
      fFiltroFatura.ShowModal;
    end;
  end;
  
  dmRat.impressaoPrevisao := False;
end;

procedure TfVisaoRat.sbImprimirRatClick(Sender: TObject);
var AuxRatsSelecionados : String;
begin
  if pgcPrincipal.ActivePageIndex = 0 then
  begin
    if dbRat.SelectedRows.Count = 0 then
      Application.MessageBox('Favor selecionar o(s) Rat(s) para impressão!', 'CRMi', MB_ICONINFORMATION)
    else
    begin
      AuxRatsSelecionados := RetornaRatsSelecionados;

      if (UsuarioAlteraRatdeOutros <> 'S') and (RatConsultorDiferenteSelecionado) and (not ColaboradorAgregado(RetornaColaboradorUsuario, dmRat.qVisaoRatIDCRMCOLABORADOR.AsInteger)) then
      begin
        Application.MessageBox('Atenção, você não tem permissão para' + #13 +
                               'imprimir rats de outros consultores!', 'CRMi', MB_ICONWARNING);
        Abort;
      end;

      with dmRat do
      begin
        qRelRat.Close;
        qRelRat.SQL.Clear;
        qRelRat.SQL.Add('  SELECT A.*, ' +
                        '         ISNULL(A.HORARIOTRANSLADO, 0) TRANSLADO, ' +
                        '         C.DESCRICAO, ' +
                        '         CASE ' +
                        '           WHEN A.TIPO = ''I'' THEN ' +
                        '             ''INTERNO'' ' +
                        '           ELSE ' +
                        '             ''EXTERNO'' ' +
                        '         END TIPORATEI, ' +
                        '         CAST(A.IDCRMRAT AS VARCHAR) + ''/'' + CAST(YEAR(A.DATA) AS VARCHAR) NUMERORAT, ' +
                        '         (SELECT B.NOME FROM CRMCLIENTE B WHERE B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMCLIENTE = A.IDCRMCLIENTE) NOMECLIENTE, ' +
                        '         (SELECT D.NOME FROM CRMCOLABORADOR D WHERE D.CODCOLIGADA = A.CODCOLIGADA AND D.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR) NOMECOLABORADOR, ' +
                        '         (SELECT NOME FROM CRMPROJETO WHERE CODCOLIGADA = A.CODCOLIGADA AND IDCRMPROJETO = A.IDCRMPROJETO) NOMEPROJETO ' +
                        '  FROM CRMRAT A LEFT OUTER JOIN CRMRATITEM C ON A.IDCRMRAT = C.IDCRMRAT AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                        ' WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                        ' AND A.IDCRMRAT IN (' + AuxRatsSelecionados + ')');
        qRelRat.Open;

        if not qRelRat.IsEmpty then
          try
            pprRat.PrintReport;
          except on e: exception do
            Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
          end;
      end;
    end;
  end
  else if pgcPrincipal.ActivePageIndex = 1 then
  begin
    if dbRatFatura.SelectedRows.Count = 0 then
      Application.MessageBox('Favor selecionar o(s) Rat(s) para impressão!', 'CRMi', MB_ICONINFORMATION)
    else
    begin
      AuxRatsSelecionados := RetornaRatsSelecionados;

      if (UsuarioAlteraRatdeOutros <> 'S') and (RatConsultorDiferenteSelecionado) and (not ColaboradorAgregado(RetornaColaboradorUsuario, dmRat.qVisaoRatIDCRMCOLABORADOR.AsInteger)) then
      begin
        Application.MessageBox('Atenção, você não tem permissão para' + #13 +
                               'imprimir rats de outros consultores!', 'CRMi', MB_ICONWARNING);
        Abort;
      end;

      with dmRat do
      begin
        qRelRat.Close;
        qRelRat.SQL.Clear;
        qRelRat.SQL.Add('  SELECT A.*, C.DESCRICAO, ' +
                        '         ISNULL(A.HORARIOTRANSLADO, 0) TRANSLADO, ' +
                        '         CASE ' +
                        '           WHEN A.TIPO = ''I'' THEN ' +
                        '             ''INTERNO'' ' +
                        '           ELSE ' +
                        '             ''EXTERNO'' ' +
                        '         END TIPORATEI, ' +
                        '         CAST(A.IDCRMRAT AS VARCHAR) + ''/'' + CAST(YEAR(A.DATA) AS VARCHAR) NUMERORAT, ' +
                        '         (SELECT B.NOME FROM CRMCLIENTE B WHERE B.CODCOLIGADA = A.CODCOLIGADA AND B.IDCRMCLIENTE = A.IDCRMCLIENTE) NOMECLIENTE, ' +
                        '         (SELECT D.NOME FROM CRMCOLABORADOR D WHERE D.CODCOLIGADA = A.CODCOLIGADA AND D.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR) NOMECOLABORADOR, ' +
                        '         (SELECT NOME FROM CRMPROJETO WHERE CODCOLIGADA = A.CODCOLIGADA AND IDCRMPROJETO = A.IDCRMPROJETO) NOMEPROJETO ' +
                        '  FROM CRMRAT A LEFT OUTER JOIN CRMRATITEM C ON A.IDCRMRAT = C.IDCRMRAT AND A.CODCOLIGADA = C.CODCOLIGADA ' +
                        ' WHERE A.CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                        ' AND A.IDCRMRAT IN (' + AuxRatsSelecionados + ')');
        qRelRat.Open;

        if not qRelRat.IsEmpty then
          try
            pprRat.PrintReport;
          except on e: exception do
            Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
          end;
      end;
    end;
  end;
end;

procedure TfVisaoRat.sbFaturarRatClick(Sender: TObject);
var RatsSelecionados, campoCliente : String;
begin
  if dmRat.qRat.RecordCount = 0 then
    Exit;

  if dbRat.SelectedRows.Count = 0 then
  begin
    Application.MessageBox('Favor selecionar o(s) Rat(s) para faturamento!', 'CRMi', MB_ICONINFORMATION);
    Exit;
  end;

  RatsSelecionados := RetornaRatsSelecionados;

  if Application.MessageBox('Confirma o faturamento do(s) Rat(s) selecionado(s)?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit
  else
  begin
    with dmRat do
    begin
      RatsSelecionados := RetornaRatsSelecionados;

      if RatDiarioFaturando then
      begin
        if Application.MessageBox('Existem rats da data de hoje que ainda podem estar' + #13 +
                                  'em andamento! Deseja continuar o processo de faturamento?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
          Abort;
      end;

      Application.CreateForm(TfFiltroFatura, fFiltroFatura);
      fFiltroFatura.RatsSelecionados := RatsSelecionados;
      fFiltroFatura.Faturando := True; 
      fFiltroFatura.ExecSP := False;

      try
        fFiltroFatura.edDesconto.Text := FormatFloat('###,###,##0.00', fFiltroFatura.RetornaDespesasNaoRepassadas(fFiltroFatura.RatsSelecionados));
      except
        fFiltroFatura.edDesconto.Text := '0';
      end;

      fFiltroFatura.ShowModal;
    end;

    campoCliente := IntToStr(dmRat.qRatIDCRMCLIENTE.Value);

    btPesquisarClick(Nil);

    dmRat.qCliente.Locate('IDCRMCLIENTE;CODCOLIGADA', VarArrayOf([campoCliente, fMain.Empresa]), [loCaseInsensitive, loPartialKey]);
  end;
end;

procedure TfVisaoRat.edtProjetoKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    btPesquisarClick(Nil);
end;

procedure TfVisaoRat.btPesquisaClienteClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Cliente', [rfReplaceAll]);
    TipoPesquisa := 'CLIENTE';
    ShowModal;
  end;
end;

procedure TfVisaoRat.btPesquisaProjetoClick(Sender: TObject);
begin
  Application.CreateForm(TfPesquisaDinamica, fPesquisaDinamica);

  with fPesquisaDinamica do
  begin
    Caption := StringReplace(Caption, '_DINAMICO_', 'Projeto', [rfReplaceAll]);
    TipoPesquisa := 'PROJETO';
    ShowModal;
  end;
end;

procedure TfVisaoRat.dbRatCellClick(Column: TColumn);
var QuantidadeHoras, QuantidadeHorasTotal : Real;
    TotalHorasExibicao, FilialColaboradorSelecionada, ProjetoSelecionado : String;
    i : Integer;
    Registro : TBookMark;
begin
  sbFaturarRat.Enabled := (UsuarioPermiteFaturamento = 'S') and (fMain.A090109.Enabled);
  sbImprimirFatura.Enabled := (UsuarioPermiteFaturamento = 'S') and (fMain.A090109.Enabled);

  if not cbCalculaResumoHoras.Checked = True then
    Exit;

  sbFaturarRat.Enabled := False;
  sbImprimirFatura.Enabled := False;

  Timer1.Enabled := False;
  Timer1.Enabled := True;

  if not Calcula then
    Exit
  else
    Calcula := False;

  FilialColaboradorSelecionada := ';';
  ProjetoSelecionado := ';';

  dmRat.qVisaoRat.DisableControls;
  Registro := dmRat.qVisaoRat.GetBookmark;

  QuantidadeHoras := 0;
  QuantidadeHorasTotal := 0;

  for i := 0 to Pred(dbRat.SelectedRows.Count) do
  begin
    dmRat.qVisaoRat.GotoBookmark(Pointer(dbRat.SelectedRows.Items[i]));

    if Pos(';' + dmRat.qVisaoRatFILIALCOLABORADOR.AsString + ';', FilialColaboradorSelecionada) = 0 then
      FilialColaboradorSelecionada := FilialColaboradorSelecionada + dmRat.qVisaoRatFILIALCOLABORADOR.AsString + ';';

    if Pos(';' + dmRat.qVisaoRatIDCRMPROJETO.AsString + ';', ProjetoSelecionado) = 0 then
      ProjetoSelecionado := ProjetoSelecionado + dmRat.qVisaoRatIDCRMPROJETO.AsString + ';';

    FormataHorario(dmRat.qVisaoRatHORAINICIO.Value, dmRat.qVisaoRatINTERVALO.Value, dmRat.qVisaoRatHORAFIM.Value, QuantidadeHoras, dmRat.qVisaoRatHORARIOTRANSLADO.Value);

    QuantidadeHorasTotal := QuantidadeHorasTotal + QuantidadeHoras;
  end;

  Delete(FilialColaboradorSelecionada, 1, 1);
  Delete(ProjetoSelecionado, 1, 1);

  Delete(FilialColaboradorSelecionada, Length(FilialColaboradorSelecionada), 1);
  Delete(ProjetoSelecionado, Length(ProjetoSelecionado), 1);

  if (Pos(';', FilialColaboradorSelecionada) <> 0) and (Pos(';', ProjetoSelecionado) <> 0) then
  begin
    lbAvisoFaturamento.Caption := 'Atenção, Rat(s) de diferentes Filial(is) e Projet(s) selecionado(s)!';

    DiferencaFilialRatSelecionada := True;
    DiferencaProjetoRatSelecionado := True;
  end
  else if (Pos(';', FilialColaboradorSelecionada) <> 0) then
  begin
    lbAvisoFaturamento.Caption := 'Atenção, Rat(s) de diferentes Filial(is) selecionado(s)!';

    DiferencaFilialRatSelecionada := True;
    DiferencaProjetoRatSelecionado := False;
  end
  else if (Pos(';', ProjetoSelecionado) <> 0) then
  begin
    lbAvisoFaturamento.Caption := 'Atenção, Rat(s) de diferentes Projeto(s) selecionado(s)!';

    DiferencaFilialRatSelecionada := False;
    DiferencaProjetoRatSelecionado := True;
  end
  else
  begin
    lbAvisoFaturamento.Caption := '';

    DiferencaFilialRatSelecionada := False;
    DiferencaProjetoRatSelecionado := False;
  end;

  dmRat.qVisaoRat.GotoBookmark(Registro);
  dmRat.qVisaoRat.EnableControls;

  //if Frac(QuantidadeHorasTotal ) = 0.00 then
    //TotalHorasExibicao := FloatToStr(QuantidadeHorasTotal) + ':00'
  //else
    //TotalHorasExibicao := FloatToStr(Trunc(QuantidadeHorasTotal)) + ':30';

  TotalHorasExibicao := FormataHora(QuantidadeHorasTotal);

  if fVisaoRat <> Nil then
    fVisaoRat.lbTotalRatSelecionado.Caption := IntToStr(dbRat.SelectedRows.Count) + ' Rat(s) selecionado(s) totalizando ' + TotalHorasExibicao + ' hora(s)';

// sbFaturarRat.Enabled := (not DiferencaFilialRatSelecionada) and (not DiferencaProjetoRatSelecionado) and (UsuarioPermiteFaturamento = 'S') and (fMain.A090109.Enabled);
//  sbImprimirFatura.Enabled := (not DiferencaFilialRatSelecionada) and (not DiferencaProjetoRatSelecionado) and (UsuarioPermiteFaturamento = 'S') and (fMain.A090109.Enabled);
  sbFaturarRat.Enabled := (not DiferencaProjetoRatSelecionado) and (UsuarioPermiteFaturamento = 'S') and (fMain.A090109.Enabled);
  sbImprimirFatura.Enabled := (not DiferencaProjetoRatSelecionado) and (UsuarioPermiteFaturamento = 'S') and (fMain.A090109.Enabled);

  Timer1.Enabled := False;
end;

procedure TfVisaoRat.sbEstornarRatClick(Sender: TObject);
var RatsSelecionados : String;
begin
  if dmRat.qFatura.RecordCount = 0 then
    Exit;

  if dbFatura.SelectedRows.Count = 0 then
  begin
    Application.MessageBox('Favor selecionar a(s) Fatura(s) para estorno!', 'CRMi', MB_ICONINFORMATION);
    Exit;
  end;

  RatsSelecionados := RetornaRatsFaturasSelecionadas;

  if Application.MessageBox('Confirma o estorno da(s) Fatura(s) selecionada(s)?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit
  else
  begin
    with dmRat do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMRAT SET STATUS = ''N'', ' +
                   '                   IDCRMFATURA = NULL, ' +
                   '                   USUARIOFATURAMENTO = NULL, ' +
                   '                   DATAFATURAMENTO = NULL, ' +
                   '                   PORCENTAGEMIMPOSTO = NULL, ' +
                   '                   VALORIMPOSTO = NULL, ' +
                   '                   CUSTOHORA = NULL, ' +
                   '                   VALORHORAS = NULL, ' +
                   '                   VALORLIQUIDO = NULL ' +
                   ' WHERE STATUS = ''F'' ' +
                   '   AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '   AND IDCRMRAT IN ( ' + RatsSelecionados + ' )');
      qAux.ExecSQL;

      // chamada da stored procedure SP_MANAGER_ESTORNO_FATURA
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' EXEC SP_MANAGER_ESTORNO_FATURA  ' + qFaturaIDCRMFATURA.AsString);
      try
        qAux.ExecSQL;
      except
        qAux.Close;
      end;

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' DELETE FROM CRMFATURA ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '   AND IDCRMFATURA = ' + qFaturaIDCRMFATURA.AsString);
      qAux.ExecSQL;
    end;

    Application.MessageBox('Fatura(s) estornada(s) com sucesso!', 'CRMi', MB_ICONINFORMATION);


    btPesquisarClick(Nil);
  end;
end;

procedure TfVisaoRat.dbRatKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  dbRatCellClick(Nil);
end;

function TfVisaoRat.RetornaRatsFatura(IdFatura: Integer): String;
begin
  with dmRat do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMFATURA WHERE IDCRMFATURA = ' + IntToStr(IdFatura) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    if fFiltroFatura <> Nil then
    begin
      fFiltroFatura.dtDataVencimento.DateTime := qAux.FieldByName('DATAVENCIMENTO').AsDateTime;
      fFiltroFatura.edDesconto.Text := FloatToStr(qAux.FieldByName('VALORDESCONTO').AsFloat);
      fFiltroFatura.edDescontoExit(Nil);
    end;

    while not qAux.Eof do
    begin
      if Result = '' then
        Result := qAux.FieldByName('IDCRMRAT').AsString
      else
        Result := Result + ', ' + qAux.FieldByName('IDCRMRAT').AsString;

      qAux.Next;
    end;
  end;
end;

procedure TfVisaoRat.CarregaRatsFaturados;
begin
  with dmRat do
  begin
    qVisaoRatFaturado.Close;
    qVisaoRatFaturado.SQL.Clear;
    qVisaoRatFaturado.SQL.Add(SQLRat);

//    qVisaoRatFaturado.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));
    qVisaoRatFaturado.SQL.Add(' AND A.STATUS = ''F'' ');

    if cbHorasProjetos.ItemIndex = 1 then
     qVisaoRatFaturado.SQL.Add(' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )' )
   else if cbHorasProjetos.ItemIndex = 2 then
     qVisaoRatFaturado.SQL.Add(' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )' );

    if ( qFatura.IsEmpty ) then
      qVisaoRatFaturado.SQL.Add( 'AND 1 = 2 ' )
    else
      qVisaoRatFaturado.SQL.Add( 'AND A.IDCRMFATURA = ' + qFaturaIDCRMFATURA.AsString );

//    if lcbFilial.Text <> '' then
//      qVisaoRatFaturado.SQL.Add(' AND A.IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE IDCRMFILIAL = ' + lcbFilial.KeyValue + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ')');

    if (Pos('KMDESLOCAMENTO', SqlOrderRatFatura) <> 0) and (Pos('DESC', SqlOrderRatFatura) <> 0) then
      SqlOrderRatFatura := 'ORDER BY A.KMDESLOCAMENTO DESC'
    else if (Pos('KMDESLOCAMENTO', SqlOrderRat) <> 0) then
      SqlOrderRatFatura := 'ORDER BY A.KMDESLOCAMENTO';

    if ( SqlOrderRatFatura <> '' ) then
      qVisaoRatFaturado.SQL.Add( SqlOrderRatFatura );

    qVisaoRatFaturado.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qVisaoRatFaturado.Open;

//    if qVisaoRatFaturado.IsEmpty then
//      qVisaoRatFaturadoAfterScroll(Nil);
  end;

//  lbTotalRatSelecionado.Caption := '0 Rat(s) selecionado(s) totalizando 00:00 hora(s)';
end;

procedure TfVisaoRat.dbRatFaturaDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmRat.qVisaoRatFaturado.IsEmpty then
    Exit;

  if (dmRat.qVisaoRatFaturadoRATFATURA.Value = 'N') and (UsuarioAlteraRatdeOutros = 'S') then
  begin
    dbRatFatura.Canvas.Brush.Color := $004A4AFF;
    dbRatFatura.Canvas.Font.Color := clBlack;

    dbRatFatura.DefaultDrawDataCell(Rect, dbRatFatura.columns[datacol].field, State);
  end;

  if UpperCase(Column.Field.FieldName) = 'TIPO' then
  begin
    if dmRat.qVisaoRatFaturado.FieldByName('TIPO').AsString = 'I' then
    begin
      dbRatFatura.Canvas.FillRect(Rect);
      ImageList1.Draw(dbRatFatura.Canvas, Rect.Left + 7 , Rect.Top + 1, 7);
    end
    else if dmRat.qVisaoRatFaturado.FieldByName('TIPO').AsString = 'E' then
    begin
      dbRatFatura.Canvas.FillRect(Rect);
      ImageList1.Draw(dbRatFatura.Canvas, Rect.Left + 7 , Rect.Top + 1, 6);
    end;
  end;
end;

procedure TfVisaoRat.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
  begin
    sbEditar.Enabled := fMain.A090104.Enabled;
    sbExcluir.Enabled := fMain.A090103.Enabled;

    dbCliente.SetFocus;

    HabilitaFiltros;

    sbEstornarRat.Enabled := False;

    if (DiferencaFilialRatSelecionada) or (DiferencaProjetoRatSelecionado) then
      sbImprimirFatura.Enabled := False
    else
      sbImprimirFatura.Enabled := (UsuarioPermiteFaturamento = 'S') and (fMain.A090109.Enabled);

    if (DiferencaFilialRatSelecionada) or (DiferencaProjetoRatSelecionado) then
      sbFaturarRat.Enabled := False
    else
      sbFaturarRat.Enabled := (UsuarioPermiteFaturamento = 'S') and (fMain.A090109.Enabled);
  end
  else if pgcPrincipal.ActivePageIndex = 1 then
  begin
    sbEditar.Enabled := False;
    sbExcluir.Enabled := False;

    dbFatura.SetFocus;

    HabilitaFiltros;

    sbImprimirFatura.Enabled := dbFatura.SelectedRows.Count <= 1;
    sbFaturarRat.Enabled := False;
    sbEstornarRat.Enabled := (UsuarioPermiteFaturamento = 'S') and (fMain.A090110.Enabled);
  end;
end;

procedure TfVisaoRat.CarregaFaturas;
begin
  with dmRat do
  begin
    qFatura.Close;
    qFatura.SQL.Clear;

    qFatura.SQL.Add(SQLFatura);
    qFatura.SQL.Add(' AND B.DATAVENCIMENTO BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));

    if Trim(edtCliente.Text) <> '' then
      qFatura.SQL.Add(' AND C.NOME LIKE ''%' + Trim(edtCliente.Text) + '%'' ');

    if cbHorasProjetos.ItemIndex = 1 then
      qFatura.SQL.Add(' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''N'' )' )
    else if cbHorasProjetos.ItemIndex = 2 then
      qFatura.SQL.Add(' AND A.IDCRMPROJETO IN (SELECT IDCRMPROJETO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ISNULL(ISENTOFATURAMENTO, ''N'') = ''S'' )' );

    qFatura.SQL.Add(' GROUP BY B.IDCRMFATURA ');

    if (Pos('IDCRMFATURA', SQLOrderFatura) <> 0) and (Pos('DESC', SQLOrderFatura) <> 0) then
      SQLOrderFatura := 'ORDER BY B.IDCRMFATURA DESC'
    else if (Pos('IDCRMFATURA', SQLOrderFatura) <> 0) then
      SQLOrderFatura := 'ORDER BY B.IDCRMFATURA';

    if SQLOrderFatura <> '' then
      qFatura.SQL.Add(SQLOrderFatura);

    qFatura.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFatura.Open;

    if qFatura.IsEmpty then
      qFaturaAfterScroll(Nil);
  end;
end;

procedure TfVisaoRat.HabilitaFiltros;
begin
  if pgcPrincipal.ActivePageIndex = 0 then
  begin
    cbTipo.Enabled := True;

    lcbFilial.Enabled := True;
    lcbFilial.Color := clWindow;

    edtProjeto.Enabled := True;
    edtProjeto.Color := clWindow;
    btPesquisaProjeto.Enabled := True;
  end
  else if pgcPrincipal.ActivePageIndex = 1 then
  begin
    cbTipo.Enabled := False;

    lcbFilial.Enabled := True;
    lcbFilial.Color := clBtnFace;

    edtProjeto.Enabled := False;
    edtProjeto.Color := clBtnFace;
    btPesquisaProjeto.Enabled := False;
  end;
end;

procedure TfVisaoRat.dbClienteCellClick(Column: TColumn);
begin
  pgcPrincipalChange(Nil);
end;

procedure TfVisaoRat.dbClienteKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  pgcPrincipalChange(Nil);
end;

function TfVisaoRat.RetornaRatsFaturasSelecionadas: String;
var i : Integer;
begin
  with dmRat do
  begin
    for i := 0 to Pred(dbFatura.SelectedRows.Count) do
    begin
      qFatura.GotoBookmark(Pointer(dbFatura.SelectedRows.Items[i]));

      if Result = '' then
        Result := RetornaRatsFatura(qFaturaIDCRMFATURA.Value)
      else
        Result := Result + ', ' + RetornaRatsFatura(qFaturaIDCRMFATURA.Value);
    end;
  end;
end;

procedure TfVisaoRat.dbFaturaTitleClick(Column: TColumn);
var i, idColuna: integer;
begin
  //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;

   if FlagFatura = 1 then
   begin
     with dmRat do
     begin
       SQLOrderFatura := ' ORDER BY ' + Column.FieldName;
       FlagFatura := 0;
     end;
   end
   else if FlagFatura = 0 then
   begin
     with dmRat do
     begin
       SQLOrderFatura := ' ORDER BY ' + Column.FieldName + ' DESC';
       FlagFatura := 1;
     end;
   end;

   For i := 0 to dbFatura.Columns.Count -1 do
     dbFatura.Columns[i].Title.Font.Color := clNavy;

   dbFatura.Columns[IdColuna].Title.Font.Color := clRed;

   CarregaFaturas;
end;

procedure TfVisaoRat.dbRatFaturaTitleClick(Column: TColumn);
var i, idColuna: integer;
    Campo : String;
begin
  //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;

   Campo := Column.FieldName;

   if UpperCase(Campo) = 'TIPO' then
     Campo := 'A.' + Campo
   else if UpperCase(Campo) = 'HORASTOTAL' then
     Campo := 'A.QTDHORAS'
   else if UpperCase(Campo) = 'HORASTRANSLADO' then
     Campo := 'A.QTDHORASTRANSLADO';

   if flagRatFatura = 1 then
   begin
     with dmRat do
     begin
       sqlOrderRatFatura := ' ORDER BY ' + Campo;
       flagRatFatura := 0;
     end;
   end
   else
   if flagRatFatura = 0 then
   begin
     with dmRat do
     begin
       sqlOrderRatFatura := ' ORDER BY ' + Campo + ' DESC';
       flagRatFatura := 1;
     end;
   end;

   For i := 0 to dbRatFatura.Columns.Count -1 do
     dbRatFatura.Columns[i].Title.Font.Color := clNavy;

   dbRatFatura.Columns[IdColuna].Title.Font.Color := clRed;

   CarregaRatsFaturados;
end;

procedure TfVisaoRat.dbFaturaCellClick(Column: TColumn);
begin
  pgcPrincipalChange(Nil);
end;

procedure TfVisaoRat.dbFaturaKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  pgcPrincipalChange(Nil);
end;

procedure TfVisaoRat.btFiltroColaboradorClick(Sender: TObject);
begin
  Application.CreateForm(TfFiltroColaborador, fFiltroColaborador);
  fFiltroColaborador.Tipo := 'GERAL';
  fFiltroColaborador.ShowModal;

  if Trim(DM.FiltroColaboradorGeral) <> '' then
    edFiltroColaborador.Text := 'Filtro Ativo'
  else
    edFiltroColaborador.Text := 'Todos';
end;

procedure TfVisaoRat.edFiltroColaboradorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DM.FiltroColaboradorGeral := '';
    edFiltroColaborador.Text := 'Todos';
  end;
end;

procedure TfVisaoRat.Timer1Timer(Sender: TObject);
begin
  if fCadastroRat <> Nil then
  begin
    Timer1.Enabled := False;
    Exit;
  end;

  try
    Timer1.Enabled := False;
    Calcula := True;
    dbRatCellClick(Nil);
  except
  end;
end;

procedure TfVisaoRat.DesconsiderarRatFaturamento1Click(Sender: TObject);
var i : Integer;
begin
  Motivo := '';
  dmSMTP.EmailDesconsideracaoNaoEnviado := False;
  Memo1.Lines.Clear;

  if DesconsiderarRatFaturamento1.Tag = 0 then
  begin
    if Application.MessageBox('Deseja considerar este(s) Rat(s) para fechamento?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      if dbRat.SelectedRows.Count = 0 then
      begin
        with dmRat do
        begin
          qAux.Close;
          qAux.SQL.Clear;
          qAux.SQL.Add(' UPDATE CRMRAT SET RATFATURA = ''S'', USUARIODESCONSIDERACAO = NULL, DATADESCONSIDERACAO = NULL WHERE CODCOLIGADA = ' + IntToStr(qVisaoRatCODCOLIGADA.Value) + ' AND IDCRMRAT = ' + IntToStr(qVisaoRatIDCRMRAT.Value));
          qAux.ExecSQL;
        end;
      end
      else
      begin
        with dmRat do
        begin
          for i := 0 to Pred(dbRat.SelectedRows.Count) do
          begin
            qVisaoRat.GotoBookmark(Pointer(dbRat.SelectedRows.Items[i]));

            qAux.Close;
            qAux.SQL.Clear;
            qAux.SQL.Add(' UPDATE CRMRAT SET RATFATURA = ''S'', USUARIODESCONSIDERACAO = NULL, DATADESCONSIDERACAO = NULL WHERE CODCOLIGADA = ' + IntToStr(qVisaoRatCODCOLIGADA.Value) + ' AND IDCRMRAT = ' + IntToStr(qVisaoRatIDCRMRAT.Value));
            qAux.ExecSQL;
          end;
        end;
      end;

      dmRat.qClienteAfterScroll(Nil);

      Application.MessageBox('Rat(s) considerado(s)!', 'CRMi', MB_ICONINFORMATION);
    end;
  end
  else
  begin
    if Application.MessageBox('Deseja desconsiderar este(s) Rat(s) para fechamento?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      Motivo := '';

      pnlMotivo.Top := Round(fVisaoRat.Height / 2) - Round(pnlMotivo.Height / 2);
      pnlMotivo.Left := Round(fVisaoRat.Width / 2) - Round(pnlMotivo.Width / 2);

      pnlMotivo.Visible := True;
      Memo1.SetFocus;
    end;
  end;
end;

procedure TfVisaoRat.DesconsiderarRatFaturamento2Click(Sender: TObject);
var i : Integer;
    Motivo : String;
begin
  Motivo := '';
  dmSMTP.EmailDesconsideracaoNaoEnviado := False;
  Memo1.Lines.Clear;

  if DesconsiderarRatFaturamento2.Tag = 0 then
  begin
    if Application.MessageBox('Deseja considerar este(s) Rat(s) para fechamento?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      if dbRatFatura.SelectedRows.Count = 0 then
      begin
        with dmRat do
        begin
          qAux.Close;
          qAux.SQL.Clear;
          qAux.SQL.Add(' UPDATE CRMRAT SET RATFATURA = ''S'' WHERE CODCOLIGADA = ' + IntToStr(qVisaoRatFaturadoCODCOLIGADA.Value) + ' AND IDCRMRAT = ' + IntToStr(qVisaoRatFaturadoIDCRMRAT.Value));
          qAux.ExecSQL;
        end;
      end
      else
      begin
        with dmRat do
        begin
          for i := 0 to Pred(dbRatFatura.SelectedRows.Count) do
          begin
            qVisaoRatFaturado.GotoBookmark(Pointer(dbRatFatura.SelectedRows.Items[i]));

            qAux.Close;
            qAux.SQL.Clear;
            qAux.SQL.Add(' UPDATE CRMRAT SET RATFATURA = ''S'' WHERE CODCOLIGADA = ' + IntToStr(qVisaoRatFaturadoCODCOLIGADA.Value) + ' AND IDCRMRAT = ' + IntToStr(qVisaoRatFaturadoIDCRMRAT.Value));
            qAux.ExecSQL;
          end;
        end;
      end;

      dmRat.qFaturaAfterScroll(Nil);

      Application.MessageBox('Rat(s) considerado(s)!', 'CRMi', MB_ICONINFORMATION);
    end;
  end
  else
  begin
    if Application.MessageBox('Deseja desconsiderar este(s) Rat(s) para fechamento?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      Motivo := '';

      pnlMotivo.Top := Round(fVisaoRat.Height / 2) - Round(pnlMotivo.Height / 2);
      pnlMotivo.Left := Round(fVisaoRat.Width / 2) - Round(pnlMotivo.Width / 2);

      pnlMotivo.Visible := True;
      Memo1.SetFocus;
    end;
  end;
end;

procedure TfVisaoRat.btCancelarClick(Sender: TObject);
begin
  Motivo := '';

  pnlMotivo.Visible := False;
  Memo1.Lines.Clear;
end;

procedure TfVisaoRat.btokClick(Sender: TObject);
var i : Integer;
begin
  Motivo := Trim(Memo1.Lines.Text);

  if pgcPrincipal.ActivePageIndex = 0 then
  begin
    if Trim(Motivo) = '' then
    begin
      Application.MessageBox('Favor informar o Motivo!', 'CRMi', MB_ICONWARNING);
      Exit;
    end;

    if dbRat.SelectedRows.Count = 0 then
    begin
      with dmRat do
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' UPDATE CRMRAT SET MOTIVODESCONSIDERACAO = ' + QuotedStr(Motivo) + ', RATFATURA = ''N'', USUARIODESCONSIDERACAO = ' + QuotedStr(fMain.Usuario) + ', DATADESCONSIDERACAO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ' WHERE CODCOLIGADA = ' + IntToStr(qVisaoRatCODCOLIGADA.Value) + ' AND IDCRMRAT = ' + IntToStr(qVisaoRatIDCRMRAT.Value));
        qAux.ExecSQL;

        try
          if not dmSMTP.ServidorConectado then
            dmSMTP.ConectaSMTP;

          dmSMTP.MandaEmailDesconsideracaoRat(qVisaoRatIDCRMRAT.Value);
        except
        end;
      end;
    end
    else
    begin
      with dmRat do
      begin
        for i := 0 to Pred(dbRat.SelectedRows.Count) do
        begin
          qVisaoRat.GotoBookmark(Pointer(dbRat.SelectedRows.Items[i]));

          qAux.Close;
          qAux.SQL.Clear;
          qAux.SQL.Add(' UPDATE CRMRAT SET MOTIVODESCONSIDERACAO = ' + QuotedStr(Motivo) + ', RATFATURA = ''N'', USUARIODESCONSIDERACAO = ' + QuotedStr(fMain.Usuario) + ', DATADESCONSIDERACAO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ' WHERE CODCOLIGADA = ' + IntToStr(qVisaoRatCODCOLIGADA.Value) + ' AND IDCRMRAT = ' + IntToStr(qVisaoRatIDCRMRAT.Value));
          qAux.ExecSQL;

          try
            if not dmSMTP.ServidorConectado then
              dmSMTP.ConectaSMTP;

            dmSMTP.MandaEmailDesconsideracaoRat(qVisaoRatIDCRMRAT.Value);
          except
          end;
        end;
      end;
    end;

    dmRat.qClienteAfterScroll(Nil);

    Application.MessageBox('Rat(s) desconsiderado(s)!', 'CRMi', MB_ICONINFORMATION);

    btCancelarClick(Nil);

    if dmSMTP.EmailDesconsideracaoNaoEnviado = True then
      Application.MessageBox('Atenção, algum(ns) email(s) não foi(ram) enviado(s)!', 'CRMi', MB_ICONINFORMATION);
  end
  else
  begin
    if Trim(Motivo) = '' then
    begin
      Application.MessageBox('Favor informar o Motivo', 'CRMi', MB_ICONWARNING);
      Exit;
    end;

    if dbRatFatura.SelectedRows.Count = 0 then
    begin
      with dmRat do
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' UPDATE CRMRAT SET RATFATURA = ''N'', USUARIODESCONSIDERACAO = ' + QuotedStr(fMain.Usuario) + ', DATADESCONSIDERACAO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ' WHERE CODCOLIGADA = ' + IntToStr(qVisaoRatFaturadoCODCOLIGADA.Value) + ' AND IDCRMRAT = ' + IntToStr(qVisaoRatFaturadoIDCRMRAT.Value));
        qAux.ExecSQL;

        try
          if not dmSMTP.ServidorConectado then
            dmSMTP.ConectaSMTP;

          dmSMTP.MandaEmailDesconsideracaoRat(qVisaoRatIDCRMRAT.Value);
        except
        end;
      end;
    end
    else
    begin
      with dmRat do
      begin
        for i := 0 to Pred(dbRatFatura.SelectedRows.Count) do
        begin
          qVisaoRatFaturado.GotoBookmark(Pointer(dbRatFatura.SelectedRows.Items[i]));

          qAux.Close;
          qAux.SQL.Clear;
          qAux.SQL.Add(' UPDATE CRMRAT SET RATFATURA = ''N'', USUARIODESCONSIDERACAO = ' + QuotedStr(fMain.Usuario) + ', DATADESCONSIDERACAO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ' WHERE CODCOLIGADA = ' + IntToStr(qVisaoRatFaturadoCODCOLIGADA.Value) + ' AND IDCRMRAT = ' + IntToStr(qVisaoRatFaturadoIDCRMRAT.Value));
          qAux.ExecSQL;

          try
            if not dmSMTP.ServidorConectado then
              dmSMTP.ConectaSMTP;

            dmSMTP.MandaEmailDesconsideracaoRat(qVisaoRatIDCRMRAT.Value);
          except
          end;
        end;
      end;
    end;

    dmRat.qFaturaAfterScroll(Nil);

    pnlMotivo.Visible := False;
    Memo1.Lines.Clear;

    Application.MessageBox('Rat(s) desconsiderado(s)!', 'CRMi', MB_ICONINFORMATION);

    btCancelarClick(Nil);

    if dmSMTP.EmailDesconsideracaoNaoEnviado = True then
      Application.MessageBox('Atenção, algum(ns) email(s) não foi(ram) enviado(s)!', 'CRMi', MB_ICONINFORMATION);
  end;
end;

procedure TfVisaoRat.Memo1KeyPress(Sender: TObject; var Key: Char);
begin
  Key := AnsiUpperCase(Key)[Length(Key)];
end;

procedure TfVisaoRat.Label1DblClick(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Application.CreateForm(TfParametroIntervaloPesquisa, fParametroIntervaloPesquisa);

  with fParametroIntervaloPesquisa do
  begin
    Formulario := 'F00028';
    IdData := 'PERIODORAT';
    ShowModal;
  end;

  DefineIntervaloPesquisa('F00028', 'PERIODORAT', Inicio, Fim, fMain.Usuario);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;
end;

procedure TfVisaoRat.EnviarRatviaemail1Click(Sender: TObject);
begin
  Application.CreateForm(TfVisaoRatEnvioEmail, fVisaoRatEnvioEmail);
  fVisaoRatEnvioEmail.ShowModal;
end;

procedure TfVisaoRat.EnviarRatviaemail2Click(Sender: TObject);
begin
  Application.CreateForm(TfVisaoRatEnvioEmail, fVisaoRatEnvioEmail);
  fVisaoRatEnvioEmail.ShowModal;
end;

end.
