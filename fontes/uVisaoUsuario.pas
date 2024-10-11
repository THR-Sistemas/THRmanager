unit uVisaoUsuario;
//TAG = 3

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  RXCtrls, StdCtrls, Mask, RXDBCtrl, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, JvExControls, JvComponent, JvSpeedButton,
  GridsEh, AdvToolBar, jpeg, AdvGlowButton, JvExDBGrids, JvDBGrid;

type
  TOpenCustomDBGridEh = class (TCustomDBGridEh);
  TfVisaoUsuarios = class(TForm)
    ImageList1: TImageList;
    AdvDockPanel1: TAdvDockPanel;
    p1: TAdvToolBar;
    p2: TAdvToolBar;
    AdvToolBarMenuButton4: TAdvToolBarMenuButton;
    cbPesquisa: TComboBox;
    ePesquisa: TEdit;
    sbAlteraColuna: TAdvGlowButton;
    sbAtualizar: TAdvGlowButton;
    sbExcluir: TAdvGlowButton;
    sbEditar: TAdvGlowButton;
    sbNovo: TAdvGlowButton;
    AdvToolBarMenuButton7: TAdvToolBarMenuButton;
    AdvToolBarMenuButton9: TAdvToolBarMenuButton;
    sbFiltrar: TAdvGlowButton;
    AdvToolBarMenuButton11: TAdvToolBarMenuButton;
    sbPrimeiro: TAdvGlowButton;
    sbAnterior: TAdvGlowButton;
    sbProximo: TAdvGlowButton;
    sbUltimo: TAdvGlowButton;
    AdvToolBarMenuButton10: TAdvToolBarMenuButton;
    AdvToolBarMenuButton2: TAdvToolBarMenuButton;
    AdvToolBarMenuButton1: TAdvToolBarMenuButton;
    dbgGrid: TJvDBGrid;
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
    procedure dbgGridColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbgGridDblClick(Sender: TObject);
    procedure dbgGridTitleClick(Column: TColumnEh);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure dbgGridMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure sbFiltrarClick(Sender: TObject);
    procedure sbPrimeiroClick(Sender: TObject);
    procedure sbAnteriorClick(Sender: TObject);
    procedure sbProximoClick(Sender: TObject);
    procedure sbUltimoClick(Sender: TObject);
    procedure dbgGridDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoUsuarios: TfVisaoUsuarios;
  flag : integer;
  colUltColuna : TColumnEh;
  cOrdem, sqlOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, uCadastroUsuario;

{$R *.dfm}

procedure TfVisaoUsuarios.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fMain.DeletaMenu( Self );
  fVisaoUsuarios := nil;
  Action := caFree;
end;

procedure TfVisaoUsuarios.ToolButton1Click(Sender: TObject);
begin
  fVisaoUsuarios.Close;
end;

procedure TfVisaoUsuarios.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  Ajustatela( fVisaoUsuarios );

  CarregaGridj( dbgGrid );

  //cOrdem := OrdemGrid( dbgGrid );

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
  For I:= 0 to TQuery( dbgGrid.DataSource.DataSet ).FieldCount -1 do
  begin
      If TQuery( dbgGrid.DataSource.DataSet ).Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DisplayLabel);
         cbPesquisa.Text := TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbgGrid.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoUsuarios.RxSpeedButton2Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).First;
end;

procedure TfVisaoUsuarios.RxSpeedButton7Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Prior;
end;

procedure TfVisaoUsuarios.RxSpeedButton8Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Next;
end;

