unit uConfiguraColuna;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, DB, DBTables, RXCtrls, Buttons, ExtCtrls,
  AdvGlowButton, AdvToolBar;

type
  TfConfiguraColuna = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    sbSalvar: TAdvGlowButton;
    sbSair: TAdvGlowButton;
    Panel1: TPanel;
    RxLabel1: TRxLabel;
    RxLabel2: TRxLabel;
    lbItens: TListBox;
    lbItensPermitidos: TListBox;
    mFixos: TRichEdit;
    mColunas: TRichEdit;
    ckPadrao: TCheckBox;
    Panel2: TPanel;
    AdvToolBar2: TAdvToolBar;
    btRight: TAdvGlowButton;
    AdvToolBar3: TAdvToolBar;
    sbRightAll: TAdvGlowButton;
    AdvToolBar4: TAdvToolBar;
    sbLeftAll: TAdvGlowButton;
    AdvToolBar5: TAdvToolBar;
    btLeft: TAdvGlowButton;
    AdvToolBar6: TAdvToolBar;
    sbUp: TAdvGlowButton;
    AdvToolBar7: TAdvToolBar;
    sbDown: TAdvGlowButton;
    ckRetPadrao: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btLeftClick(Sender: TObject);
    procedure Habilita;
    procedure btRightClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure sbUpClick(Sender: TObject);
    procedure sbDownClick(Sender: TObject);
    procedure sbLeftAllClick(Sender: TObject);
    procedure sbRightAllClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btSairClick(Sender: TObject);
    procedure lbItensDblClick(Sender: TObject);
    procedure lbItensPermitidosDblClick(Sender: TObject);
    procedure sbSalvarClick(Sender: TObject);
    procedure sbSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fConfiguraColuna: TfConfiguraColuna;

implementation

uses uDM, uMain, uFuncCustom;

{$R *.dfm}

