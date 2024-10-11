unit uVisaoForecast;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, AdvGlowButton, StdCtrls,
  AdvToolBar, DB, DBTables, DBGridEh, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans,
  dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxImageComboBox, JvExControls, JvDBLookup,
  ExtCtrls, Mask, DBCtrls;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfVisaoForecast = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    p2: TAdvToolBar;
    AdvToolBarMenuButton2: TAdvToolBarMenuButton;
    AdvToolBarMenuButton3: TAdvToolBarMenuButton;
    AdvToolBarMenuButton1: TAdvToolBarMenuButton;
    cbPesquisa: TComboBox;
    ePesquisa: TEdit;
    btnPrimeiro: TAdvGlowButton;
    btnAnterior: TAdvGlowButton;
    btnProximo: TAdvGlowButton;
    btnUltimo: TAdvGlowButton;
    sbFiltar: TAdvGlowButton;
    p1: TAdvToolBar;
    AdvToolBarMenuButton4: TAdvToolBarMenuButton;
    AdvToolBarMenuButton5: TAdvToolBarMenuButton;
    sbNovo: TAdvGlowButton;
    sbEditar: TAdvGlowButton;
    sbExcluir: TAdvGlowButton;
    sbAtualizar: TAdvGlowButton;
    sbAlteraColuna: TAdvGlowButton;
    dbgForecast: TJvDBGrid;
    Label1: TLabel;
    Label2: TLabel;
    edFiltroColaborador: TEdit;
    btFiltroColaborador: TAdvGlowButton;
    cbTipo: TcxImageComboBox;
    Label3: TLabel;
    cbSImp: TCheckBox;
    lcbCliente: TJvDBLookupCombo;
    Panel1: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    cbCImp: TCheckBox;
    dbTotalHoras: TDBEdit;
    dbValorTotal: TDBEdit;
    dbTotalLicenca: TDBEdit;
    dbTotalManutencao: TDBEdit;
    Label8: TLabel;
    Label9: TLabel;
    edAno: TEdit;
    edMes: TEdit;
    Label10: TLabel;
    dbTotalProposta: TDBEdit;
    sbCopia: TAdvGlowButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure sbNovoClick(Sender: TObject);
    procedure sbExcluirClick(Sender: TObject);
    procedure sbEditarClick(Sender: TObject);
    procedure sbAtualizarClick(Sender: TObject);
    procedure sbFiltarClick(Sender: TObject);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure dbgForecastColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbgForecastDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbgForecastMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbgForecastTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure btFiltroColaboradorClick(Sender: TObject);
    procedure cbCImpClick(Sender: TObject);
    procedure cbSImpClick(Sender: TObject);
    procedure cbTipoClick(Sender: TObject);
    procedure lcbClienteClick(Sender: TObject);
    procedure edMesKeyPress(Sender: TObject; var Key: Char);
    procedure edAnoKeyPress(Sender: TObject; var Key: Char);
    procedure edAnoExit(Sender: TObject);
    procedure edMesExit(Sender: TObject);
    procedure edAnoChange(Sender: TObject);
    procedure sbCopiaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoForecast: TfVisaoForecast;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses udmForeCast, uCadastroForecast, uMain, uConfiguraColuna,
  uDM, uFuncCustom, uFiltroColaborador;

{$R *.dfm}

procedure TfVisaoForecast.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if fCadastroForecast <> Nil then
    fCadastroForecast.Close;

  fMain.DeletaMenu( fVisaoForecast );
  FreeAndNil(dmForecast);
  fVisaoForecast := nil;
  Action := caFree;
end;

procedure TfVisaoForecast.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin
  Ajustatela( fVisaoForecast );

  CarregaGridj( dbgForecast );

  if pos(' DESC', cOrdem) > 0 then
     flag := 1
  else
     flag := 0;

  sbNovo.Caption         := '';
  sbEditar.Caption       := '';
  sbExcluir.Caption      := '';
  sbAtualizar.Caption    := '';
  sbAlteraColuna.Caption := '';

  cbPesquisa.Items.Clear;
  For I:= 0 to dmForecast.qVisaoForecast.FieldCount -1 do
  begin
      If dmForecast.qVisaoForecast.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmForecast.qVisaoForecast.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmForecast.qVisaoForecast.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  if (UsuarioAlteraRatdeOutros = 'N') then
  begin
    edFiltroColaborador.Enabled := false;
    btFiltroColaborador.Enabled := false;
  end;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbgForecast.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoForecast.btnPrimeiroClick(Sender: TObject);
