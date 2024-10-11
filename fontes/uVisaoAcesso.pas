unit uVisaoAcesso;
//TAG = 1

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
  TfVisaoAcessos = class(TForm)
    ImageList1: TImageList;
    dbAcesso: TJvDBGrid;
    AdvDockPanel1: TAdvDockPanel;
    p1: TAdvToolBar;
    AdvToolBarMenuButton6: TAdvToolBarMenuButton;
    AdvToolBarMenuButton7: TAdvToolBarMenuButton;
    sbNovo: TAdvGlowButton;
    sbEditar: TAdvGlowButton;
    sbExcluir: TAdvGlowButton;
    sbAtualizar: TAdvGlowButton;
    sbAlteraColuna: TAdvGlowButton;
    p2: TAdvToolBar;
    AdvToolBarMenuButton3: TAdvToolBarMenuButton;
    AdvToolBarMenuButton1: TAdvToolBarMenuButton;
    AdvToolBarMenuButton2: TAdvToolBarMenuButton;
    AdvToolBarMenuButton5: TAdvToolBarMenuButton;
    AdvToolBarMenuButton4: TAdvToolBarMenuButton;
    cbPesquisa: TComboBox;
    ePesquisa: TEdit;
    sbPrimeiro: TAdvGlowButton;
    sbAnterior: TAdvGlowButton;
    sbProximo: TAdvGlowButton;
    sbUltimo: TAdvGlowButton;
    sbFiltrar: TAdvGlowButton;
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
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoAcessos: TfVisaoAcessos;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, uCadastroAcesso ;

{$R *.dfm}

procedure TfVisaoAcessos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  fMain.DeletaMenu( fVisaoAcessos );
  fVisaoAcessos := nil;
  Action := caFree;
end;

procedure TfVisaoAcessos.ToolButton1Click(Sender: TObject);
begin
  fVisaoAcessos.Close;
end;

procedure TfVisaoAcessos.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoAcessos );
  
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
  For I:= 0 to DM.qAcesso.FieldCount -1 do
  begin
      If DM.qAcesso.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(DM.qAcesso.Fields[I].DisplayLabel);
         cbPesquisa.Text := DM.qAcesso.Fields[I].DisplayLabel;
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

procedure TfVisaoAcessos.RxSpeedButton2Click(Sender: TObject);
begin
  DM.qAcesso.First;
end;

procedure TfVisaoAcessos.RxSpeedButton7Click(Sender: TObject);
begin
  DM.qAcesso.Prior;
end;

procedure TfVisaoAcessos.RxSpeedButton8Click(Sender: TObject);
begin
  DM.qAcesso.Next;
end;

procedure TfVisaoAcessos.RxSpeedButton9Click(Sender: TObject);
begin
  DM.qAcesso.Last;
end;

procedure TfVisaoAcessos.sbNovoClick(Sender: TObject);
begin
  if fCadastroAcesso = nil then
  begin
    DM.qAcesso.Append;
    Application.CreateForm(TfCadastroAcesso, fCadastroAcesso);
    fMain.AdicionaMenu( fCadastroAcesso );
    fCadastroAcesso.Show;
  end
  else
    fCadastroAcesso.Show;
end;

procedure TfVisaoAcessos.sbExcluirClick(Sender: TObject);
begin
  if MessageDlg('Aviso: Deseja Realmente Excluir Esse Registro?', mtConfirmation, [mbYes,mbNo], 0) = mrYes then
  try
    DM.qAcesso.Delete;
  except
    MessageDlg('Erro: Impossível Excluir Registro!', mtError, [mbOK], 0);
  end;
end;

procedure TfVisaoAcessos.sbEditarClick(Sender: TObject);
begin
  if fCadastroAcesso = nil then
  begin
    Application.CreateForm(TfCadastroAcesso, fCadastroAcesso);
    fMain.AdicionaMenu( fCadastroAcesso );
    fCadastroAcesso.Show;
  end
  else
    fCadastroAcesso.Show;
end;

procedure TfVisaoAcessos.sbAtualizarClick(Sender: TObject);
var campo1, campo2 : string;
    i : integer;
    cOrdem1 : string;
