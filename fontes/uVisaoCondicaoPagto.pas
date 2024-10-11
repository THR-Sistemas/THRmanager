unit uVisaoCondicaoPagto;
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
  TfVisaoCondicaoPagto = class(TForm)
    ImageList1: TImageList;
    dbCondicaoPagto: TJvDBGrid;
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
    procedure dbCondicaoPagtoColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbCondicaoPagtoDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbCondicaoPagtoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbCondicaoPagtoTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbCondicaoPagtoDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoCondicaoPagto: TfVisaoCondicaoPagto;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmCondicaoPagto,
  uCadastroCondicaoPagto;

{$R *.dfm}

procedure TfVisaoCondicaoPagto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroCondicaoPagto <> Nil then
    fCadastroCondicaoPagto.Close;

  fMain.DeletaMenu( fVisaoCondicaoPagto );
  FreeAndNil(dmCondicaoPagto);
  fVisaoCondicaoPagto := nil;
  Action := caFree;
end;

procedure TfVisaoCondicaoPagto.ToolButton1Click(Sender: TObject);
begin
  fVisaoCondicaoPagto.Close;
end;

procedure TfVisaoCondicaoPagto.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoCondicaoPagto );

  CarregaGridj( dbCondicaoPagto );

//  cOrdem := OrdemGridj( dbCondicaoPagto );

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
  For I:= 0 to dmCondicaoPagto.qCondicaoPagto.FieldCount -1 do
  begin
      If dmCondicaoPagto.qCondicaoPagto.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmCondicaoPagto.qCondicaoPagto.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmCondicaoPagto.qCondicaoPagto.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbCondicaoPagto.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoCondicaoPagto.RxSpeedButton2Click(Sender: TObject);
begin
  dmCondicaoPagto.qCondicaoPagto.First;
end;

procedure TfVisaoCondicaoPagto.RxSpeedButton7Click(Sender: TObject);
begin
  dmCondicaoPagto.qCondicaoPagto.Prior;
end;

procedure TfVisaoCondicaoPagto.RxSpeedButton8Click(Sender: TObject);
begin
  dmCondicaoPagto.qCondicaoPagto.Next;
end;

procedure TfVisaoCondicaoPagto.RxSpeedButton9Click(Sender: TObject);
begin
  dmCondicaoPagto.qCondicaoPagto.Last;
end;

procedure TfVisaoCondicaoPagto.sbNovoClick(Sender: TObject);
begin
  if fCadastroCondicaoPagto = nil then
  begin
    dmCondicaoPagto.qCondicaoPagto.Append;
    dmCondicaoPagto.qCondicaoPagtoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroCondicaoPagto, fCadastroCondicaoPagto);
    fMain.AdicionaMenu( fCadastroCondicaoPagto );
    fCadastroCondicaoPagto.Show;
  end
  else
    fCadastroCondicaoPagto.Show;
end;

procedure TfVisaoCondicaoPagto.sbExcluirClick(Sender: TObject);
begin
  if dmCondicaoPagto.qCondicaoPagto.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmCondicaoPagto.qCondicaoPagto.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoCondicaoPagto.sbEditarClick(Sender: TObject);
begin
  if dmCondicaoPagto.qCondicaoPagto.Eof then
    Exit;

  if fCadastroCondicaoPagto = nil then
  begin
    Application.CreateForm(TfCadastroCondicaoPagto, fCadastroCondicaoPagto);
    fMain.AdicionaMenu( fCadastroCondicaoPagto );
    fCadastroCondicaoPagto.Show;
  end
  else
    fCadastroCondicaoPagto.Show;
end;

