unit uVisaoTipoDocumento;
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
  TfVisaoTipoDocumento = class(TForm)
    ImageList1: TImageList;
    dbTipoDocumento: TJvDBGrid;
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
    Panel1: TPanel;
    Shape2: TShape;
    Image4: TImage;
    Image5: TImage;
    Label4: TLabel;
    Label5: TLabel;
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
    procedure dbTipoDocumentoColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbTipoDocumentoDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbTipoDocumentoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbTipoDocumentoTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbTipoDocumentoDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoTipoDocumento: TfVisaoTipoDocumento;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmTipoDocumento,
  uCadastroTipoDocumento;

{$R *.dfm}

procedure TfVisaoTipoDocumento.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroTipoDocumento <> Nil then
    fCadastroTipoDocumento.Close;

  fMain.DeletaMenu( fVisaoTipoDocumento );
  FreeAndNil(dmTipoDocumento);
  fVisaoTipoDocumento := nil;
  Action := caFree;
end;

procedure TfVisaoTipoDocumento.ToolButton1Click(Sender: TObject);
begin
  fVisaoTipoDocumento.Close;
end;

procedure TfVisaoTipoDocumento.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoTipoDocumento );

  CarregaGridj( dbTipoDocumento );

//  cOrdem := OrdemGridj( dbTipoDocumento );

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
  For I:= 0 to dmTipoDocumento.qTipoDocumento.FieldCount -1 do
  begin
      If dmTipoDocumento.qTipoDocumento.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmTipoDocumento.qTipoDocumento.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmTipoDocumento.qTipoDocumento.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbTipoDocumento.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoTipoDocumento.RxSpeedButton2Click(Sender: TObject);
begin
  dmTipoDocumento.qTipoDocumento.First;
end;

procedure TfVisaoTipoDocumento.RxSpeedButton7Click(Sender: TObject);
begin
  dmTipoDocumento.qTipoDocumento.Prior;
end;

procedure TfVisaoTipoDocumento.RxSpeedButton8Click(Sender: TObject);
begin
  dmTipoDocumento.qTipoDocumento.Next;
end;

procedure TfVisaoTipoDocumento.RxSpeedButton9Click(Sender: TObject);
begin
  dmTipoDocumento.qTipoDocumento.Last;
end;

procedure TfVisaoTipoDocumento.sbNovoClick(Sender: TObject);
begin
  if fCadastroTipoDocumento = nil then
  begin
    dmTipoDocumento.qTipoDocumento.Append;
    dmTipoDocumento.qTipoDocumentoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroTipoDocumento, fCadastroTipoDocumento);
    fMain.AdicionaMenu( fCadastroTipoDocumento );
    fCadastroTipoDocumento.Show;
  end
  else
    fCadastroTipoDocumento.Show;
end;

procedure TfVisaoTipoDocumento.sbExcluirClick(Sender: TObject);
begin
  if dmTipoDocumento.qTipoDocumento.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmTipoDocumento.qTipoDocumento.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoTipoDocumento.sbEditarClick(Sender: TObject);
begin
  if dmTipoDocumento.qTipoDocumento.Eof then
    Exit;

  if fCadastroTipoDocumento = nil then
  begin
    Application.CreateForm(TfCadastroTipoDocumento, fCadastroTipoDocumento);
    fMain.AdicionaMenu( fCadastroTipoDocumento );
    fCadastroTipoDocumento.Show;
  end
  else
    fCadastroTipoDocumento.Show;
end;

