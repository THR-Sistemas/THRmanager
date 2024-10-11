unit uCadastroForecast;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ImgList, Grids, DBGrids, JvExDBGrids, JvDBGrid, JvExControls,
  JvDBLookup, JvExStdCtrls, JvCombobox, JvDBCombobox, StdCtrls, DBCtrls,
  Mask, ComCtrls, AdvGlowButton, AdvToolBar, ExtCtrls, DB, DBTables;

type
  TfCadastroForecast = class(TForm)
    ImageList1: TImageList;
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
    RxLabel3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    dbCodigo: TDBEdit;
    dbDecisor: TDBEdit;
    dbNomeContato: TDBEdit;
    dbValorHora: TDBEdit;
    TabSheet4: TTabSheet;
    gbItens: TGroupBox;
    AdvToolBar4: TAdvToolBar;
    btExcluirItem: TAdvGlowButton;
    btIncluirItem: TAdvGlowButton;
    btEditarItem: TAdvGlowButton;
    dbgItem: TJvDBGrid;
    TabSheet5: TTabSheet;
    gbEnvioProposta: TGroupBox;
    AdvToolBar5: TAdvToolBar;
    sbExcluirProposta: TAdvGlowButton;
    sbNovoProposta: TAdvGlowButton;
    sbEditarProposta: TAdvGlowButton;
    dbgEnvioProposta: TJvDBGrid;
    TabSheet2: TTabSheet;
    gbCadastro: TGroupBox;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    dbDataCriacao: TDBEdit;
    dbUsuarioCriacao: TDBEdit;
    dbDataAlteracao: TDBEdit;
    dbUsuarioAlteracao: TDBEdit;
    Label15: TLabel;
    dbColaborador: TDBEdit;
    lcbColaborador: TJvDBLookupCombo;
    Label16: TLabel;
    dbProspect: TDBEdit;
    lcbProspect: TJvDBLookupCombo;
    Label1: TLabel;
    dbProduto: TDBEdit;
    lcbProduto: TJvDBLookupCombo;
    GroupBox2: TGroupBox;
    Label2: TLabel;
    dbAno: TDBEdit;
    Label3: TLabel;
    dbMes: TDBEdit;
    dbValorManutencao: TDBEdit;
    Label7: TLabel;
    dbValorLicenca: TDBEdit;
    Label8: TLabel;
    Label9: TLabel;
    dbObservacao: TDBEdit;
    btNovoProspect: TAdvGlowButton;
    Label10: TLabel;
    dbDescricao: TDBEdit;
    DBCheckBox1: TDBCheckBox;
    Label17: TLabel;
    dbTotal: TDBEdit;
    Label18: TLabel;
    dbTotal2: TDBEdit;
    Label19: TLabel;
    dbTotalHoras: TDBEdit;
    Label20: TLabel;
    dbValorTotalHoras: TDBEdit;
    Label21: TLabel;
    dbTotalHoras2: TDBEdit;
    rgTipo: TRadioGroup;
    dbHoras: TDBEdit;
    Label22: TLabel;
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
    procedure FormPaint(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
    procedure gbItensExit(Sender: TObject);
    procedure gbCadastroExit(Sender: TObject);
    procedure btIncluirItemClick(Sender: TObject);
    procedure sbNovoPropostaClick(Sender: TObject);
    procedure btEditarItemClick(Sender: TObject);
    procedure sbEditarPropostaClick(Sender: TObject);
    procedure btExcluirItemClick(Sender: TObject);
    procedure sbExcluirPropostaClick(Sender: TObject);
    procedure dbgItemDblClick(Sender: TObject);
    procedure dbgEnvioPropostaDblClick(Sender: TObject);
    procedure gbEnvioPropostaExit(Sender: TObject);
    procedure btNovoProspectClick(Sender: TObject);
    procedure lcbProspectKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure rgTipoClick(Sender: TObject);
  private
    { Private declarations }
    erro: string;
  public
    { Public declarations }
    procedure ChecaMudancaUsuario;
  end;

var
  fCadastroForecast: TfCadastroForecast;

implementation

uses udmForeCast, uMain, uVisaoForecast, uDM,
  uCadastroForecastEnvioProposta, uFuncCustom, uCadastroForecastItem,
  udmCliente, uCadastroCliente;

{$R *.dfm}

procedure TfCadastroForecast.btNovoClick(Sender: TObject);
var campo : string;
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmForecast.qForecast.State in [dsEdit, dsInsert] then
    begin
      if Application.MessageBox('Aviso: Deseja salvar as alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        dmForecast.qForecast.Append;
        ChecaMudancaUsuario;
        dmForecast.qForecastCODCOLIGADA.Value := fMain.Empresa;
      end
      else
        with dmForecast do
        begin
          qForecast.Cancel;
          qForecast.Append;
          ChecaMudancaUsuario;
          dmForecast.qForecastCODCOLIGADA.Value := fMain.Empresa;
        end;
    end
    else
    begin
        dmForecast.qForecast.Append;
        ChecaMudancaUsuario;
        dmForecast.qForecastCODCOLIGADA.Value := fMain.Empresa;
    end;
  end;
      
  if dbColaborador.CanFocus then
    dbColaborador.SetFocus;
end;

procedure TfCadastroForecast.btSalvarClick(Sender: TObject);
var campo: string;
begin
  erro := '';
  VerificaCampos( sender);

  if ( dmForecast.qForecast.State in [dsEdit, dsinsert] ) and ( erro = '' ) then
  begin
    try
      dmForecast.qForecast.Post;

      campo:= inttostr( dmForecast.qForecastIDCRMFORECAST.Value );

      if FormAtivo( fVisaoForecast ) then
       FVIsaoForecast.sbAtualizarClick( sender );

    dmForecast.qVisaoForecast.Locate('IDCRMFORECAST', campo, [loCaseInsensitive, loPartialKey]);

    fMain.MudaFonteTiraGrifado( dmForecast.qForecast, Self );
    
    except on E: Exception do
      ShowMessage('Erro: ' + e.Message);
    end;
  end;
end;

procedure TfCadastroForecast.btCancelarClick(Sender: TObject);
begin
  if dmForecast.qForecast.State in [dsEdit, dsInsert] then
  begin
    if Application.MessageBox('Aviso: Deseja Cancelar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
    begin
      fMain.MudaFonteTiraGrifado( dmForecast.qForecast, Self );
      dmForecast.qForecast.Cancel;
    end;
  end;
end;

procedure TfCadastroForecast.btSairClick(Sender: TObject);
begin
  if dmForecast.qForecast.State in [dsEdit, dsInsert] then
  begin
    if fMain.A090602.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
      begin
        btSalvarClick( sender );
        fCadastroForecast.Close;
      end
      else
      begin
        dmForecast.qForecast.Cancel;
        fCadastroForecast.Close;
      end;
    end;
  end
  else
    fCadastroForecast.Close;
end;

procedure TfCadastroForecast.btnPrimeiroClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmForecast.qForecast.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090602.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmForecast.qVisaoForecast.First;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmForecast.qForecast, fCadastroForecast );
          dmForecast.qForecast.Cancel;
          dmForecast.qVisaoForecast.First;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmForecast.qForecast, fCadastroForecast );
        dmForecast.qForecast.Cancel;
        dmForecast.qVisaoForecast.First;
      end;
    end
    else
    begin
     dmForecast.qVisaoForecast.First;
    end;
  end;
end;

procedure TfCadastroForecast.btnAnteriorClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmForecast.qForecast.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090602.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmForecast.qVisaoForecast.Prior;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmForecast.qForecast, fCadastroForecast );
          dmForecast.qForecast.Cancel;
          dmForecast.qVisaoForecast.Prior;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmForecast.qForecast, fCadastroForecast );
        dmForecast.qForecast.Cancel;
        dmForecast.qVisaoForecast.Prior;
      end;
    end
    else
    begin
     dmForecast.qVisaoForecast.Prior;
    end;
  end;