procedure TfConfiguraColuna.FormShow(Sender: TObject);
var i : Integer; qQuery : TQuery;
begin

  lbItensPermitidos.Items.Clear;
  lbItens.Items.Clear;
  mFixos.Lines.Clear;

  try
  If fMain.GridAtual <> nil then
  begin
   qQuery := TQuery( TDataSource( fMain.GridAtual.DataSource ).DataSet );

   for i := 0 to fMain.GridAtual.Columns.Count - 1 do
    begin
      if qQuery.FieldByName( fMain.GridAtual.Columns[i].FieldName ).Tag = 1 then
      begin
        if fMain.GridAtual.Columns[i].Visible then
           lbItensPermitidos.Items.Add( EspacosDir( fMain.GridAtual.Columns[i].Title.Caption, 50 )+ EspacosDir( fMain.GridAtual.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtual.Columns[i].Width )  )
        else lbItens.Items.Add( EspacosDir( fMain.GridAtual.Columns[i].Title.Caption, 50 )+ EspacosDir( fMain.GridAtual.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtual.Columns[i].Width ) );
        end
       else if qQuery.FieldByName( fMain.GridAtual.Columns[i].FieldName ).Tag = 2 then
           mFixos.Lines.Add( EspacosDir( fMain.GridAtual.Columns[i].Title.Caption, 50 ) + EspacosDir( fMain.GridAtual.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtual.Columns[i].Width ) );
    end
   end
   Else
  begin
    qQuery := TQuery( TDataSource( fMain.GridAtualNormal.DataSource ).DataSet );

    for i := 0 to fMain.GridAtualNormal.Columns.Count - 1 do
    begin

       if qQuery.FieldByName( fMain.GridAtualNormal.Columns[i].FieldName ).Tag = 1 then
       begin
           if fMain.GridAtualNormal.Columns[i].Visible then
              lbItensPermitidos.Items.Add( EspacosDir( fMain.GridAtualNormal.Columns[i].Title.Caption, 50 ) + EspacosDir( fMain.GridAtualNormal.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtualNormal.Columns[i].Width )  )
           else lbItens.Items.Add( EspacosDir( fMain.GridAtualNormal.Columns[i].Title.Caption, 50 ) + EspacosDir( fMain.GridAtualNormal.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtualNormal.Columns[i].Width ) );
       end
       else if qQuery.FieldByName( fMain.GridAtualNormal.Columns[i].FieldName ).Tag = 2 then
           mFixos.Lines.Add( EspacosDir( fMain.GridAtualNormal.Columns[i].Title.Caption, 50 ) + EspacosDir( fMain.GridAtualNormal.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtualNormal.Columns[i].Width ) );

    end;
  end;
  except
  try
  If fMain.GridAtualj <> nil then
  begin
   qQuery := TQuery( TDataSource( fMain.GridAtualj.DataSource ).DataSet );

   for i := 0 to fMain.GridAtualj.Columns.Count - 1 do
    begin
      if qQuery.FieldByName( fMain.GridAtualj.Columns[i].FieldName ).Tag = 1 then
      begin
        if fMain.GridAtualj.Columns[i].Visible then
           lbItensPermitidos.Items.Add( EspacosDir( fMain.GridAtualj.Columns[i].Title.Caption, 50 )+ EspacosDir( fMain.GridAtualj.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtualj.Columns[i].Width )  )
        else lbItens.Items.Add( EspacosDir( fMain.GridAtualj.Columns[i].Title.Caption, 50 )+ EspacosDir( fMain.GridAtualj.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtualj.Columns[i].Width ) );
        end
       else if qQuery.FieldByName( fMain.GridAtualj.Columns[i].FieldName ).Tag = 2 then
           mFixos.Lines.Add( EspacosDir( fMain.GridAtualj.Columns[i].Title.Caption, 50 ) + EspacosDir( fMain.GridAtualj.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtualj.Columns[i].Width ) );
    end
   end
   Else
  begin
    qQuery := TQuery( TDataSource( fMain.GridAtualNormal.DataSource ).DataSet );

    for i := 0 to fMain.GridAtualNormal.Columns.Count - 1 do
    begin

       if qQuery.FieldByName( fMain.GridAtualNormal.Columns[i].FieldName ).Tag = 1 then
       begin
           if fMain.GridAtualNormal.Columns[i].Visible then
              lbItensPermitidos.Items.Add( EspacosDir( fMain.GridAtualNormal.Columns[i].Title.Caption, 50 ) + EspacosDir( fMain.GridAtualNormal.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtualNormal.Columns[i].Width )  )
           else lbItens.Items.Add( EspacosDir( fMain.GridAtualNormal.Columns[i].Title.Caption, 50 ) + EspacosDir( fMain.GridAtualNormal.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtualNormal.Columns[i].Width ) );
       end
       else if qQuery.FieldByName( fMain.GridAtualNormal.Columns[i].FieldName ).Tag = 2 then
           mFixos.Lines.Add( EspacosDir( fMain.GridAtualNormal.Columns[i].Title.Caption, 50 ) + EspacosDir( fMain.GridAtualNormal.Columns[i].FieldName, 50 ) + IntToStr( fMain.GridAtualNormal.Columns[i].Width ) );

    end;
  end;
  except
  end;
  end;


//  end;

end;

procedure TfConfiguraColuna.btLeftClick(Sender: TObject);
var StrList : TStringList;
    I : integer;
begin
  StrList := TStringList.Create;

  for i := 0 to lbItens.Items.Count - 1 do
  begin
    if lbItens.Selected[i] then
    begin
       lbItensPermitidos.Items.Add( lbItens.Items[i] );
       {if cAcessos <> '' then
          cAcessos := cAcessos + '.' + Copy( lbItens.Items[i], 1, Pos('.', lbItens.Items[i] ) - 1 )
       else cAcessos := Copy( lbItens.Items[i], 1, Pos('.', lbItens.Items[i] ) - 1 )}
    end
    else StrList.Add( lbItens.Items[i] );
  end;

  lbItens.Items.Clear;
  lbItens.Items := StrList;

  Habilita;
end;

procedure TfConfiguraColuna.Habilita;
begin
  If lbItens.Items.Count > 0 then
  begin
    btLeft.Enabled    := true;
//    btLeftAll.Enabled := true;
  end
  Else
  begin
    btLeft.Enabled    := false;
//    btLeftAll.Enabled := false;
  end;

  If lbItensPermitidos.Items.Count > 0 then
  begin
    btRight.Enabled    := true;
//   btRightAll.Enabled := true;
//    btUP.Enabled       := true;
//    btDown.Enabled     := true;
  end
  Else
  begin
    btRight.Enabled    := false;