procedure TfVisaoTipoDocumento.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbTipoDocumento.DataSource.DataSet ).Close;
  TQuery( dbTipoDocumento.DataSource.DataSet ).SQL.Clear;
  TQuery( dbTipoDocumento.DataSource.DataSet ).SQL.Add( ' SELECT * FROM CRMTIPODOCUMENTO ');

  if cOrdem <> '' then
    TQuery( dbTipoDocumento.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbTipoDocumento.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbTipoDocumento.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbTipoDocumento.Columns.Count - 1 do
    if dbTipoDocumento.Columns[i].FieldName = cOrdem1 then
      dbTipoDocumento.Columns[i].Title.Font.Color := clRed
    else
      dbTipoDocumento.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoTipoDocumento.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmTipoDocumento.qTipoDocumento.FieldCount -1 do
      begin
        If dmTipoDocumento.qTipoDocumento.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmTipoDocumento.qTipoDocumento.Fields[I].DataType = ftinteger)  or
             (dmTipoDocumento.qTipoDocumento.Fields[I].DataType = ftsmallint) or
             (dmTipoDocumento.qTipoDocumento.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmTipoDocumento.qTipoDocumento.Locate(dmTipoDocumento.qTipoDocumento.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmTipoDocumento.qTipoDocumento.Locate(dmTipoDocumento.qTipoDocumento.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoTipoDocumento.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbTipoDocumento;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoTipoDocumento.dbTipoDocumentoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbTipoDocumento, true, flag );
end;

procedure TfVisaoTipoDocumento.dbTipoDocumentoDblClick(Sender: TObject);
begin
  if fMain.A080803.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoTipoDocumento.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A080804.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A080803.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A080801.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoTipoDocumento.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoTipoDocumento.dbTipoDocumentoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbTipoDocumento.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbTipoDocumento.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbTipoDocumento.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbTipoDocumento.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbTipoDocumento.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbTipoDocumento.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbTipoDocumento.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoTipoDocumento.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroTipoDocumento = nil then
  begin
    dmTipoDocumento.qTipoDocumento.Append;
    dmTipoDocumento.qTipoDocumentoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroTipoDocumento, fCadastroTipoDocumento);
    fMain.AdicionaMenu( fCadastroTipoDocumento );
    fCadastroTipoDocumento.Show;
  end
  else
    fCadastroTipoDocumento.Show;
end;

procedure TfVisaoTipoDocumento.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroTipoDocumento = nil then
  begin
    Application.CreateForm(TfCadastroTipoDocumento, fCadastroTipoDocumento);
    fMain.AdicionaMenu( fCadastroTipoDocumento );
    fCadastroTipoDocumento.Show;
  end
  else
    fCadastroTipoDocumento.Show;
end;

procedure TfVisaoTipoDocumento.dbTipoDocumentoTitleClick(Column: TColumn);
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
      dmTipoDocumento.qTipoDocumento.Close;
      dmTipoDocumento.qTipoDocumento.SQL.Clear;
      dmTipoDocumento.qTipoDocumento.SQL.Add( 'SELECT * FROM CRMTIPODOCUMENTO ORDER BY ' + Column.FieldName );
      dmTipoDocumento.qTipoDocumento.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmTipoDocumento.qTipoDocumento.Close;
      dmTipoDocumento.qTipoDocumento.SQL.Clear;
      dmTipoDocumento.qTipoDocumento.SQL.Add( 'SELECT * FROM CRMTIPODOCUMENTO ORDER BY ' + Column.FieldName + ' DESC' );
      dmTipoDocumento.qTipoDocumento.Open;
      flag := 1;
   end;


   For i := 0 to dbTipoDocumento.Columns.Count -1 do
     dbTipoDocumento.Columns[i].Title.Font.Color := clNavy;

   dbTipoDocumento.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbTipoDocumento, true, flag );
end;

procedure TfVisaoTipoDocumento.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmTipoDocumento, dmTipoDocumento);
end;

procedure TfVisaoTipoDocumento.dbTipoDocumentoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmTipoDocumento.qTipoDocumento.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'TIPO' then
  begin
    if dmTipoDocumento.qTipoDocumentoTIPO.Value = 'P' then
    begin
      dbTipoDocumento.Canvas.FillRect(Rect);
      ImageList1.Draw(dbTipoDocumento.Canvas, Rect.Left + 8 , Rect.Top + 1, 3);
    end
    else
    begin
      dbTipoDocumento.Canvas.FillRect(Rect);
      ImageList1.Draw(dbTipoDocumento.Canvas, Rect.Left + 8  , Rect.Top + 1, 2);
    end;
  end
  else if UpperCase(Column.Field.FieldName) = 'ATIVO' then
  begin
    if dmTipoDocumento.qTipoDocumentoATIVO.Value = 'S' then
    begin
      dbTipoDocumento.Canvas.FillRect(Rect);
      ImageList1.Draw(dbTipoDocumento.Canvas, Rect.Left + 11 , Rect.Top + 1, 1);
    end
    else
    begin
      dbTipoDocumento.Canvas.FillRect(Rect);
      ImageList1.Draw(dbTipoDocumento.Canvas, Rect.Left + 11 , Rect.Top + 1, 0);
    end;
  end;
end;

end.







