unit uVisaoCliente;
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
  TfVisaoCliente = class(TForm)
    dbgCliente: TJvDBGrid;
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
    Panel1: TPanel;
    Shape1: TShape;
    Image1: TImage;
    Image2: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Image3: TImage;
    Label3: TLabel;
    Shape2: TShape;
    Image4: TImage;
    Image5: TImage;
    Label4: TLabel;
    Label5: TLabel;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    rbTodos: TRadioButton;
    rbNormal: TRadioButton;
    rbProspeccao: TRadioButton;
    GroupBox2: TGroupBox;
    rbStatusTodos: TRadioButton;
    rbStatusAtivos: TRadioButton;
    rbStatusInativos: TRadioButton;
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
    procedure dbgClienteColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbgClienteDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbgClienteMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbgClienteTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbgClienteDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure rbTodosClick(Sender: TObject);
    procedure rbNormalClick(Sender: TObject);
    procedure rbProspeccaoClick(Sender: TObject);
    procedure VerificaPrivilegioCadastro;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoCliente: TfVisaoCliente;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmCliente,
  uCadastroCliente;

{$R *.dfm}

procedure TfVisaoCliente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroCliente <> Nil then
    fCadastroCliente.Close;

  fMain.DeletaMenu( fVisaoCliente );
  FreeAndNil(dmCliente);
  fVisaoCliente := nil;
  Action := caFree;
end;

procedure TfVisaoCliente.ToolButton1Click(Sender: TObject);
begin
  fVisaoCliente.Close;
end;

procedure TfVisaoCliente.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin
  VerificaPrivilegioCadastro;

  Ajustatela( fVisaoCliente );

  CarregaGridj( dbgCliente );

//  cOrdem := OrdemGridj( dbgCliente );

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
  For I:= 0 to dmCliente.qCliente.FieldCount -1 do
  begin
      If dmCliente.qCliente.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmCliente.qCliente.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmCliente.qCliente.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbgCliente.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoCliente.RxSpeedButton2Click(Sender: TObject);
begin
  dmCliente.qCliente.First;
end;

procedure TfVisaoCliente.RxSpeedButton7Click(Sender: TObject);
begin
  dmCliente.qCliente.Prior;
end;

procedure TfVisaoCliente.RxSpeedButton8Click(Sender: TObject);
begin
  dmCliente.qCliente.Next;
end;

procedure TfVisaoCliente.RxSpeedButton9Click(Sender: TObject);
begin
  dmCliente.qCliente.Last;
end;

procedure TfVisaoCliente.sbNovoClick(Sender: TObject);
begin
  if fCadastroCliente = nil then
  begin
    dmCliente.qCliente.Append;
    dmCliente.qClienteCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroCliente, fCadastroCliente);
    fMain.AdicionaMenu( fCadastroCliente );
  end
  else
    fCadastroCliente.Show;
end;

procedure TfVisaoCliente.sbExcluirClick(Sender: TObject);
begin
  if dmCliente.qCliente.Eof then
    Exit;

  VerificaRelacionamentoExclusao('CRMRAT', ['CODCOLIGADA', 'IDCRMCLIENTE'], [IntToStr(fMain.Empresa), dmCliente.qClienteIDCRMCLIENTE.AsString], [False, False]);

  VerificaRelacionamentoExclusao('CRMPROJETO', ['CODCOLIGADA', 'IDCRMCLIENTE'], [IntToStr(fMain.Empresa), dmCliente.qClienteIDCRMCLIENTE.AsString], [False, False]);

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmCliente.qCliente.Delete;

      sbAtualizarClick(Nil);
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoCliente.sbEditarClick(Sender: TObject);
begin
  if dmCliente.qCliente.Eof then
    Exit;

  if fCadastroCliente = nil then
  begin
    Application.CreateForm(TfCadastroCliente, fCadastroCliente);
    fMain.AdicionaMenu( fCadastroCliente );
    fCadastroCliente.Show;
  end
  else
    fCadastroCliente.Show;
end;

