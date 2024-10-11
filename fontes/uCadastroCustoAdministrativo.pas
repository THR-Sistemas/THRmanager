unit uCadastroCustoAdministrativo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, ImgList, ComCtrls;

type
  TfCadastroCustoAdministrativo = class(TForm)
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
    dbCodigo: TDBEdit;
    dbNome: TDBEdit;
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
    dbcComissionado: TDBCheckBox;
    Label1: TLabel;
    dbValor: TDBEdit;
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
  fCadastroCustoAdministrativo: TfCadastroCustoAdministrativo;

implementation

uses uDM, uMain, uFuncCustom, uVisaoCustoAdministrativo, udmCustoAdministrativo, udmColaborador,
  uCadastroColaborador;

{$R *.dfm}

procedure TfCadastroCustoAdministrativo.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCustoAdministrativo.qCustoAdministrativo.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmCustoAdministrativo.qCustoAdministrativo.Append;
        dmCustoAdministrativo.qCustoAdministrativoCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmCustoAdministrativo do
        begin
          qCustoAdministrativo.Cancel;
          qCustoAdministrativo.Append;
          dmCustoAdministrativo.qCustoAdministrativoCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmCustoAdministrativo.qCustoAdministrativo.Append;
        dmCustoAdministrativo.qCustoAdministrativoCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;
end;

procedure TfCadastroCustoAdministrativo.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmCustoAdministrativo.qCustoAdministrativo.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmCustoAdministrativo.qCustoAdministrativo.Post;

      campo:= inttostr( dmCustoAdministrativo.qCustoAdministrativoIDCRMCUSTOADMINISTRATIVO.Value );

      if FormAtivo( FVIsaoCustoAdministrativo ) then
         FVIsaoCustoAdministrativo.sbAtualizarClick( sender );

      dmCustoAdministrativo.qCustoAdministrativo.Locate('IDCRMCUSTOADMINISTRATIVO', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmCustoAdministrativo.qCustoAdministrativo, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroCustoAdministrativo.btCancelarClick(Sender: TObject);
begin
  if dmCustoAdministrativo.qCustoAdministrativo.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmCustoAdministrativo.qCustoAdministrativo, Self );
        dmCustoAdministrativo.qCustoAdministrativo.Cancel;
    end;
  end;
end;

procedure TfCadastroCustoAdministrativo.btSairClick(Sender: TObject);
begin
  if dmCustoAdministrativo.qCustoAdministrativo.State in [dsEdit, dsInsert] then
  begin
    if fMain.A081102.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroCustoAdministrativo.Close;
      end
      else
      begin
        dmCustoAdministrativo.qCustoAdministrativo.Cancel;
        fCadastroCustoAdministrativo.Close;
      end;
    end;
  end
  else
    fCadastroCustoAdministrativo.Close;
end;

procedure TfCadastroCustoAdministrativo.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCustoAdministrativo.qCustoAdministrativo.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCustoAdministrativo.qCustoAdministrativo.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCustoAdministrativo.qCustoAdministrativo, fCadastroCustoAdministrativo );
          dmCustoAdministrativo.qCustoAdministrativo.Cancel;
          dmCustoAdministrativo.qCustoAdministrativo.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCustoAdministrativo.qCustoAdministrativo, fCadastroCustoAdministrativo );
        dmCustoAdministrativo.qCustoAdministrativo.Cancel;
        dmCustoAdministrativo.qCustoAdministrativo.First;
      end;
    end
    else
    begin
     dmCustoAdministrativo.qCustoAdministrativo.First;
    end;
  end;
end;

procedure TfCadastroCustoAdministrativo.RxSpeedButton3Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCustoAdministrativo.qCustoAdministrativo.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCustoAdministrativo.qCustoAdministrativo.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCustoAdministrativo.qCustoAdministrativo, fCadastroCustoAdministrativo );
          dmCustoAdministrativo.qCustoAdministrativo.Cancel;
          dmCustoAdministrativo.qCustoAdministrativo.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCustoAdministrativo.qCustoAdministrativo, fCadastroCustoAdministrativo );
        dmCustoAdministrativo.qCustoAdministrativo.Cancel;
        dmCustoAdministrativo.qCustoAdministrativo.Prior;
      end;
    end
    else
    begin
     dmCustoAdministrativo.qCustoAdministrativo.Prior;
    end;
  end;
end;

procedure TfCadastroCustoAdministrativo.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCustoAdministrativo.qCustoAdministrativo.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCustoAdministrativo.qCustoAdministrativo.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCustoAdministrativo.qCustoAdministrativo, fCadastroCustoAdministrativo );
          dmCustoAdministrativo.qCustoAdministrativo.Cancel;
          dmCustoAdministrativo.qCustoAdministrativo.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCustoAdministrativo.qCustoAdministrativo, fCadastroCustoAdministrativo );
        dmCustoAdministrativo.qCustoAdministrativo.Cancel;
        dmCustoAdministrativo.qCustoAdministrativo.Next;
      end;
    end
    else
    begin
     dmCustoAdministrativo.qCustoAdministrativo.Next;
    end;
  end;
end;

procedure TfCadastroCustoAdministrativo.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCustoAdministrativo.qCustoAdministrativo.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A081102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCustoAdministrativo.qCustoAdministrativo.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCustoAdministrativo.qCustoAdministrativo, fCadastroCustoAdministrativo );
          dmCustoAdministrativo.qCustoAdministrativo.Cancel;
          dmCustoAdministrativo.qCustoAdministrativo.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCustoAdministrativo.qCustoAdministrativo, fCadastroCustoAdministrativo );
        dmCustoAdministrativo.qCustoAdministrativo.Cancel;
        dmCustoAdministrativo.qCustoAdministrativo.Last;
      end;
    end
    else
    begin
     dmCustoAdministrativo.qCustoAdministrativo.Last;
    end;
  end;
end;

procedure TfCadastroCustoAdministrativo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmCustoAdministrativo.qCustoAdministrativo.State in [dsEdit, dsInsert] then
  begin
    if fMain.A081102.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
        dmCustoAdministrativo.qCustoAdministrativo.Cancel;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroCustoAdministrativo );
    fCadastroCustoAdministrativo := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroCustoAdministrativo.VerificaCampos(Sender: TObject);
begin
  If dbNome.Text = '' then
    Erro := Erro + 'Descrição' + Chr(10);

  If dbValor.Text = '' then
    Erro := Erro + 'Valor' + Chr(10);

  If Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;


procedure TfCadastroCustoAdministrativo.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroCustoAdministrativo.FormShow(Sender: TObject);
begin           
  if fMain.A081101.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A081102.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);
end;

procedure TfCadastroCustoAdministrativo.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroCustoAdministrativo.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroCustoAdministrativo.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmCustoAdministrativo.qCustoAdministrativo, Self );
end;

procedure TfCadastroCustoAdministrativo.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbNome.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

end.