procedure TfVisaoCondicaoPagto.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbCondicaoPagto.DataSource.DataSet ).Close;
  TQuery( dbCondicaoPagto.DataSource.DataSet ).SQL.Clear;
  TQuery( dbCondicaoPagto.DataSource.DataSet ).SQL.Add( ' SELECT * FROM CRMCONDICAOPAGTO ');

  if cOrdem <> '' then
    TQuery( dbCondicaoPagto.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbCondicaoPagto.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbCondicaoPagto.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbCondicaoPagto.Columns.Count - 1 do
    if dbCondicaoPagto.Columns[i].FieldName = cOrdem1 then
      dbCondicaoPagto.Columns[i].Title.Font.Color := clRed
    else
      dbCondicaoPagto.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoCondicaoPagto.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmCondicaoPagto.qCondicaoPagto.FieldCount -1 do
      begin
        If dmCondicaoPagto.qCondicaoPagto.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmCondicaoPagto.qCondicaoPagto.Fields[I].DataType = ftinteger)  or
             (dmCondicaoPagto.qCondicaoPagto.Fields[I].DataType = ftsmallint) or
             (dmCondicaoPagto.qCondicaoPagto.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmCondicaoPagto.qCondicaoPagto.Locate(dmCondicaoPagto.qCondicaoPagto.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmCondicaoPagto.qCondicaoPagto.Locate(dmCondicaoPagto.qCondicaoPagto.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoCondicaoPagto.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbCondicaoPagto;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoCondicaoPagto.dbCondicaoPagtoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbCondicaoPagto, true, flag );
end;

procedure TfVisaoCondicaoPagto.dbCondicaoPagtoDblClick(Sender: TObject);
begin
  if fMain.A080903.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoCondicaoPagto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A080904.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A080903.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A080901.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoCondicaoPagto.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoCondicaoPagto.dbCondicaoPagtoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbCondicaoPagto.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbCondicaoPagto.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbCondicaoPagto.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbCondicaoPagto.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbCondicaoPagto.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbCondicaoPagto.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbCondicaoPagto.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoCondicaoPagto.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroCondicaoPagto = nil then
  begin
    dmCondicaoPagto.qCondicaoPagto.Append;
    dmCondicaoPagto.qCondicaoPagtoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroCondicaoPagto, fCadastroCondicaoPagto);
    fMain.AdicionaMenu( fCadastroCondicaoPagto );
    fCadastroCondicaoPagto.Show;
  end
  else
    fCadastroCondicaoPagto.Show;
end;

procedure TfVisaoCondicaoPagto.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroCondicaoPagto = nil then
  begin
    Application.CreateForm(TfCadastroCondicaoPagto, fCadastroCondicaoPagto);
    fMain.AdicionaMenu( fCadastroCondicaoPagto );
    fCadastroCondicaoPagto.Show;
  end
  else
    fCadastroCondicaoPagto.Show;
end;

procedure TfVisaoCondicaoPagto.dbCondicaoPagtoTitleClick(Column: TColumn);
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
      dmCondicaoPagto.qCondicaoPagto.Close;
      dmCondicaoPagto.qCondicaoPagto.SQL.Clear;
      dmCondicaoPagto.qCondicaoPagto.SQL.Add( 'SELECT * FROM CRMCONDICAOPAGTO ORDER BY ' + Column.FieldName );
      dmCondicaoPagto.qCondicaoPagto.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmCondicaoPagto.qCondicaoPagto.Close;
      dmCondicaoPagto.qCondicaoPagto.SQL.Clear;
      dmCondicaoPagto.qCondicaoPagto.SQL.Add( 'SELECT * FROM CRMCONDICAOPAGTO ORDER BY ' + Column.FieldName + ' DESC' );
      dmCondicaoPagto.qCondicaoPagto.Open;
      flag := 1;
   end;


   For i := 0 to dbCondicaoPagto.Columns.Count -1 do
     dbCondicaoPagto.Columns[i].Title.Font.Color := clNavy;

   dbCondicaoPagto.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbCondicaoPagto, true, flag );
end;

procedure TfVisaoCondicaoPagto.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmCondicaoPagto, dmCondicaoPagto);
end;

procedure TfVisaoCondicaoPagto.dbCondicaoPagtoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmCondicaoPagto.qCondicaoPagto.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'ATIVO' then
  begin
    if dmCondicaoPagto.qCondicaoPagtoATIVO.Value = 'S' then
    begin
      dbCondicaoPagto.Canvas.FillRect(Rect);
      ImageList1.Draw(dbCondicaoPagto.Canvas, Rect.Left + 11 , Rect.Top + 1, 1);
    end
    else
    begin
      dbCondicaoPagto.Canvas.FillRect(Rect);
      ImageList1.Draw(dbCondicaoPagto.Canvas, Rect.Left + 11 , Rect.Top + 1, 0);
    end;
  end;
end;

end.