begin
  dmForecast.qVisaoForecast.First;
end;

procedure TfVisaoForecast.btnAnteriorClick(Sender: TObject);
begin
  dmForecast.qVisaoForecast.Prior;
end;

procedure TfVisaoForecast.btnProximoClick(Sender: TObject);
begin
  dmForecast.qVisaoForecast.Next;
end;

procedure TfVisaoForecast.btnUltimoClick(Sender: TObject);
begin
  dmForecast.qVisaoForecast.Last;
end;

procedure TfVisaoForecast.sbNovoClick(Sender: TObject);
begin
  if fCadastroForecast = nil then
  begin
    dmForecast.qForecast.Append;
    dmForecast.qForecastCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroForecast, fCadastroForecast);
    fMain.AdicionaMenu( fCadastroForecast );
  end
  else
    fCadastroForecast.Show;
end;

procedure TfVisaoForecast.sbExcluirClick(Sender: TObject);
begin
  if dmForecast.qForecast.Eof then
    Exit;

  //VerificaRelacionamentoExclusao('CRMFORECASTITEM', ['CODCOLIGADA', 'IDCRMFORECAST'], [IntToStr(fMain.Empresa), dmForecast.qForecastIDCRMFORECAST.AsString], [False, False]);

  //VerificaRelacionamentoExclusao('CRMFORECASTENVIOPROPOSTA', ['CODCOLIGADA', 'IDCRMFORECAST'], [IntToStr(fMain.Empresa), dmForecast.qForecastIDCRMFORECAST.AsString], [False, False]);

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      with dmForecast do
      begin

        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' DELETE FROM CRMFORECASTITEM ');
        qAux.SQL.Add(' WHERE CODCOLIGADA   = ' + IntToStr(qVisaoForecastCODCOLIGADA.AsInteger));
        qAux.SQL.Add('   AND IDCRMFORECAST = ' + IntToStr(qVisaoForecastIDCRMFORECAST.AsInteger));
        qAux.ExecSQL;

        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' DELETE FROM CRMFORECASTENVIOPROPOSTA ');
        qAux.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(qVisaoForecastCODCOLIGADA.AsInteger));
        qAux.SQL.Add('   AND IDCRMFORECAST = ' + IntToStr(qVisaoForecastIDCRMFORECAST.AsInteger));
        qAux.ExecSQL;

        qForecast.Delete;
      end;
      sbAtualizarClick(Nil);
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoForecast.sbEditarClick(Sender: TObject);
begin
  if dmForecast.qForecast.Eof then
    Exit;

  if fCadastroForecast = nil then
  begin
    Application.CreateForm(TfCadastroForecast, fCadastroForecast);
    fMain.AdicionaMenu( fCadastroForecast );
    fCadastroForecast.Show;
  end
  else
    fCadastroForecast.Show;
end;