//    btRightAll.Enabled := false;
//    btUP.Enabled       := false;
//    btDown.Enabled     := false;
  end;
end;

procedure TfConfiguraColuna.btRightClick(Sender: TObject);
var i : Integer;
    StrList : TStringList;
//    cAux, cAux2 : String;
begin
  StrList := TStringList.Create;
  for i := 0 to lbItensPermitidos.Items.Count - 1 do
  begin
    if lbItensPermitidos.Selected[i] then
    begin
       lbItens.Items.Add( lbItensPermitidos.Items[i] );
       {cAux := Copy( lbItensPermitidos.Items[i], 1, Pos( '.', lbItensPermitidos.Items[i] ) - 1 );
       cAux2 := cAcessos;
       if Pos( cAux, cAcessos ) > 1 then
       begin
          cAux2 := Copy( cAcessos, Pos( cAux, cAcessos ), 3000 );
          cAcessos := Copy( cAcessos, 1, Pos( cAux, cAcessos )-2 );
          if Pos( '.', cAux2 ) > 0 then
             cAcessos := cAcessos + '.' + Copy( cAux2, Pos( '.', cAux2 )+1, 3000 );
       end
       else
       begin
          if Pos( '.', cAcessos ) > 0 then
             cAcessos := Copy( cAcessos, Pos( '.', cAcessos )+1, 3000 )
          else cAcessos := '';
       end;}
    end
    else StrList.Add( lbItensPermitidos.Items[i] );
  end;

  lbItensPermitidos.Items.Clear;
  lbItensPermitidos.Items := StrList;
  Habilita;
end;

procedure TfConfiguraColuna.btSalvarClick(Sender: TObject);
var x, nSeq : Integer;
   qSql : TQuery;
   cStr : String;
   cFieldOrd : String;
   ColFixa : integer;
