unit uVisaoGerente;
//TAG = 62

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  RXCtrls, StdCtrls, Mask, RXDBCtrl, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, JvExControls, JvComponent, JvSpeedButton,
  GridsEh, AdvToolBar, JvExDBGrids, JvDBGrid, AdvGlowButton, JvExExtCtrls,
  JvNetscapeSplitter;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfVisaoGerente = class(TForm)
    ImageList1: TImageList;
    AdvDockPanel1: TAdvDockPanel;
    p2: TAdvToolBar;
    AdvToolBarMenuButton4: TAdvToolBarMenuButton;
    AdvToolBarMenuButton3: TAdvToolBarMenuButton;
    AdvToolBarMenuButton1: TAdvToolBarMenuButton;
    cbPesquisa: TComboBox;
    ePesquisa: TEdit;
    RxSpeedButton2: TAdvGlowButton;
    RxSpeedButton7: TAdvGlowButton;
    RxSpeedButton8: TAdvGlowButton;
    RxSpeedButton9: TAdvGlowButton;
    sbFiltar: TAdvGlowButton;
    p1: TAdvToolBar;
    AdvToolBarMenuButton6: TAdvToolBarMenuButton;
    AdvToolBarMenuButton7: TAdvToolBarMenuButton;
    sbNovo: TAdvGlowButton;
    sbEditar: TAdvGlowButton;
    sbExcluir: TAdvGlowButton;
    sbAtualizar: TAdvGlowButton;
    sbAlteraColuna: TAdvGlowButton;
    dbgGerente: TJvDBGrid;
    jvsDetalhes: TJvNetscapeSplitter;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    dbPavimento: TJvDBGrid;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ToolButton1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RxSpeedButton2Click(Sender: TObject);
    procedure RxSpeedButton7Click(Sender: TObject);
    procedure RxSpeedButton8Click(Sender: TObject);
    procedure RxSpeedButton9Click(Sender: TObject);
    procedure sbNovoClick(Sender: TObject);
    procedure sbExcluirClick(Sender: TObject);
    procedure sbEditarClick(Sender: TObject);
    procedure sbAtualizarClick(Sender: TObject);
    procedure sbFiltarClick(Sender: TObject);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure dbgGerenteColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbgGerenteDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbgGerenteMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbgGerenteTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoGerente: TfVisaoGerente;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmGerente,
  uCadastroGerente;

{$R *.dfm}

procedure TfVisaoGerente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroGerente <> Nil then
    fCadastroGerente.Close;

  fMain.DeletaMenu( fVisaoGerente );
  FreeAndNil(dmGerente);
  fVisaoGerente := nil;
  Action := caFree;
end;

procedure TfVisaoGerente.ToolButton1Click(Sender: TObject);
begin
  fVisaoGerente.Close;
end;

procedure TfVisaoGerente.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin
  Ajustatela( fVisaoGerente );

  CarregaGridj( dbgGerente );

//  cOrdem := OrdemGridj( dbgGerente );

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
  For I:= 0 to dmGerente.qGerente.FieldCount -1 do
  begin
      If dmGerente.qGerente.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmGerente.qGerente.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmGerente.qGerente.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbgGerente.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoGerente.RxSpeedButton2Click(Sender: TObject);
begin
  dmGerente.qGerente.First;
end;

procedure TfVisaoGerente.RxSpeedButton7Click(Sender: TObject);
begin
  dmGerente.qGerente.Prior;
end;

procedure TfVisaoGerente.RxSpeedButton8Click(Sender: TObject);
begin
  dmGerente.qGerente.Next;
end;

procedure TfVisaoGerente.RxSpeedButton9Click(Sender: TObject);
begin
  dmGerente.qGerente.Last;
end;

procedure TfVisaoGerente.sbNovoClick(Sender: TObject);
begin
  if fCadastroGerente = nil then
  begin
    dmGerente.qGerente.Append;
    dmGerente.qGerenteCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroGerente, fCadastroGerente);
    fMain.AdicionaMenu( fCadastroGerente );
  end
  else
    fCadastroGerente.Show;
end;

