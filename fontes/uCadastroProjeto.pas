unit uCadastroProjeto;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBTables, StdCtrls, Mask, DBCtrls, RXCtrls, Buttons,
  ExtCtrls, DBCtrlsEh, ToolEdit, DBGridEh, JvExControls, JvComponent, JvDBLookup, JvSpeedButton,
  AdvGlowButton, AdvToolBar, JvExMask, JvToolEdit, JvDBControls, ComCtrls,
  ImgList, JvExStdCtrls, JvCombobox, JvDBCombobox;

type
  TfCadastroProjeto = class(TForm)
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
    TabSheet2: TTabSheet;
    gbCadastro: TGroupBox;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    GroupBox1: TGroupBox;
    RxLabel1: TLabel;
    RxLabel3: TLabel;
    Label1: TLabel;
    dbCodigo: TDBEdit;
    dbNome: TDBEdit;
    dbValorHora: TDBEdit;
    GroupBox2: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    dbPedagioDefault: TDBEdit;
    dbKMDefault: TDBEdit;
    ImageList1: TImageList;
    Label2: TLabel;
    dbValorKM: TDBEdit;
    Label7: TLabel;
    dbQtdHoras: TDBEdit;
    GroupBox3: TGroupBox;
    Label9: TLabel;
    dbCodColaborador: TDBEdit;
    lcbColaborador: TJvDBLookupCombo;
    dbcFinalizado: TDBCheckBox;
    Label3: TLabel;
    edValorProjeto: TEdit;
    Label6: TLabel;
    dbCodProduto: TDBEdit;
    lcbDescProduto: TJvDBLookupCombo;
    dbcFlagNF: TDBCheckBox;
    GroupBox4: TGroupBox;
    Label8: TLabel;
    dbCodColaborador2: TDBEdit;
    lcbCodColaborador2: TJvDBLookupCombo;
    Label10: TLabel;
    dbValorHoraRepasse: TDBEdit;
    GroupBox5: TGroupBox;
    Label11: TLabel;
    dbFilial: TDBEdit;
    lcbFilial: TJvDBLookupCombo;
    GroupBox6: TGroupBox;
    DBCheckBox1: TDBCheckBox;
    Label12: TLabel;
    edtHoraTranslado: TEdit;
    edtMinutoTranslado: TEdit;
    btDiminuiMinutoIntervalo: TAdvGlowButton;
    btAumentaMinutoIntervalo: TAdvGlowButton;
    btDiminuiHoraIntervalo: TAdvGlowButton;
    btAumentaHoraIntervalo: TAdvGlowButton;
    DBCheckBox3: TDBCheckBox;
    GroupBox7: TGroupBox;
    Label14: TLabel;
    dbEmail: TDBEdit;
    dbcProjetoDiario: TDBCheckBox;
    Label13: TLabel;
    dbValorDiario: TDBEdit;
    DBCheckBox4: TDBCheckBox;
    dbcIsento: TDBCheckBox;
    Label15: TLabel;
    dbComplemento: TDBEdit;
    Label16: TLabel;
    dbGerencial: TDBEdit;
    Label21: TLabel;
    Label22: TLabel;
    dbColaboradorGerencia: TDBEdit;
    lcbColaboradorGerencia: TJvDBLookupCombo;
    dbValorHoraGerencia: TDBEdit;
    DBCheckBox5: TDBCheckBox;
    Label23: TLabel;
    Label24: TLabel;
    dbObs: TDBEdit;
    dbOutros: TDBEdit;
    DBCheckBox2: TDBCheckBox;
    labVALORHORACOMISSAO: TLabel;
    dbeVALORHORACOMISSAO: TDBEdit;
    DBCheckBox6: TDBCheckBox;
    DBCheckBox7: TDBCheckBox;
    DBEdit1: TDBEdit;
    Label25: TLabel;
    GroupBox8: TGroupBox;
    Label26: TLabel;
    DBEdit2: TDBEdit;
    lcbFilial2: TJvDBLookupCombo;
    Label27: TLabel;
    dbEstacionamentoDefault: TDBEdit;
    Label28: TLabel;
    dbAlimentacaoDefault: TDBEdit;
    DBCheckBox8: TDBCheckBox;
    GroupBox9: TGroupBox;
    cbTipoPagamento: TJvDBComboBox;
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
    procedure FormPaint(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure CalculaProjeto;
    procedure dbQtdHorasExit(Sender: TObject);
    procedure dbValorHoraRepasseExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btAumentaHoraIntervaloClick(Sender: TObject);
    procedure btAumentaMinutoIntervaloClick(Sender: TObject);
    procedure btDiminuiMinutoIntervaloClick(Sender: TObject);
    procedure btDiminuiHoraIntervaloClick(Sender: TObject);
    procedure ContabilizaHoras;
    procedure DBCheckBox3Click(Sender: TObject);
    procedure dbcProjetoDiarioClick(Sender: TObject);
  private
    { Private declarations }
  public
    erro : string;
    HoraTranslado, MinutoTranslado : Integer;
    TotalHorasTranslado : Real;
    { Public declarations }
  end;

var
  fCadastroProjeto: TfCadastroProjeto;

implementation

uses uDM, uMain, uFuncCustom, udmCliente;

{$R *.dfm}

procedure TfCadastroProjeto.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qProjeto.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmCliente.qProjeto.Append;
        dmCliente.qProjetoCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmCliente do
        begin
          qProjeto.Cancel;

          qProjeto.Append;
          dmCliente.qProjetoCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmCliente.qProjeto.Append;
        dmCliente.qProjetoCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;

  HoraTranslado := 0;
  MinutoTranslado := 0;
  TotalHorasTranslado := 0;

  dbNome.SetFocus;
end;

procedure TfCadastroProjeto.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmCliente.qProjeto.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      if not dbcProjetoDiario.Checked then
        dmCliente.qProjetoVALORDIARIO.Value := 0;

      dmCliente.qProjetoQTDHORASTRANSLADO.Value := TotalHorasTranslado;
      dmCliente.qProjeto.Post;

      campo:= inttostr( dmCliente.qProjetoIDCRMPROJETO.Value );

      dmCliente.qVisaoProjeto.Close;
      dmCliente.qVisaoProjeto.Open;

      dmCliente.qVisaoProjeto.Locate('IDCRMPROJETO', campo, [loCaseInsensitive, loPartialKey]);

      fMain.MudaFonteTiraGrifado( dmCliente.qProjeto, Self );
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroProjeto.btCancelarClick(Sender: TObject);
begin
  if dmCliente.qProjeto.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
        fMain.MudaFonteTiraGrifado( dmCliente.qProjeto, Self );

        dmCliente.qProjeto.Cancel;
    end;
  end;
end;

procedure TfCadastroProjeto.btSairClick(Sender: TObject);
begin
  if dmCliente.qProjeto.State in [dsEdit, dsInsert] then
  begin
    if fMain.A070102.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroProjeto.Close;
      end
      else
      begin
        dmCliente.qProjeto.Cancel;
        fCadastroProjeto.Close;
      end;
    end;
  end
  else
    fCadastroProjeto.Close;
end;

procedure TfCadastroProjeto.RxSpeedButton2Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qProjeto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCliente.qProjeto.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCliente.qProjeto, fCadastroProjeto );
          dmCliente.qProjeto.Cancel;
          dmCliente.qProjeto.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qProjeto, fCadastroProjeto );
        dmCliente.qProjeto.Cancel;
        dmCliente.qProjeto.First;
      end;
    end
    else
    begin
     dmCliente.qProjeto.First;
    end;
  end;
