unit uVisaoVisita;
//TAG = 62

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  RXCtrls, StdCtrls, Mask, RXDBCtrl, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, JvExControls, JvComponent, JvSpeedButton,
  GridsEh, AdvToolBar, JvExDBGrids, JvDBGrid, AdvGlowButton, DBCtrls,
  JvDBLookup, JvExMask, JvToolEdit;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfVisaoVisita = class(TForm)
    ImageList1: TImageList;
    dbVisita: TJvDBGrid;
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
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Label1: TLabel;
    dbmDescricao: TDBMemo;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dbDeslocamento: TDBEdit;
    dbPedagio: TDBEdit;
    dbAlimentacao: TDBEdit;
    dbHotel: TDBEdit;
    dbOutrasDespesas: TDBEdit;
    dbEstacionamento: TDBEdit;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer1: TAdvToolBarContainer;
    AdvToolBarContainer2: TAdvToolBarContainer;
    Label10: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    lcbColaborador: TJvDBLookupCombo;
    sbNovo: TAdvGlowButton;
    sbEditar: TAdvGlowButton;
    sbExcluir: TAdvGlowButton;
    sbAtualizar: TAdvGlowButton;
    sbAlteraColuna: TAdvGlowButton;
    Label2: TLabel;
    edtCliente: TEdit;
    Label9: TLabel;
    lcbFilial: TJvDBLookupCombo;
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
    procedure dbVisitaColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbVisitaDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbVisitaMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbVisitaTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbVisitaDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure Label12DblClick(Sender: TObject);
    procedure edtClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoVisita: TfVisaoVisita;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmVisita,
  uCadastroVisita, uParametroIntervaloPesquisa;

{$R *.dfm}

procedure TfVisaoVisita.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroVisita <> Nil then
    fCadastroVisita.Close;

  fMain.DeletaMenu( fVisaoVisita );
  FreeAndNil(dmVisita);
  fVisaoVisita := nil;
  Action := caFree;
end;

procedure TfVisaoVisita.ToolButton1Click(Sender: TObject);
begin
  fVisaoVisita.Close;
end;

procedure TfVisaoVisita.FormShow(Sender: TObject);
var i : integer;
    campo : string;
    Inicio, Fim : TDate;
begin

  Ajustatela( fVisaoVisita );

  CarregaGridj( dbVisita );

//  cOrdem := OrdemGridj( dbVisita );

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
  For I:= 0 to dmVisita.qVisita.FieldCount -1 do
  begin
      If dmVisita.qVisita.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmVisita.qVisita.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmVisita.qVisita.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  DefineIntervaloPesquisa('F00060', 'PERIODOVISITA', Inicio, Fim, fMain.Usuario);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbVisita.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoVisita.RxSpeedButton2Click(Sender: TObject);
begin
  dmVisita.qVisita.First;
end;

procedure TfVisaoVisita.RxSpeedButton7Click(Sender: TObject);
begin
  dmVisita.qVisita.Prior;
end;

procedure TfVisaoVisita.RxSpeedButton8Click(Sender: TObject);
begin
  dmVisita.qVisita.Next;
end;

procedure TfVisaoVisita.RxSpeedButton9Click(Sender: TObject);
begin
  dmVisita.qVisita.Last;
end;

procedure TfVisaoVisita.sbNovoClick(Sender: TObject);
begin
  if fCadastroVisita = nil then
  begin
    dmVisita.qVisita.Append;
//    dmVisita.qVisitaCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroVisita, fCadastroVisita);
    fMain.AdicionaMenu( fCadastroVisita );
    fCadastroVisita.Show;
  end
  else
    fCadastroVisita.Show;
end;

procedure TfVisaoVisita.sbExcluirClick(Sender: TObject);
begin
  if dmVisita.qVisita.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmVisita.qVisita.Delete;

      sbAtualizarClick(Nil);
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoVisita.sbEditarClick(Sender: TObject);
begin
  if dmVisita.qVisita.Eof then
    Exit;

  if fCadastroVisita = nil then
  begin
    Application.CreateForm(TfCadastroVisita, fCadastroVisita);
    fMain.AdicionaMenu( fCadastroVisita );
    fCadastroVisita.Show;
  end
  else
    fCadastroVisita.Show;
end;

procedure TfVisaoVisita.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbVisita.DataSource.DataSet ).Close;
  TQuery( dbVisita.DataSource.DataSet ).SQL.Clear;
  TQuery( dbVisita.DataSource.DataSet ).SQL.Add( dmVisita.sqlPadrao );
