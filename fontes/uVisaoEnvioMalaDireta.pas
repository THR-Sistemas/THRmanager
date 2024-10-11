unit uVisaoEnvioMalaDireta;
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
  TfVisaoEnvioMalaDireta = class(TForm)
    ImageList1: TImageList;
    dbEnvioMalaDireta: TJvDBGrid;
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
    AdvGlowButton1: TAdvGlowButton;
    AdvGlowButton2: TAdvGlowButton;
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
    procedure dbEnvioMalaDiretaColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbEnvioMalaDiretaDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbEnvioMalaDiretaMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbEnvioMalaDiretaTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbEnvioMalaDiretaDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure AdvGlowButton2Click(Sender: TObject);
    procedure AdvGlowButton1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoEnvioMalaDireta: TfVisaoEnvioMalaDireta;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmEnvioMalaDireta,
  uCadastroEnvioMalaDireta, uRelatorioComissao, uRelatorioDespesas,
  uRelatorioDespesasComercial, uRelatorioPosicaoProjeto, uVisaoRat,
  uRelatorioRepasse, udmSMTP;

{$R *.dfm}

procedure TfVisaoEnvioMalaDireta.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroEnvioMalaDireta <> Nil then
    fCadastroEnvioMalaDireta.Close;

  if (fRelatorioComissao = Nil) and (fRelatorioDespesas = Nil) and (fRelatorioRepasse = Nil) and (fVisaoRat = Nil) then
    FreeAndNil(dmSMTP);

  fMain.DeletaMenu( fVisaoEnvioMalaDireta );
  FreeAndNil(dmEnvioMalaDireta);
  fVisaoEnvioMalaDireta := nil;
  Action := caFree;
end;

procedure TfVisaoEnvioMalaDireta.ToolButton1Click(Sender: TObject);
begin
  fVisaoEnvioMalaDireta.Close;
end;

procedure TfVisaoEnvioMalaDireta.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoEnvioMalaDireta );

  CarregaGridj( dbEnvioMalaDireta );

//  cOrdem := OrdemGridj( dbEnvioMalaDireta );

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
  For I:= 0 to dmEnvioMalaDireta.qEnvioMalaDireta.FieldCount -1 do
  begin
      If dmEnvioMalaDireta.qEnvioMalaDireta.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmEnvioMalaDireta.qEnvioMalaDireta.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmEnvioMalaDireta.qEnvioMalaDireta.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbEnvioMalaDireta.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoEnvioMalaDireta.RxSpeedButton2Click(Sender: TObject);
begin
  dmEnvioMalaDireta.qEnvioMalaDireta.First;
end;

procedure TfVisaoEnvioMalaDireta.RxSpeedButton7Click(Sender: TObject);
begin
  dmEnvioMalaDireta.qEnvioMalaDireta.Prior;
end;

procedure TfVisaoEnvioMalaDireta.RxSpeedButton8Click(Sender: TObject);
begin
  dmEnvioMalaDireta.qEnvioMalaDireta.Next;
end;

procedure TfVisaoEnvioMalaDireta.RxSpeedButton9Click(Sender: TObject);
begin
  dmEnvioMalaDireta.qEnvioMalaDireta.Last;
end;

procedure TfVisaoEnvioMalaDireta.sbNovoClick(Sender: TObject);
begin
  if fCadastroEnvioMalaDireta = nil then
  begin
    dmEnvioMalaDireta.qEnvioMalaDireta.Append;
    dmEnvioMalaDireta.qEnvioMalaDiretaCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroEnvioMalaDireta, fCadastroEnvioMalaDireta);
    fMain.AdicionaMenu( fCadastroEnvioMalaDireta );
    fCadastroEnvioMalaDireta.Show;
  end
  else
    fCadastroEnvioMalaDireta.Show;
end;

procedure TfVisaoEnvioMalaDireta.sbExcluirClick(Sender: TObject);
begin
  if dmEnvioMalaDireta.qEnvioMalaDireta.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmEnvioMalaDireta.qEnvioMalaDireta.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoEnvioMalaDireta.sbEditarClick(Sender: TObject);
begin
  if dmEnvioMalaDireta.qEnvioMalaDireta.Eof then
    Exit;

  if fCadastroEnvioMalaDireta = nil then
  begin
    Application.CreateForm(TfCadastroEnvioMalaDireta, fCadastroEnvioMalaDireta);
    fMain.AdicionaMenu( fCadastroEnvioMalaDireta );
    fCadastroEnvioMalaDireta.Show;
  end
  else
    fCadastroEnvioMalaDireta.Show;