end;

procedure TfCadastroProjeto.RxSpeedButton3Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qProjeto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCliente.qProjeto.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCliente.qProjeto, fCadastroProjeto );
          dmCliente.qProjeto.Cancel;
          dmCliente.qProjeto.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qProjeto, fCadastroProjeto );
        dmCliente.qProjeto.Cancel;
        dmCliente.qProjeto.Prior;
      end;
    end
    else
    begin
     dmCliente.qProjeto.Prior;
    end;
  end;
end;

procedure TfCadastroProjeto.RxSpeedButton4Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qProjeto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCliente.qProjeto.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCliente.qProjeto, fCadastroProjeto );
          dmCliente.qProjeto.Cancel;
          dmCliente.qProjeto.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qProjeto, fCadastroProjeto );
        dmCliente.qProjeto.Cancel;
        dmCliente.qProjeto.Next;
      end;
    end
    else
    begin
     dmCliente.qProjeto.Next;
    end;
  end;
end;

procedure TfCadastroProjeto.RxSpeedButton5Click(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmCliente.qProjeto.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A070102.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmCliente.qProjeto.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmCliente.qProjeto, fCadastroProjeto );
          dmCliente.qProjeto.Cancel;
          dmCliente.qProjeto.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmCliente.qProjeto, fCadastroProjeto );
        dmCliente.qProjeto.Cancel;
        dmCliente.qProjeto.Last;
      end;
    end
    else
    begin
     dmCliente.qProjeto.Last;
    end;
  end;
