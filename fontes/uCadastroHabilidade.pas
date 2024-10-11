unit uCadastroHabilidade;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DBCtrls, Mask, ComCtrls, AdvGlowButton, AdvToolBar,
  ExtCtrls, DB, DBTables;

type
  TfCadastroHabilidade = class(TForm)
    Panel1: TPanel;
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    btnPrimeiro: TAdvToolBarButton;
    btnAnterior: TAdvToolBarButton;
    btnProximo: TAdvToolBarButton;
    btnUltimo: TAdvToolBarButton;
    AdvToolBar2: TAdvToolBar;
    btNovo: TAdvGlowButton;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    RxLabel1: TLabel;
    RxLabel3: TLabel;
    dbCodigo: TDBEdit;
    dbDescricao: TDBEdit;
    TabSheet2: TTabSheet;
    gbCadastro: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    procedure btNovoClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure VerificaCampos(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbCodigoChange(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
  private
    { Private declarations }
    erro : string;
  public
    { Public declarations }
    procedure HabilitaDesabilitaCodigo;
  end;

var
  fCadastroHabilidade: TfCadastroHabilidade;

implementation

uses udmHabilidade, uVisaoHabilidade, uMain, uDM, uFuncCustom;

{$R *.dfm}

procedure TfCadastroHabilidade.btNovoClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if (dmHabilidade.qHabilidade.State in [dsEdit, dsInsert]) then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmHabilidade.qHabilidade.Append;
      end
      else
        with dmHabilidade do
        begin
          qHabilidade.Cancel;
          qHabilidade.Append;
        end;
    end
    else
      dmHabilidade.qHabilidade.Append;
  end;
end;

procedure TfCadastroHabilidade.btSalvarClick(Sender: TObject);
var
  campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmHabilidade.qHabilidade.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmHabilidade.qHabilidade.Post;

      campo:= dmHabilidade.qHabilidadeIDHABILIDADE.Value ;

      if FormAtivo( FVIsaoHabilidade ) then
         FVIsaoHabilidade.sbAtualizarClick( sender );

      dmHabilidade.qHabilidade.Locate('IDHABILIDADE', campo, [loCaseInsensitive, loPartialKey]);

    fMain.MudaFonteTiraGrifado( dmHabilidade.qHabilidade, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroHabilidade.btCancelarClick(Sender: TObject);
begin
  if dmHabilidade.qHabilidade.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmHabilidade.qHabilidade, Self );
        dmHabilidade.qHabilidade.Cancel;
    end;
  end;
end;

procedure TfCadastroHabilidade.btSairClick(Sender: TObject);
begin
  if dmHabilidade.qHabilidade.State in [dsEdit, dsInsert] then
  begin
    if fMain.A081302.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroHabilidade.Close;
      end
      else
      begin
        dmHabilidade.qHabilidade.Cancel;
        fCadastroHabilidade.Close;
      end;
    end;
  end
  else
    fCadastroHabilidade.Close;
end;

procedure TfCadastroHabilidade.btnPrimeiroClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmHabilidade.qHabilidade.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmHabilidade.qHabilidade.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmHabilidade.qHabilidade, fCadastroHabilidade );
          dmHabilidade.qHabilidade.Cancel;
          dmHabilidade.qHabilidade.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmHabilidade.qHabilidade, fCadastroHabilidade );
        dmHabilidade.qHabilidade.Cancel;
        dmHabilidade.qHabilidade.First;
      end;
    end
    else
    begin
     dmHabilidade.qHabilidade.First;
    end;
  end;
end;

procedure TfCadastroHabilidade.btnAnteriorClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmHabilidade.qHabilidade.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmHabilidade.qHabilidade.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmHabilidade.qHabilidade, fCadastroHabilidade );
          dmHabilidade.qHabilidade.Cancel;
          dmHabilidade.qHabilidade.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmHabilidade.qHabilidade, fCadastroHabilidade );
        dmHabilidade.qHabilidade.Cancel;
        dmHabilidade.qHabilidade.Prior;
      end;
    end
    else
    begin
     dmHabilidade.qHabilidade.Prior;
    end;
  end;
end;

procedure TfCadastroHabilidade.btnProximoClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmHabilidade.qHabilidade.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmHabilidade.qHabilidade.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmHabilidade.qHabilidade, fCadastroHabilidade );
          dmHabilidade.qHabilidade.Cancel;
          dmHabilidade.qHabilidade.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmHabilidade.qHabilidade, fCadastroHabilidade );
        dmHabilidade.qHabilidade.Cancel;
        dmHabilidade.qHabilidade.Next;
      end;
    end
    else
    begin
     dmHabilidade.qHabilidade.Next;
    end;
  end;
end;

procedure TfCadastroHabilidade.btnUltimoClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmHabilidade.qHabilidade.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081302.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmHabilidade.qHabilidade.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmHabilidade.qHabilidade, fCadastroHabilidade );
          dmHabilidade.qHabilidade.Cancel;
          dmHabilidade.qHabilidade.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmHabilidade.qHabilidade, fCadastroHabilidade );
        dmHabilidade.qHabilidade.Cancel;
        dmHabilidade.qHabilidade.Last;
      end;
    end
    else
    begin
     dmHabilidade.qHabilidade.Last;
    end;
  end;
end;

procedure TfCadastroHabilidade.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  erro := '';

  if dmHabilidade.qHabilidade.State in [dsEdit, dsInsert] then
  begin
    if fMain.A081302.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmHabilidade.qHabilidade.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroHabilidade );
    fCadastroHabilidade := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroHabilidade.VerificaCampos(Sender: TObject);
begin
  If dbCodigo.Text = '' then
    Erro := Erro + 'Código' + Chr(10);

  If dbDescricao.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;

procedure TfCadastroHabilidade.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroHabilidade.FormShow(Sender: TObject);
begin
  if not fMain.A081301.Enabled then
     btNovo.Enabled := false;

  if not fMain.A081302.Enabled then
     btSalvar.Enabled := false;
  HabilitaDesabilitaCodigo;
  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroHabilidade.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

  if key = #27 then
     self.Close;
end;

procedure TfCadastroHabilidade.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     Application.HelpJump(HelpAcesso)
  else if Key = VK_F2 then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F3 then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroHabilidade.dbCodigoChange(Sender: TObject);
begin
  //fMain.MudaFonteGrifa( dmHabilidade.qHabilidade, Self );
end;

procedure TfCadastroHabilidade.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
  begin
    if dbCodigo.CanFocus then
      dbCodigo.SetFocus
    else
      dbDescricao.SetFocus;
  end
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroHabilidade.HabilitaDesabilitaCodigo;
begin
  with dmHabilidade do
  begin
    if qHabilidade.State = dsInsert then
    begin
      dbCodigo.Enabled := true;
      dbCodigo.Color   := clInfoBk;
    end
    else
    begin
      dbCodigo.Enabled := false;
      dbCodigo.Color   := clBtnFace;
    end;
  end;
end;

end.