procedure TfVisaoUsuarios.RxSpeedButton9Click(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Last;
end;

procedure TfVisaoUsuarios.sbNovoClick(Sender: TObject);
begin
  if fCadastroUsuario = nil then
  begin
    TQuery(dbgGrid.DataSource.DataSet).Append;
    Application.CreateForm(TfCadastroUsuario, fCadastroUsuario);
    fMain.AdicionaMenu( fCadastroUsuario );
    fCadastroUsuario.Show;
  end
  else
    fCadastroUsuario.Show;
end;

procedure TfVisaoUsuarios.sbExcluirClick(Sender: TObject);
var qSelect : TQuery;
begin

  qSelect := TQuery.Create( nil );
  qSelect.DatabaseName := DM.virux.DatabaseName;
  qSelect.Close;
  qSelect.SQL.Clear;
  qSelect.SQL.Add( ' SELECT * FROM CRMACESSO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) );
  qSelect.SQL.Add( ' AND CODUSUARIO = ' + QuotedStr( TQuery( dbgGrid.DataSource.DataSet ).FieldByName('CODUSUARIO').AsString ));
  qSelect.Open;

  if not qSelect.IsEmpty then
  begin
    qSelect.Close;
    qSelect.Free;
    MessageDlg('Aviso: Relacionamento Identificado !', mtWarning, [mbOK], 0);
    exit;
  end;

  if MessageDlg('Aviso: Deseja Realmente Excluir Esse Registro?', mtConfirmation, [mbYes,mbNo], 0) = mrYes then
  try
    TQuery( dbgGrid.DataSource.DataSet ).Delete;
  except
    MessageDlg('Erro: Impossível Excluir Registro!', mtError, [mbOK], 0);
  end;

end;

procedure TfVisaoUsuarios.sbEditarClick(Sender: TObject);
begin
  if fCadastroUsuario = nil then
  begin
    Application.CreateForm(TfCadastroUsuario, fCadastroUsuario);
    fMain.AdicionaMenu( fCadastroUsuario );
    fCadastroUsuario.Show;
  end
  else
    fCadastroUsuario.Show;
end;

procedure TfVisaoUsuarios.sbAtualizarClick(Sender: TObject);
var campo, cOrdem1 : string;
    i : integer;
begin

  campo := TQuery(dbgGrid.DataSource.DataSet).FieldByName('CODUSUARIO').AsString;

  TQuery(dbgGrid.DataSource.DataSet).Close;
  TQuery(dbgGrid.DataSource.DataSet).SQL.Clear;
  TQuery(dbgGrid.DataSource.DataSet).SQL.Add( ' SELECT * FROM CRMUSUARIO ' );

  if cOrdem <> '' then
    TQuery(dbgGrid.DataSource.DataSet).SQL.Add( ' ORDER BY ' + cOrdem );

  TQuery(dbgGrid.DataSource.DataSet).SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRM.sql');
  TQuery(dbgGrid.DataSource.DataSet).Open;

  if Pos( ' - ( ', Caption ) > 0 then
     Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
  Caption := Caption + ' - ( '+FloatToStr( TQuery(dbgGrid.DataSource.DataSet).RecordCount) + ' )';//DBSumList1.SumCollection[0].SumValue )+' )';

  IF campo <> '' then
     TQuery(dbgGrid.DataSource.DataSet).Locate('CODUSUARIO', campo, [loCaseInsensitive, loPartialKey]);

  if pos(' DESC', cOrdem) > 0 then
     cOrdem1 := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     cOrdem1 := cOrdem;

  for i := 0 to dbgGrid.Columns.Count - 1 do
  begin
    if dbgGrid.Columns[i].FieldName = cOrdem1 then
     begin
        dbgGrid.Columns[i].Title.Font.Color := clRed;
        cbPesquisa.Text := TQuery(dbgGrid.DataSource.DataSet).Fields[I].DisplayLabel;
     end
     else
        dbgGrid.Columns[i].Title.Font.Color := clNavy;
  end;
end;

procedure TfVisaoUsuarios.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to TQuery( dbgGrid.DataSource.DataSet ).FieldCount -1 do
      begin
        If TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DataType = ftinteger)  or
             (TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DataType = ftsmallint) or
             (TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               TQuery( dbgGrid.DataSource.DataSet ).Locate(TQuery( dbgGrid.DataSource.DataSet ).Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            TQuery( dbgGrid.DataSource.DataSet ).Locate(TQuery( dbgGrid.DataSource.DataSet ).Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoUsuarios.dbgGridColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbgGrid, true, flag );
end;

procedure TfVisaoUsuarios.dbgGridDblClick(Sender: TObject);
begin
  if fMain.A020304.Enabled = true then
     sbEditarClick( sender );

end;

procedure TfVisaoUsuarios.dbgGridTitleClick(Column: TColumnEh);
var I,IdColuna : integer;
begin
   //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;
   cbPesquisa.Text := Column.Title.Caption;

   //heranca
   colUltColuna := Column;
   cOrdem := Column.FieldName;

   if flag = 1 then
   begin
      TQuery( dbgGrid.DataSource.DataSet ).Close;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
      sqlOrdem := 'SELECT * FROM CRMUSUARIO ORDER BY ' + Column.FieldName;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      TQuery( dbgGrid.DataSource.DataSet ).Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      TQuery( dbgGrid.DataSource.DataSet ).Close;
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Clear;
      sqlOrdem := 'SELECT * FROM CRMUSUARIO ORDER BY ' + Column.FieldName + ' DESC';
      TQuery( dbgGrid.DataSource.DataSet ).SQL.Add (sqlOrdem);
      TQuery( dbgGrid.DataSource.DataSet ).Open;
      flag := 1;
   end;


   For i := 0 to dbgGrid.Columns.Count -1 do
     dbgGrid.Columns[i].Title.Font.Color := clNavy;

   dbgGrid.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj ( dbgGrid, True, flag );

end;

procedure TfVisaoUsuarios.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if Key = VK_F1 then
     //Application.HelpJump(HelpCaminhoes);

  if fMain.A020304.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        sbExcluirClick( Sender );
  end;

  if fMain.A020304.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        abort;
  end;

  if fMain.A020303.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A020301.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoUsuarios.FormKeyPress(Sender: TObject; var Key: Char);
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
  end;

  if key = #27 then
     Self.Close;end;

procedure TfVisaoUsuarios.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgGrid;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoUsuarios.dbgGridMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbgGrid.DataSource.DataSet).IsEmpty then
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


  with TOpenCustomDBGridEh(TDBGridEh(Sender)) do
  begin
    { localiza o registro de acordo com as coordenadas }
    Aux:= DataLink.ActiveRecord;
    //DataLink.ActiveRecord := ARow - FirstRow;
    DataLink.ActiveRecord := aRow - 1;
//    ShowMessage(InttoStr(dbMovimento.Columns.Items[aCol-1].Index));
    { retorna o valor do registro/coluna sobre qual o mouse está
posicionado }

    DecimalSeparator := ',';
    if ( (DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgGrid.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoUsuarios.sbFiltrarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to TQuery( dbgGrid.DataSource.DataSet ).FieldCount -1 do
      begin
        If TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DataType = ftinteger)  or
             (TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DataType = ftsmallint) or
             (TQuery( dbgGrid.DataSource.DataSet ).Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               TQuery( dbgGrid.DataSource.DataSet ).Locate(TQuery( dbgGrid.DataSource.DataSet ).Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            TQuery( dbgGrid.DataSource.DataSet ).Locate(TQuery( dbgGrid.DataSource.DataSet ).Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoUsuarios.sbPrimeiroClick(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).First;
end;

procedure TfVisaoUsuarios.sbAnteriorClick(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Prior;
end;

procedure TfVisaoUsuarios.sbProximoClick(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Next;
end;

procedure TfVisaoUsuarios.sbUltimoClick(Sender: TObject);
begin
  TQuery( dbgGrid.DataSource.DataSet ).Last;
end;

procedure TfVisaoUsuarios.dbgGridDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dm.qUsuario.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'ALTERARATUSUARIO' then
  begin
    if dm.qUsuarioALTERARATUSUARIO.Value = 'S' then
    begin
      dbgGrid.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgGrid.Canvas, Rect.Left + 25 , Rect.Top + 1, 8);
    end
    else
    begin
      dbgGrid.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgGrid.Canvas, Rect.Left + 25 , Rect.Top + 1, 7);
    end;
  end;
end;

end.