//  TQuery( dbVisita.DataSource.DataSet ).SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));

  if lcbColaborador.Text <> '' then
    TQuery( dbVisita.DataSource.DataSet ).SQL.Add(' AND A.IDCRMCOLABORADOR = ' + lcbColaborador.KeyValue);

  if lcbFilial.Text <> '' then
    TQuery( dbVisita.DataSource.DataSet ).SQL.Add(' AND A.IDCRMFILIAL = ' + lcbFilial.KeyValue);

  if Trim(edtCliente.Text) <> '' then
    TQuery( dbVisita.DataSource.DataSet ).SQL.Add(' AND B.NOME LIKE ''%' + Trim(edtCliente.Text) + '%'' ');

  if cOrdem <> '' then
    TQuery( dbVisita.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbVisita.DataSource.DataSet ).ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  TQuery( dbVisita.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbVisita.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbVisita.Columns.Count - 1 do
    if dbVisita.Columns[i].FieldName = cOrdem1 then
      dbVisita.Columns[i].Title.Font.Color := clRed
    else
      dbVisita.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoVisita.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmVisita.qVisita.FieldCount -1 do
      begin
        If dmVisita.qVisita.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmVisita.qVisita.Fields[I].DataType = ftinteger)  or
             (dmVisita.qVisita.Fields[I].DataType = ftsmallint) or
             (dmVisita.qVisita.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmVisita.qVisita.Locate(dmVisita.qVisita.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmVisita.qVisita.Locate(dmVisita.qVisita.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoVisita.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbVisita;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoVisita.dbVisitaColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbVisita, true, flag );
end;

procedure TfVisaoVisita.dbVisitaDblClick(Sender: TObject);
begin
  if fMain.A090403.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoVisita.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A090404.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A090403.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A090401.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoVisita.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoVisita.dbVisitaMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbVisita.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbVisita.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbVisita.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbVisita.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbVisita.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbVisita.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbVisita.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoVisita.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroVisita = nil then
  begin
    dmVisita.qVisita.Append;
    dmVisita.qVisitaCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroVisita, fCadastroVisita);
    fMain.AdicionaMenu( fCadastroVisita );
    fCadastroVisita.Show;
  end
  else
    fCadastroVisita.Show;
end;

procedure TfVisaoVisita.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroVisita = nil then
  begin
    Application.CreateForm(TfCadastroVisita, fCadastroVisita);
    fMain.AdicionaMenu( fCadastroVisita );
    fCadastroVisita.Show;
  end
  else
    fCadastroVisita.Show;
end;

procedure TfVisaoVisita.dbVisitaTitleClick(Column: TColumn);
var i, idColuna: integer;
begin
  //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;
   cbPesquisa.Text := Column.Title.Caption;

   //heranca
   colUltColuna := Column;

   if Column.Title.Caption = 'Código Cliente' then
     cOrdem := 'A.IDCRMCLIENTE'
   else if Column.Title.Caption = 'Nome Cliente' then
     cOrdem := 'B.NOME'
   else if Column.Title.Caption = 'Colaborador' then
     cOrdem := 'C.NOME'
   else
     cOrdem := Column.FieldName;

   dmVisita.qVisaoVisita.Close;
   dmVisita.qVisaoVisita.SQL.Clear;

   if flag = 1 then
   begin
      dmVisita.qVisaoVisita.SQL.Add( dmVisita.sqlPadrao);
      dmVisita.qVisaoVisita.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));

      if lcbColaborador.Text <> '' then
        dmVisita.qVisaoVisita.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + lcbColaborador.KeyValue);

      if Trim(edtCliente.Text) <> '' then
        dmVisita.qVisaoVisita.SQL.Add(' AND B.NOME LIKE ''%' + Trim(edtCliente.Text) + '%'' ');

      dmVisita.qVisaoVisita.SQL.Add(' ORDER BY ' + cOrdem );
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmVisita.qVisaoVisita.SQL.Add( dmVisita.sqlPadrao);

      dmVisita.qVisaoVisita.SQL.Add(' AND A.DATA BETWEEN ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtInicio.Date)) + ' AND ' + QuotedStr(FormatDateTime('MM/DD/YYYY', dtFim.Date)));

      if lcbColaborador.Text <> '' then
        dmVisita.qVisaoVisita.SQL.Add(' AND A.IDCRMCOLABORADOR = ' + lcbColaborador.KeyValue);

      if Trim(edtCliente.Text) <> '' then
        dmVisita.qVisaoVisita.SQL.Add(' AND B.NOME LIKE ''%' + Trim(edtCliente.Text) + '%'' ');
        
      dmVisita.qVisaoVisita.SQL.Add(' ORDER BY ' + cOrdem + ' DESC' );
      flag := 1;
   end;

   dmVisita.qVisaoVisita.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
   dmVisita.qVisaoVisita.Open;

   For i := 0 to dbVisita.Columns.Count -1 do
     dbVisita.Columns[i].Title.Font.Color := clNavy;

   dbVisita.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbVisita, true, flag );
end;

procedure TfVisaoVisita.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;

  Application.CreateForm(TdmVisita, dmVisita);

  if (UsuarioAlteraRatdeOutros = 'N') then
  begin
    lcbColaborador.KeyValue := RetornaColaboradorUsuario;
    lcbColaborador.ReadOnly := True;
  end
  else
    lcbColaborador.ReadOnly := False;
end;

procedure TfVisaoVisita.dbVisitaDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if dmVisita.qVisita.IsEmpty then
    Exit;
end;

procedure TfVisaoVisita.Label12DblClick(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Application.CreateForm(TfParametroIntervaloPesquisa, fParametroIntervaloPesquisa);

  with fParametroIntervaloPesquisa do
  begin
    Formulario := 'F00060';
    IdData := 'PERIODOVISITA';
    ShowModal;
  end;

  DefineIntervaloPesquisa('F00060', 'PERIODOVISITA', Inicio, Fim, fMain.Usuario);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;
end;

procedure TfVisaoVisita.edtClienteKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    sbAtualizarClick(Nil);
end;

end.







