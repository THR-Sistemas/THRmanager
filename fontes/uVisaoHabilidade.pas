unit uVisaoHabilidade;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, AdvGlowButton, StdCtrls, AdvToolBar, Grids, DBGrids,
  JvExDBGrids, JvDBGrid, ImgList, DB, DBTables, GridsEh, DBGridEh;

type
  TOpenCustomDBGrid = class (TCustomDBGrid);
  TfVisaoHabilidade = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    p2: TAdvToolBar;
    AdvToolBarMenuButton2: TAdvToolBarMenuButton;
    AdvToolBarMenuButton3: TAdvToolBarMenuButton;
    AdvToolBarMenuButton1: TAdvToolBarMenuButton;
    cbPesquisa: TComboBox;
    ePesquisa: TEdit;
    btnPrimeiro: TAdvGlowButton;
    btnAnterior: TAdvGlowButton;
    btnProximo: TAdvGlowButton;
    btnUltimo: TAdvGlowButton;
    sbFiltar: TAdvGlowButton;
    p1: TAdvToolBar;
    AdvToolBarMenuButton4: TAdvToolBarMenuButton;
    AdvToolBarMenuButton5: TAdvToolBarMenuButton;
    sbNovo: TAdvGlowButton;
    sbEditar: TAdvGlowButton;
    sbExcluir: TAdvGlowButton;
    sbAtualizar: TAdvGlowButton;
    sbAlteraColuna: TAdvGlowButton;
    dbHabilidade: TJvDBGrid;
    ImageList1: TImageList;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure sbNovoClick(Sender: TObject);
    procedure sbExcluirClick(Sender: TObject);
    procedure sbEditarClick(Sender: TObject);
    procedure sbAtualizarClick(Sender: TObject);
    procedure sbFiltarClick(Sender: TObject);
    procedure sbAlteraColunaClick(Sender: TObject);
    procedure dbHabilidadeColumnMoved(Sender: TObject; FromIndex,
      ToIndex: Integer);
    procedure dbHabilidadeDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbHabilidadeMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure AdvToolBarMenuButton1Click(Sender: TObject);
    procedure dbHabilidadeTitleClick(Column: TColumn);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fVisaoHabilidade: TfVisaoHabilidade;
  cOrdem : String;
  flag : integer;
  colUltColuna : TColumn;
  
implementation

uses uMain, udmHabilidade, uCadastroHabilidade, uConfiguraColuna, uDM, uFuncCustom;

{$R *.dfm}

procedure TfVisaoHabilidade.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if fCadastroHabilidade <> Nil then
    fCadastroHabilidade.Close;

  fMain.DeletaMenu( fVisaoHabilidade );
  FreeAndNil(dmHabilidade);
  fVisaoHabilidade := nil;
  Action := caFree;
end;

procedure TfVisaoHabilidade.FormShow(Sender: TObject);
var i : integer;
    campo : string;
begin

  Ajustatela( fVisaoHabilidade );

  CarregaGridj( dbHabilidade );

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
  For I:= 0 to dmHabilidade.qHabilidade.FieldCount -1 do
  begin
      If dmHabilidade.qHabilidade.Fields[I].Tag = 1 then
      begin
         cbPesquisa.Items.Add(dmHabilidade.qHabilidade.Fields[I].DisplayLabel);
         cbPesquisa.Text := dmHabilidade.qHabilidade.Fields[I].DisplayLabel;
      end;
  end;
  ePesquisa.SetFocus;

  sbAtualizarClick( sender );

  if pos(' DESC', cOrdem) > 0 then
     campo := AllTrim(copy(cOrdem, 0, pos(' DESC', cOrdem) -1 ))
  else
     campo := cOrdem;

  cbPesquisa.Text := TQuery(dbHabilidade.DataSource.DataSet).Fields[fmain.indice_campo].DisplayName;
end;

procedure TfVisaoHabilidade.btnPrimeiroClick(Sender: TObject);
begin
  dmHabilidade.qVisaoHabilidade.First;
end;

procedure TfVisaoHabilidade.btnAnteriorClick(Sender: TObject);
begin
  dmHabilidade.qVisaoHabilidade.Prior;
end;

procedure TfVisaoHabilidade.btnProximoClick(Sender: TObject);
begin
  dmHabilidade.qVisaoHabilidade.Next;
end;

