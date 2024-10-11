unit uVisaoContato;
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
  TfVisaoContato = class(TForm)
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
    procedure dbContatoColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbContatoDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbContatoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbContatoTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbContatoDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoContato: TfVisaoContato;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmContato,
  uCadastroContato;

{$R *.dfm}

procedure TfVisaoContato.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroContato <> Nil then
    fCadastroContato.Close;

  fMain.DeletaMenu( fVisaoContato );
  FreeAndNil(dmContato);
  fVisaoContato := nil;
  Action := caFree;
end;

procedure TfVisaoContato.ToolButton1Click(Sender: TObject);
begin
  fVisaoContato.Close;
end;

procedure TfVisaoContato.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoContato );

  CarregaGridj( dbContato );

//  cOrdem := OrdemGridj( dbContato );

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
  For I:= 0 to dmContato.qContato.FieldCount -1 do
  begin
      If dmContato.qContato.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmContato.qContato.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmContato.qContato.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbContato.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoContato.RxSpeedButton2Click(Sender: TObject);
begin
  dmContato.qContato.First;
end;

procedure TfVisaoContato.RxSpeedButton7Click(Sender: TObject);
begin
  dmContato.qContato.Prior;
end;

procedure TfVisaoContato.RxSpeedButton8Click(Sender: TObject);
begin
  dmContato.qContato.Next;
end;

procedure TfVisaoContato.RxSpeedButton9Click(Sender: TObject);
begin
  dmContato.qContato.Last;
end;

procedure TfVisaoContato.sbNovoClick(Sender: TObject);
begin
  if fCadastroContato = nil then
  begin
    dmContato.qContato.Append;
    dmContato.qContatoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroContato, fCadastroContato);
    fMain.AdicionaMenu( fCadastroContato );
    fCadastroContato.Show;
  end
  else
    fCadastroContato.Show;
end;

procedure TfVisaoContato.sbExcluirClick(Sender: TObject);
begin
  if dmContato.qContato.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmContato.qContato.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoContato.sbEditarClick(Sender: TObject);
begin
  if dmContato.qContato.Eof then
    Exit;

  if fCadastroContato = nil then
  begin
    Application.CreateForm(TfCadastroContato, fCadastroContato);
    fMain.AdicionaMenu( fCadastroContato );
    fCadastroContato.Show;
  end
  else
    fCadastroContato.Show;
end;

procedure TfVisaoContato.sbAtualizarClick(Sender: TObject);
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
  TQuery( dbContato.DataSource.DataSet ).SQL.Add( ' SELECT * FROM CRMCONTATO ');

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

procedure TfVisaoContato.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmContato.qContato.FieldCount -1 do
      begin
        If dmContato.qContato.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmContato.qContato.Fields[I].DataType = ftinteger)  or
             (dmContato.qContato.Fields[I].DataType = ftsmallint) or
             (dmContato.qContato.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmContato.qContato.Locate(dmContato.qContato.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmContato.qContato.Locate(dmContato.qContato.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoContato.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbContato;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoContato.dbContatoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbContato, true, flag );
end;

procedure TfVisaoContato.dbContatoDblClick(Sender: TObject);
begin
  if fMain.A081203.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoContato.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A081204.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A081203.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A081201.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoContato.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoContato.dbContatoMouseMove(Sender: TObject;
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

procedure TfVisaoContato.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroContato = nil then
  begin
    dmContato.qContato.Append;
    dmContato.qContatoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroContato, fCadastroContato);
    fMain.AdicionaMenu( fCadastroContato );
    fCadastroContato.Show;
  end
  else
    fCadastroContato.Show;
end;

procedure TfVisaoContato.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroContato = nil then
  begin
    Application.CreateForm(TfCadastroContato, fCadastroContato);
    fMain.AdicionaMenu( fCadastroContato );
    fCadastroContato.Show;
  end
  else
    fCadastroContato.Show;
end;

procedure TfVisaoContato.dbContatoTitleClick(Column: TColumn);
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
      dmContato.qContato.Close;
      dmContato.qContato.SQL.Clear;
      dmContato.qContato.SQL.Add( 'SELECT * FROM CRMCONTATO ORDER BY ' + Column.FieldName );
      dmContato.qContato.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmContato.qContato.Close;
      dmContato.qContato.SQL.Clear;
      dmContato.qContato.SQL.Add( 'SELECT * FROM CRMCONTATO ORDER BY ' + Column.FieldName + ' DESC' );
      dmContato.qContato.Open;
      flag := 1;
   end;


   For i := 0 to dbContato.Columns.Count -1 do
     dbContato.Columns[i].Title.Font.Color := clNavy;

   dbContato.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbContato, true, flag );
end;

procedure TfVisaoContato.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmContato, dmContato);
end;

procedure TfVisaoContato.dbContatoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmContato.qContato.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'ATIVO' then
  begin
    if dmContato.qContatoATIVO.Value = 'S' then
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

end.







