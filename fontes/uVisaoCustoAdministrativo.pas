unit uVisaoCustoAdministrativo;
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
  TfVisaoCustoAdministrativo = class(TForm)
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
    dbCustoAdministrativo: TJvDBGrid;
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
    procedure dbCustoAdministrativoColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbCustoAdministrativoDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbCustoAdministrativoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbCustoAdministrativoTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbCustoAdministrativoDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoCustoAdministrativo: TfVisaoCustoAdministrativo;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmCustoAdministrativo,
  uCadastroCustoAdministrativo;

{$R *.dfm}

procedure TfVisaoCustoAdministrativo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroCustoAdministrativo <> Nil then
    fCadastroCustoAdministrativo.Close;

  fMain.DeletaMenu( fVisaoCustoAdministrativo );
  FreeAndNil(dmCustoAdministrativo);
  fVisaoCustoAdministrativo := nil;
  Action := caFree;
end;

procedure TfVisaoCustoAdministrativo.ToolButton1Click(Sender: TObject);
begin
  fVisaoCustoAdministrativo.Close;
end;

procedure TfVisaoCustoAdministrativo.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoCustoAdministrativo );

  CarregaGridj( dbCustoAdministrativo );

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
  For I:= 0 to dmCustoAdministrativo.qCustoAdministrativo.FieldCount -1 do
  begin
      If dmCustoAdministrativo.qCustoAdministrativo.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmCustoAdministrativo.qCustoAdministrativo.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmCustoAdministrativo.qCustoAdministrativo.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbCustoAdministrativo.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoCustoAdministrativo.RxSpeedButton2Click(Sender: TObject);
begin
  dmCustoAdministrativo.qCustoAdministrativo.First;
end;

procedure TfVisaoCustoAdministrativo.RxSpeedButton7Click(Sender: TObject);
begin
  dmCustoAdministrativo.qCustoAdministrativo.Prior;
end;

procedure TfVisaoCustoAdministrativo.RxSpeedButton8Click(Sender: TObject);
begin
  dmCustoAdministrativo.qCustoAdministrativo.Next;
end;

procedure TfVisaoCustoAdministrativo.RxSpeedButton9Click(Sender: TObject);
begin
  dmCustoAdministrativo.qCustoAdministrativo.Last;
end;

procedure TfVisaoCustoAdministrativo.sbNovoClick(Sender: TObject);
begin
  if fCadastroCustoAdministrativo = nil then
  begin
    dmCustoAdministrativo.qCustoAdministrativo.Append;
    dmCustoAdministrativo.qCustoAdministrativoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroCustoAdministrativo, fCadastroCustoAdministrativo);
    fMain.AdicionaMenu( fCadastroCustoAdministrativo );
    fCadastroCustoAdministrativo.Show;
  end
  else
    fCadastroCustoAdministrativo.Show;
end;

procedure TfVisaoCustoAdministrativo.sbExcluirClick(Sender: TObject);
begin
  if dmCustoAdministrativo.qCustoAdministrativo.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmCustoAdministrativo.qCustoAdministrativo.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoCustoAdministrativo.sbEditarClick(Sender: TObject);
begin
  if dmCustoAdministrativo.qCustoAdministrativo.Eof then
    Exit;

  if fCadastroCustoAdministrativo = nil then
  begin
    Application.CreateForm(TfCadastroCustoAdministrativo, fCadastroCustoAdministrativo);
    fMain.AdicionaMenu( fCadastroCustoAdministrativo );
    fCadastroCustoAdministrativo.Show;
  end
  else
    fCadastroCustoAdministrativo.Show;
end;