procedure TfVisaoHabilidade.btnUltimoClick(Sender: TObject);
begin
  dmHabilidade.qVisaoHabilidade.Last;
end;

procedure TfVisaoHabilidade.sbNovoClick(Sender: TObject);
begin
  if fCadastroHabilidade = nil then
  begin
    dmHabilidade.qHabilidade.Append;
    Application.CreateForm(TfCadastroHabilidade, fCadastroHabilidade);
    fMain.AdicionaMenu( fCadastroHabilidade );
    fCadastroHabilidade.Show;
  end
  else
    fCadastroHabilidade.Show;
end;

procedure TfVisaoHabilidade.sbExcluirClick(Sender: TObject);
begin
  if dmHabilidade.qHabilidade.Eof then
    Exit;

  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    try
      dmHabilidade.qHabilidade.Delete;
      sbAtualizarClick(Sender);
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
end;

procedure TfVisaoHabilidade.sbEditarClick(Sender: TObject);
begin
  if dmHabilidade.qHabilidade.Eof then
    Exit;

  if fCadastroHabilidade = nil then
  begin
    Application.CreateForm(TfCadastroHabilidade, fCadastroHabilidade);
    fMain.AdicionaMenu( fCadastroHabilidade );
    fCadastroHabilidade.Show;
  end
  else
    fCadastroHabilidade.Show;
end;

procedure TfVisaoHabilidade.sbAtualizarClick(Sender: TObject);
var campo1 : string;
    i : integer;
    cOrdem1 : string;
begin
  if pos(' DESC', cOrdem) > 0 then
    cOrdem1 := AllTrim(copy(cOrdem, 0, pos('DESC', cOrdem) -1 ))
  else
    cOrdem1 := cOrdem;

  TQuery( dbHabilidade.DataSource.DataSet ).Close;
  TQuery( dbHabilidade.DataSource.DataSet ).SQL.Clear;
  TQuery( dbHabilidade.DataSource.DataSet ).SQL.Add(' SELECT * FROM CRMHABILIDADE ');
  
  if cOrdem <> '' then
    TQuery( dbHabilidade.DataSource.DataSet ).SQL.Add(' ORDER BY ' + cOrdem);

  TQuery( dbHabilidade.DataSource.DataSet ).Open;

  if Pos( ' - ( ', Caption ) > 0 then
    Caption := Copy( Caption, 1, Pos( ' - ( ', Caption )-1 );

  Caption := Caption + ' - ( '+IntToStr( TQuery( dbHabilidade.DataSource.DataSet ).RecordCount )+' )';

  for i := 0 to dbHabilidade.Columns.Count - 1 do
    if dbHabilidade.Columns[i].FieldName = cOrdem1 then
      dbHabilidade.Columns[i].Title.Font.Color := clRed
    else
      dbHabilidade.Columns[i].Title.Font.Color := clNavy;
end;

procedure TfVisaoHabilidade.sbFiltarClick(Sender: TObject);
var I : integer;
begin
  //testa se as variáveis tem valor
  If (cbPesquisa.Text <> '') and
     (ePesquisa.Text <> '') then
  begin
      //acha o campo selecionado nos campos disponíveis da Query
      For I:= 0 to dmHabilidade.qVisaoHabilidade.FieldCount -1 do
      begin
        If dmHabilidade.qVisaoHabilidade.Fields[I].DisplayLabel = cbPesquisa.Text then
        begin
          //testa qual é o tipo exigido pelo campo selecionado
          If (dmHabilidade.qVisaoHabilidade.Fields[I].DataType = ftinteger)  or
             (dmHabilidade.qVisaoHabilidade.Fields[I].DataType = ftsmallint) or
             (dmHabilidade.qVisaoHabilidade.Fields[I].DataType = ftfloat) then
          begin
            //testa se o mesmo é inteiro conforme exigido para
            //não ter problema de erro no tipo do dado informado
            If IsInteger(ePesquisa.Text) then
               dmHabilidade.qVisaoHabilidade.Locate(dmHabilidade.qVisaoHabilidade.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	  ]);
          end
          Else
            dmHabilidade.qVisaoHabilidade.Locate(dmHabilidade.qVisaoHabilidade.Fields[I].FieldName,ePesquisa.Text,[ loPartialKey, loCaseInsensitive	]);
        end;
      end;
  end;
