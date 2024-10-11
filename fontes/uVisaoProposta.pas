unit uVisaoProposta;
//TAG = 62

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ToolWin, ComCtrls, ImgList, Grids, DBGrids, DB, DBTables,
  RXCtrls, StdCtrls, Mask, RXDBCtrl, ppCtrls, ppVar, ppPrnabl, ppClass,
  ppBands, ppCache, ppDB, ppDBPipe, ppComm, ppRelatv, ppProd, ppReport,
  ppTxPipe, DBGridEh, ExtCtrls, JvExControls, JvComponent, JvSpeedButton,
  GridsEh, AdvToolBar, JvExDBGrids, JvDBGrid, AdvGlowButton, JvDBLookup,
  JvExMask, JvToolEdit;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfVisaoProposta = class(TForm)
    ImageList1: TImageList;
    AdvDockPanel1: TAdvDockPanel;
    p1: TAdvToolBar;
    Panel1: TPanel;
    Panel2: TPanel;
    Shape1: TShape;
    Label1: TLabel;
    Panel3: TPanel;
    lbTotalItem2: TLabel;
    pnlFilial2: TPanel;
    Panel4: TPanel;
    Shape5: TShape;
    Label8: TLabel;
    Panel5: TPanel;
    lbTotalFilial2: TLabel;
    dbgFilial2: TJvDBGrid;
    dbProposta: TJvDBGrid;
    AdvToolBarContainer1: TAdvToolBarContainer;
    sbNovo: TAdvGlowButton;
    sbEditar: TAdvGlowButton;
    sbExcluir: TAdvGlowButton;
    sbAtualizar: TAdvGlowButton;
    sbAlteraColuna: TAdvGlowButton;
    AdvToolBarContainer2: TAdvToolBarContainer;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    dtInicio: TJvDateEdit;
    dtFim: TJvDateEdit;
    edtCliente: TEdit;
    btPesquisar: TAdvGlowButton;
    edtProjeto: TEdit;
    btPesquisaCliente: TAdvGlowButton;
    btPesquisaProjeto: TAdvGlowButton;
    lcbFilial: TJvDBLookupCombo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ToolButton1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure sbNovoClick(Sender: TObject);
    procedure sbExcluirClick(Sender: TObject);
    procedure sbEditarClick(Sender: TObject);
    procedure sbAtualizarClick(Sender: TObject);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure dbPropostaColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbPropostaDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbPropostaMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarButton1Click(Sender: TObject);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbPropostaTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
    procedure dbPropostaDrawColumnCell(Sender: TObject;
      const Rect: TRect; DataCol: Integer; Column: TColumn;
      State: TGridDrawState);
    procedure CarregaFilial;
    procedure lcbFilialChange(Sender: TObject);
    procedure btPesquisarClick(Sender: TObject);
    procedure CarregaProposta;
    procedure Label2DblClick(Sender: TObject);
  private
    { Private declarations }
    OrdemFilial, OrdemProposta : String;
  public
    { Public declarations }
  end;

var
  fVisaoProposta: TfVisaoProposta;
  flag : integer;
  colUltColuna : TColumn;
  cOrdem : String;

implementation

uses uDM, uMain, uConfiguraColuna, uFuncCustom, udmProposta,
  uCadastroProposta, uParametroIntervaloPesquisa;

{$R *.dfm}

procedure TfVisaoProposta.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if fCadastroProposta <> Nil then
    fCadastroProposta.Close;

  fMain.DeletaMenu( fVisaoProposta );
  FreeAndNil(dmProposta);
  fVisaoProposta := nil;
  Action := caFree;
end;

procedure TfVisaoProposta.ToolButton1Click(Sender: TObject);
begin
  fVisaoProposta.Close;
end;

procedure TfVisaoProposta.FormShow(Sender: TObject);
var i : integer;
    campo : string;
    Inicio, Fim : TDate;