procedure TfVisaoGerente.sbExcluirClick(Sender: TObject);
begin
  if dmGerente.qGerente.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      with dmGerente do
      begin
        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add('DELETE FROM CRMSUBORDINADO WHERE IDCRMGERENTE = ' + qVisaoGerenteIDCRMGERENTE.AsString + ' AND IDCRMCLIENTE = ' + qVisaoGerenteIDCRMCLIENTE.AsString + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
        qAux.ExecSQL;

        qGerente.Delete;
      end;

      sbAtualizarClick(Nil);
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoGerente.sbEditarClick(Sender: TObject);
begin
  if dmGerente.qGerente.Eof then
    Exit;

  if fCadastroGerente = nil then
  begin
    Application.CreateForm(TfCadastroGerente, fCadastroGerente);
    fMain.AdicionaMenu( fCadastroGerente );
    fCadastroGerente.Show;
  end
  else
    fCadastroGerente.Show;
end;

procedure TfVisaoGerente.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbgGerente.DataSource.DataSet ).Close;
  TQuery( dbgGerente.DataSource.DataSet ).SQL.Clear;
  TQuery( dbgGerente.DataSource.DataSet ).SQL.Add(dmGerente.SQLPadrao);

  if cOrdem <> '' then
    TQuery( dbgGerente.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbgGerente.DataSource.DataSet ).ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  TQuery( dbgGerente.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbgGerente.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbgGerente.Columns.Count - 1 do
    if dbgGerente.Columns[i].FieldName = cOrdem1 then
      dbgGerente.Columns[i].Title.Font.Color := clRed
    else
      dbgGerente.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoGerente.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmGerente.qGerente.FieldCount -1 do
      begin
        If dmGerente.qGerente.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmGerente.qGerente.Fields[I].DataType = ftinteger)  or
             (dmGerente.qGerente.Fields[I].DataType = ftsmallint) or
             (dmGerente.qGerente.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmGerente.qGerente.Locate(dmGerente.qGerente.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmGerente.qGerente.Locate(dmGerente.qGerente.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoGerente.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgGerente;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoGerente.dbgGerenteColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbgGerente, true, flag );
end;

procedure TfVisaoGerente.dbgGerenteDblClick(Sender: TObject);
begin
  if fMain.A080403.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoGerente.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A080404.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A080403.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A080401.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoGerente.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoGerente.dbgGerenteMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbgGerente.DataSource.DataSet).IsEmpty then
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
    { retorna o valor do registro/coluna sobre qual o mouse está
posicionado }

    DecimalSeparator := ',';
    if ( (DataLink.Fields[dbgGerente.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbgGerente.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgGerente.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgGerente.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgGerente.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgGerente.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoGerente.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroGerente = nil then
  begin
    dmGerente.qGerente.Append;
    dmGerente.qGerenteCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroGerente, fCadastroGerente);
    fMain.AdicionaMenu( fCadastroGerente );
    fCadastroGerente.Show;
  end
  else
    fCadastroGerente.Show;
end;

procedure TfVisaoGerente.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroGerente = nil then
  begin
    Application.CreateForm(TfCadastroGerente, fCadastroGerente);
    fMain.AdicionaMenu( fCadastroGerente );
    fCadastroGerente.Show;
  end
  else
    fCadastroGerente.Show;
end;

procedure TfVisaoGerente.dbgGerenteTitleClick(Column: TColumn);
var i, idColuna: integer;
begin
  //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;
   cbPesquisa.Text := Column.Title.Caption;

   //heranca
   colUltColuna := Column;
   cOrdem := Column.FieldName;

   if flag = 1 then
   begin
      dmGerente.qVisaoGerente.Close;
      dmGerente.qVisaoGerente.SQL.Clear;
      dmGerente.qVisaoGerente.SQL.Add( dmGerente.SQLPadrao +  ' ORDER BY ' + Column.FieldName );
      dmGerente.qVisaoGerente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      dmGerente.qVisaoGerente.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmGerente.qVisaoGerente.Close;
      dmGerente.qVisaoGerente.SQL.Clear;
      dmGerente.qVisaoGerente.SQL.Add( dmGerente.SQLPadrao +  ' ORDER BY ' + Column.FieldName + ' DESC');
      dmGerente.qVisaoGerente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      dmGerente.qVisaoGerente.Open;
      flag := 1;
   end;


   For i := 0 to dbgGerente.Columns.Count -1 do
     dbgGerente.Columns[i].Title.Font.Color := clNavy;

   dbgGerente.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbgGerente, true, flag );
end;

procedure TfVisaoGerente.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmGerente, dmGerente);
end;

end.