begin

  if pos(' DESC', cOrdem) > 0 then
     cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
     cOrdem1 := cOrdem;

  campo1 := TQuery( dbAcesso.DataSource.DataSet ).FieldByName('CODUSUARIO').AsString;
  campo2 := TQuery( dbAcesso.DataSource.DataSet ).FieldByName('CODPERFIL').AsString;

  TQuery( dbAcesso.DataSource.DataSet ).Close;
  TQuery( dbAcesso.DataSource.DataSet ).SQL.Clear;
  TQuery( dbAcesso.DataSource.DataSet ).SQL.Add( ' SELECT * FROM CRMACESSO WHERE APLICACAO =:P_APLICACAO');

  if cOrdem <> '' then
     TQuery( dbAcesso.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbAcesso.DataSource.DataSet ).Params[0].Value := fMain.aplicacao;
  TQuery( dbAcesso.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
     Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );
  Caption := Caption + ' - ( '+IntToStr( TQuery( dbAcesso.DataSource.DataSet ).RecordCount )+' )';

  TQuery( dbAcesso.DataSource.DataSet ).Locate('CODUSUARIO;CODPERFIL', VarArrayOf( [campo1, campo2] ), [loCaseInsensitive, loPartialKey] );

  for i := 0 to dbAcesso.Columns.Count - 1 do
  begin
    if dbAcesso.Columns[i].FieldName = cOrdem1 then
     begin
        dbAcesso.Columns[i].Title.Font.Color := clRed;
     end
     else
     dbAcesso.Columns[i].Title.Font.Color := clNavy;
  end;
end;

procedure TfVisaoAcessos.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to DM.qAcesso.FieldCount -1 do
      begin
        If DM.qAcesso.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (DM.qAcesso.Fields[I].DataType = ftinteger)  or
             (DM.qAcesso.Fields[I].DataType = ftsmallint) or
             (DM.qAcesso.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               DM.qAcesso.Locate(DM.qAcesso.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            DM.qAcesso.Locate(DM.qAcesso.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoAcessos.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbAcesso;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoAcessos.dbAcessoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbAcesso, true, flag );
end;

procedure TfVisaoAcessos.dbAcessoDblClick(Sender: TObject);
begin
  if fMain.A020104.Enabled = true then
     sbEditarClick( sender );

end;

procedure TfVisaoAcessos.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if Key = VK_F1 then
     //Application.HelpJump(HelpCaminhoes);

  if fMain.A020104.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        sbExcluirClick( Sender );
  end;

  if fMain.A020104.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
        abort;
  end;

  if fMain.A020103.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A020101.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoAcessos.FormKeyPress(Sender: TObject; var Key: Char);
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
     Self.Close;
end;

procedure TfVisaoAcessos.dbAcessoMouseMove(Sender: TObject;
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

procedure TfVisaoAcessos.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroAcesso = nil then
  begin
    DM.qAcesso.Append;
    Application.CreateForm(TfCadastroAcesso, fCadastroAcesso);
    fMain.AdicionaMenu( fCadastroAcesso );
    fCadastroAcesso.Show;
  end
  else
    fCadastroAcesso.Show;
end;

procedure TfVisaoAcessos.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroAcesso = nil then
  begin
    Application.CreateForm(TfCadastroAcesso, fCadastroAcesso);
    fMain.AdicionaMenu( fCadastroAcesso );
    fCadastroAcesso.Show;
  end
  else
    fCadastroAcesso.Show;
end;

procedure TfVisaoAcessos.dbAcessoTitleClick(Column: TColumn);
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
      DM.qAcesso.Close;
      DM.qAcesso.SQL.Clear;
      DM.qAcesso.SQL.Add( 'SELECT * FROM CRMACESSO WHERE APLICACAO =:P_APLICACAO ORDER BY ' + Column.FieldName );
      DM.qAcesso.Params[0].Value := fMain.aplicacao;
      DM.qAcesso.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      DM.qAcesso.Close;
      DM.qAcesso.SQL.Clear;
      DM.qAcesso.SQL.Add( 'SELECT * FROM CRMACESSO WHERE APLICACAO =:P_APLICACAO ORDER BY ' + Column.FieldName + ' DESC' );
      DM.qAcesso.Params[0].Value := fMain.aplicacao;
      DM.qAcesso.Open;
      flag := 1;
   end;


   For i := 0 to dbAcesso.Columns.Count -1 do
     dbAcesso.Columns[i].Title.Font.Color := clNavy;

   dbAcesso.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbAcesso, true, flag );
end;

end.
