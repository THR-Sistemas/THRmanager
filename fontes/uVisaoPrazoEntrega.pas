unit uVisaoPrazoEntrega;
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
  TfVisaoPrazoEntrega = class(TForm)
    ImageList1: TImageList;
    dbPrazoEntrega: TJvDBGrid;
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
    procedure dbPrazoEntregaColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbPrazoEntregaDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbPrazoEntregaMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbPrazoEntregaTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbPrazoEntregaDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoPrazoEntrega: TfVisaoPrazoEntrega;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmPrazoEntrega,
  uCadastroPrazoEntrega;

{$R *.dfm}

procedure TfVisaoPrazoEntrega.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroPrazoEntrega <> Nil then
    fCadastroPrazoEntrega.Close;

  fMain.DeletaMenu( fVisaoPrazoEntrega );
  FreeAndNil(dmPrazoEntrega);
  fVisaoPrazoEntrega := nil;
  Action := caFree;
end;

procedure TfVisaoPrazoEntrega.ToolButton1Click(Sender: TObject);
begin
  fVisaoPrazoEntrega.Close;
end;

procedure TfVisaoPrazoEntrega.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoPrazoEntrega );

  CarregaGridj( dbPrazoEntrega );

//  cOrdem := OrdemGridj( dbPrazoEntrega );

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
  For I:= 0 to dmPrazoEntrega.qPrazoEntrega.FieldCount -1 do
  begin
      If dmPrazoEntrega.qPrazoEntrega.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmPrazoEntrega.qPrazoEntrega.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmPrazoEntrega.qPrazoEntrega.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbPrazoEntrega.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoPrazoEntrega.RxSpeedButton2Click(Sender: TObject);
begin
  dmPrazoEntrega.qPrazoEntrega.First;
end;

procedure TfVisaoPrazoEntrega.RxSpeedButton7Click(Sender: TObject);
begin
  dmPrazoEntrega.qPrazoEntrega.Prior;
end;

procedure TfVisaoPrazoEntrega.RxSpeedButton8Click(Sender: TObject);
begin
  dmPrazoEntrega.qPrazoEntrega.Next;
end;

procedure TfVisaoPrazoEntrega.RxSpeedButton9Click(Sender: TObject);
begin
  dmPrazoEntrega.qPrazoEntrega.Last;
end;

procedure TfVisaoPrazoEntrega.sbNovoClick(Sender: TObject);
begin
  if fCadastroPrazoEntrega = nil then
  begin
    dmPrazoEntrega.qPrazoEntrega.Append;
    dmPrazoEntrega.qPrazoEntregaCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroPrazoEntrega, fCadastroPrazoEntrega);
    fMain.AdicionaMenu( fCadastroPrazoEntrega );
    fCadastroPrazoEntrega.Show;
  end
  else
    fCadastroPrazoEntrega.Show;
end;

procedure TfVisaoPrazoEntrega.sbExcluirClick(Sender: TObject);
begin
  if dmPrazoEntrega.qPrazoEntrega.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmPrazoEntrega.qPrazoEntrega.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoPrazoEntrega.sbEditarClick(Sender: TObject);
begin
  if dmPrazoEntrega.qPrazoEntrega.Eof then
    Exit;

  if fCadastroPrazoEntrega = nil then
  begin
    Application.CreateForm(TfCadastroPrazoEntrega, fCadastroPrazoEntrega);
    fMain.AdicionaMenu( fCadastroPrazoEntrega );
    fCadastroPrazoEntrega.Show;
  end
  else
    fCadastroPrazoEntrega.Show;
end;