begin
  Ajustatela( fVisaoProposta );

  CarregaGridj( dbProposta );

//  cOrdem := OrdemGridj( dbProposta );

  if pos(' DESC', cOrdem) > 0 then
     flag := 1
  else
     flag := 0;

  sbNovo.Caption         := '';
  sbEditar.Caption       := '';
  sbExcluir.Caption      := '';
  sbAtualizar.Caption    := '';
  sbAlteraColuna.Caption := '';

  DefineIntervaloPesquisa('F00054', 'PERIODOPROPOSTA', Inicio, Fim, fMain.Usuario);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;
end;

procedure TfVisaoProposta.sbNovoClick(Sender: TObject);
begin
  if fCadastroProposta = nil then
  begin
    dmProposta.qProposta.Append;
    dmProposta.qPropostaCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(tfCadastroProposta, fCadastroProposta);
    fMain.AdicionaMenu( fCadastroProposta );
    fCadastroProposta.Show;
  end
  else
    fCadastroProposta.Show;
end;

procedure TfVisaoProposta.sbExcluirClick(Sender: TObject);
begin
  if dmProposta.qProposta.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmProposta.qProposta.Delete;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoProposta.sbEditarClick(Sender: TObject);
begin
  if dmProposta.qProposta.Eof then
    Exit;

  if fCadastroProposta = nil then
  begin
    Application.CreateForm(TfCadastroProposta, fCadastroProposta);
    fMain.AdicionaMenu( fCadastroProposta );
    fCadastroProposta.Show;
  end
  else
    fCadastroProposta.Show;
end;

procedure TfVisaoProposta.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
(*  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbProposta.DataSource.DataSet ).Close;
  TQuery( dbProposta.DataSource.DataSet ).SQL.Clear;
  TQuery( dbProposta.DataSource.DataSet ).SQL.Add( ' SELECT * FROM CRMPROPOSTA ');

  if cOrdem <> '' then
    TQuery( dbProposta.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbProposta.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbProposta.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbProposta.Columns.Count - 1 do
    if dbProposta.Columns[i].FieldName = cOrdem1 then
      dbProposta.Columns[i].Title.Font.Color := clRed
    else
      dbProposta.Columns[i].Title.Font.Color := clNavy; *)
end;

procedure TfVisaoProposta.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbProposta;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoProposta.dbPropostaColumnMoved(Sender: TObject; FromIndex,
  ToIndex: Integer);
begin
  SalvaGridj( dbProposta, true, flag );
end;

procedure TfVisaoProposta.dbPropostaDblClick(Sender: TObject);
begin
  if fMain.A090303.Enabled = true then
     sbEditarClick( sender );
end;

procedure TfVisaoProposta.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A090304.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A090303.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A090301.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoProposta.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if key = #27 then
     Self.Close;
end;

procedure TfVisaoProposta.dbPropostaMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbProposta.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbProposta.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbProposta.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbProposta.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbProposta.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbProposta.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbProposta.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoProposta.AdvToolBarButton1Click(Sender: TObject);
begin
  if fCadastroProposta = nil then
  begin
    dmProposta.qProposta.Append;
    dmProposta.qPropostaCODCOLIGADA.Value := fMain.Empresa;
    Application.CreateForm(TfCadastroProposta, fCadastroProposta);
    fMain.AdicionaMenu( fCadastroProposta );
    fCadastroProposta.Show;
  end
  else
    fCadastroProposta.Show;
end;

procedure TfVisaoProposta.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroProposta = nil then
  begin
    Application.CreateForm(TfCadastroProposta, fCadastroProposta);
    fMain.AdicionaMenu( fCadastroProposta );
    fCadastroProposta.Show;
  end
  else
    fCadastroProposta.Show;
end;

