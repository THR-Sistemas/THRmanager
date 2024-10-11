unit uVisaoProduto;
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
  TfVisaoProduto = class(TForm)
    ImageList1: TImageList;
    dbProduto: TJvDBGrid;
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
    procedure dbProdutoColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbProdutoDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbProdutoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbProdutoTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbProdutoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoProduto: TfVisaoProduto;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmProduto,
  uCadastroProduto;

{$R *.dfm}

procedure TfVisaoProduto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroProduto <> Nil then
    fCadastroProduto.Close;

  fMain.DeletaMenu( fVisaoProduto );
  FreeAndNil(dmProduto);
  fVisaoProduto := nil;
  Action := caFree;
end;

procedure TfVisaoProduto.ToolButton1Click(Sender: TObject);
begin
  fVisaoProduto.Close;
end;

procedure TfVisaoProduto.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoProduto );

  CarregaGridj( dbProduto );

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
  For I:= 0 to dmProduto.qProduto.FieldCount -1 do
  begin
      If dmProduto.qProduto.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmProduto.qProduto.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmProduto.qProduto.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbProduto.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoProduto.RxSpeedButton2Click(Sender: TObject);
begin
  dmProduto.qProduto.First;
end;

procedure TfVisaoProduto.RxSpeedButton7Click(Sender: TObject);
begin
  dmProduto.qProduto.Prior;
end;

procedure TfVisaoProduto.RxSpeedButton8Click(Sender: TObject);
begin
  dmProduto.qProduto.Next;
end;

procedure TfVisaoProduto.RxSpeedButton9Click(Sender: TObject);
begin
  dmProduto.qProduto.Last;
end;

procedure TfVisaoProduto.sbNovoClick(Sender: TObject);
begin
  if fCadastroProduto = nil then
  begin
    dmProduto.qProduto.Append;
    dmProduto.qProdutoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroProduto, fCadastroProduto);
    fMain.AdicionaMenu( fCadastroProduto );
    fCadastroProduto.Show;
  end
  else
    fCadastroProduto.Show;
end;

procedure TfVisaoProduto.sbExcluirClick(Sender: TObject);
begin
  if dmProduto.qProduto.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmProduto.qProduto.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoProduto.sbEditarClick(Sender: TObject);
begin
  if dmProduto.qProduto.Eof then
    Exit;

  if fCadastroProduto = nil then
  begin
    Application.CreateForm(TfCadastroProduto, fCadastroProduto);
    fMain.AdicionaMenu( fCadastroProduto );
    fCadastroProduto.Show;
  end
  else
    fCadastroProduto.Show;
end;

procedure TfVisaoProduto.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbProduto.DataSource.DataSet ).Close;
  TQuery( dbProduto.DataSource.DataSet ).SQL.Clear;
  TQuery( dbProduto.DataSource.DataSet ).SQL.Add(' SELECT * FROM CRMPRODUTO ');
  TQuery( dbProduto.DataSource.DataSet ).SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(FMain.Empresa));

  if cOrdem <> '' then
    TQuery( dbProduto.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbProduto.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbProduto.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbProduto.Columns.Count - 1 do
    if dbProduto.Columns[i].FieldName = cOrdem1 then
      dbProduto.Columns[i].Title.Font.Color := clRed
    else
      dbProduto.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoProduto.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmProduto.qProduto.FieldCount -1 do
      begin
        If dmProduto.qProduto.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmProduto.qProduto.Fields[I].DataType = ftinteger)  or
             (dmProduto.qProduto.Fields[I].DataType = ftsmallint) or
             (dmProduto.qProduto.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmProduto.qProduto.Locate(dmProduto.qProduto.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmProduto.qProduto.Locate(dmProduto.qProduto.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoProduto.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbProduto;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoProduto.dbProdutoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbProduto, true, flag );
end;

procedure TfVisaoProduto.dbProdutoDblClick(Sender: TObject);
begin
  if fMain.A080503.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoProduto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A080504.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A080503.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A080501.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoProduto.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoProduto.dbProdutoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbProduto.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbProduto.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbProduto.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbProduto.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbProduto.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbProduto.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbProduto.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoProduto.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroProduto = nil then
  begin
    dmProduto.qProduto.Append;
    dmProduto.qProdutoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroProduto, fCadastroProduto);
    fMain.AdicionaMenu( fCadastroProduto );
    fCadastroProduto.Show;
  end
  else
    fCadastroProduto.Show;
end;

procedure TfVisaoProduto.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroProduto = nil then
  begin
    Application.CreateForm(TfCadastroProduto, fCadastroProduto);
    fMain.AdicionaMenu( fCadastroProduto );
    fCadastroProduto.Show;
  end
  else
    fCadastroProduto.Show;
end;

procedure TfVisaoProduto.dbProdutoTitleClick(Column: TColumn);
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
      dmProduto.qProduto.Close;
      dmProduto.qProduto.SQL.Clear;
      dmProduto.qProduto.SQL.Add( 'SELECT * FROM CRMPRODUTO ');
      dmProduto.qProduto.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(FMain.Empresa));
      dmProduto.qProduto.SQL.Add( ' ORDER BY ' + Column.FieldName );
      dmProduto.qProduto.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmProduto.qProduto.Close;
      dmProduto.qProduto.SQL.Clear;
      dmProduto.qProduto.SQL.Add( 'SELECT * FROM CRMPRODUTO ');
      dmProduto.qProduto.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(FMain.Empresa));
      dmProduto.qProduto.SQL.Add( ' ORDER BY ' + Column.FieldName + ' DESC' );
      dmProduto.qProduto.Open;
      flag := 1;
   end;


   For i := 0 to dbProduto.Columns.Count -1 do
     dbProduto.Columns[i].Title.Font.Color := clNavy;

   dbProduto.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbProduto, true, flag );
end;

procedure TfVisaoProduto.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmProduto, dmProduto);
end;

procedure TfVisaoProduto.dbProdutoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmProduto.qProduto.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'ATIVO' then
  begin
    if dmProduto.qProdutoATIVO.Value = 'S' then
    begin
      dbProduto.Canvas.FillRect(Rect);
      ImageList1.Draw(dbProduto.Canvas, Rect.Left + 12 , Rect.Top + 1, 1);
    end
    else
    begin
      dbProduto.Canvas.FillRect(Rect);
      ImageList1.Draw(dbProduto.Canvas, Rect.Left + 12 , Rect.Top + 1, 0);
    end;
  end;
end;

end.