end;

procedure TfCadastroForecast.btnProximoClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmForecast.qForecast.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090602.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION +  MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmForecast.qVisaoForecast.Next;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmForecast.qForecast, fCadastroForecast );
          dmForecast.qForecast.Cancel;
          dmForecast.qVisaoForecast.Next;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmForecast.qForecast, fCadastroForecast );
        dmForecast.qForecast.Cancel;
        dmForecast.qVisaoForecast.Next;
      end;
    end
    else
    begin
     dmForecast.qVisaoForecast.Next;
    end;
  end;
end;

procedure TfCadastroForecast.btnUltimoClick(Sender: TObject);
begin
  erro := '';
  VerificaCampos( sender);

  if erro = '' then
  begin
    if dmForecast.qForecast.State in [dsEdit, dsInsert] then
    begin
      ActiveControl := nil;

      if fMain.A090602.Enabled = true then
      begin
        if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        begin
          btSalvarClick( sender );
          dmForecast.qVisaoForecast.Last;
        end
        else
        begin
          fMain.MudaFonteTiraGrifado( dmForecast.qForecast, fCadastroForecast );
          dmForecast.qForecast.Cancel;
          dmForecast.qVisaoForecast.Last;
        end;
      end
      else
      begin
        fMain.MudaFonteTiraGrifado( dmForecast.qForecast, fCadastroForecast );
        dmForecast.qForecast.Cancel;
        dmForecast.qVisaoForecast.Last;
      end;
    end
    else
    begin
     dmForecast.qVisaoForecast.Last;
    end;
  end;