begin
  try
  ColFixa                     := fMain.GridAtual.FrozenCols;
  fMain.GridAtual.FrozenCols := 0;

  if lbItensPermitidos.Count = 0 then
     ShowMessage( 'Aviso: Não é permitido Grid sem colunas !' )
  else
  begin

      if ckRetPadrao.Checked then
      begin

          qSql := TQuery.Create( nil );
          qSql.DataBasename := DM.virux.DatabaseName;

          qSQL.SQL.Clear;
          qSQL.SQL.Add( 'DELETE FROM CRMCONFIGCOL' );
          qSQL.SQL.Add( 'WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );

          If fMain.GridAtual <> nil then
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtual.Tag ) );
            qSQL.ExecSql;

            for x := 0 to fMain.GridAtual.Columns.Count - 1 do
                fMain.GridAtual.Columns[x].Visible := True;

            CarregaGrid( fMain.GridAtual );
          end
          Else
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualNormal.Tag ) );
            qSQL.ExecSql;

            for x := 0 to fMain.GridAtualNormal.Columns.Count - 1 do
                fMain.GridAtualNormal.Columns[x].Visible := True;

            CarregaGridNormal( fMain.GridAtualNormal );
          end;
      end
      else if ckPadrao.Checked then
      begin

          qSql := TQuery.Create( nil );
          qSql.DataBasename := DM.virux.DatabaseName;

          qSQL.SQL.Clear;
          qSQL.SQL.Add( ' DELETE FROM CRMCONFIGCOL' );
          qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
          qSQL.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          If fMain.GridAtual <> nil then
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtual.Tag ) );
            qSQL.ExecSql;

            nSeq := 0;

            // carrega os campos fixos
            For x := 0 to mFixos.Lines.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtual.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( mFixos.Lines[x], 101, 5 ) ) + ' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 //qSql.SQL.SaveToFile( 'c:\teste.sql' );
                 qSQL.ExecSQL;

            end;

            // carrega os campos selecionados
            For x := 0 to lbItensPermitidos.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtual.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( lbItensPermitidos.Items[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;
            CarregaGrid( fMain.GridAtual );
          end
          Else
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualNormal.Tag ) );
            qSQL.ExecSql;

            nSeq := 0;

            // carrega os campos fixos
            For x := 0 to mFixos.Lines.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualNormal.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( mFixos.Lines[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;

            // carrega os campos selecionados
            For x := 0 to lbItensPermitidos.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualNormal.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( lbItensPermitidos.Items[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;
            CarregaGridNormal( fMain.GridAtualNormal );
          end;
      end
      else
      begin

         If fMain.GridAtual <> nil then
         begin
           fMain.GridAtual.Columns.Clear;
           // inclui as colunas fixas
           For x := 0 to mFixos.Lines.Count - 1 do
           begin

               fMain.GridAtual.Columns.Add;
               cStr := Copy( mFixos.Lines[x], 51, 50 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( mFixos.Lines[x], 101, 5 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas visiveis
           For x := 0 to lbItensPermitidos.Count - 1 do
           begin

               fMain.GridAtual.Columns.Add;
               cStr := Copy( lbItensPermitidos.Items[x], 51, 50 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItensPermitidos.Items[x], 101, 5 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas nao visiveis
           For x := 0 to lbItens.Count - 1 do
           begin

               fMain.GridAtual.Columns.Add;
               cStr := Copy( lbItens.Items[x], 51, 50 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItens.Items[x], 101, 5 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Visible := False;


           end;
         end
         Else
         begin
           fMain.GridAtualNormal.Columns.Clear;
           // inclui as colunas fixas
           For x := 0 to mFixos.Lines.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( mFixos.Lines[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( mFixos.Lines[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas visiveis
           For x := 0 to lbItensPermitidos.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( lbItensPermitidos.Items[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItensPermitidos.Items[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas nao visiveis
           For x := 0 to lbItens.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( lbItens.Items[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItens.Items[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Visible := False;


           end;
         end;

      end;

      fMain.GridAtual.FrozenCols := ColFixa;
      fConfiguraColuna.Close;
  end;
  except
  try
  if lbItensPermitidos.Count = 0 then
     ShowMessage( 'Aviso: Não é permitido Grid sem colunas !' )
  else
  begin

      if ckRetPadrao.Checked then
      begin

          qSql := TQuery.Create( nil );
          qSql.DataBasename := DM.virux.DatabaseName;

          qSQL.SQL.Clear;
          qSQL.SQL.Add( 'DELETE FROM CRMCONFIGCOL' );
          qSQL.SQL.Add( 'WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );

          If fMain.GridAtualj <> nil then
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualj.Tag ) );
            qSQL.ExecSql;

            for x := 0 to fMain.GridAtualj.Columns.Count - 1 do
                fMain.GridAtualj.Columns[x].Visible := True;

            CarregaGridj( fMain.GridAtualj );
          end
          Else
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualNormal.Tag ) );
            qSQL.ExecSql;

            for x := 0 to fMain.GridAtualNormal.Columns.Count - 1 do
                fMain.GridAtualNormal.Columns[x].Visible := True;

            CarregaGridNormal( fMain.GridAtualNormal );
          end;
      end
      else if ckPadrao.Checked then
      begin

          qSql := TQuery.Create( nil );
          qSql.DataBasename := DM.virux.DatabaseName;

          qSQL.SQL.Clear;
          qSQL.SQL.Add( ' DELETE FROM CRMCONFIGCOL' );
          qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
          qSQL.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          If fMain.GridAtualj <> nil then
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualj.Tag ) );
            qSQL.ExecSql;

            nSeq := 0;

            // carrega os campos fixos
            For x := 0 to mFixos.Lines.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualj.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( mFixos.Lines[x], 101, 5 ) ) + ' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 //qSql.SQL.SaveToFile( 'c:\teste.sql' );
                 qSQL.ExecSQL;

            end;

            // carrega os campos selecionados
            For x := 0 to lbItensPermitidos.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualj.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( lbItensPermitidos.Items[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;
            CarregaGridj( fMain.GridAtualj );
          end
          Else
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualNormal.Tag ) );
            qSQL.ExecSql;

            nSeq := 0;

            // carrega os campos fixos
            For x := 0 to mFixos.Lines.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualNormal.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( mFixos.Lines[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;

            // carrega os campos selecionados
            For x := 0 to lbItensPermitidos.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualNormal.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( lbItensPermitidos.Items[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;
            CarregaGridNormal( fMain.GridAtualNormal );
          end;
      end
      else
      begin

         If fMain.GridAtualj <> nil then
         begin
           fMain.GridAtualj.Columns.Clear;
           // inclui as colunas fixas
           For x := 0 to mFixos.Lines.Count - 1 do
           begin

               fMain.GridAtualj.Columns.Add;
               cStr := Copy( mFixos.Lines[x], 51, 50 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( mFixos.Lines[x], 101, 5 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas visiveis
           For x := 0 to lbItensPermitidos.Count - 1 do
           begin

               fMain.GridAtualj.Columns.Add;
               cStr := Copy( lbItensPermitidos.Items[x], 51, 50 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItensPermitidos.Items[x], 101, 5 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas nao visiveis
           For x := 0 to lbItens.Count - 1 do
           begin

               fMain.GridAtualj.Columns.Add;
               cStr := Copy( lbItens.Items[x], 51, 50 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItens.Items[x], 101, 5 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Visible := False;


           end;
         end
         Else
         begin
           fMain.GridAtualNormal.Columns.Clear;
           // inclui as colunas fixas
           For x := 0 to mFixos.Lines.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( mFixos.Lines[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( mFixos.Lines[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas visiveis
           For x := 0 to lbItensPermitidos.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( lbItensPermitidos.Items[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItensPermitidos.Items[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas nao visiveis
           For x := 0 to lbItens.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( lbItens.Items[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItens.Items[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Visible := False;


           end;
         end;

      end;

  end;
  except
  end;
  end;
end;

procedure TfConfiguraColuna.sbUpClick(Sender: TObject);
begin
  If lbItensPermitidos.ItemIndex-1 >= 0 then
     lbItensPermitidos.Items.Exchange(lbItensPermitidos.ItemIndex,lbItensPermitidos.ItemIndex-1);
end;

procedure TfConfiguraColuna.sbDownClick(Sender: TObject);
begin
  If lbItensPermitidos.ItemIndex+1 <= lbItensPermitidos.Items.Count-1 then
     lbItensPermitidos.Items.Exchange(lbItensPermitidos.ItemIndex,lbItensPermitidos.ItemIndex+1);

end;

procedure TfConfiguraColuna.sbLeftAllClick(Sender: TObject);
var i : integer;
begin
  for i := 0 to lbItens.Items.Count - 1 do
    lbItensPermitidos.Items.Add( lbItens.Items[i] );

  lbItens.Items.Clear;
  Habilita;

end;

procedure TfConfiguraColuna.sbRightAllClick(Sender: TObject);
var i : Integer;
begin
  for i := 0 to lbItensPermitidos.Items.Count - 1 do
    lbItens.Items.Add( lbItensPermitidos.Items[i] );

  lbItensPermitidos.Items.Clear;
  Habilita;

end;

procedure TfConfiguraColuna.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TfConfiguraColuna.btSairClick(Sender: TObject);
begin
  fConfiguraColuna.Close;
end;

procedure TfConfiguraColuna.lbItensDblClick(Sender: TObject);
begin
  btLeftClick ( sender );
end;

procedure TfConfiguraColuna.lbItensPermitidosDblClick(Sender: TObject);
begin
  btRightClick( sender );
end;

procedure TfConfiguraColuna.sbSalvarClick(Sender: TObject);
var x, nSeq : Integer;
   qSql : TQuery;
   cStr : String;
   cFieldOrd : String;
   ColFixa : integer;
begin
  try
  ColFixa                     := fMain.GridAtual.FrozenCols;
  fMain.GridAtual.FrozenCols := 0;

  if lbItensPermitidos.Count = 0 then
     ShowMessage( 'Aviso: Não é permitido Grid sem colunas !' )
  else
  begin

      if ckRetPadrao.Checked then
      begin

          qSql := TQuery.Create( nil );
          qSql.DataBasename := DM.virux.DatabaseName;

          qSQL.SQL.Clear;
          qSQL.SQL.Add( 'DELETE FROM CRMCONFIGCOL' );
          qSQL.SQL.Add( 'WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );

          If fMain.GridAtual <> nil then
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtual.Tag ) );
            qSQL.ExecSql;

            for x := 0 to fMain.GridAtual.Columns.Count - 1 do
                fMain.GridAtual.Columns[x].Visible := True;

            CarregaGrid( fMain.GridAtual );
          end
          Else
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualNormal.Tag ) );
            qSQL.ExecSql;

            for x := 0 to fMain.GridAtualNormal.Columns.Count - 1 do
                fMain.GridAtualNormal.Columns[x].Visible := True;

            CarregaGridNormal( fMain.GridAtualNormal );
          end;
      end
      else if ckPadrao.Checked then
      begin

          qSql := TQuery.Create( nil );
          qSql.DataBasename := DM.virux.DatabaseName;

          qSQL.SQL.Clear;
          qSQL.SQL.Add( ' DELETE FROM CRMCONFIGCOL' );
          qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
          qSQL.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          If fMain.GridAtual <> nil then
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtual.Tag ) );
            qSQL.ExecSql;

            nSeq := 0;

            // carrega os campos fixos
            For x := 0 to mFixos.Lines.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtual.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( mFixos.Lines[x], 101, 5 ) ) + ' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 //qSql.SQL.SaveToFile( 'c:\teste.sql' );
                 qSQL.ExecSQL;

            end;

            // carrega os campos selecionados
            For x := 0 to lbItensPermitidos.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtual.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( lbItensPermitidos.Items[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;
            CarregaGrid( fMain.GridAtual );
          end
          Else
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualNormal.Tag ) );
            qSQL.ExecSql;

            nSeq := 0;

            // carrega os campos fixos
            For x := 0 to mFixos.Lines.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualNormal.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( mFixos.Lines[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;

            // carrega os campos selecionados
            For x := 0 to lbItensPermitidos.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualNormal.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( lbItensPermitidos.Items[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;
            CarregaGridNormal( fMain.GridAtualNormal );
          end;
      end
      else
      begin

         If fMain.GridAtual <> nil then
         begin
           fMain.GridAtual.Columns.Clear;
           // inclui as colunas fixas
           For x := 0 to mFixos.Lines.Count - 1 do
           begin

               fMain.GridAtual.Columns.Add;
               cStr := Copy( mFixos.Lines[x], 51, 50 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( mFixos.Lines[x], 101, 5 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas visiveis
           For x := 0 to lbItensPermitidos.Count - 1 do
           begin

               fMain.GridAtual.Columns.Add;
               cStr := Copy( lbItensPermitidos.Items[x], 51, 50 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItensPermitidos.Items[x], 101, 5 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas nao visiveis
           For x := 0 to lbItens.Count - 1 do
           begin

               fMain.GridAtual.Columns.Add;
               cStr := Copy( lbItens.Items[x], 51, 50 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItens.Items[x], 101, 5 );
               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               fMain.GridAtual.Columns.Items[ fMain.GridAtual.Columns.Count - 1 ].Visible := False;


           end;
         end
         Else
         begin
           fMain.GridAtualNormal.Columns.Clear;
           // inclui as colunas fixas
           For x := 0 to mFixos.Lines.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( mFixos.Lines[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( mFixos.Lines[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas visiveis
           For x := 0 to lbItensPermitidos.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( lbItensPermitidos.Items[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItensPermitidos.Items[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas nao visiveis
           For x := 0 to lbItens.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( lbItens.Items[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItens.Items[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Visible := False;


           end;
         end;

      end;

      fMain.GridAtual.FrozenCols := ColFixa;
      fConfiguraColuna.Close;
  end;
  except
  try
  if lbItensPermitidos.Count = 0 then
     ShowMessage( 'Aviso: Não é permitido Grid sem colunas !' )
  else
  begin

      if ckRetPadrao.Checked then
      begin

          qSql := TQuery.Create( nil );
          qSql.DataBasename := DM.virux.DatabaseName;

          qSQL.SQL.Clear;
          qSQL.SQL.Add( 'DELETE FROM CRMCONFIGCOL' );
          qSQL.SQL.Add( 'WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );

          If fMain.GridAtualj <> nil then
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualj.Tag ) );
            qSQL.ExecSql;

            for x := 0 to fMain.GridAtualj.Columns.Count - 1 do
                fMain.GridAtualj.Columns[x].Visible := True;

            CarregaGridj( fMain.GridAtualj );
          end
          Else
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualNormal.Tag ) );
            qSQL.ExecSql;

            for x := 0 to fMain.GridAtualNormal.Columns.Count - 1 do
                fMain.GridAtualNormal.Columns[x].Visible := True;

            CarregaGridNormal( fMain.GridAtualNormal );
          end;
      end
      else if ckPadrao.Checked then
      begin

          qSql := TQuery.Create( nil );
          qSql.DataBasename := DM.virux.DatabaseName;

          qSQL.SQL.Clear;
          qSQL.SQL.Add( ' DELETE FROM CRMCONFIGCOL' );
          qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
          qSQL.SQL.Add( ' AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
          If fMain.GridAtualj <> nil then
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualj.Tag ) );
            qSQL.ExecSql;

            nSeq := 0;

            // carrega os campos fixos
            For x := 0 to mFixos.Lines.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualj.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( mFixos.Lines[x], 101, 5 ) ) + ' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 //qSql.SQL.SaveToFile( 'c:\teste.sql' );
                 qSQL.ExecSQL;

            end;

            // carrega os campos selecionados
            For x := 0 to lbItensPermitidos.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualj.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( lbItensPermitidos.Items[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;
            CarregaGridj( fMain.GridAtualj );
          end
          Else
          begin
            qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( fMain.GridAtualNormal.Tag ) );
            qSQL.ExecSql;

            nSeq := 0;

            // carrega os campos fixos
            For x := 0 to mFixos.Lines.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualNormal.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( mFixos.Lines[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;

            // carrega os campos selecionados
            For x := 0 to lbItensPermitidos.Count - 1 do
            begin

                 nSeq := nSeq + 1;

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa )+', '+quotedstr( fMain.Usuario )+', '+IntToStr( fMain.GridAtualNormal.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) )+', ' );
                 qSQL.SQL.Add( AllTrim( Copy( lbItensPermitidos.Items[x], 101, 5 ) ) +' , ' );
                 qSQL.SQL.Add( IntToStr( nSeq )+ ' ) ' );
                 qSQL.ExecSQL;

            end;
            CarregaGridNormal( fMain.GridAtualNormal );
          end;
      end
      else
      begin

         If fMain.GridAtualj <> nil then
         begin
           fMain.GridAtualj.Columns.Clear;
           // inclui as colunas fixas
           For x := 0 to mFixos.Lines.Count - 1 do
           begin

               fMain.GridAtualj.Columns.Add;
               cStr := Copy( mFixos.Lines[x], 51, 50 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( mFixos.Lines[x], 101, 5 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas visiveis
           For x := 0 to lbItensPermitidos.Count - 1 do
           begin

               fMain.GridAtualj.Columns.Add;
               cStr := Copy( lbItensPermitidos.Items[x], 51, 50 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItensPermitidos.Items[x], 101, 5 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas nao visiveis
           For x := 0 to lbItens.Count - 1 do
           begin

               fMain.GridAtualj.Columns.Add;
               cStr := Copy( lbItens.Items[x], 51, 50 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItens.Items[x], 101, 5 );
               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               fMain.GridAtualj.Columns.Items[ fMain.GridAtualj.Columns.Count - 1 ].Visible := False;


           end;
         end
         Else
         begin
           fMain.GridAtualNormal.Columns.Clear;
           // inclui as colunas fixas
           For x := 0 to mFixos.Lines.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( mFixos.Lines[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( mFixos.Lines[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( mFixos.Lines[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas visiveis
           For x := 0 to lbItensPermitidos.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( lbItensPermitidos.Items[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItensPermitidos.Items[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               // Coluna o titulo em vermelho da coluna que estava ordenada
               if AllTrim( Copy( lbItensPermitidos.Items[x], 51, 50 ) ) = cFieldOrd then
                  fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Title.Font.Color := clRed;

           end;

           // inclui as colunas nao visiveis
           For x := 0 to lbItens.Count - 1 do
           begin

               fMain.GridAtualNormal.Columns.Add;
               cStr := Copy( lbItens.Items[x], 51, 50 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].FieldName :=
                      AllTrim( cStr );
               cStr := Copy( lbItens.Items[x], 101, 5 );
               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Width :=
                      StrToInt( AllTrim( cStr ) );

               fMain.GridAtualNormal.Columns.Items[ fMain.GridAtualNormal.Columns.Count - 1 ].Visible := False;


           end;
         end;

      end;

  end;
  except
  end;
  end;
end;

procedure TfConfiguraColuna.sbSairClick(Sender: TObject);
begin
  fConfiguraColuna.Close;
end;

end.
