unit uSelecionaFiltro;
{[F00235]}
interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, DB, DBTables, Grids, DBGrids, Buttons, StdCtrls,
  DBCtrls, Menus, AdvGlowButton, AdvToolBar;

type
  TfSelecionaFiltro = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    dbgFil: TDBGrid;
    qFil: TQuery;
    dtsFil: TDataSource;
    qCondicao: TQuery;
    QUlt: TQuery;
    QUltOrd: TQuery;
    pmFiltro: TPopupMenu;
    Global1: TMenuItem;
    Particular1: TMenuItem;
    qFilCODCOLIGADA: TSmallintField;
    qFilDESCRICAO: TStringField;
    qFilID: TIntegerField;
    QUltOrdULTIMO: TIntegerField;
    QUltULTIMO: TIntegerField;
    AdvToolBar1: TAdvToolBar;
    btnNovo: TAdvGlowButton;
    AdvToolBar2: TAdvToolBar;
    btnEditar: TAdvGlowButton;
    AdvToolBar3: TAdvToolBar;
    btnRenomear: TAdvGlowButton;
    AdvToolBar4: TAdvToolBar;
    btnExcluir: TAdvGlowButton;
    AdvToolBar5: TAdvToolBar;
    btnVerFiltro: TAdvGlowButton;
    AdvToolBar6: TAdvToolBar;
    btnCopiarFiltro: TAdvGlowButton;
    AdvToolBar7: TAdvToolBar;
    btnAjuda: TAdvGlowButton;
    AdvToolBar8: TAdvToolBar;
    btnTodos: TAdvGlowButton;
    AdvToolBar9: TAdvToolBar;
    btnFechar: TAdvGlowButton;
    AdvToolBar10: TAdvToolBar;
    btnOK: TAdvGlowButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOKClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnTodosClick(Sender: TObject);
    procedure qFilAfterInsert(DataSet: TDataSet);
    procedure dbgFilExit(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCopiarFiltroClick(Sender: TObject);
    procedure btnRenomearClick(Sender: TObject);
    procedure dbgFilKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbgFilDblClick(Sender: TObject);
    procedure btnAjudaClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pmFiltroPopup(Sender: TObject);
    procedure Global1Click(Sender: TObject);
    procedure Particular1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    cCampos, cDescCampos, cTipoCampos : TStrings;

  end;

var
  fSelecionaFiltro: TfSelecionaFiltro;

implementation

uses uFunccustom, uMain, uDM, uCadastroFiltro, uVisializarFiltro;

{$R *.dfm}

procedure TfSelecionaFiltro.FormShow(Sender: TObject);
begin
  btnOK.Tag := 0;
  fmain.flag_cancela := False;
  fmain.cWhereFiltro := '';
  qFil.Close;
  qFil.Params[1].Value := fmain.empresa;
  qFil.Params[0].Value := fmain.cTabFiltro;
  qFil.Params[2].Value := fmain.Usuario;
  qFil.Open;

end;

procedure TfSelecionaFiltro.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

  if ( fmain.cWhereFiltro = '' ) or ( btnOK.Tag = 0 ) then fmain.flag_cancela := True;
  if fmain.cWhereFiltro = 'TODOS' then fmain.cWhereFiltro := '';

  qFil.Close;
  Action := caFree;

  fSelecionaFiltro := nil;

end;

procedure TfSelecionaFiltro.btnOKClick(Sender: TObject);
var cTipo, cAux, cOp, cCampo, cAndOr : String; i : Integer; lErro : Boolean;
begin

   if TSpeedButton( Sender ).Name = 'btnOK' then btnOK.Tag := 1;

   // abre as condicoes do filtro selecionado
   qCondicao.Params[1].Value := fmain.Empresa;
   qCondicao.Params[0].Value := QFil.FieldByName( 'ID' ).AsInteger;
   qCondicao.Open;
   cAux := ' ';


//   if (fMain.cTabFiltro = 'CRMMOVIMENTO') or (fMain.cTabFiltro = 'TMOV') or (fMain.cTabFiltro = 'CRMFCFO') OR (fMain.cTabFiltro = 'PDV') then
//   begin
   while not qCondicao.Eof do
   begin
      cCampo := '';
      
      for i := 0 to cDescCampos.Count - 1 do
      begin
         if cDescCampos[i] = qCondicao.FieldByName( 'CAMPO' ).AsString then
         begin
            begin
                cCampo := cCampos[i];
                cTipo  := cTipoCampos[i];
            end;
         end;
      end;

      if cCampo = '' then
         ShowMessage( 'Aviso: Não existe mais o campo ( '+qCondicao.FieldByName( 'CAMPO' ).AsString + ' ) ' + #13+'Favor refazer o filtro !' )
      else
      begin

          lErro := False;

          if AllTrim( cAux ) <> '' then cAux := cAux + cAndOr ;

          cAndOr := qCondicao.FieldByName( 'OPERADORLOGICO' ).AsString;
          if cAndOr = 'OU' then cAndOr := ' OR '
          else cAndOr := ' AND ';

          cOp := qCondicao.FieldByName( 'OPERADOR' ).AsString;
          if AllTrim( cOp ) = 'NLKE' then cOp := ' NOT LIKE ';

          //cAux := cAux + ' ( ' + cCampo + ' ' + cOp + ' ';
          if cTipo = 'DATA' then
          begin

             try
                StrToDate( qCondicao.FieldByName( 'VALOR' ).AsString );
             except
             begin
                lErro := True;
                ShowMessage( 'Aviso: O valor do campo ( '+qCondicao.FieldByName( 'CAMPO' ).AsString + ' ) é inválido.' + #13+'Favor verificar o filtro !' )
             end;
             end;
             if not lErro then
                cAux := cAux + ' ( ' + cCampo + cOp + QuotedStr( FormatDateTime( 'MM/DD/YYYY', StrToDate( qCondicao.FieldByName( 'VALOR' ).AsString ) ) );
          end
          else cAux := cAux + ' ( ' + cCampo + ' ' + cOp + ' ' + QuotedStr( qCondicao.FieldByName( 'VALOR' ).AsString );

          cOp := qCondicao.FieldByName( 'OPERADOR2' ).AsString;
          if AllTrim( cOp ) = 'NLKE' then cOp := ' NOT LIKE ';

          // se tiver o 2º Operador
          if ( not lErro ) and ( cOp <> '' ) and ( qCondicao.FieldByName( 'VALOR2' ).AsString <> '' ) then
          begin

              if cTipo = 'DATA' then
              begin
                 lErro := False;
                 try
                    StrToDate( qCondicao.FieldByName( 'VALOR2' ).AsString );
                 except
                 begin
                    lErro := True;
                    ShowMessage( 'Aviso: O 2º valor do campo ( '+qCondicao.FieldByName( 'CAMPO' ).AsString + ' ) é inválido.' + #13+'Favor verificar o filtro !' )
                 end;
                 end;
                 if not lErro then
                    cAux := cAux + ' AND ' + cCampo + cOp + QuotedStr( FormatDateTime( 'MM/DD/YYYY', StrToDate( qCondicao.FieldByName( 'VALOR2' ).AsString ) ) );
              end
              else cAux := cAux + ' AND ' + cCampo + ' ' + cOp + ' ' + QuotedStr( qCondicao.FieldByName( 'VALOR2' ).AsString )

          end;

          if AllTrim( cAux ) <> '' then cAux := cAux + ' ) ';

      end;

      qCondicao.Next;

   end;

   qCondicao.Close;

   if AllTrim( cAux ) = '' then cAux := 'TODOS'
   else cAux := ' ( '+ cAux + ' ) ';

   // para para a variavel global
   If TSpeedButton( Sender ).Name = 'btnOK' then
   begin

       fmain.cWhereFiltro := cAux;
       fSelecionaFiltro.Close;

   end
   else
   begin

       If FormAtivo(fVizualizaFiltro) then
         fVizualizaFiltro.ShowModal
       Else Application.CreateForm(TfVizualizaFiltro,fVizualizaFiltro);

       fVizualizaFiltro.Caption := QFil.FieldByname( 'DESCRICAO' ).AsString;

       // para para a variavel global
       fVizualizaFiltro.m.Text := cAux;

       fVizualizaFiltro.ShowModal;

   end;
//   end;
end;

procedure TfSelecionaFiltro.btnFecharClick(Sender: TObject);
begin
   fmain.flag_cancela := True;
   fSelecionaFiltro.Close;
end;

procedure TfSelecionaFiltro.btnTodosClick(Sender: TObject);
begin

   // para para a variavel global
   btnOK.Tag := 1;
   fmain.flag_cancela := False;
   fmain.cWhereFiltro := 'TODOS';
   fSelecionaFiltro.Close;

end;

procedure TfSelecionaFiltro.qFilAfterInsert(DataSet: TDataSet);
begin
   qFil.Cancel;
end;

procedure TfSelecionaFiltro.dbgFilExit(Sender: TObject);
begin

   if QFil.State = dsEdit then QFil.Post;

end;

procedure TfSelecionaFiltro.btnNovoClick(Sender: TObject);
var nomeFiltro : String;
begin

  If FormAtivo(fCadastroFiltro) then
     fCadastroFiltro.ShowModal
  Else
     Application.CreateForm(TfCadastroFiltro, fCadastroFiltro);

  QUlt.Close;
  QUlt.Params[0].Value := fmain.Empresa;
  QUlt.Open;

  nomeFiltro := InputBox('CRMi', 'Nome do Filtro', 'NOVO FILTRO');

  if nomeFiltro = '' then
     nomeFiltro := 'NOVO FILTRO';

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( 'INSERT INTO GFILTROS ( CODCOLIGADA, ID, CODAPLICACAO, TABELA, DESCRICAO ) VALUES ( ' );
  DM.QAux.SQL.Add( IntToStr( fmain.Empresa ) + ' , ' );
  DM.QAux.SQL.Add( IntToStr( QUlt.FieldBYName( 'ULTIMO' ).Asinteger + 1 ) +' , ' );
  DM.QAux.SQL.Add( QuotedStr( fMain.aplicacao ) + ' , ' );
  DM.QAux.SQL.Add( QuotedStr( fmain.cTabFiltro ) + ' , ' );
  DM.QAux.SQL.Add( QuotedStr( NomeFiltro ) + ')' );
  DM.QAux.ExecSql;

  QFil.Close; QFil.Open;

  QFil.Locate( 'ID', QUlt.FieldBYName( 'ULTIMO' ).Asinteger+1 , [ loCaseInsensitive ] );

  QUlt.Close;

  fCadastroFiltro.QCondicao.Params[1].Value := fmain.Empresa ;
  fCadastroFiltro.QCondicao.Params[0].Value := QFil.FieldByname( 'ID' ).AsInteger ;
  fCadastroFiltro.QCondicao.Open;

  fCadastroFiltro.cCampos := cDescCampos ;
  fCadastroFiltro.ShowModal ;

end;

procedure TfSelecionaFiltro.btnEditarClick(Sender: TObject);
begin

  if qFil.Eof then btnNovoClick(Self)
  else
  begin
      If FormAtivo(fCadastroFiltro) then
         fCadastroFiltro.ShowModal
      Else
         Application.CreateForm( TfCadastroFiltro, fCadastroFiltro );

      fCadastroFiltro.QCondicao.Params[1].Value := fmain.Empresa ;
      fCadastroFiltro.QCondicao.Params[0].Value := QFil.FieldByname( 'ID' ).AsInteger ;
      fCadastroFiltro.QCondicao.Open;

      fCadastroFiltro.cCampos := cDescCampos ;
      fCadastroFiltro.ShowModal;
  end;

end;

procedure TfSelecionaFiltro.btnExcluirClick(Sender: TObject);
begin

   DM.QAux.Close;
   DM.QAux.SQL.Clear;
   DM.QAux.SQL.Add( 'DELETE FROM GCONDICAO ' );
   DM.QAux.SQL.Add( 'WHERE CODCOLIGADA = '+IntToStr( fmain.Empresa ) );
   DM.QAux.SQL.Add( 'AND IDFILTRO = '+QFil.FieldByName( 'ID' ).AsString );
   DM.QAux.ExecSql;

   QFil.Delete;

end;

procedure TfSelecionaFiltro.btnCopiarFiltroClick(Sender: TObject);
var cNome : String;
begin

   cNome := InputBox('Cópia de Filtro', 'Nome do Novo Filtro ', '' );
   If cNome <> '' then
   begin

      QUlt.Close;
      QUlt.Params[0].Value := fmain.Empresa;
      QUlt.Open;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( 'INSERT INTO GFILTROS ( CODCOLIGADA, ID, CODAPLICACAO, TABELA, DESCRICAO ) VALUES ( ' );
  DM.QAux.SQL.Add( IntToStr( fmain.Empresa ) + ' , ' );
  DM.QAux.SQL.Add( IntToStr( QUlt.FieldBYName( 'ULTIMO' ).Asinteger + 1 ) +' , ' );
  DM.QAux.SQL.Add( QuotedStr( fMain.aplicacao ) + ' , ' );
  DM.QAux.SQL.Add( QuotedStr( fmain.cTabFiltro ) + ' , ' );
  DM.QAux.SQL.Add( QuotedStr( cNome ) + ')' );
  DM.QAux.ExecSql;

      DM.QAux.SQL.Clear;
      DM.QAux.SQL.Add( 'SELECT * ' );
      DM.QAux.SQL.Add( 'FROM GCONDICAO' );
      DM.QAux.SQL.Add( 'WHERE IDFILTRO = '+QFil.FieldByName( 'ID' ).AsString );
      DM.QAux.SQL.Add( 'AND CODCOLIGADA = '+IntToStr( fmain.Empresa ) );

      DM.QAux.Open;

      QUltOrd.Close;
      QUltOrd.ParamByName( 'V_CODCOLIGADA' ).AsInteger := fmain.Empresa;
      QUltOrd.ParamByName( 'V_IDFILTRO' ).AsInteger :=
                             QUlt.FieldBYName( 'ULTIMO' ).Asinteger+1;

      while not DM.QAux.Eof do
      begin

         QUltOrd.Open;

         DM.QAux2.Close;
         DM.QAux2.SQL.Clear;
         DM.QAux2.SQL.Add( 'INSERT INTO GCONDICAO ( CODCOLIGADA, IDFILTRO, ID, OPERADOR, VALOR, ' );
         DM.QAux2.SQL.Add( 'OPERADORLOGICO, ORDEM, OPERADOR2, VALOR2, CAMPO, TITULO, TOTAL, AVANCAPAGINA, QUEBRA ) VALUES ( ' );
         DM.QAux2.SQL.Add( IntToStr( fmain.Empresa ) + ' , ' );
         DM.QAux2.SQL.Add( IntToStr( QUlt.FieldBYName( 'ULTIMO' ).Asinteger+1 ) + ' , ' );
         DM.QAux2.SQL.Add( IntToStr( QUltOrd.FieldBYName( 'ULTIMO' ).Asinteger+1 ) + ' , ' );
         DM.QAux2.SQL.Add( QuotedStr( DM.QAux.FieldByName( 'OPERADOR' ).AsString ) + ' , ' );
         DM.QAux2.SQL.Add( QuotedStr( DM.QAux.FieldByName( 'VALOR' ).AsString )  + ' , '  );
         DM.QAux2.SQL.Add( QuotedStr( DM.QAux.FieldByName( 'OPERADORLOGICO' ).AsString )  + ' , '  );
         DM.QAux2.SQL.Add( QuotedStr( DM.QAux.FieldByName( 'ORDEM' ).AsString )  + ' , ' );
         DM.QAux2.SQL.Add( QuotedStr( DM.QAux.FieldByName( 'OPERADOR2' ).AsString )  + ' , ' );
         DM.QAux2.SQL.Add( QuotedStr( DM.QAux.FieldByName( 'VALOR2' ).AsString )  + ' , ' );
         DM.QAux2.SQL.Add( QuotedStr( DM.QAux.FieldByName( 'CAMPO' ).AsString )  + ' , ' );
         DM.QAux2.SQL.Add( QuotedStr( DM.QAux.FieldByName( 'TITULO' ).AsString )  + ' , ' );
         DM.QAux2.SQL.Add( QuotedStr( DM.QAux.FieldByName( 'TOTAL' ).AsString )  + ' , ' );
         DM.QAux2.SQL.Add( QuotedStr( DM.QAux.FieldByName( 'AVANCAPAGINA' ).AsString )  + ' , ' );
         DM.QAux2.SQL.Add( QuotedStr( DM.QAux.FieldByName( 'QUEBRA' ).AsString )  + ' ) ' );
         DM.QAux.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + 'pcp.sql' );
         DM.QAux2.ExecSql;

         QUltOrd.Close;

         DM.QAux.Next;

      end;

      QUlt.Close;

      DM.QAux.Close;

      QFil.Close; QFil.Open;

      QUlt.Close;
      QUltOrd.Close;

   end;

end;

procedure TfSelecionaFiltro.btnRenomearClick(Sender: TObject);
begin

   QFil.Edit;
   dbgFil.SelectedField := dbgFil.Columns[0].Field;
   dbgFil.SetFocus;
   //dbgFil.Columns[0].

end;

procedure TfSelecionaFiltro.dbgFilKeyPress(Sender: TObject; var Key: Char);
begin

  If Key = #13 then
  begin
     if QFil.State in [ dsEdit, dsInsert ] then
        qFil.Post;
  end;

end;

procedure TfSelecionaFiltro.FormKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #27 then fSelecionaFiltro.Close;
end;

procedure TfSelecionaFiltro.dbgFilDblClick(Sender: TObject);
begin
   btnOK.OnClick(btnOK);
end;

procedure TfSelecionaFiltro.btnAjudaClick(Sender: TObject);
begin
  //Application.HelpJump(HelpFiltro);
end;

procedure TfSelecionaFiltro.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     btnAjudaClick( sender );
end;

procedure TfSelecionaFiltro.pmFiltroPopup(Sender: TObject);
var qSelect : TQuery;
begin

   qSelect := TQuery.Create( nil );
   qSelect.DatabaseName := DM.virux.DatabaseName;
   qSelect.SQL.Add( ' SELECT ISNULL(CODUSUARIO, '''') USUARIO FROM GFILTROS WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
   qSelect.SQL.Add( ' AND ID = ' + IntToStr(qFilID.Value) );
   qSelect.Open;

   if qSelect.FieldByName('USUARIO').AsString = '' then
   begin
      Global1.Checked := true;
      Particular1.Checked := false;
   end
   else
   begin
      Global1.Checked := false;
      Particular1.Checked := true;
   end;

   qSelect.Close;
   qSelect.Free;
end;

procedure TfSelecionaFiltro.Global1Click(Sender: TObject);
var qUpdate : TQuery;
begin

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.virux.DatabaseName;
  qUpdate.SQL.Add( ' UPDATE GFILTROS SET CODUSUARIO = NULL ' );
  qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qUpdate.SQL.Add( ' AND ID = ' + IntToStr(qFilID.Value) );
  qUpdate.ExecSQL;

  qUpdate.Close;
  qUpdate.Free;
end;

procedure TfSelecionaFiltro.Particular1Click(Sender: TObject);
var qUpdate : TQuery;
begin

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.virux.DatabaseName;
  qUpdate.SQL.Add( ' UPDATE GFILTROS SET CODUSUARIO = ' + QuotedStr(fMain.Usuario) );
  qUpdate.SQL.Add( ' WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  qUpdate.SQL.Add( ' AND ID = ' + IntToStr(qFilID.Value) );
  qUpdate.ExecSQL;

  qUpdate.Close;
  qUpdate.Free;

end;

end.

