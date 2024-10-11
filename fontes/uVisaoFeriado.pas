unit uVisaoFeriado;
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
  TfVisaoFeriado = class(TForm)
    ImageList1: TImageList;
    dbFeriado: TJvDBGrid;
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
    procedure dbFeriadoColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbFeriadoDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbFeriadoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbFeriadoTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbFeriadoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoFeriado: TfVisaoFeriado;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmFeriado,
  uCadastroFeriado;

{$R *.dfm}

procedure TfVisaoFeriado.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroFeriado <> Nil then
    fCadastroFeriado.Close;

  fMain.DeletaMenu( fVisaoFeriado );
  FreeAndNil(dmFeriado);
  fVisaoFeriado := nil;
  Action := caFree;
end;

procedure TfVisaoFeriado.ToolButton1Click(Sender: TObject);
begin
  fVisaoFeriado.Close;
end;

procedure TfVisaoFeriado.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoFeriado );

  CarregaGridj( dbFeriado );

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
  For I:= 0 to dmFeriado.qFeriado.FieldCount -1 do
  begin
      If dmFeriado.qFeriado.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmFeriado.qFeriado.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmFeriado.qFeriado.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbFeriado.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoFeriado.RxSpeedButton2Click(Sender: TObject);
begin
  dmFeriado.qFeriado.First;
end;

procedure TfVisaoFeriado.RxSpeedButton7Click(Sender: TObject);
begin
  dmFeriado.qFeriado.Prior;
end;

procedure TfVisaoFeriado.RxSpeedButton8Click(Sender: TObject);
begin
  dmFeriado.qFeriado.Next;
end;

procedure TfVisaoFeriado.RxSpeedButton9Click(Sender: TObject);
begin
  dmFeriado.qFeriado.Last;
end;

procedure TfVisaoFeriado.sbNovoClick(Sender: TObject);
begin
  if fCadastroFeriado = nil then
  begin
    dmFeriado.qFeriado.Append;
    Application.CreateForm(tfCadastroFeriado, fCadastroFeriado);
    fMain.AdicionaMenu( fCadastroFeriado );
    fCadastroFeriado.Show;
  end
  else
    fCadastroFeriado.Show;
end;

procedure TfVisaoFeriado.sbExcluirClick(Sender: TObject);
begin
  if dmFeriado.qFeriado.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmFeriado.qFeriado.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoFeriado.sbEditarClick(Sender: TObject);
begin
  if dmFeriado.qFeriado.Eof then
    Exit;

  if fCadastroFeriado = nil then
  begin
    Application.CreateForm(TfCadastroFeriado, fCadastroFeriado);
    fMain.AdicionaMenu( fCadastroFeriado );
    fCadastroFeriado.Show;
  end
  else
    fCadastroFeriado.Show;
end;

procedure TfVisaoFeriado.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbFeriado.DataSource.DataSet ).Close;
  TQuery( dbFeriado.DataSource.DataSet ).SQL.Clear;
  TQuery( dbFeriado.DataSource.DataSet ).SQL.Add(' SELECT * FROM CRMFERIADO ');

  if cOrdem <> '' then
    TQuery( dbFeriado.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbFeriado.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbFeriado.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbFeriado.Columns.Count - 1 do
    if dbFeriado.Columns[i].FieldName = cOrdem1 then
      dbFeriado.Columns[i].Title.Font.Color := clRed
    else
      dbFeriado.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoFeriado.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmFeriado.qFeriado.FieldCount -1 do
      begin
        If dmFeriado.qFeriado.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmFeriado.qFeriado.Fields[I].DataType = ftinteger)  or
             (dmFeriado.qFeriado.Fields[I].DataType = ftsmallint) or
             (dmFeriado.qFeriado.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmFeriado.qFeriado.Locate(dmFeriado.qFeriado.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmFeriado.qFeriado.Locate(dmFeriado.qFeriado.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoFeriado.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbFeriado;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoFeriado.dbFeriadoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbFeriado, true, flag );
end;

procedure TfVisaoFeriado.dbFeriadoDblClick(Sender: TObject);
begin
  if fMain.A070403.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoFeriado.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A070404.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A070403.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A070401.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoFeriado.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoFeriado.dbFeriadoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbFeriado.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbFeriado.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbFeriado.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbFeriado.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbFeriado.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbFeriado.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbFeriado.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoFeriado.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroFeriado = nil then
  begin
    dmFeriado.qFeriado.Append;
    Application.CreateForm(TfCadastroFeriado, fCadastroFeriado);
    fMain.AdicionaMenu( fCadastroFeriado );
    fCadastroFeriado.Show;
  end
  else
    fCadastroFeriado.Show;
end;

procedure TfVisaoFeriado.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroFeriado = nil then
  begin
    Application.CreateForm(TfCadastroFeriado, fCadastroFeriado);
    fMain.AdicionaMenu( fCadastroFeriado );
    fCadastroFeriado.Show;
  end
  else
    fCadastroFeriado.Show;
end;

procedure TfVisaoFeriado.dbFeriadoTitleClick(Column: TColumn);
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
      dmFeriado.qFeriado.Close;
      dmFeriado.qFeriado.SQL.Clear;
      dmFeriado.qFeriado.SQL.Add( 'SELECT * FROM CRMFERIADO ');
      dmFeriado.qFeriado.SQL.Add( ' ORDER BY ' + Column.FieldName );
      dmFeriado.qFeriado.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmFeriado.qFeriado.Close;
      dmFeriado.qFeriado.SQL.Clear;
      dmFeriado.qFeriado.SQL.Add( 'SELECT * FROM CRMFERIADO ');
      dmFeriado.qFeriado.SQL.Add( ' ORDER BY ' + Column.FieldName + ' DESC' );
      dmFeriado.qFeriado.Open;
      flag := 1;
   end;


   For i := 0 to dbFeriado.Columns.Count -1 do
     dbFeriado.Columns[i].Title.Font.Color := clNavy;

   dbFeriado.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbFeriado, true, flag );
end;

procedure TfVisaoFeriado.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmFeriado, dmFeriado);
end;

procedure TfVisaoFeriado.dbFeriadoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmFeriado.qFeriado.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'FERIADOANUAL' then
  begin
    if dmFeriado.qFeriadoFERIADOANUAL.Value = 'S' then
    begin
      dbFeriado.Canvas.FillRect(Rect);
      ImageList1.Draw(dbFeriado.Canvas, Rect.Left + 10 , Rect.Top + 1, 1);
    end
    else
    begin
      dbFeriado.Canvas.FillRect(Rect);
      ImageList1.Draw(dbFeriado.Canvas, Rect.Left + 10 , Rect.Top + 1, 0);
    end;
  end;
end;

end.