end;

procedure TfVisaoEnvioMalaDireta.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbEnvioMalaDireta.DataSource.DataSet ).Close;
  TQuery( dbEnvioMalaDireta.DataSource.DataSet ).SQL.Clear;
  TQuery( dbEnvioMalaDireta.DataSource.DataSet ).SQL.Add( ' SELECT * FROM CRMENVIOMALADIRETA ');

  if cOrdem <> '' then
    TQuery( dbEnvioMalaDireta.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbEnvioMalaDireta.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbEnvioMalaDireta.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbEnvioMalaDireta.Columns.Count - 1 do
    if dbEnvioMalaDireta.Columns[i].FieldName = cOrdem1 then
      dbEnvioMalaDireta.Columns[i].Title.Font.Color := clRed
    else
      dbEnvioMalaDireta.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoEnvioMalaDireta.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmEnvioMalaDireta.qEnvioMalaDireta.FieldCount -1 do
      begin
        If dmEnvioMalaDireta.qEnvioMalaDireta.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmEnvioMalaDireta.qEnvioMalaDireta.Fields[I].DataType = ftinteger)  or
             (dmEnvioMalaDireta.qEnvioMalaDireta.Fields[I].DataType = ftsmallint) or
             (dmEnvioMalaDireta.qEnvioMalaDireta.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmEnvioMalaDireta.qEnvioMalaDireta.Locate(dmEnvioMalaDireta.qEnvioMalaDireta.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmEnvioMalaDireta.qEnvioMalaDireta.Locate(dmEnvioMalaDireta.qEnvioMalaDireta.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoEnvioMalaDireta.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbEnvioMalaDireta;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoEnvioMalaDireta.dbEnvioMalaDiretaColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbEnvioMalaDireta, true, flag );
end;

procedure TfVisaoEnvioMalaDireta.dbEnvioMalaDiretaDblClick(Sender: TObject);
begin
  if fMain.A090503.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoEnvioMalaDireta.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A090504.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A090503.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A090501.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoEnvioMalaDireta.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoEnvioMalaDireta.dbEnvioMalaDiretaMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbEnvioMalaDireta.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbEnvioMalaDireta.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbEnvioMalaDireta.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbEnvioMalaDireta.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbEnvioMalaDireta.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbEnvioMalaDireta.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbEnvioMalaDireta.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoEnvioMalaDireta.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroEnvioMalaDireta = nil then
  begin
    dmEnvioMalaDireta.qEnvioMalaDireta.Append;
    dmEnvioMalaDireta.qEnvioMalaDiretaCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroEnvioMalaDireta, fCadastroEnvioMalaDireta);
    fMain.AdicionaMenu( fCadastroEnvioMalaDireta );
    fCadastroEnvioMalaDireta.Show;
  end
  else
    fCadastroEnvioMalaDireta.Show;
end;

procedure TfVisaoEnvioMalaDireta.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroEnvioMalaDireta = nil then
  begin
    Application.CreateForm(TfCadastroEnvioMalaDireta, fCadastroEnvioMalaDireta);
    fMain.AdicionaMenu( fCadastroEnvioMalaDireta );
    fCadastroEnvioMalaDireta.Show;
  end
  else
    fCadastroEnvioMalaDireta.Show;
end;

procedure TfVisaoEnvioMalaDireta.dbEnvioMalaDiretaTitleClick(Column: TColumn);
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
      dmEnvioMalaDireta.qEnvioMalaDireta.Close;
      dmEnvioMalaDireta.qEnvioMalaDireta.SQL.Clear;
      dmEnvioMalaDireta.qEnvioMalaDireta.SQL.Add( 'SELECT * FROM CRMENVIOMALADIRETA ORDER BY ' + Column.FieldName );
      dmEnvioMalaDireta.qEnvioMalaDireta.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmEnvioMalaDireta.qEnvioMalaDireta.Close;
      dmEnvioMalaDireta.qEnvioMalaDireta.SQL.Clear;
      dmEnvioMalaDireta.qEnvioMalaDireta.SQL.Add( 'SELECT * FROM CRMENVIOMALADIRETA ORDER BY ' + Column.FieldName + ' DESC' );
      dmEnvioMalaDireta.qEnvioMalaDireta.Open;
      flag := 1;
   end;


   For i := 0 to dbEnvioMalaDireta.Columns.Count -1 do
     dbEnvioMalaDireta.Columns[i].Title.Font.Color := clNavy;

   dbEnvioMalaDireta.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbEnvioMalaDireta, true, flag );