procedure TfVisaoPrazoEntrega.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbPrazoEntrega.DataSource.DataSet ).Close;
  TQuery( dbPrazoEntrega.DataSource.DataSet ).SQL.Clear;
  TQuery( dbPrazoEntrega.DataSource.DataSet ).SQL.Add( ' SELECT * FROM CRMPRAZOENTREGA ');

  if cOrdem <> '' then
    TQuery( dbPrazoEntrega.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbPrazoEntrega.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbPrazoEntrega.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbPrazoEntrega.Columns.Count - 1 do
    if dbPrazoEntrega.Columns[i].FieldName = cOrdem1 then
      dbPrazoEntrega.Columns[i].Title.Font.Color := clRed
    else
      dbPrazoEntrega.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoPrazoEntrega.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmPrazoEntrega.qPrazoEntrega.FieldCount -1 do
      begin
        If dmPrazoEntrega.qPrazoEntrega.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmPrazoEntrega.qPrazoEntrega.Fields[I].DataType = ftinteger)  or
             (dmPrazoEntrega.qPrazoEntrega.Fields[I].DataType = ftsmallint) or
             (dmPrazoEntrega.qPrazoEntrega.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmPrazoEntrega.qPrazoEntrega.Locate(dmPrazoEntrega.qPrazoEntrega.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmPrazoEntrega.qPrazoEntrega.Locate(dmPrazoEntrega.qPrazoEntrega.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoPrazoEntrega.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbPrazoEntrega;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoPrazoEntrega.dbPrazoEntregaColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbPrazoEntrega, true, flag );
end;

procedure TfVisaoPrazoEntrega.dbPrazoEntregaDblClick(Sender: TObject);
begin
  if fMain.A081003.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoPrazoEntrega.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A081004.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A081003.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A081001.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoPrazoEntrega.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoPrazoEntrega.dbPrazoEntregaMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbPrazoEntrega.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbPrazoEntrega.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbPrazoEntrega.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbPrazoEntrega.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbPrazoEntrega.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbPrazoEntrega.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbPrazoEntrega.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoPrazoEntrega.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroPrazoEntrega = nil then
  begin
    dmPrazoEntrega.qPrazoEntrega.Append;
    dmPrazoEntrega.qPrazoEntregaCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroPrazoEntrega, fCadastroPrazoEntrega);
    fMain.AdicionaMenu( fCadastroPrazoEntrega );
    fCadastroPrazoEntrega.Show;
  end
  else
    fCadastroPrazoEntrega.Show;
end;

procedure TfVisaoPrazoEntrega.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroPrazoEntrega = nil then
  begin
    Application.CreateForm(TfCadastroPrazoEntrega, fCadastroPrazoEntrega);
    fMain.AdicionaMenu( fCadastroPrazoEntrega );
    fCadastroPrazoEntrega.Show;
  end
  else
    fCadastroPrazoEntrega.Show;
end;

procedure TfVisaoPrazoEntrega.dbPrazoEntregaTitleClick(Column: TColumn);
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
      dmPrazoEntrega.qPrazoEntrega.Close;
      dmPrazoEntrega.qPrazoEntrega.SQL.Clear;
      dmPrazoEntrega.qPrazoEntrega.SQL.Add( 'SELECT * FROM CRMPRAZOENTREGA ORDER BY ' + Column.FieldName );
      dmPrazoEntrega.qPrazoEntrega.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmPrazoEntrega.qPrazoEntrega.Close;
      dmPrazoEntrega.qPrazoEntrega.SQL.Clear;
      dmPrazoEntrega.qPrazoEntrega.SQL.Add( 'SELECT * FROM CRMPRAZOENTREGA ORDER BY ' + Column.FieldName + ' DESC' );
      dmPrazoEntrega.qPrazoEntrega.Open;
      flag := 1;
   end;


   For i := 0 to dbPrazoEntrega.Columns.Count -1 do
     dbPrazoEntrega.Columns[i].Title.Font.Color := clNavy;

   dbPrazoEntrega.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbPrazoEntrega, true, flag );
end;

procedure TfVisaoPrazoEntrega.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmPrazoEntrega, dmPrazoEntrega);
end;

procedure TfVisaoPrazoEntrega.dbPrazoEntregaDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmPrazoEntrega.qPrazoEntrega.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'ATIVO' then
  begin
    if dmPrazoEntrega.qPrazoEntregaATIVO.Value = 'S' then
    begin
      dbPrazoEntrega.Canvas.FillRect(Rect);
      ImageList1.Draw(dbPrazoEntrega.Canvas, Rect.Left + 11 , Rect.Top + 1, 1);
    end
    else
    begin
      dbPrazoEntrega.Canvas.FillRect(Rect);
      ImageList1.Draw(dbPrazoEntrega.Canvas, Rect.Left + 11 , Rect.Top + 1, 0);
    end;
  end;
end;

end.