end;

procedure TfVisaoHabilidade.sbAlteraColunaClick(Sender: TObject);
begin
  Application.CreateForm( TfConfiguraColuna, fConfiguraColuna );
  fMain.GridAtualj := dbHabilidade;
  fConfiguraColuna.ShowModal;
end;

procedure TfVisaoHabilidade.dbHabilidadeColumnMoved(Sender: TObject;
  FromIndex, ToIndex: Integer);
begin
  SalvaGridj( dbHabilidade, true, flag );
end;

procedure TfVisaoHabilidade.dbHabilidadeDblClick(Sender: TObject);
begin
  if fMain.A081304.Enabled then
     sbEditarClick( sender );
end;

procedure TfVisaoHabilidade.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbAtualizarClick( sender );

  if fMain.A081303.Enabled then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) Then
    begin
      sbExcluirClick( Sender );
      Abort;
    end;
  end;

  if fMain.A081304.Enabled then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarClick( sender );
  end;

  if fMain.A081301.Enabled then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoClick( sender );
  end;
end;

procedure TfVisaoHabilidade.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfVisaoHabilidade.dbHabilidadeMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var ACol, ARow, FirstCol, FirstRow, Aux : integer;
    S: String;
begin
  if TQuery(dbHabilidade.DataSource.DataSet).IsEmpty then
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
    if ( (DataLink.Fields[dbHabilidade.Columns.Items[aCol-1].Index].ClassType = TFloatField) or
         (DataLink.Fields[dbHabilidade.Columns.Items[aCol-1].Index].ClassType = TBCDField) ) then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbHabilidade.Columns.Items[aCol-1].Index].ClassType= TStringField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbHabilidade.Columns.Items[aCol-1].Index].ClassType = TIntegerField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbHabilidade.Columns.Items[aCol-1].Index].ClassType = TSmallintField then
    begin
       if DataLink.Fields[ACol-1].DisplayText <> '' then
          s:=DataLink.Fields[ACol-1].DisplayText
    end
    else if DataLink.Fields[dbHabilidade.Columns.Items[aCol-1].Index].ClassType = TDateTimeField then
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

procedure TfVisaoHabilidade.AdvToolBarMenuButton1Click(Sender: TObject);
begin
  if fCadastroHabilidade = nil then
  begin
    Application.CreateForm(TfCadastroHabilidade, fCadastroHabilidade);
    fMain.AdicionaMenu( fCadastroHabilidade );
    fCadastroHabilidade.Show;
  end
  else
    fCadastroHabilidade.Show;
end;

procedure TfVisaoHabilidade.dbHabilidadeTitleClick(Column: TColumn);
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
      dmHabilidade.qVisaoHabilidade.Close;
      dmHabilidade.qVisaoHabilidade.SQL.Clear;
      dmHabilidade.qVisaoHabilidade.SQL.Add( 'SELECT IDHABILIDADE, DESCRICAO FROM CRMHABILIDADE ');
      dmHabilidade.qVisaoHabilidade.SQL.Add( ' ORDER BY ' + Column.FieldName );
      dmHabilidade.qVisaoHabilidade.Open;
      flag := 0;
   end
   else
   if flag = 0 then
   begin
      dmHabilidade.qVisaoHabilidade.Close;
      dmHabilidade.qVisaoHabilidade.SQL.Clear;
      dmHabilidade.qVisaoHabilidade.SQL.Add( 'SELECT IDHABILIDADE, DESCRICAO FROM CRMHABILIDADE ');
      dmHabilidade.qVisaoHabilidade.SQL.Add( ' ORDER BY ' + Column.FieldName + ' DESC' );
      dmHabilidade.qVisaoHabilidade.Open;
      flag := 1;
   end;


   For i := 0 to dbHabilidade.Columns.Count -1 do
     dbHabilidade.Columns[i].Title.Font.Color := clNavy;

   dbHabilidade.Columns[IdColuna].Title.Font.Color := clRed;

   SalvaGridj( dbHabilidade, true, flag );
end;

procedure TfVisaoHabilidade.FormCreate(Sender: TObject);
begin
  with DM do
  begin
    qParTotal.Close;
    qParTotal.Params[0].Value := fMain.Empresa;
    qParTotal.Open;
  end;    

  Application.CreateForm(TdmHabilidade, dmHabilidade);
end;

end.