end;

procedure TfVisaoEnvioMalaDireta.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmSMTP, dmSMTP);
  Application.CreateForm(TdmEnvioMalaDireta, dmEnvioMalaDireta);
end;

procedure TfVisaoEnvioMalaDireta.dbEnvioMalaDiretaDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmEnvioMalaDireta.qEnvioMalaDireta.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'FLAGENVIO' then
  begin
    if dmEnvioMalaDireta.qEnvioMalaDiretaFLAGENVIO.Value = 'S' then
    begin
      dbEnvioMalaDireta.Canvas.FillRect(Rect);
      ImageList1.Draw(dbEnvioMalaDireta.Canvas, Rect.Left + 17 , Rect.Top + 1, 1);
    end
    else
    begin
      dbEnvioMalaDireta.Canvas.FillRect(Rect);
      ImageList1.Draw(dbEnvioMalaDireta.Canvas, Rect.Left + 17 , Rect.Top + 1, 0);
    end;
  end;
end;

procedure TfVisaoEnvioMalaDireta.AdvGlowButton2Click(Sender: TObject);
var Registro: TBookMark;
    Campos: String;
begin
  if Application.MessageBox('Confirma envio de mala direta para' + #13 +
                            'todos os Clientes cadastrados na mesma?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit;

  Campos := dmEnvioMalaDireta.CamposNaoPreenchidos;

  if (Trim(Campos) <> '') and (Application.MessageBox(PChar('Deseja enviar mesmo sem os campos abaixo?' + #13 + #13 + Campos + #13), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmEnvioMalaDireta do
  begin
    EnviaMalaDireta(True);

    Registro := qEnvioMalaDireta.GetBookmark;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' UPDATE CRMENVIOMALADIRETA SET FLAGENVIO = ''S'', ' +
                 '  USUARIOENVIO = ' + QuotedStr(fMain.Usuario) + ', DATAENVIO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) +
                 '  WHERE CODCOLIGADA = ' + IntToStr(qEnvioMalaDiretaCODCOLIGADA.AsInteger) +
                 '    AND IDCRMENVIOMALADIRETA = ' + IntToStr(qEnvioMalaDiretaIDCRMENVIOMALADIRETA.AsInteger));
    qAux.ExecSQL;

    sbAtualizarClick(Nil);

    qEnvioMalaDireta.GotoBookmark(Registro);

    Application.MessageBox('Processo de envio finalizado!', 'CRMi', MB_ICONINFORMATION);
  end;
end;

procedure TfVisaoEnvioMalaDireta.AdvGlowButton1Click(Sender: TObject);
var Registro: TBookMark;
    Campos: String;
begin
  if Application.MessageBox('Confirma envio de mala direta somente para os' + #13 +
                            'Destinatários cadastrados que não receberam a mesma?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo then
    Exit;

  Campos := dmEnvioMalaDireta.CamposNaoPreenchidos;

  if (Trim(Campos) <> '') and (Application.MessageBox(PChar('Deseja enviar mesmo sem os campos abaixo?' + #13 + #13 + Campos + #13), 'CRMi', MB_ICONQUESTION + MB_YESNO) = idNo) then
    Exit;

  with dmEnvioMalaDireta do
  begin
    EnviaMalaDireta(False);

    Registro := qEnvioMalaDireta.GetBookmark;

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' UPDATE CRMENVIOMALADIRETA SET FLAGENVIO = ''S'', ' +
                 '  USUARIOENVIO = ' + QuotedStr(fMain.Usuario) + ', DATAENVIO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) +
                 '  WHERE CODCOLIGADA = ' + IntToStr(qEnvioMalaDiretaCODCOLIGADA.AsInteger) +
                 '    AND IDCRMENVIOMALADIRETA = ' + IntToStr(qEnvioMalaDiretaIDCRMENVIOMALADIRETA.AsInteger));
    qAux.ExecSQL;

    sbAtualizarClick(Nil);

    qEnvioMalaDireta.GotoBookmark(Registro);

    Application.MessageBox('Processo de envio finalizado!', 'CRMi', MB_ICONINFORMATION);
  end;
end;

end.