procedure TfVisaoCustoAdministrativo.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbCustoAdministrativo.DataSource.DataSet ).Close;
  TQuery( dbCustoAdministrativo.DataSource.DataSet ).SQL.Clear;
  TQuery( dbCustoAdministrativo.DataSource.DataSet ).SQL.Add(' SELECT * FROM CRMCUSTOADMINISTRATIVO ');
  TQuery( dbCustoAdministrativo.DataSource.DataSet ).SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(FMain.Empresa));

  if cOrdem <> '' then
    TQuery( dbCustoAdministrativo.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbCustoAdministrativo.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbCustoAdministrativo.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbCustoAdministrativo.Columns.Count - 1 do
    if dbCustoAdministrativo.Columns[i].FieldName = cOrdem1 then
      dbCustoAdministrativo.Columns[i].Title.Font.Color := clRed
    else
      dbCustoAdministrativo.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoCustoAdministrativo.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmCustoAdministrativo.qCustoAdministrativo.FieldCount -1 do
      begin
        If dmCustoAdministrativo.qCustoAdministrativo.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmCustoAdministrativo.qCustoAdministrativo.Fields[I].DataType = ftinteger)  or
             (dmCustoAdministrativo.qCustoAdministrativo.Fields[I].DataType = ftsmallint) or
             (dmCustoAdministrativo.qCustoAdministrativo.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmCustoAdministrativo.qCustoAdministrativo.Locate(dmCustoAdministrativo.qCustoAdministrativo.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmCustoAdministrativo.qCustoAdministrativo.Locate(dmCustoAdministrativo.qCustoAdministrativo.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoCustoAdministrativo.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbCustoAdministrativo;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoCustoAdministrativo.dbCustoAdministrativoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbCustoAdministrativo, true, flag );
end;

procedure TfVisaoCustoAdministrativo.dbCustoAdministrativoDblClick(Sender: TObject);
begin
  if fMain.A081103.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoCustoAdministrativo.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A081104.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A081103.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A081101.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoCustoAdministrativo.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoCustoAdministrativo.dbCustoAdministrativoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbCustoAdministrativo.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbCustoAdministrativo.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbCustoAdministrativo.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbCustoAdministrativo.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbCustoAdministrativo.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbCustoAdministrativo.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbCustoAdministrativo.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoCustoAdministrativo.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroCustoAdministrativo = nil then
  begin
    dmCustoAdministrativo.qCustoAdministrativo.Append;
    dmCustoAdministrativo.qCustoAdministrativoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroCustoAdministrativo, fCadastroCustoAdministrativo);
    fMain.AdicionaMenu( fCadastroCustoAdministrativo );
    fCadastroCustoAdministrativo.Show;
  end
  else
    fCadastroCustoAdministrativo.Show;
end;

procedure TfVisaoCustoAdministrativo.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroCustoAdministrativo = nil then
  begin
    Application.CreateForm(TfCadastroCustoAdministrativo, fCadastroCustoAdministrativo);
    fMain.AdicionaMenu( fCadastroCustoAdministrativo );
    fCadastroCustoAdministrativo.Show;
  end
  else
    fCadastroCustoAdministrativo.Show;
end;

procedure TfVisaoCustoAdministrativo.dbCustoAdministrativoTitleClick(Column: TColumn);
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
      dmCustoAdministrativo.qCustoAdministrativo.Close;
      dmCustoAdministrativo.qCustoAdministrativo.SQL.Clear;
      dmCustoAdministrativo.qCustoAdministrativo.SQL.Add( 'SELECT * FROM CRMCUSTOADMINISTRATIVO ');
      dmCustoAdministrativo.qCustoAdministrativo.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(FMain.Empresa));
      dmCustoAdministrativo.qCustoAdministrativo.SQL.Add( ' ORDER BY ' + Column.FieldName );
      dmCustoAdministrativo.qCustoAdministrativo.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmCustoAdministrativo.qCustoAdministrativo.Close;
      dmCustoAdministrativo.qCustoAdministrativo.SQL.Clear;
      dmCustoAdministrativo.qCustoAdministrativo.SQL.Add( 'SELECT * FROM CRMCUSTOADMINISTRATIVO ');
      dmCustoAdministrativo.qCustoAdministrativo.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(FMain.Empresa));
      dmCustoAdministrativo.qCustoAdministrativo.SQL.Add( ' ORDER BY ' + Column.FieldName + ' DESC' );
      dmCustoAdministrativo.qCustoAdministrativo.Open;
      flag := 1;
   end;


   For i := 0 to dbCustoAdministrativo.Columns.Count -1 do
     dbCustoAdministrativo.Columns[i].Title.Font.Color := clNavy;

   dbCustoAdministrativo.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbCustoAdministrativo, true, flag );
end;

procedure TfVisaoCustoAdministrativo.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmCustoAdministrativo, dmCustoAdministrativo);
end;

procedure TfVisaoCustoAdministrativo.dbCustoAdministrativoDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmCustoAdministrativo.qCustoAdministrativo.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'ATIVO' then
  begin
    if dmCustoAdministrativo.qCustoAdministrativoATIVO.Value = 'S' then
    begin
      dbCustoAdministrativo.Canvas.FillRect(Rect);
      ImageList1.Draw(dbCustoAdministrativo.Canvas, Rect.Left + 12 , Rect.Top + 1, 1);
    end
    else
    begin
      dbCustoAdministrativo.Canvas.FillRect(Rect);
      ImageList1.Draw(dbCustoAdministrativo.Canvas, Rect.Left + 12 , Rect.Top + 1, 0);
    end;
  end;
end;

end.