end;

procedure TfCadastroProjeto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';
  
  if dmCliente.qProjeto.State in [dsEdit, dsInsert] then
  begin
    if fMain.A070102.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
      begin
        dmCliente.qProjeto.Cancel;
      end;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroProjeto );
    fCadastroProjeto := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroProjeto.VerificaCampos(Sender: TObject);
begin
  If dbNome.Text = '' then
    Erro := Erro + 'Nome' + Chr(10);

  If dbValorHora.Text = '' then
    Erro := Erro + 'Valor Hora' + Chr(10);

  If dbValorKM.Text = '' then
    Erro := Erro + 'Valor Km' + Chr(10);

  If dbQtdHoras.Text = '' then
    Erro := Erro + 'Qtd Horas' + Chr(10);

  If lcbDescProduto.Text = '' then
    Erro := Erro + 'Produto' + Chr(10);

  If dbKMDefault.Text = '' then
    Erro := Erro + 'Km Default' + Chr(10);

  If dbPedagioDefault.Text = '' then
    Erro := Erro + 'Pedágio Default' + Chr(10);

  If lcbFilial.Text = '' then
    Erro := Erro + 'Filial Cobrança' + Chr(10);

  If lcbFilial2.Text = '' then
    Erro := Erro + 'Filial Comissão' + Chr(10);

  If lcbColaborador.Text = '' then
    Erro := Erro + 'Colaborador Responsável' + Chr(10);

  if (DBCheckBox3.Checked) and (Trim(dbEmail.Text) = '') then
    Erro := Erro + 'Email Responsável' + Chr(10);

  if Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if dmCliente.qProjetoVALORHORAREPASSE.Value > dmCliente.qProjetoVALORHORA.Value then
  begin
    Application.MessageBox(PChar('Atenção, Valor Repasse não' + #13 +
                                 'pode ser maior que Valor Hora!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end;
end;


procedure TfCadastroProjeto.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroProjeto.FormShow(Sender: TObject);
begin         
  CalculaProjeto;

  if fMain.A070101.Enabled = false then
     btNovo.Enabled := false;

  if fMain.A070102.Enabled = false then
     btSalvar.Enabled := false;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);

  dmCliente.qProjetoAfterScroll(Nil);
end;

procedure TfCadastroProjeto.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfCadastroProjeto.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroProjeto.dbCodigoChange(Sender: TObject);
begin
  fMain.MudaFonteGrifa( dmCliente.qProjeto, Self );
end;

procedure TfCadastroProjeto.FormPaint(Sender: TObject);
var Diferenca: Integer;
    tmRect: TRect;
    BarraIniciar: HWND;
begin
  //localiza o Handle da janela iniciar
  BarraIniciar := FindWindow('Shell_TrayWnd', nil);
  //Pega o "retângulo" que envolve a barra e sua altura
  GetWindowRect(BarraIniciar, tmRect);

  if IsTaskbarAutoHideOn then
     Diferenca := 0
  else
     Diferenca := tmRect.Bottom - tmRect.Top;

  if Tag = 0 then
    fCadastroProjeto.Top := fCadastroProjeto.Top - 75 + Diferenca;

  Tag := 1;
end;

procedure TfCadastroProjeto.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbNome.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroProjeto.CalculaProjeto;
begin
  edValorProjeto.Text := FormatFloat('###,###,##0.00', dmCliente.qProjetoVALORHORA.Value * dmCliente.qProjetoQTDHORASPROJETO.Value);
end;

procedure TfCadastroProjeto.dbQtdHorasExit(Sender: TObject);
begin
  CalculaProjeto;
end;

procedure TfCadastroProjeto.dbValorHoraRepasseExit(Sender: TObject);
begin
(*  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end; *)
end;

procedure TfCadastroProjeto.FormCreate(Sender: TObject);
begin
  HoraTranslado := 0;
  MinutoTranslado := 0;
  TotalHorasTranslado := 0;
end;

procedure TfCadastroProjeto.btAumentaHoraIntervaloClick(Sender: TObject);
begin
  if HoraTranslado = 23 then
    Exit;

  Inc(HoraTranslado);
  edtHoraTranslado.Text := FormatFloat('00', HoraTranslado);

  ContabilizaHoras;

  if not (dmCliente.qProjeto.State in [dsInsert, dsEdit]) then
    dmCliente.qProjeto.Edit;
end;

procedure TfCadastroProjeto.btAumentaMinutoIntervaloClick(Sender: TObject);
begin
  if MinutoTranslado = 30 then
    Exit;

  MinutoTranslado := MinutoTranslado + 30;
  edtMinutoTranslado.Text := FormatFloat('00', MinutoTranslado);

  ContabilizaHoras;

  if not (dmCliente.qProjeto.State in [dsInsert, dsEdit]) then
    dmCliente.qProjeto.Edit;
end;

procedure TfCadastroProjeto.btDiminuiMinutoIntervaloClick(Sender: TObject);
begin
  if MinutoTranslado = 0 then
    Exit;

  MinutoTranslado := MinutoTranslado - 30;
  edtMinutoTranslado.Text := FormatFloat('00', MinutoTranslado);

  ContabilizaHoras;

  if not (dmCliente.qProjeto.State in [dsInsert, dsEdit]) then
    dmCliente.qProjeto.Edit;
end;

procedure TfCadastroProjeto.btDiminuiHoraIntervaloClick(Sender: TObject);
begin
  if HoraTranslado = 0 then
    Exit;

  Dec(HoraTranslado);
  edtHoraTranslado.Text := FormatFloat('00', HoraTranslado);

  ContabilizaHoras;

  if not (dmCliente.qProjeto.State in [dsInsert, dsEdit]) then
    dmCliente.qProjeto.Edit;
end;

procedure TfCadastroProjeto.ContabilizaHoras;
begin
  TotalHorasTranslado := 0;

  TotalHorasTranslado := StrToInt(edtHoraTranslado.Text);

  if StrToInt(edtMinutoTranslado.Text) = 30 then
    TotalHorasTranslado := TotalHorasTranslado + 0.5;
end;

procedure TfCadastroProjeto.DBCheckBox3Click(Sender: TObject);
begin
  if DBCheckBox3.Checked then
    dbEmail.Color := clInfoBk
  else
    dbEmail.Color := clWindow;
end;

procedure TfCadastroProjeto.dbcProjetoDiarioClick(Sender: TObject);
begin
  if dbcProjetoDiario.Checked then
  begin
    dbValorDiario.Enabled := True;
    dbValorDiario.Color := clWindow;
  end
  else
  begin
    dbValorDiario.Enabled := False;
    dbValorDiario.Color := clBtnFace;
  end;
end;

end.







