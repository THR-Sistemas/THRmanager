unit uVisaoPlanoContas;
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
  TfVisaoPlanoContas = class(TForm)
    ImageList1: TImageList;
    dbPlanoContas: TJvDBGrid;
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
    procedure dbPlanoContasColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbPlanoContasDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbPlanoContasMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbPlanoContasTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbPlanoContasDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoPlanoContas: TfVisaoPlanoContas;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmPlanoContas,
  uCadastroPlanoContas;

{$R *.dfm}

procedure TfVisaoPlanoContas.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroPlanoContas <> Nil then
    fCadastroPlanoContas.Close;

  fMain.DeletaMenu( fVisaoPlanoContas );
  FreeAndNil(dmPlanoContas);
  fVisaoPlanoContas := nil;
  Action := caFree;
end;

procedure TfVisaoPlanoContas.ToolButton1Click(Sender: TObject);
begin
  fVisaoPlanoContas.Close;
end;

procedure TfVisaoPlanoContas.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoPlanoContas );

  CarregaGridj( dbPlanoContas );

//  cOrdem := OrdemGridj( dbPlanoContas );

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
  For I:= 0 to dmPlanoContas.qPlanoContas.FieldCount -1 do
  begin
      If dmPlanoContas.qPlanoContas.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmPlanoContas.qPlanoContas.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmPlanoContas.qPlanoContas.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbPlanoContas.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoPlanoContas.RxSpeedButton2Click(Sender: TObject);
begin
  dmPlanoContas.qPlanoContas.First;
end;

procedure TfVisaoPlanoContas.RxSpeedButton7Click(Sender: TObject);
begin
  dmPlanoContas.qPlanoContas.Prior;
end;

procedure TfVisaoPlanoContas.RxSpeedButton8Click(Sender: TObject);
begin
  dmPlanoContas.qPlanoContas.Next;
end;

procedure TfVisaoPlanoContas.RxSpeedButton9Click(Sender: TObject);
begin
  dmPlanoContas.qPlanoContas.Last;
end;

procedure TfVisaoPlanoContas.sbNovoClick(Sender: TObject);
begin
  if fCadastroPlanoContas = nil then
  begin
    dmPlanoContas.qPlanoContas.Append;
    dmPlanoContas.qPlanoContasCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroPlanoContas, fCadastroPlanoContas);
    fMain.AdicionaMenu( fCadastroPlanoContas );
    fCadastroPlanoContas.Show;
  end
  else
    fCadastroPlanoContas.Show;
end;

procedure TfVisaoPlanoContas.sbExcluirClick(Sender: TObject);
begin
  if dmPlanoContas.qPlanoContas.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmPlanoContas.qPlanoContas.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoPlanoContas.sbEditarClick(Sender: TObject);
begin
  if dmPlanoContas.qPlanoContas.Eof then
    Exit;

  if fCadastroPlanoContas = nil then
  begin
    Application.CreateForm(TfCadastroPlanoContas, fCadastroPlanoContas);
    fMain.AdicionaMenu( fCadastroPlanoContas );
    fCadastroPlanoContas.Show;
  end
  else
    fCadastroPlanoContas.Show;
end;