procedure TfVisaoCliente.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbgCliente.DataSource.DataSet ).Close;
  TQuery( dbgCliente.DataSource.DataSet ).SQL.Clear;
  TQuery( dbgCliente.DataSource.DataSet ).SQL.Add(dmCliente.SQLPadrao);

  if rbNormal.Checked then
    TQuery( dbgCliente.DataSource.DataSet ).SQL.Add(' AND MODALIDADE = ''N'' ')
  else if rbProspeccao.Checked then
    TQuery( dbgCliente.DataSource.DataSet ).SQL.Add(' AND MODALIDADE = ''P'' ');

  if rbStatusAtivos.Checked then
    TQuery( dbgCliente.DataSource.DataSet ).SQL.Add(' AND FLAGATIVO = ''S'' ')
  else if rbStatusInativos.Checked then
    TQuery( dbgCliente.DataSource.DataSet ).SQL.Add(' AND FLAGATIVO = ''N'' ');

  if cOrdem <> '' then
    TQuery( dbgCliente.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbgCliente.DataSource.DataSet ).ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  TQuery( dbgCliente.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbgCliente.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbgCliente.Columns.Count - 1 do
    if dbgCliente.Columns[i].FieldName = cOrdem1 then
      dbgCliente.Columns[i].Title.Font.Color := clRed
    else
      dbgCliente.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoCliente.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmCliente.qCliente.FieldCount -1 do
      begin
        If dmCliente.qCliente.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmCliente.qCliente.Fields[I].DataType = ftinteger)  or
             (dmCliente.qCliente.Fields[I].DataType = ftsmallint) or
             (dmCliente.qCliente.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmCliente.qCliente.Locate(dmCliente.qCliente.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmCliente.qCliente.Locate(dmCliente.qCliente.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoCliente.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbgCliente;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoCliente.dbgClienteColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbgCliente, true, flag );
end;

procedure TfVisaoCliente.dbgClienteDblClick(Sender: TObject);
begin
  if fMain.A080203.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoCliente.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A080204.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A080203.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A080201.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoCliente.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoCliente.dbgClienteMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbgCliente.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbgCliente.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbgCliente.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgCliente.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgCliente.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgCliente.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbgCliente.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoCliente.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroCliente = nil then
  begin
    dmCliente.qCliente.Append;
    dmCliente.qClienteCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroCliente, fCadastroCliente);
    fMain.AdicionaMenu( fCadastroCliente );
    fCadastroCliente.Show;
  end
  else
    fCadastroCliente.Show;
end;

procedure TfVisaoCliente.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroCliente = nil then
  begin
    Application.CreateForm(TfCadastroCliente, fCadastroCliente);
    fMain.AdicionaMenu( fCadastroCliente );
    fCadastroCliente.Show;
  end
  else
    fCadastroCliente.Show;
end;

procedure TfVisaoCliente.dbgClienteTitleClick(Column: TColumn);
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
      dmCliente.qCliente.Close;
      dmCliente.qCliente.SQL.Clear;
      dmCliente.qCliente.SQL.Add( dmCliente.SQLPadrao +  ' ORDER BY ' + Column.FieldName );
      dmCliente.qCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      dmCliente.qCliente.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmCliente.qCliente.Close;
      dmCliente.qCliente.SQL.Clear;
      dmCliente.qCliente.SQL.Add( dmCliente.SQLPadrao +  ' ORDER BY ' + Column.FieldName + ' DESC');
      dmCliente.qCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      dmCliente.qCliente.Open;
      flag := 1;
   end;


   For i := 0 to dbgCliente.Columns.Count -1 do
     dbgCliente.Columns[i].Title.Font.Color := clNavy;

   dbgCliente.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbgCliente, true, flag );
end;

procedure TfVisaoCliente.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmCliente, dmCliente);
end;

procedure TfVisaoCliente.dbgClienteDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmCliente.qCliente.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'TIPOPESSOA' then
  begin
    if dmCliente.qClienteTIPOPESSOA.Value = 'F' then
    begin
      dbgCliente.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgCliente.Canvas, Rect.Left + 30 , Rect.Top + 1, 0);
    end
    else
    begin
      dbgCliente.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgCliente.Canvas, Rect.Left + 30 , Rect.Top + 1, 1);
    end;
  end
  else if UpperCase(Column.Field.FieldName) = 'TIPO' then
  begin
    if dmCliente.qClienteTIPO.Value = 'A' then
    begin
      dbgCliente.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgCliente.Canvas, Rect.Left + 6 , Rect.Top + 1, 2);
    end
    else if dmCliente.qClienteTIPO.Value = 'F' then
    begin
      dbgCliente.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgCliente.Canvas, Rect.Left + 6 , Rect.Top + 1, 4);
    end
    else
    begin
      dbgCliente.Canvas.FillRect(Rect);
      ImageList1.Draw(dbgCliente.Canvas, Rect.Left + 6 , Rect.Top + 1, 3);
    end;
  end;
end;

procedure TfVisaoCliente.rbTodosClick(Sender: TObject);
begin
  sbAtualizarClick(Nil);
end;

procedure TfVisaoCliente.rbNormalClick(Sender: TObject);
begin
  sbAtualizarClick(Nil);
end;

procedure TfVisaoCliente.rbProspeccaoClick(Sender: TObject);
begin
  sbAtualizarClick(Nil);
end;

procedure TfVisaoCliente.VerificaPrivilegioCadastro;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT * FROM CRMPERFIL WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 '    AND CODPERFIL = (SELECT CODPERFIL FROM CRMACESSO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND UPPER(CODUSUARIO) = ' + QuotedStr(UpperCase(fMain.Usuario)) + ')');
    QAux.Open;

    if QAux.FieldByName('CLIENTEFORNECEDOR').AsString = 'P' then
    begin
      rbNormal.Enabled := False;
      rbProspeccao.Enabled := True;
      rbTodos.Enabled := False;

      rbProspeccao.Checked := True;
    end
    else if QAux.FieldByName('CLIENTEFORNECEDOR').AsString = 'N' then
    begin
      rbNormal.Enabled := True;
      rbProspeccao.Enabled := False;
      rbTodos.Enabled := False;

      rbNormal.Checked := True;
    end
    else if QAux.FieldByName('CLIENTEFORNECEDOR').AsString = 'T' then
    begin
      rbNormal.Enabled := True;
      rbProspeccao.Enabled := True;
      rbTodos.Enabled := True;

      rbTodos.Checked := True;
    end;
  end;
end;

end.







