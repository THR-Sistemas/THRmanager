unit uCadastroFeriado;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ImgList, ComCtrls, JvExMask, JvToolEdit,
  JvDBControls;

type
  TfCadastroFeriado = class(TForm)
    Panel1: TPanel;
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    RxSpeedButton2: TAdvToolBarButton;
    RxSpeedButton3: TAdvToolBarButton;
    RxSpeedButton4: TAdvToolBarButton;
    RxSpeedButton5: TAdvToolBarButton;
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
    dbDescricao: TDBEdit;
    TabSheet2: TTabSheet;
    gbCadastro: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    ImageList1: TImageList;
    dtData: TJvDBDateEdit;
    DBCheckBox1: TDBCheckBox;
    procedure btNovoClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure RxSpeedButton2Click(Sender: TObject);
    procedure RxSpeedButton3Click(Sender: TObject);
    procedure RxSpeedButton4Click(Sender: TObject);
    procedure RxSpeedButton5Click(Sender: TObject);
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
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroFeriado: TfCadastroFeriado;

implementation

uses uDM, uMain, uFuncCustom, uVisaoFeriado, udmFeriado;

{$R *.dfm}

procedure TfCadastroFeriado.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFeriado.qFeriado.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmFeriado.qFeriado.Append;
      end
      else
        with dmFeriado do
        begin
          qFeriado.Cancel;
          qFeriado.Append;
        end;
    end
    else
    begin
        dmFeriado.qFeriado.Append;
    end;
  end;
end;

procedure TfCadastroFeriado.btSalvarClick(Sender: TObject);
var campo: TDatetime;
    Erro : String;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmFeriado.qFeriado.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmFeriado.qFeriado.Post;

//      campo := dmFeriado.qFeriadoDATA.Value;

//      if FormAtivo( FVIsaoFeriado ) then
//         FVIsaoFeriado.sbAtualizarClick( sender );

//      dmFeriado.qFeriado.Locate('DATA', StrToDate(campo), [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmFeriado.qFeriado, Self );
    except on E: Exception do
      begin
        Erro := e.Message;

        if (Pos('VIOLATION', UpperCase(Erro)) <> 0) and (Pos('PRIMARY KEY', UpperCase(Erro)) <> 0) then
          Application.MessageBox('Feriado já cadastrado!', 'CRMi', MB_ICONWARNING)
        else
          ShowMessage('Erro: ' + e.Message)
      end;
    end;
  end;
end;

procedure TfCadastroFeriado.btCancelarClick(Sender: TObject);
begin
  if dmFeriado.qFeriado.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmFeriado.qFeriado, Self );
        dmFeriado.qFeriado.Cancel;
    end;
  end;
end;

procedure TfCadastroFeriado.btSairClick(Sender: TObject);
begin
  if dmFeriado.qFeriado.State in [dsEdit, dsInsert] then
  begin
    if fMain.A070402.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroFeriado.Close;
      end
      else
      begin
        dmFeriado.qFeriado.Cancel;
        fCadastroFeriado.Close;
      end;
    end;
  end
  else
    fCadastroFeriado.Close;
end;

procedure TfCadastroFeriado.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFeriado.qFeriado.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFeriado.qFeriado.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFeriado.qFeriado, fCadastroFeriado );
          dmFeriado.qFeriado.Cancel;
          dmFeriado.qFeriado.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFeriado.qFeriado, fCadastroFeriado );
        dmFeriado.qFeriado.Cancel;
        dmFeriado.qFeriado.First;
      end;
    end
    else
    begin
     dmFeriado.qFeriado.First;
    end;
  end;
end;

procedure TfCadastroFeriado.RxSpeedButton3Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFeriado.qFeriado.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFeriado.qFeriado.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFeriado.qFeriado, fCadastroFeriado );
          dmFeriado.qFeriado.Cancel;
          dmFeriado.qFeriado.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFeriado.qFeriado, fCadastroFeriado );
        dmFeriado.qFeriado.Cancel;
        dmFeriado.qFeriado.Prior;
      end;
    end
    else
    begin
     dmFeriado.qFeriado.Prior;
    end;
  end;
end;

procedure TfCadastroFeriado.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFeriado.qFeriado.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFeriado.qFeriado.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFeriado.qFeriado, fCadastroFeriado );
          dmFeriado.qFeriado.Cancel;
          dmFeriado.qFeriado.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFeriado.qFeriado, fCadastroFeriado );
        dmFeriado.qFeriado.Cancel;
        dmFeriado.qFeriado.Next;
      end;
    end
    else
    begin
     dmFeriado.qFeriado.Next;
    end;
  end;
end;

procedure TfCadastroFeriado.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFeriado.qFeriado.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070402.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFeriado.qFeriado.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFeriado.qFeriado, fCadastroFeriado );
          dmFeriado.qFeriado.Cancel;
          dmFeriado.qFeriado.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFeriado.qFeriado, fCadastroFeriado );
        dmFeriado.qFeriado.Cancel;
        dmFeriado.qFeriado.Last;
      end;
    end
    else
    begin
     dmFeriado.qFeriado.Last;
    end;
  end;
end;

procedure TfCadastroFeriado.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmFeriado.qFeriado.State in [dsEdit, dsInsert] then
  begin
    if fMain.A070402.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmFeriado.qFeriado.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroFeriado );
    fCadastroFeriado := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroFeriado.VerificaCampos(Sender: TObject);
begin
  Erro := '';
  
  If dtData.Date = 0 then
    Erro := Erro + 'Data' + Chr(10);

  If dbDescricao.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroFeriado.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroFeriado.FormShow(Sender: TObject);
begin           
  if fMain.A070401.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A070402.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroFeriado.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroFeriado.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroFeriado.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmFeriado.qFeriado, Self );
end;

procedure TfCadastroFeriado.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dtData.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

end.