procedure TfVisaoPlanoContas.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbPlanoContas.DataSource.DataSet ).Close;
  TQuery( dbPlanoContas.DataSource.DataSet ).SQL.Clear;
  TQuery( dbPlanoContas.DataSource.DataSet ).SQL.Add( ' SELECT * FROM CRMPLANOCONTAS ');

  if cOrdem <> '' then
    TQuery( dbPlanoContas.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbPlanoContas.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbPlanoContas.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbPlanoContas.Columns.Count - 1 do
    if dbPlanoContas.Columns[i].FieldName = cOrdem1 then
      dbPlanoContas.Columns[i].Title.Font.Color := clRed
    else
      dbPlanoContas.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoPlanoContas.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmPlanoContas.qPlanoContas.FieldCount -1 do
      begin
        If dmPlanoContas.qPlanoContas.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmPlanoContas.qPlanoContas.Fields[I].DataType = ftinteger)  or
             (dmPlanoContas.qPlanoContas.Fields[I].DataType = ftsmallint) or
             (dmPlanoContas.qPlanoContas.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmPlanoContas.qPlanoContas.Locate(dmPlanoContas.qPlanoContas.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmPlanoContas.qPlanoContas.Locate(dmPlanoContas.qPlanoContas.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoPlanoContas.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbPlanoContas;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoPlanoContas.dbPlanoContasColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbPlanoContas, true, flag );
end;

procedure TfVisaoPlanoContas.dbPlanoContasDblClick(Sender: TObject);
begin
  if fMain.A080703.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoPlanoContas.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A080704.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A080703.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A080701.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoPlanoContas.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoPlanoContas.dbPlanoContasMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbPlanoContas.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbPlanoContas.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbPlanoContas.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbPlanoContas.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbPlanoContas.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbPlanoContas.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbPlanoContas.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoPlanoContas.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroPlanoContas = nil then
  begin
    dmPlanoContas.qPlanoContas.Append;
    dmPlanoContas.qPlanoContasCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroPlanoContas, fCadastroPlanoContas);
    fMain.AdicionaMenu( fCadastroPlanoContas );
    fCadastroPlanoContas.Show;
  end
  else
    fCadastroPlanoContas.Show;
end;

procedure TfVisaoPlanoContas.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroPlanoContas = nil then
  begin
    Application.CreateForm(TfCadastroPlanoContas, fCadastroPlanoContas);
    fMain.AdicionaMenu( fCadastroPlanoContas );
    fCadastroPlanoContas.Show;
  end
  else
    fCadastroPlanoContas.Show;
end;

procedure TfVisaoPlanoContas.dbPlanoContasTitleClick(Column: TColumn);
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
      dmPlanoContas.qPlanoContas.Close;
      dmPlanoContas.qPlanoContas.SQL.Clear;
      dmPlanoContas.qPlanoContas.SQL.Add( 'SELECT * FROM CRMPLANOCONTAS ORDER BY ' + Column.FieldName );
      dmPlanoContas.qPlanoContas.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmPlanoContas.qPlanoContas.Close;
      dmPlanoContas.qPlanoContas.SQL.Clear;
      dmPlanoContas.qPlanoContas.SQL.Add( 'SELECT * FROM CRMPLANOCONTAS ORDER BY ' + Column.FieldName + ' DESC' );
      dmPlanoContas.qPlanoContas.Open;
      flag := 1;
   end;


   For i := 0 to dbPlanoContas.Columns.Count -1 do
     dbPlanoContas.Columns[i].Title.Font.Color := clNavy;

   dbPlanoContas.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbPlanoContas, true, flag );
end;

procedure TfVisaoPlanoContas.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmPlanoContas, dmPlanoContas);
end;

procedure TfVisaoPlanoContas.dbPlanoContasDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmPlanoContas.qPlanoContas.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'TIPO' then
  begin
    if dmPlanoContas.qPlanoContasTIPO.Value = 'P' then
    begin
      dbPlanoContas.Canvas.FillRect(Rect);
      ImageList1.Draw(dbPlanoContas.Canvas, Rect.Left + 8 , Rect.Top + 1, 3);
    end
    else
    begin
      dbPlanoContas.Canvas.FillRect(Rect);
      ImageList1.Draw(dbPlanoContas.Canvas, Rect.Left + 8  , Rect.Top + 1, 2);
    end;
  end
  else if UpperCase(Column.Field.FieldName) = 'ATIVO' then
  begin
    if dmPlanoContas.qPlanoContasATIVO.Value = 'S' then
    begin
      dbPlanoContas.Canvas.FillRect(Rect);
      ImageList1.Draw(dbPlanoContas.Canvas, Rect.Left + 11 , Rect.Top + 1, 1);
    end
    else
    begin
      dbPlanoContas.Canvas.FillRect(Rect);
      ImageList1.Draw(dbPlanoContas.Canvas, Rect.Left + 11 , Rect.Top + 1, 0);
    end;
  end;
end;

end.







