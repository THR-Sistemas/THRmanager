unit uVisaoColaborador;
//TAG = 62

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  RXCtrls, StdCtrls, Mask, RXDBCtrl, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, JvExControls, JvComponent, JvSpeedButton,
  GridsEh, AdvToolBar, JvExDBGrids, JvDBGrid, AdvGlowButton, JvDBLookup;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfVisaoColaborador = class(TForm)
    ImageList1: TImageList;
    dbgColaborador: TJvDBGrid;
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
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer1: TAdvToolBarContainer;
    Label1: TLabel;
    cbTipo: TComboBox;
    Label2: TLabel;
    cbTipoComissao: TComboBox;
    lcbFuncao: TJvDBLookupCombo;
    Label3: TLabel;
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
    procedure dbgColaboradorColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbgColaboradorDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbgColaboradorMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbgColaboradorTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure cbTipoChange(Sender: TObject);
    procedure dbgColaboradorDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure lcbFuncaoChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoColaborador: TfVisaoColaborador;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmColaborador,
  uCadastroColaborador;

{$R *.dfm}

procedure TfVisaoColaborador.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroColaborador <> Nil then
    fCadastroColaborador.Close;

  fMain.DeletaMenu( fVisaoColaborador );
  FreeAndNil(dmColaborador);
  fVisaoColaborador := nil;
  Action := caFree;
end;

procedure TfVisaoColaborador.ToolButton1Click(Sender: TObject);
begin
  fVisaoColaborador.Close;
end;

procedure TfVisaoColaborador.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin
  Ajustatela( fVisaoColaborador );

  CarregaGridj( dbgColaborador );

//  cOrdem := OrdemGridj( dbgColaborador );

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
  For I:= 0 to dmColaborador.qColaborador.FieldCount -1 do
  begin
      If dmColaborador.qColaborador.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmColaborador.qColaborador.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmColaborador.qColaborador.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbgColaborador.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoColaborador.RxSpeedButton2Click(Sender: TObject);
begin
  dmColaborador.qColaborador.First;
end;

procedure TfVisaoColaborador.RxSpeedButton7Click(Sender: TObject);
begin
  dmColaborador.qColaborador.Prior;
end;

procedure TfVisaoColaborador.RxSpeedButton8Click(Sender: TObject);
begin
  dmColaborador.qColaborador.Next;
end;

procedure TfVisaoColaborador.RxSpeedButton9Click(Sender: TObject);
begin
  dmColaborador.qColaborador.Last;
end;

procedure TfVisaoColaborador.sbNovoClick(Sender: TObject);
begin
  if fCadastroColaborador = nil then
  begin
    dmColaborador.qColaborador.Append;
    dmColaborador.qColaboradorCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroColaborador, fCadastroColaborador);
    fMain.AdicionaMenu( fCadastroColaborador );
  end
  else
    fCadastroColaborador.Show;
end;

procedure TfVisaoColaborador.sbExcluirClick(Sender: TObject);
begin
  if dmColaborador.qColaborador.Eof then
    Exit;

  VerificaRelacionamentoExclusao('CRMGERENTE', ['CODCOLIGADA', 'IDCRMCOLABORADOR'], [IntToStr(fMain.Empresa), dmColaborador.qColaboradorIDCRMCOLABORADOR.AsString], [False, False]);

  VerificaRelacionamentoExclusao('CRMRAT', ['CODCOLIGADA', 'IDCRMCOLABORADOR'], [IntToStr(fMain.Empresa), dmColaborador.qColaboradorIDCRMCOLABORADOR.AsString], [False, False]);

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmColaborador.qColaborador.Delete;

      sbAtualizarClick(Nil);
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoColaborador.sbEditarClick(Sender: TObject);
begin
  if dmColaborador.qColaborador.Eof then
    Exit;

  if fCadastroColaborador = nil then
  begin
    Application.CreateForm(TfCadastroColaborador, fCadastroColaborador);
    fMain.AdicionaMenu( fCadastroColaborador );
    fCadastroColaborador.Show;
  end
  else
    fCadastroColaborador.Show;
end;

