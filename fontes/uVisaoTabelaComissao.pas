unit uVisaoTabelaComissao;
//TAG = 62

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  RXCtrls, StdCtrls, Mask, RXDBCtrl, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, JvExControls, JvComponent, JvSpeedButton,
  GridsEh, AdvToolBar, JvExDBGrids, JvDBGrid, AdvGlowButton, JvExExtCtrls,
  JvNetscapeSplitter;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfVisaoTabelaComissao = class(TForm)
    dbgTabelaComissao: TJvDBGrid;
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
    ImageList1: TImageList;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    dbgColaborador: TJvDBGrid;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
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
    procedure dbgTabelaComissaoColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbgTabelaComissaoDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbgTabelaComissaoMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbgTabelaComissaoTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbgTabelaComissaoDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoTabelaComissao: TfVisaoTabelaComissao;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmTabelaComissao,
  uCadastroTabelaComissao;

{$R *.dfm}

procedure TfVisaoTabelaComissao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroTabelaComissao <> Nil then
    fCadastroTabelaComissao.Close;

  fMain.DeletaMenu( fVisaoTabelaComissao );
  FreeAndNil(dmTabelaComissao);
  fVisaoTabelaComissao := nil;
  Action := caFree;
end;

procedure TfVisaoTabelaComissao.ToolButton1Click(Sender: TObject);
begin
  fVisaoTabelaComissao.Close;
end;

procedure TfVisaoTabelaComissao.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin
  Ajustatela( fVisaoTabelaComissao );

  CarregaGridj( dbgTabelaComissao );

//  cOrdem := OrdemGridj( dbgTabelaComissao );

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
  For I:= 0 to dmTabelaComissao.qTabelaComissao.FieldCount -1 do
  begin
      If dmTabelaComissao.qTabelaComissao.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmTabelaComissao.qTabelaComissao.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmTabelaComissao.qTabelaComissao.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbgTabelaComissao.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoTabelaComissao.RxSpeedButton2Click(Sender: TObject);
begin
  dmTabelaComissao.qTabelaComissao.First;
end;

procedure TfVisaoTabelaComissao.RxSpeedButton7Click(Sender: TObject);
begin
  dmTabelaComissao.qTabelaComissao.Prior;
end;

procedure TfVisaoTabelaComissao.RxSpeedButton8Click(Sender: TObject);
begin
  dmTabelaComissao.qTabelaComissao.Next;
end;

procedure TfVisaoTabelaComissao.RxSpeedButton9Click(Sender: TObject);
begin
  dmTabelaComissao.qTabelaComissao.Last;
end;

procedure TfVisaoTabelaComissao.sbNovoClick(Sender: TObject);
begin
  if fCadastroTabelaComissao = nil then
  begin
    dmTabelaComissao.qTabelaComissao.Append;
    dmTabelaComissao.qTabelaComissaoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroTabelaComissao, fCadastroTabelaComissao);
    fMain.AdicionaMenu( fCadastroTabelaComissao );
  end
  else
    fCadastroTabelaComissao.Show;
end;

procedure TfVisaoTabelaComissao.sbExcluirClick(Sender: TObject);
begin
  if dmTabelaComissao.qTabelaComissao.Eof then
    Exit;

  VerificaRelacionamentoExclusao('CRMTABELAFAIXA', ['CODCOLIGADA', 'IDCRMTABELA'], [IntToStr(fMain.Empresa), dmTabelaComissao.qTabelaComissaoIDCRMTABELA.AsString], [False, False]);

  VerificaRelacionamentoExclusao('CRMTABELACOLABORADOR', ['CODCOLIGADA', 'IDCRMTABELA'], [IntToStr(fMain.Empresa), dmTabelaComissao.qTabelaComissaoIDCRMTABELA.AsString], [False, False]);

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmTabelaComissao.qTabelaComissao.Delete;

      sbAtualizarClick(Nil);
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoTabelaComissao.sbEditarClick(Sender: TObject);
begin
  if dmTabelaComissao.qTabelaComissao.Eof then
    Exit;

  if fCadastroTabelaComissao = nil then
  begin
    Application.CreateForm(TfCadastroTabelaComissao, fCadastroTabelaComissao);
    fMain.AdicionaMenu( fCadastroTabelaComissao );
    fCadastroTabelaComissao.Show;
  end
  else
    fCadastroTabelaComissao.Show;
end;

