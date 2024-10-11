unit uVisaoContaCaixa; 
//TAG = 62

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  RXCtrls, StdCtrls, Mask, RXDBCtrl, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, JvExControls, JvComponent, JvSpeedButton,
  GridsEh, AdvToolBar, JvExDBGrids, JvDBGrid, AdvGlowButton;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfVisaoContaCaixa = class(TForm)
    ImageList1: TImageList;
    dbAcesso: TJvDBGrid;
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
    procedure dbAcessoColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbAcessoDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbAcessoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbAcessoTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoContaCaixa: TfVisaoContaCaixa;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmContaCaixa,
  uCadastroContaCaixa;

{$R *.dfm}

procedure TfVisaoContaCaixa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroContaCaixa <> Nil then
    fCadastroContaCaixa.Close;

  fMain.DeletaMenu( fVisaoContaCaixa );
  FreeAndNil(dmContaCaixa);
  fVisaoContaCaixa := nil;
  Action := caFree;
end;

procedure TfVisaoContaCaixa.ToolButton1Click(Sender: TObject);
begin
  fVisaoContaCaixa.Close;
end;

procedure TfVisaoContaCaixa.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoContaCaixa );

  CarregaGridj( dbAcesso );

//  cOrdem := OrdemGridj( dbAcesso );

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
  For I:= 0 to dmContaCaixa.qContaCaixa.FieldCount -1 do
  begin
      If dmContaCaixa.qContaCaixa.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmContaCaixa.qContaCaixa.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmContaCaixa.qContaCaixa.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbAcesso.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoContaCaixa.RxSpeedButton2Click(Sender: TObject);
begin
  dmContaCaixa.qContaCaixa.First;
end;

procedure TfVisaoContaCaixa.RxSpeedButton7Click(Sender: TObject);
begin
  dmContaCaixa.qContaCaixa.Prior;
end;

procedure TfVisaoContaCaixa.RxSpeedButton8Click(Sender: TObject);
begin
  dmContaCaixa.qContaCaixa.Next;
end;

procedure TfVisaoContaCaixa.RxSpeedButton9Click(Sender: TObject);
begin
  dmContaCaixa.qContaCaixa.Last;
end;

procedure TfVisaoContaCaixa.sbNovoClick(Sender: TObject);
begin
  if fCadastroContaCaixa = nil then
  begin
    dmContaCaixa.qContaCaixa.Append;
    dmContaCaixa.qContaCaixaCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroContaCaixa, fCadastroContaCaixa);
    fMain.AdicionaMenu( fCadastroContaCaixa );
    fCadastroContaCaixa.Show;
  end
  else
    fCadastroContaCaixa.Show;
end;

procedure TfVisaoContaCaixa.sbExcluirClick(Sender: TObject);
begin
  if dmContaCaixa.qContaCaixa.Eof then
    Exit;

  VerificaRelacionamentoExclusao('CRMCOLABORADOR', ['CODCOLIGADA', 'IDCRMCONTACAIXA'], [IntToStr(fMain.Empresa), dmContaCaixa.qContaCaixaIDCRMCONTACAIXA.AsString], [False, False]);

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmContaCaixa.qContaCaixa.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoContaCaixa.sbEditarClick(Sender: TObject);
begin
  if dmContaCaixa.qContaCaixa.Eof then
    Exit;

  if fCadastroContaCaixa = nil then
  begin
    Application.CreateForm(TfCadastroContaCaixa, fCadastroContaCaixa);
    fMain.AdicionaMenu( fCadastroContaCaixa );
    fCadastroContaCaixa.Show;
  end
  else
    fCadastroContaCaixa.Show;
end;

procedure TfVisaoContaCaixa.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbAcesso.DataSource.DataSet ).Close;
  TQuery( dbAcesso.DataSource.DataSet ).SQL.Clear;
  TQuery( dbAcesso.DataSource.DataSet ).SQL.Add( ' SELECT * FROM CRMCONTACAIXA ');

  if cOrdem <> '' then
    TQuery( dbAcesso.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbAcesso.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbAcesso.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbAcesso.Columns.Count - 1 do
    if dbAcesso.Columns[i].FieldName = cOrdem1 then
      dbAcesso.Columns[i].Title.Font.Color := clRed
    else
      dbAcesso.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoContaCaixa.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmContaCaixa.qContaCaixa.FieldCount -1 do
      begin
        If dmContaCaixa.qContaCaixa.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmContaCaixa.qContaCaixa.Fields[I].DataType = ftinteger)  or
             (dmContaCaixa.qContaCaixa.Fields[I].DataType = ftsmallint) or
             (dmContaCaixa.qContaCaixa.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmContaCaixa.qContaCaixa.Locate(dmContaCaixa.qContaCaixa.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmContaCaixa.qContaCaixa.Locate(dmContaCaixa.qContaCaixa.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoContaCaixa.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbAcesso;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoContaCaixa.dbAcessoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbAcesso, true, flag );
end;

procedure TfVisaoContaCaixa.dbAcessoDblClick(Sender: TObject);
begin
  if fMain.A070203.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoContaCaixa.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A070204.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A070203.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A070201.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoContaCaixa.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoContaCaixa.dbAcessoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbAcesso.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbAcesso.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbAcesso.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbAcesso.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbAcesso.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbAcesso.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbAcesso.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoContaCaixa.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroContaCaixa = nil then
  begin
    dmContaCaixa.qContaCaixa.Append;
    dmContaCaixa.qContaCaixaCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroContaCaixa, fCadastroContaCaixa);
    fMain.AdicionaMenu( fCadastroContaCaixa );
    fCadastroContaCaixa.Show;
  end
  else
    fCadastroContaCaixa.Show;
end;

procedure TfVisaoContaCaixa.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroContaCaixa = nil then
  begin
    Application.CreateForm(TfCadastroContaCaixa, fCadastroContaCaixa);
    fMain.AdicionaMenu( fCadastroContaCaixa );
    fCadastroContaCaixa.Show;
  end
  else
    fCadastroContaCaixa.Show;
end;

procedure TfVisaoContaCaixa.dbAcessoTitleClick(Column: TColumn);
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
      dmContaCaixa.qContaCaixa.Close;
      dmContaCaixa.qContaCaixa.SQL.Clear;
      dmContaCaixa.qContaCaixa.SQL.Add( 'SELECT * FROM CRMCONTACAIXA ORDER BY ' + Column.FieldName );
      dmContaCaixa.qContaCaixa.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmContaCaixa.qContaCaixa.Close;
      dmContaCaixa.qContaCaixa.SQL.Clear;
      dmContaCaixa.qContaCaixa.SQL.Add( 'SELECT * FROM CRMCONTACAIXA ORDER BY ' + Column.FieldName + ' DESC' );
      dmContaCaixa.qContaCaixa.Open;
      flag := 1;
   end;


   For i := 0 to dbAcesso.Columns.Count -1 do
     dbAcesso.Columns[i].Title.Font.Color := clNavy;

   dbAcesso.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbAcesso, true, flag );
end;

procedure TfVisaoContaCaixa.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmContaCaixa, dmContaCaixa);
end;

end.







