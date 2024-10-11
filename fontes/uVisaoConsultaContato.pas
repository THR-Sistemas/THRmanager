unit uVisaoConsultaContato;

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
  TfVisaoConsultaContato = class(TForm)
    ImageList1: TImageList;
    dbContato: TJvDBGrid;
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
    sbAtualizar: TAdvGlowButton;
    btRelatorioSintetico: TAdvGlowButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ToolButton1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RxSpeedButton2Click(Sender: TObject);
    procedure RxSpeedButton7Click(Sender: TObject);
    procedure RxSpeedButton8Click(Sender: TObject);
    procedure RxSpeedButton9Click(Sender: TObject);
    procedure sbAtualizarClick(Sender: TObject);
    procedure sbFiltarClick(Sender: TObject);
    procedure dbContatoColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbContatoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure dbContatoTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbContatoDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure btRelatorioSinteticoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoConsultaContato: TfVisaoConsultaContato;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmConsultaContato;

{$R *.dfm}

procedure TfVisaoConsultaContato.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fMain.DeletaMenu( fVisaoConsultaContato );
  FreeAndNil(dmConsultaContato);
  fVisaoConsultaContato := nil;
  Action := caFree;
end;

procedure TfVisaoConsultaContato.ToolButton1Click(Sender: TObject);
begin
  fVisaoConsultaContato.Close;
end;

procedure TfVisaoConsultaContato.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoConsultaContato );

//  CarregaGridj( dbContato );

//  cOrdem := OrdemGridj( dbContato );

  if pos(' DESC', cOrdem) > 0 then
     flag := 1
  else
     flag := 0;

  cbPesquisa.Items.Clear;
  
  For I:= 0 to dmConsultaContato.qContato.FieldCount -1 do
  begin
      If dmConsultaContato.qContato.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmConsultaContato.qContato.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmConsultaContato.qContato.Fields[I].DisplayLabel;
      end;
  end;

  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := 'Nome';
end;

procedure TfVisaoConsultaContato.RxSpeedButton2Click(Sender: TObject);
begin
  dmConsultaContato.qContato.First;
end;

procedure TfVisaoConsultaContato.RxSpeedButton7Click(Sender: TObject);
begin
  dmConsultaContato.qContato.Prior;
end;

procedure TfVisaoConsultaContato.RxSpeedButton8Click(Sender: TObject);
begin
  dmConsultaContato.qContato.Next;
end;

procedure TfVisaoConsultaContato.RxSpeedButton9Click(Sender: TObject);
begin
  dmConsultaContato.qContato.Last;
end;

procedure TfVisaoConsultaContato.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbContato.DataSource.DataSet ).Close;
  TQuery( dbContato.DataSource.DataSet ).SQL.Clear;
  TQuery( dbContato.DataSource.DataSet ).SQL.Add( ' SELECT * FROM CRMCONTATO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ATIVO = ''S'' ');

  if cOrdem <> '' then
    TQuery( dbContato.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbContato.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbContato.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbContato.Columns.Count - 1 do
    if dbContato.Columns[i].FieldName = cOrdem1 then
      dbContato.Columns[i].Title.Font.Color := clRed
    else
      dbContato.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoConsultaContato.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmConsultaContato.qContato.FieldCount -1 do
      begin
        If dmConsultaContato.qContato.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmConsultaContato.qContato.Fields[I].DataType = ftinteger)  or
             (dmConsultaContato.qContato.Fields[I].DataType = ftsmallint) or
             (dmConsultaContato.qContato.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmConsultaContato.qContato.Locate(dmConsultaContato.qContato.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmConsultaContato.qContato.Locate(dmConsultaContato.qContato.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoConsultaContato.dbContatoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbContato, true, flag );
end;

procedure TfVisaoConsultaContato.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );
end;

procedure TfVisaoConsultaContato.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoConsultaContato.dbContatoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbContato.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbContato.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbContato.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbContato.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbContato.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbContato.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbContato.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoConsultaContato.dbContatoTitleClick(Column: TColumn);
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
      dmConsultaContato.qContato.Close;
      dmConsultaContato.qContato.SQL.Clear;
      dmConsultaContato.qContato.SQL.Add( 'SELECT * FROM CRMCONTATO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ATIVO = ''S'' ORDER BY ' + Column.FieldName );
      dmConsultaContato.qContato.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmConsultaContato.qContato.Close;
      dmConsultaContato.qContato.SQL.Clear;
      dmConsultaContato.qContato.SQL.Add( 'SELECT * FROM CRMCONTATO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ATIVO = ''S'' ORDER BY ' + Column.FieldName + ' DESC');
      dmConsultaContato.qContato.Open;
      flag := 1;
   end;


   For i := 0 to dbContato.Columns.Count -1 do
     dbContato.Columns[i].Title.Font.Color := clNavy;

   dbContato.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbContato, true, flag );
end;

procedure TfVisaoConsultaContato.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmConsultaContato, dmConsultaContato);
end;

procedure TfVisaoConsultaContato.dbContatoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmConsultaContato.qContato.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'ATIVO' then
  begin
    if dmConsultaContato.qContatoATIVO.Value = 'S' then
    begin
      dbContato.Canvas.FillRect(Rect);
      ImageList1.Draw(dbContato.Canvas, Rect.Left + 11 , Rect.Top + 1, 1);
    end
    else
    begin
      dbContato.Canvas.FillRect(Rect);
      ImageList1.Draw(dbContato.Canvas, Rect.Left + 11 , Rect.Top + 1, 0);
    end;
  end;
end;

procedure TfVisaoConsultaContato.btRelatorioSinteticoClick(
  Sender: TObject);
begin
  with dmConsultaContato do
  begin
    if qContato.IsEmpty then
    begin
      Application.MessageBox('Não existe dados para exibição!', 'CRMi', MB_ICONINFORMATION);
      Abort;
    end
    else
      try
        pprContato.Print;
      except on e: exception do
        Application.MessageBox(PChar('Erro - ' + e.Message), 'CRMi', MB_ICONERROR);
      end;
  end;
end;

end.