procedure TfVisaoColaborador.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbgColaborador.DataSource.DataSet ).Close;
  TQuery( dbgColaborador.DataSource.DataSet ).SQL.Clear;
  TQuery( dbgColaborador.DataSource.DataSet ).SQL.Add(dmColaborador.SQLPadrao);

  if cbTipo.ItemIndex = 0 then
    TQuery( dbgColaborador.DataSource.DataSet ).SQL.Add(' AND A.ATIVO = ''S'' ')
  else if cbTipo.ItemIndex = 1 then
    TQuery( dbgColaborador.DataSource.DataSet ).SQL.Add(' AND A.ATIVO = ''N'' ');

  if cbTipoComissao.ItemIndex = 1 then
    TQuery( dbgColaborador.DataSource.DataSet ).SQL.Add(' AND A.TIPOCOMISSIONAMENTO = ''NENHUM'' ')
  else if cbTipoComissao.ItemIndex = 2 then
    TQuery( dbgColaborador.DataSource.DataSet ).SQL.Add(' AND A.TIPOCOMISSIONAMENTO = ''QUINZENAL'' ')
  else if cbTipoComissao.ItemIndex = 3 then
    TQuery( dbgColaborador.DataSource.DataSet ).SQL.Add(' AND A.TIPOCOMISSIONAMENTO = ''MENSAL'' ');

  if lcbFuncao.Text <> '' then
    TQuery( dbgColaborador.DataSource.DataSet ).SQL.Add(' AND A.IDCRMFUNCAO = ' + lcbFuncao.KeyValue);

  if cOrdem <> '' then
    TQuery( dbgColaborador.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbgColaborador.DataSource.DataSet ).ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  TQuery( dbgColaborador.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbgColaborador.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbgColaborador.Columns.Count - 1 do
    if dbgColaborador.Columns[i].FieldName = cOrdem1 then
      dbgColaborador.Columns[i].Title.Font.Color := clRed
    else
      dbgColaborador.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoColaborador.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmColaborador.qColaborador.FieldCount -1 do
      begin
        If dmColaborador.qColaborador.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmColaborador.qColaborador.Fields[I].DataType = ftinteger)  or
             (dmColaborador.qColaborador.Fields[I].DataType = ftsmallint) or
             (dmColaborador.qColaborador.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmColaborador.qColaborador.Locate(dmColaborador.qColaborador.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmColaborador.qColaborador.Locate(dmColaborador.qColaborador.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoColaborador.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgColaborador;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoColaborador.dbgColaboradorColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbgColaborador, true, flag );
end;

procedure TfVisaoColaborador.dbgColaboradorDblClick(Sender: TObject);
begin
  if fMain.A080103.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoColaborador.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A080104.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A080103.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A080101.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoColaborador.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoColaborador.dbgColaboradorMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbgColaborador.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbgColaborador.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbgColaborador.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgColaborador.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgColaborador.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgColaborador.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgColaborador.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoColaborador.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroColaborador = nil then
  begin
    dmColaborador.qColaborador.Append;
    dmColaborador.qColaboradorCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroColaborador, fCadastroColaborador);
    fMain.AdicionaMenu( fCadastroColaborador );
    fCadastroColaborador.Show;
  end
  else
    fCadastroColaborador.Show;
end;

procedure TfVisaoColaborador.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroColaborador = nil then
  begin
    Application.CreateForm(TfCadastroColaborador, fCadastroColaborador);
    fMain.AdicionaMenu( fCadastroColaborador );
    fCadastroColaborador.Show;
  end
  else
    fCadastroColaborador.Show;
end;

procedure TfVisaoColaborador.dbgColaboradorTitleClick(Column: TColumn);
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
      dmColaborador.qVisaoColaborador.Close;
      dmColaborador.qVisaoColaborador.SQL.Clear;
      dmColaborador.qVisaoColaborador.SQL.Add( dmColaborador.SQLPadrao );

      if cbTipo.ItemIndex = 0 then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.ATIVO = ''S'' ')
      else if cbTipo.ItemIndex = 1 then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.ATIVO = ''N'' ');

      if cbTipoComissao.ItemIndex = 1 then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.TIPOCOMISSIONAMENTO = ''NENHUM'' ')
      else if cbTipoComissao.ItemIndex = 2 then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.TIPOCOMISSIONAMENTO = ''QUINZENAL'' ')
      else if cbTipoComissao.ItemIndex = 3 then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.TIPOCOMISSIONAMENTO = ''MENSAL'' ');

      if lcbFuncao.Text <> '' then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.IDCRMFUNCAO = ' + lcbFuncao.KeyValue);

      dmColaborador.qVisaoColaborador.SQL.Add( ' ORDER BY ' + Column.FieldName );

      dmColaborador.qVisaoColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      dmColaborador.qVisaoColaborador.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmColaborador.qVisaoColaborador.Close;
      dmColaborador.qVisaoColaborador.SQL.Clear;
      dmColaborador.qVisaoColaborador.SQL.Add( dmColaborador.SQLPadrao );

      if cbTipo.ItemIndex = 0 then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.ATIVO = ''S'' ')
      else if cbTipo.ItemIndex = 1 then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.ATIVO = ''N'' ');

      if cbTipoComissao.ItemIndex = 1 then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.TIPOCOMISSIONAMENTO = ''NENHUM'' ')
      else if cbTipoComissao.ItemIndex = 2 then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.TIPOCOMISSIONAMENTO = ''QUINZENAL'' ')
      else if cbTipoComissao.ItemIndex = 3 then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.TIPOCOMISSIONAMENTO = ''MENSAL'' ');

      if lcbFuncao.Text <> '' then
        dmColaborador.qVisaoColaborador.SQL.Add(' AND A.IDCRMFUNCAO = ' + lcbFuncao.KeyValue);
        
      dmColaborador.qVisaoColaborador.SQL.Add( ' ORDER BY ' + Column.FieldName + ' DESC');
      dmColaborador.qVisaoColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      dmColaborador.qVisaoColaborador.Open;
      flag := 1;
   end;


   For i := 0 to dbgColaborador.Columns.Count -1 do
     dbgColaborador.Columns[i].Title.Font.Color := clNavy;

   dbgColaborador.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbgColaborador, true, flag );
end;

procedure TfVisaoColaborador.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmColaborador, dmColaborador);
end;

procedure TfVisaoColaborador.cbTipoChange(Sender: TObject);
begin
  sbAtualizarClick(Nil);
end;

procedure TfVisaoColaborador.dbgColaboradorDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmColaborador.qVisaoColaborador.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'COMISSIONADO' then
  begin
    if dmColaborador.qVisaoColaboradorCOMISSIONADO.Value = 'S' then
    begin
      dbgColaborador.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgColaborador.Canvas, Rect.Left + 34 , Rect.Top + 1, 8);
    end
    else
    begin
      dbgColaborador.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgColaborador.Canvas, Rect.Left + 34 , Rect.Top + 1, 7);
    end;
  end;
end;

procedure TfVisaoColaborador.lcbFuncaoChange(Sender: TObject);
begin
  sbAtualizarClick(Nil);
end;

end.







