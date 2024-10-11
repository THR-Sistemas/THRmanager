unit uCadastroFuncao;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar;

type
  TfCadastroFuncao = class(TForm)
    Panel1: TPanel;
    RxLabel1: TLabel;
    RxLabel3: TLabel;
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
    dbCodigo: TDBEdit;
    dbDescricao: TDBEdit;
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
  private
    { Private declarations }
  public
    erro : string;
    { Public declarations }
  end;

var
  fCadastroFuncao: TfCadastroFuncao;

implementation

uses uDM, uMain, uFuncCustom, uVisaoFuncao, udmFuncao, udmColaborador,
  uCadastroColaborador;

{$R *.dfm}

procedure TfCadastroFuncao.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFuncao.qFuncao.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmFuncao.qFuncao.Append;
        dmFuncao.qFuncaoCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmFuncao do
        begin
          qFuncao.Cancel;
          qFuncao.Append;
          dmFuncao.qFuncaoCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmFuncao.qFuncao.Append;
        dmFuncao.qFuncaoCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;
end;

procedure TfCadastroFuncao.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmFuncao.qFuncao.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmFuncao.qFuncao.Post;

      if fCadastroColaborador <> Nil then
      begin
        with dmColaborador do
        begin
          qFuncao.Close;
          qFuncao.Open;
        end;
      end;

      campo:= inttostr( dmFuncao.qFuncaoIDCRMFUNCAO.Value );

      if FormAtivo( FVIsaoFuncao ) then
         FVIsaoFuncao.sbAtualizarClick( sender );

      dmFuncao.qFuncao.Locate('IDCRMFUNCAO', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmFuncao.qFuncao, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroFuncao.btCancelarClick(Sender: TObject);
begin
  if dmFuncao.qFuncao.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmFuncao.qFuncao, Self );
        dmFuncao.qFuncao.Cancel;
    end;
  end;
end;

procedure TfCadastroFuncao.btSairClick(Sender: TObject);
begin
  if dmFuncao.qFuncao.State in [dsEdit, dsInsert] then
  begin
    if fMain.A070102.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroFuncao.Close;
      end
      else
      begin
        dmFuncao.qFuncao.Cancel;
        fCadastroFuncao.Close;
      end;
    end;
  end
  else
    fCadastroFuncao.Close;
end;

procedure TfCadastroFuncao.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFuncao.qFuncao.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFuncao.qFuncao.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFuncao.qFuncao, fCadastroFuncao );
          dmFuncao.qFuncao.Cancel;
          dmFuncao.qFuncao.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFuncao.qFuncao, fCadastroFuncao );
        dmFuncao.qFuncao.Cancel;
        dmFuncao.qFuncao.First;
      end;
    end
    else
    begin
     dmFuncao.qFuncao.First;
    end;
  end;
end;

procedure TfCadastroFuncao.RxSpeedButton3Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFuncao.qFuncao.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFuncao.qFuncao.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFuncao.qFuncao, fCadastroFuncao );
          dmFuncao.qFuncao.Cancel;
          dmFuncao.qFuncao.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFuncao.qFuncao, fCadastroFuncao );
        dmFuncao.qFuncao.Cancel;
        dmFuncao.qFuncao.Prior;
      end;
    end
    else
    begin
     dmFuncao.qFuncao.Prior;
    end;
  end;
end;

procedure TfCadastroFuncao.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFuncao.qFuncao.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFuncao.qFuncao.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFuncao.qFuncao, fCadastroFuncao );
          dmFuncao.qFuncao.Cancel;
          dmFuncao.qFuncao.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFuncao.qFuncao, fCadastroFuncao );
        dmFuncao.qFuncao.Cancel;
        dmFuncao.qFuncao.Next;
      end;
    end
    else
    begin
     dmFuncao.qFuncao.Next;
    end;
  end;
end;

procedure TfCadastroFuncao.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmFuncao.qFuncao.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmFuncao.qFuncao.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmFuncao.qFuncao, fCadastroFuncao );
          dmFuncao.qFuncao.Cancel;
          dmFuncao.qFuncao.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmFuncao.qFuncao, fCadastroFuncao );
        dmFuncao.qFuncao.Cancel;
        dmFuncao.qFuncao.Last;
      end;
    end
    else
    begin
     dmFuncao.qFuncao.Last;
    end;
  end;
end;

procedure TfCadastroFuncao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmFuncao.qFuncao.State in [dsEdit, dsInsert] then
  begin
    if fMain.A070102.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmFuncao.qFuncao.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroFuncao );
    fCadastroFuncao := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroFuncao.VerificaCampos(Sender: TObject);
begin
  If dbDescricao.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroFuncao.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroFuncao.FormShow(Sender: TObject);
begin           
  if fMain.A070101.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A070102.Enabled = false then
     btSalvar.Enabled := false;
end;

procedure TfCadastroFuncao.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroFuncao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     Application.HelpJump(HelpAcesso);
end;

procedure TfCadastroFuncao.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmFuncao.qFuncao, Self );
end;

end.