procedure TfVisaoProposta.dbPropostaTitleClick(Column: TColumn);
var i, idColuna: integer;
begin
  //guardo o Index da Coluna para alterar a fonte do título da mesma
   IdColuna := Column.Index;

   //heranca
   colUltColuna := Column;
   cOrdem := Column.FieldName;

   if flag = 1 then
   begin
      dmProposta.qProposta.Close;
      dmProposta.qProposta.SQL.Clear;
      dmProposta.qProposta.SQL.Add( 'SELECT * FROM CRMPROPOSTA ORDER BY ' + Column.FieldName );
      dmProposta.qProposta.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmProposta.qProposta.Close;
      dmProposta.qProposta.SQL.Clear;
      dmProposta.qProposta.SQL.Add( 'SELECT * FROM CRMPROPOSTA ORDER BY ' + Column.FieldName + ' DESC' );
      dmProposta.qProposta.Open;
      flag := 1;
   end;


   For i := 0 to dbProposta.Columns.Count -1 do
     dbProposta.Columns[i].Title.Font.Color := clNavy;

   dbProposta.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbProposta, true, flag );
end;

procedure TfVisaoProposta.FormCreate(Sender: TObject);
begin
  OrdemFilial := 'IDCRMFILIAL';
  OrdemProposta := 'DATA';

  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmProposta, dmProposta);
end;

procedure TfVisaoProposta.dbPropostaDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
(*  if dmProposta.qProposta.IsEmpty then
    Exit;

  if UpperCase(Column.Field.FieldName) = 'ATIVO' then
  begin
    if dmProposta.qPropostaATIVO.Value = 'S' then
    begin
      dbProposta.Canvas.FillRect(Rect);
      ImageList1.Draw(dbProposta.Canvas, Rect.Left + 11 , Rect.Top + 1, 1);
    end
    else
    begin
      dbProposta.Canvas.FillRect(Rect);
      ImageList1.Draw(dbProposta.Canvas, Rect.Left + 11 , Rect.Top + 1, 0);
    end;
  end;   *)
end;

procedure TfVisaoProposta.CarregaFilial;
begin
  with dmProposta do
  begin
    dsFilial.OnDataChange := Nil;

    qFilial.Close;
    qFilial.SQL.Clear;
    qFilial.SQL.Add(SQLFilial);

    if lcbFilial.Text <> '' then
      qFilial.SQL.Add(' AND IDCRMFILIAL = ' + lcbFilial.KeyValue);

    qFilial.SQL.Add(' ORDER BY ' + OrdemFilial);

    qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qFilial.Open;

    dsFilial.OnDataChange := dsFilialDataChange;
  end;
end;

procedure TfVisaoProposta.lcbFilialChange(Sender: TObject);
begin
  CarregaFilial;
end;

procedure TfVisaoProposta.btPesquisarClick(Sender: TObject);
begin
  CarregaFilial;

  CarregaProposta;
end;

procedure TfVisaoProposta.CarregaProposta;
begin
  with dmProposta do
  begin
    qVisaoProposta.Close;
    qVisaoProposta.SQL.Clear;
    qVisaoProposta.SQL.Add(sqlProposta);

    qVisaoProposta.SQL.Add(' ORDER BY ' + OrdemProposta);

    qVisaoProposta.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qVisaoProposta.Open;

    if qVisaoProposta.IsEmpty then
      qVisaoPropostaAfterScroll(Nil);
  end;
end;

procedure TfVisaoProposta.Label2DblClick(Sender: TObject);
var Inicio, Fim : TDate;
begin
  Application.CreateForm(TfParametroIntervaloPesquisa, fParametroIntervaloPesquisa);

  with fParametroIntervaloPesquisa do
  begin
    Formulario := 'F00054';
    IdData := 'PERIODOPROPOSTA';
    ShowModal;
  end;

  DefineIntervaloPesquisa('F00054', 'PERIODOPROPOSTA', Inicio, Fim, fMain.Usuario);

  dtInicio.Date := Inicio;
  dtFim.Date := Fim;
end;

end.