procedure TfVisaoForecast.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbgForecast.DataSource.DataSet ).Close;
  TQuery( dbgForecast.DataSource.DataSet ).SQL.Clear;
  TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(dmForecast.SQLPadrao);

  if lcbCliente.Text <> '' then
    TQuery ( dbgForecast.DataSource.DataSet ).SQL.Add(' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue );

  if UsuarioAlteraRatdeOutros = 'N' then
    TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(' AND IDCRMCOLABORADOR = ' + IntTostr(RetornaColaboradorUsuario) )
  else if edFiltroColaborador.Text <> 'Todos' then
    TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(' AND IDCRMCOLABORADOR in ( ' + Copy(Trim(dm.FiltroColaboradorGeral), 2, Length(Trim(DM.FiltroColaboradorGeral)) - 2) + ')');

  if cbTipo.ItemIndex <> 0 then
    TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(' AND TIPO = ' + IntToStr(cbTipo.ItemIndex) );

  if (edAno.Text <> '') then
    TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(' AND ANOPREVISAOFECHAMENTO = ' + edAno.Text );
  if (edMes.Text <> '') then
    TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(' AND MESPREVISAOFECHAMENTO = ' + edMes.Text );

  if (cbCImp.Checked) and (not cbSImp.Checked) then
    TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(' AND IMPOSTO = 1 ')
  else if (not cbCImp.Checked) and (cbSImp.Checked) then
    TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(' AND IMPOSTO = 0 ')
  else if (not cbCImp.Checked) and (not cbSImp.Checked) then
    TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(' AND IMPOSTO = NULL '); // não mostra nada

  dmForecast.qTotalGeral.Close;
  dmForecast.qTotalGeral.SQL.Clear;
  dmForecast.qTotalGeral.SQL.Add(' SELECT SUM(TOTALHORAS) TOTALHORAS, SUM(VALORTOTALHORAS) VALORTOTAL, SUM(VALORLICENCA) TOTALICENCA, SUM(VALORMANUTENCAO) TOTALMANUTENCAO, SUM(VALORPROPOSTA) TOTALPROPOSTA FROM ( ');
  dmForecast.qTotalGeral.SQL.Add('');
  dmForecast.qTotalGeral.SQL.Add(TQuery( dbgForecast.DataSource.DataSet ).SQL.Text);
  dmForecast.qTotalGeral.SQL.Add('');
  dmForecast.qTotalGeral.SQL.Add(' ) TABELA ');

  if cOrdem <> '' then
  begin
    if flag = 0 then
      TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem)
    else
      TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem + ' DESC ' );
  end
  else
    TQuery( dbgForecast.DataSource.DataSet ).SQL.Add(' ORDER BY ANOPREVISAOFECHAMENTO, MESPREVISAOFECHAMENTO ');

  TQuery( dbgForecast.DataSource.DataSet ).ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  dmForecast.qTotalGeral.ParamByName('CODCOLIGADA').Value := fMain.Empresa;

  TQuery( dbgForecast.DataSource.DataSet ).Open;
  dmForecast.qTotalGeral.Open;


  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbgForecast.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbgForecast.Columns.Count - 1 do
    if dbgForecast.Columns[i].FieldName = cOrdem1 then
      dbgForecast.Columns[i].Title.Font.Color := clRed
    else
      dbgForecast.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoForecast.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmForecast.qVisaoForecast.FieldCount -1 do
      begin
        If dmForecast.qVisaoForecast.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmForecast.qVisaoForecast.Fields[I].DataType = ftinteger)  or
             (dmForecast.qVisaoForecast.Fields[I].DataType = ftsmallint) or
             (dmForecast.qVisaoForecast.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmForecast.qVisaoForecast.Locate(dmForecast.qVisaoForecast.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmForecast.qVisaoForecast.Locate(dmForecast.qVisaoForecast.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoForecast.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgForecast;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoForecast.dbgForecastColumnMoved(Sender: TObject;
  FromIndex, ToIndex: Integer);
begin
  SalvaGridj( dbgForecast, true, flag );
end;

procedure TfVisaoForecast.dbgForecastDblClick(Sender: TObject);
begin
  if fMain.A090604.Enabled then
     sbEditarClick( sender );
end;

procedure TfVisaoForecast.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A090603.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A090604.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A090601.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoForecast.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and (DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) then
  begin
    IF ePesquisa.Focused then
    begin
       sbFiltarClick( sender);
    end
    else
    begin
      Key := #0;
      Perform(Wm_NextDlgCtl,0,0);
    end;
  end
  else if key = #27 then
     Self.Close;
end;

procedure TfVisaoForecast.dbgForecastMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbgForecast.DataSource.DataSet).IsEmpty then
     exit;

  with TDBGridEh(Sender) do
  begin
      FirstCol := 1;
      FirstRow := 1;

    { obter a célula através das coordenadas do mouse }
    TDrawGrid(TDBGridEh(Sender)).MouseToCell(X, Y, ACol, ARow);

    { só irá mostrar os Hints se o mouse estiver sobre uma célula }
    if ((ACol < FirstCol) or (ARow < FirstRow))then
    begin
      Cursor:=crDefault;
      Exit;
    end;
  end;


  with TOpenCustomDBGrid(TDBGrid(Sender)) do
  begin
    { localiza o registro de acordo com as coordenadas }
    Aux:= DataLink.ActiveRecord;
    //DataLink.ActiveRecord := ARow - FirstRow;
    DataLink.ActiveRecord := aRow - 1;
//    ShowMessage(InttoStr(dbMovimento.Columns.Items[aCol-1].Index));
    { retorna o valor do registro/coluna sobre qual o mouse está posicionado }

    DecimalSeparator := ',';
    if ( (DataLink.Fields[dbgForecast.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbgForecast.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgForecast.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgForecast.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgForecast.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgForecast.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s :=  DataExtenso( StrToDate( DataLink.Fields[ACol-1].DisplayText) );
    end;

    if (Hint <> S) then
    begin
      Hint:= S;
      ShowHint := false;
      ShowHint := true;;
    end;

    DataLink.ActiveRecord:= Aux;
  end;
end;

procedure TfVisaoForecast.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroForecast = nil then
  begin
    Application.CreateForm(TfCadastroForecast, fCadastroForecast);
    fMain.AdicionaMenu( fCadastroForecast );
    fCadastroForecast.Show;
  end
  else
    fCadastroForecast.Show;
end;

procedure TfVisaoForecast.dbgForecastTitleClick(Column: TColumn);
var i, idColuna: integer;
begin
  //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;
   cbPesquisa.Text := Column.Title.Caption;

   //heranca
   colUltColuna := Column;
   cOrdem := Column.FieldName;

   if flag = 1 then
     flag := 0
   else
     flag := 1;

   sbAtualizarClick(nil);

   SalvaGridj( dbgForecast, true, flag );
end;

procedure TfVisaoForecast.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmForecast, dmForecast);
end;

procedure TfVisaoForecast.btFiltroColaboradorClick(Sender: TObject);
begin
  Application.CreateForm(TfFiltroColaborador, fFiltroColaborador);
  fFiltroColaborador.Tipo := 'GERAL';
  fFiltroColaborador.ShowModal;

  if Trim(DM.FiltroColaboradorGeral) <> '' then
    edFiltroColaborador.Text := 'Filtro Ativo'
  else
    edFiltroColaborador.Text := 'Todos';

  sbAtualizarClick(nil);

end;

procedure TfVisaoForecast.cbCImpClick(Sender: TObject);
begin
  sbAtualizarClick(nil);
end;

procedure TfVisaoForecast.cbSImpClick(Sender: TObject);
begin
  sbAtualizarClick(nil);
end;

procedure TfVisaoForecast.cbTipoClick(Sender: TObject);
begin
  sbAtualizarClick(nil);
end;

procedure TfVisaoForecast.lcbClienteClick(Sender: TObject);
begin
  sbAtualizarClick(nil);
end;

procedure TfVisaoForecast.edMesKeyPress(Sender: TObject; var Key: Char);
begin
  if not (((Key >= '0') and (key <= '9')) or ((Key = #8) or (Key = #13))) then
    key := #0;
end;

procedure TfVisaoForecast.edAnoKeyPress(Sender: TObject; var Key: Char);
begin
  if not (((Key >= '0') and (key <= '9')) or ((Key = #8) or (Key = #13))) then
    key := #0;
end;

procedure TfVisaoForecast.edAnoExit(Sender: TObject);
begin
  sbAtualizarClick(nil);
end;

procedure TfVisaoForecast.edMesExit(Sender: TObject);
begin
  sbAtualizarClick(nil);
end;

procedure TfVisaoForecast.edAnoChange(Sender: TObject);
begin
  edMes.Enabled := (edAno.Text <> '');
end;

procedure TfVisaoForecast.sbCopiaClick(Sender: TObject);
var
  id:integer;
begin
  with dmForecast do
  begin
    if not qVisaoForecast.IsEmpty then
    begin
      id := CopiaForecast(qVisaoForecastCODCOLIGADA.AsInteger, qVisaoForecastIDCRMFORECAST.AsInteger);
      sbAtualizarClick(nil);
      qVisaoForecast.Locate('IDCRMFORECAST', id, []);
    end;
  end;
end;

end.
