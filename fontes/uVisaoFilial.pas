unit uVisaoFilial;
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
  TfVisaoFilial = class(TForm)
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
  fVisaoFilial: TfVisaoFilial;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmFilial,
  uCadastroFilial;

{$R *.dfm}

procedure TfVisaoFilial.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroFilial <> Nil then
    fCadastroFilial.Close;

  fMain.DeletaMenu( fVisaoFilial );
  FreeAndNil(dmFilial);
  fVisaoFilial := nil;
  Action := caFree;
end;

procedure TfVisaoFilial.ToolButton1Click(Sender: TObject);
begin
  fVisaoFilial.Close;
end;

procedure TfVisaoFilial.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoFilial );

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
  For I:= 0 to dmFilial.qFilial.FieldCount -1 do
  begin
      If dmFilial.qFilial.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmFilial.qFilial.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmFilial.qFilial.Fields[I].DisplayLabel;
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

procedure TfVisaoFilial.RxSpeedButton2Click(Sender: TObject);
begin
  dmFilial.qFilial.First;
end;

procedure TfVisaoFilial.RxSpeedButton7Click(Sender: TObject);
begin
  dmFilial.qFilial.Prior;
end;

procedure TfVisaoFilial.RxSpeedButton8Click(Sender: TObject);
begin
  dmFilial.qFilial.Next;
end;

procedure TfVisaoFilial.RxSpeedButton9Click(Sender: TObject);
begin
  dmFilial.qFilial.Last;
end;

procedure TfVisaoFilial.sbNovoClick(Sender: TObject);
begin
  if fCadastroFilial = nil then
  begin
    dmFilial.qFilial.Append;
    dmFilial.qFilialCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroFilial, fCadastroFilial);
    fMain.AdicionaMenu( fCadastroFilial );
    fCadastroFilial.Show;
  end
  else
    fCadastroFilial.Show;
end;

procedure TfVisaoFilial.sbExcluirClick(Sender: TObject);
begin
  if dmFilial.qFilial.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmFilial.qFilial.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoFilial.sbEditarClick(Sender: TObject);
begin
  if dmFilial.qFilial.Eof then
    Exit;

  if fCadastroFilial = nil then
  begin
    Application.CreateForm(TfCadastroFilial, fCadastroFilial);
    fMain.AdicionaMenu( fCadastroFilial );
    fCadastroFilial.Show;
  end
  else
    fCadastroFilial.Show;
end;

procedure TfVisaoFilial.sbAtualizarClick(Sender: TObject);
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
  TQuery( dbAcesso.DataSource.DataSet ).SQL.Add(' SELECT * FROM CRMFILIAL ');
  TQuery( dbAcesso.DataSource.DataSet ).SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(FMain.Empresa));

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

procedure TfVisaoFilial.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmFilial.qFilial.FieldCount -1 do
      begin
        If dmFilial.qFilial.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmFilial.qFilial.Fields[I].DataType = ftinteger)  or
             (dmFilial.qFilial.Fields[I].DataType = ftsmallint) or
             (dmFilial.qFilial.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmFilial.qFilial.Locate(dmFilial.qFilial.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmFilial.qFilial.Locate(dmFilial.qFilial.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoFilial.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbAcesso;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoFilial.dbAcessoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbAcesso, true, flag );
end;

procedure TfVisaoFilial.dbAcessoDblClick(Sender: TObject);
begin
  if fMain.A080303.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoFilial.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A080304.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A080303.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A080301.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoFilial.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoFilial.dbAcessoMouseMove(Sender: TObject;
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

procedure TfVisaoFilial.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroFilial = nil then
  begin
    dmFilial.qFilial.Append;
    dmFilial.qFilialCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroFilial, fCadastroFilial);
    fMain.AdicionaMenu( fCadastroFilial );
    fCadastroFilial.Show;
  end
  else
    fCadastroFilial.Show;
end;

procedure TfVisaoFilial.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroFilial = nil then
  begin
    Application.CreateForm(TfCadastroFilial, fCadastroFilial);
    fMain.AdicionaMenu( fCadastroFilial );
    fCadastroFilial.Show;
  end
  else
    fCadastroFilial.Show;
end;

procedure TfVisaoFilial.dbAcessoTitleClick(Column: TColumn);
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
      dmFilial.qFilial.Close;
      dmFilial.qFilial.SQL.Clear;
      dmFilial.qFilial.SQL.Add( 'SELECT * FROM CRMFILIAL ');
      dmFilial.qFilial.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(FMain.Empresa));
      dmFilial.qFilial.SQL.Add( ' ORDER BY ' + Column.FieldName );
      dmFilial.qFilial.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmFilial.qFilial.Close;
      dmFilial.qFilial.SQL.Clear;
      dmFilial.qFilial.SQL.Add( 'SELECT * FROM CRMFILIAL ');
      dmFilial.qFilial.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr(FMain.Empresa));
      dmFilial.qFilial.SQL.Add( ' ORDER BY ' + Column.FieldName + ' DESC' );
      dmFilial.qFilial.Open;
      flag := 1;
   end;


   For i := 0 to dbAcesso.Columns.Count -1 do
     dbAcesso.Columns[i].Title.Font.Color := clNavy;

   dbAcesso.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbAcesso, true, flag );
end;

procedure TfVisaoFilial.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmFilial, dmFilial);
end;

end.