procedure TfVisaoTabelaComissao.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbgTabelaComissao.DataSource.DataSet ).Close;
  TQuery( dbgTabelaComissao.DataSource.DataSet ).SQL.Clear;
  TQuery( dbgTabelaComissao.DataSource.DataSet ).SQL.Add(dmTabelaComissao.SQLPadrao);

  if cOrdem <> '' then
    TQuery( dbgTabelaComissao.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbgTabelaComissao.DataSource.DataSet ).ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  TQuery( dbgTabelaComissao.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbgTabelaComissao.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbgTabelaComissao.Columns.Count - 1 do
    if dbgTabelaComissao.Columns[i].FieldName = cOrdem1 then
      dbgTabelaComissao.Columns[i].Title.Font.Color := clRed
    else
      dbgTabelaComissao.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoTabelaComissao.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmTabelaComissao.qTabelaComissao.FieldCount -1 do
      begin
        If dmTabelaComissao.qTabelaComissao.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmTabelaComissao.qTabelaComissao.Fields[I].DataType = ftinteger)  or
             (dmTabelaComissao.qTabelaComissao.Fields[I].DataType = ftsmallint) or
             (dmTabelaComissao.qTabelaComissao.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmTabelaComissao.qTabelaComissao.Locate(dmTabelaComissao.qTabelaComissao.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmTabelaComissao.qTabelaComissao.Locate(dmTabelaComissao.qTabelaComissao.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoTabelaComissao.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgTabelaComissao;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoTabelaComissao.dbgTabelaComissaoColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbgTabelaComissao, true, flag );
end;

procedure TfVisaoTabelaComissao.dbgTabelaComissaoDblClick(Sender: TObject);
begin
  if fMain.A080603.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoTabelaComissao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A080604.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A080603.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A080601.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoTabelaComissao.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoTabelaComissao.dbgTabelaComissaoMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbgTabelaComissao.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbgTabelaComissao.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbgTabelaComissao.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgTabelaComissao.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgTabelaComissao.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgTabelaComissao.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgTabelaComissao.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoTabelaComissao.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroTabelaComissao = nil then
  begin
    dmTabelaComissao.qTabelaComissao.Append;
    dmTabelaComissao.qTabelaComissaoCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroTabelaComissao, fCadastroTabelaComissao);
    fMain.AdicionaMenu( fCadastroTabelaComissao );
    fCadastroTabelaComissao.Show;
  end
  else
    fCadastroTabelaComissao.Show;
end;

procedure TfVisaoTabelaComissao.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroTabelaComissao = nil then
  begin
    Application.CreateForm(TfCadastroTabelaComissao, fCadastroTabelaComissao);
    fMain.AdicionaMenu( fCadastroTabelaComissao );
    fCadastroTabelaComissao.Show;
  end
  else
    fCadastroTabelaComissao.Show;
end;

procedure TfVisaoTabelaComissao.dbgTabelaComissaoTitleClick(Column: TColumn);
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
      dmTabelaComissao.qTabelaComissao.Close;
      dmTabelaComissao.qTabelaComissao.SQL.Clear;
      dmTabelaComissao.qTabelaComissao.SQL.Add( dmTabelaComissao.SQLPadrao +  ' ORDER BY ' + Column.FieldName );
      dmTabelaComissao.qTabelaComissao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      dmTabelaComissao.qTabelaComissao.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmTabelaComissao.qTabelaComissao.Close;
      dmTabelaComissao.qTabelaComissao.SQL.Clear;
      dmTabelaComissao.qTabelaComissao.SQL.Add( dmTabelaComissao.SQLPadrao +  ' ORDER BY ' + Column.FieldName + ' DESC');
      dmTabelaComissao.qTabelaComissao.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      dmTabelaComissao.qTabelaComissao.Open;
      flag := 1;
   end;


   For i := 0 to dbgTabelaComissao.Columns.Count -1 do
     dbgTabelaComissao.Columns[i].Title.Font.Color := clNavy;

   dbgTabelaComissao.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbgTabelaComissao, true, flag );
end;

procedure TfVisaoTabelaComissao.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmTabelaComissao, dmTabelaComissao);
end;

procedure TfVisaoTabelaComissao.dbgTabelaComissaoDrawColumnCell(
  Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmTabelaComissao.qTabelaComissao.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'ATIVA' then
  begin
    if dmTabelaComissao.qTabelaComissaoATIVA.Value = 'S' then
    begin
      dbgTabelaComissao.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgTabelaComissao.Canvas, Rect.Left + 12 , Rect.Top + 1, 3);
    end
    else
    begin
      dbgTabelaComissao.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgTabelaComissao.Canvas, Rect.Left + 12 , Rect.Top + 1, 2);
    end;
  end
  else if UpperCase(Column.Field.FieldName) = 'FREELANCER' then
  begin
    if dmTabelaComissao.qTabelaComissaoFREELANCER.Value = 'S' then
    begin
      dbgTabelaComissao.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgTabelaComissao.Canvas, Rect.Left + 22 , Rect.Top + 1, 3);
    end
    else
    begin
      dbgTabelaComissao.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgTabelaComissao.Canvas, Rect.Left + 22 , Rect.Top + 1, 2);
    end;
  end;
end;

end.