end;

procedure TfCadastroForecast.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  erro := '';


  if dmForecast.qForecast.State in [dsEdit, dsInsert] then
  begin
    if fMain.A090602.Enabled = true then
    begin
      if Application.MessageBox('Aviso: Deseja Salvar as Alterações?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
        btSalvarClick( sender )
      else
      begin
        dmForecast.qForecast.Cancel;
      end;
    end;
  end;

  if erro = '' then
  begin
    fMain.DeletaMenu( fCadastroForecast );
    fCadastroForecast := Nil;
    Action := caFree;
  end;
end;

procedure TfCadastroForecast.VerificaCampos(Sender: TObject);
begin
  If dbColaborador.Text = '' then
    Erro := Erro + 'Colaborador' + Chr(10);

  if (dbProspect.Text = '') then
    Erro := Erro + 'Prospect' + Chr(10);

  if (dbDescricao.Text = '') then
    Erro := Erro + 'Descrição' + Chr(10);

  if (dbProduto.Text = '') then
    Erro := Erro + 'Produto' + Chr(10);

  if (dbNomeContato.Text = '') then
    Erro := Erro + 'Contato' + Chr(10);

  if (dbDecisor.Text = '') then
    Erro := Erro + 'Decisor' + Chr(10);

  if (rgTipo.ItemIndex = -1) then
    Erro := Erro + 'Tipo' + Chr(10);

  if (dbAno.Text = '') then
    Erro := Erro + 'Ano' + Chr(10);

  if (dbMes.Text = '') then
    Erro := Erro + 'Mês' + Chr(10);

  if (dbValorHora.Text = '') then
    Erro := Erro + 'Valor Hora' + Chr(10);

  if (dbValorLicenca.Text = '') then
    Erro := Erro + 'Valor Licença' + Chr(10);

  if (dbValorManutencao.Text = '') then
    Erro := Erro + 'Valor Manutenção' + Chr(10);

  if Erro <> '' Then
  Begin
    Application.MessageBox(PChar('Atenção, campo(s) obrigatório(s)!' + Chr(10) + Chr(10) + Erro), 'CRMi', MB_ICONWARNING);
    Abort;
  end
end;

procedure TfCadastroForecast.btokClick(Sender: TObject);
begin
  btSairClick( self );
end;

procedure TfCadastroForecast.FormShow(Sender: TObject);
begin
  btNovo.Enabled := fMain.A090601.Enabled;

  btSalvar.Enabled := fMain.A090602.Enabled;

  ChecaMudancaUsuario;

  rgTipo.OnClick := nil;
  if not dmForecast.qForecastTipo.IsNull then
    rgTipo.ItemIndex := dmForecast.qForecastTipo.AsInteger - 1
  else
    rgTipo.ItemIndex := - 1;
  rgTipo.OnClick := rgTipoClick;

  pgcPrincipal.ActivePageIndex := 0;
  pgcPrincipalChange(Nil);

end;

procedure TfCadastroForecast.FormKeyPress(Sender: TObject; var Key: Char);
var
  i: integer;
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

procedure TfCadastroForecast.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F1 then
     Application.HelpJump(HelpAcesso)
  else if Key = VK_F2 then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end
  else if (Key = VK_F3) then
  begin
    pgcPrincipal.ActivePageIndex := 1;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F4 then
  begin
    pgcPrincipal.ActivePageIndex := 2;
    pgcPrincipalChange(Nil);
  end
  else if Key = VK_F5 then
  begin
    pgcPrincipal.ActivePageIndex := 3;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroForecast.FormPaint(Sender: TObject);
begin
  if Tag = 0 then
    fCadastroForecast.Top := fCadastroForecast.Top - 75;

  Tag := 1;
end;

procedure TfCadastroForecast.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    dbColaborador.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    gbItens.SetFocus
  else if pgcPrincipal.ActivePageIndex = 2 then
    gbEnvioProposta.SetFocus
  else if pgcPrincipal.ActivePageIndex = 4 then
    gbCadastro.SetFocus;
end;

procedure TfCadastroForecast.gbItensExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 2;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroForecast.gbCadastroExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 0;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroForecast.btIncluirItemClick(Sender: TObject);
begin
  if dmForecast.qForecast.State <> dsBrowse then
    btSalvarClick(Nil);

  if fCadastroForecastItem = nil then
  begin
    dmForecast.qItem.Append;
    Application.CreateForm(TfCadastroForecastItem, fCadastroForecastItem);
    fCadastroForecastItem.ShowModal;
  end
  else
    fCadastroForecastItem.ShowModal;
end;

procedure TfCadastroForecast.sbNovoPropostaClick(Sender: TObject);
begin
  if dmForecast.qForecast.State <> dsBrowse then
    btSalvarClick(Nil);

  if fCadastroForecastEnvioProposta = nil then
  begin
    dmForecast.qEnvioProposta.Append;
    Application.CreateForm(TfCadastroForecastEnvioProposta, fCadastroForecastEnvioProposta);
    fCadastroForecastEnvioProposta.ShowModal;
  end
  else
    fCadastroForecastEnvioProposta.ShowModal;
end;

procedure TfCadastroForecast.btEditarItemClick(Sender: TObject);
begin
  if fCadastroForecastItem = nil then
  begin
    Application.CreateForm(TfCadastroForecastItem, fCadastroForecastItem);
    fCadastroForecastItem.ShowModal;
  end
  else
    fCadastroForecastItem.ShowModal;
end;

procedure TfCadastroForecast.sbEditarPropostaClick(Sender: TObject);
begin
  if fCadastroForecastEnvioProposta = nil then
  begin
    Application.CreateForm(TfCadastroForecastEnvioProposta, fCadastroForecastEnvioProposta);
    fCadastroForecastEnvioProposta.ShowModal;
  end
  else
    fCadastroForecastEnvioProposta.ShowModal;
end;

procedure TfCadastroForecast.btExcluirItemClick(Sender: TObject);
var campo: string;
begin
  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
  begin

    try
      with dmForecast do
      begin
        campo := IntToStr(qForecast.FieldByName('IDCRMFORECAST').AsInteger);
        qItem.Delete;

        if FormAtivo(fVisaoForecast) then
          fVisaoForecast.sbAtualizarClick(nil);
          
        dmForecast.qVisaoForecast.Locate('IDCRMFORECAST', campo, []);
        
      end;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
  end;
end;

procedure TfCadastroForecast.sbExcluirPropostaClick(Sender: TObject);
begin
  if Application.MessageBox('Aviso: Deseja Realmente Excluir Esse Registro?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idYes then
  begin
    try
      with dmForecast do
      begin
        qEnvioProposta.Delete;

        qEnvioProposta.Close;
        qEnvioProposta.ParamByName('CODCOLIGADA').Value := qForecastCODCOLIGADA.Value;
        qEnvioProposta.ParamByName('IDCRMFORECAST').Value := qForecastIDCRMFORECAST.Value;
        qEnvioProposta.Open;
      end;
    except
      Application.MessageBox('Erro: Impossível Excluir Registro!', 'CRMi', MB_ICONERROR);
    end;
  end;
end;

procedure TfCadastroForecast.dbgItemDblClick(Sender: TObject);
begin
  btEditarItemClick(Nil);
end;

procedure TfCadastroForecast.dbgEnvioPropostaDblClick(Sender: TObject);
begin
  sbEditarPropostaClick(Nil);
end;

procedure TfCadastroForecast.gbEnvioPropostaExit(Sender: TObject);
begin
  if ((DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) and (TeclaPressionada(VK_RETURN))) or (TeclaPressionada(VK_TAB)) then
  begin
    pgcPrincipal.ActivePageIndex := 3;
    pgcPrincipalChange(Nil);
  end;
end;

procedure TfCadastroForecast.ChecaMudancaUsuario;
var Usuario : Integer;
begin
  with dmForecast do
  begin
    Usuario := RetornaColaboradorUsuario;

    if Usuario <> -1 then
    begin
      if qForecast.State = dsInsert then
        qForecastIDCRMCOLABORADOR.Value := Usuario;

      if fCadastroForecast <> Nil then
      begin
        with fCadastroForecast do
        begin
          if UsuarioAlteraRatdeOutros = 'N' then
          begin
            lcbColaborador.ReadOnly := True;
            dbColaborador.ReadOnly := True;
          end;
        end;
      end;
    end
    else
    begin
      if fCadastroForecast <> Nil then
      begin
        with fCadastroForecast do
        begin
          if UsuarioAlteraRatdeOutros = 'S' then
          begin
            lcbColaborador.ReadOnly := False;
            dbColaborador.ReadOnly := False;
          end;
        end;
      end;
    end;
  end;
end;

procedure TfCadastroForecast.btNovoProspectClick(Sender: TObject);
begin
  Application.CreateForm(TdmCliente, dmCliente);

  with dmCliente do
  begin
    qCliente.Close;
    qCliente.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qCliente.Open;

    qCliente.Insert;
    qClienteMODALIDADE.Value := 'P';
    qClienteCODCOLIGADA.Value := fMain.Empresa;
  end;

  Application.CreateForm(TfCadastroCliente, fCadastroCliente);

  with fCadastroCliente do
  begin
    CadastroExterno := True;
    FormChamou := fCadastroForecast.Name;

    RxSpeedButton2.Enabled := False;
    RxSpeedButton3.Enabled := False;
    RxSpeedButton4.Enabled := False;
    RxSpeedButton5.Enabled := False;

    btNovo.Enabled := False;
    btok.Enabled := False;
    btSair.Enabled := False;
  end;

end;

procedure TfCadastroForecast.lcbProspectKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then
    lcbProspect.CloseUp(true);
  Key := 0;  
end;

procedure TfCadastroForecast.rgTipoClick(Sender: TObject);
begin
  if not (dmForecast.qForecast.State in [dsInsert, dsEdit]) then
    dmForecast.qForecast.Edit;
end;

end.
