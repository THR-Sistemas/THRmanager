unit uVisaoAgenda;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, AdvGlowButton, JvExControls, JvDBLookup, StdCtrls,
  AdvToolBar, ImgList, Menus, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Mask, JvExMask, JvToolEdit;

type
  TfVisaoAgenda = class(TForm)
    AdvDockPanel1: TAdvDockPanel;
    imgLivre: TImage;
    AdvToolBar1: TAdvToolBar;
    AdvToolBarContainer2: TAdvToolBarContainer;
    lbSemana: TLabel;
    lcbSemana: TJvDBLookupCombo;
    Panel1: TPanel;
    sbAgenda: TScrollBox;
    btInsereSemana: TAdvGlowButton;
    btExcluiSemana: TAdvGlowButton;
    imgOcupado: TImage;
    ImageList1: TImageList;
    Label3: TLabel;
    lcbCliente: TJvDBLookupCombo;
    btCarregaAgenda: TAdvGlowButton;
    Label4: TLabel;
    cbTipoSemana: TComboBox;
    Label2: TLabel;
    edFiltroColaborador: TEdit;
    btFiltroColaborador: TAdvGlowButton;
    btFinalizaSemana: TAdvGlowButton;
    btReabrirSemana: TAdvGlowButton;
    lbTotalConsultores: TLabel;
    lbTotalVisitas: TLabel;
    lbTotalAlocadas: TLabel;
    lbTotalDisponiveis: TLabel;
    pnlSemana: TJvCaptionPanel;
    Label5: TLabel;
    AdvDockPanel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btOkSemana: TAdvGlowButton;
    btSairSemana: TAdvGlowButton;
    edDescricao: TEdit;
    Label6: TLabel;
    dtInicio: TJvDateEdit;
    btEsconderSemana: TAdvGlowButton;
    ScrollBox1: TScrollBox;
    Shape1: TShape;
    lbColaboradores: TLabel;
    lbSegunda: TLabel;
    lbTerca: TLabel;
    lbQuarta: TLabel;
    lbQuinta: TLabel;
    lbSexta: TLabel;
    spVertical1: TShape;
    spVertical2: TShape;
    spVertical3: TShape;
    spVertical4: TShape;
    spVertical5: TShape;
    spVertical6: TShape;
    Shape3: TShape;
    Shape9: TShape;
    spVertical7: TShape;
    Shape2: TShape;
    Shape4: TShape;
    Shape5: TShape;
    Shape6: TShape;
    Shape7: TShape;
    btEnviarEmail: TAdvGlowButton;
    imgFeriado: TImage;
    pnlCorpoEmail: TJvCaptionPanel;
    AdvDockPanel3: TAdvDockPanel;
    AdvToolBar3: TAdvToolBar;
    btOkEmail: TAdvGlowButton;
    btSairEmail: TAdvGlowButton;
    memEmail: TMemo;
    Label11: TLabel;
    lcbFilial: TJvDBLookupCombo;
    cbDisponivel: TCheckBox;
    cbAlocada: TCheckBox;
    lbStatusSemana: TLabel;
    tmInatividade: TTimer;
    PopupMenu1: TPopupMenu;
    Replicar1: TMenuItem;
    lbFilial: TLabel;
    imgCopa: TImage;
    cbSupervisor: TCheckBox;
    lbSupervisor: TLabel;
    Label1: TLabel;
    lcbFuncao: TJvDBLookupCombo;
    lbSabado: TLabel;
    Shape8: TShape;
    spVertical8: TShape;
    procedure CarregaAgenda;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btCarregaAgendaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CarregaSemana;
    procedure CarregaInfoVisita(Dia: Integer);
    function BuscaInfoCliente(IdCliente: Integer): String;
    function BuscaInfoProjeto(IdProjeto: Integer): String;
    procedure imageVisitaDblClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure lcbSemanaChange(Sender: TObject);
    procedure btFiltroColaboradorClick(Sender: TObject);
    procedure CarregaComboSemana;
    procedure btFinalizaSemanaClick(Sender: TObject);
    procedure btReabrirSemanaClick(Sender: TObject);
    procedure btExcluiSemanaClick(Sender: TObject);
    procedure SumarizaAgenda;
    procedure cbTipoSemanaChange(Sender: TObject);
    procedure btSairSemanaClick(Sender: TObject);
    procedure btOkSemanaClick(Sender: TObject);
    procedure dtInicioChange(Sender: TObject);
    procedure btInsereSemanaClick(Sender: TObject);
    procedure ChecaBotoes;
    function StatusSemana(IdSemana: Integer): String;
    procedure CarregaComboTipoSemana;
    procedure btEsconderSemanaClick(Sender: TObject);
    procedure edFiltroColaboradorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btEnviarEmailClick(Sender: TObject);
    function Feriado(Data: TDate) : Boolean;
    procedure btOkEmailClick(Sender: TObject);
    procedure btSairEmailClick(Sender: TObject);
    function AgendaBloqueada(Coligada: Integer; IdCRMAgenda: Integer): Boolean;
    function UsuarioEditaAgenda: Boolean;
    procedure cbAlocadaClick(Sender: TObject);
    procedure cbDisponivelClick(Sender: TObject);
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure tmInatividadeTimer(Sender: TObject);
    procedure ReiniciaContagemInatividade;
    procedure sbAgendaMouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure sbAgendaMouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure sbAgendaClick(Sender: TObject);
    procedure Replicar1Click(Sender: TObject);
    procedure ReplicaAgenda;
    procedure imageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    function RetornaFuncao(IdFuncao: Integer): String;
    procedure PosicionaLabelDias;
    procedure ScrollBox1ConstrainedResize(Sender: TObject; var MinWidth,
      MinHeight, MaxWidth, MaxHeight: Integer);
    procedure sbAgendaConstrainedResize(Sender: TObject; var MinWidth,
      MinHeight, MaxWidth, MaxHeight: Integer);
  private
    { Private declarations }
    LabelColaborador, LabelFuncaoColaborador, LabelEmpresa, LabelTipo, LabelProjeto : TLabel;
    ImagemVisita : TImage;
    ShapeHorizontal : TShape;
    TopLabelColaborador, LeftLabelColaborador, TopImagemVisita,
    LeftImagemVisita : Integer;
    BloqueioFechamento, Mudou : Boolean;
    UsuarioBloqueio : String;
  public
    { Public declarations }
    TotalVisita, TotalAlocada : Integer;
    ImagemPopUp : TImage;
  end;

var
  fVisaoAgenda: TfVisaoAgenda;

implementation

uses udmAgenda, DB, uMain, uFuncCustom, uCadastroAgenda,
  uFiltroColaborador, uDM, uRelatorioComissao, uRelatorioDespesas,
  uRelatorioRepasse, uVisaoRat, udmSMTP;

{$R *.dfm}

procedure TfVisaoAgenda.CarregaAgenda;
var i : Integer;
    Primeiro : Boolean;
begin
  sbAgenda.Enabled := False;

  for i := Pred(fVisaoAgenda.ComponentCount) downto 0  do
  begin
    if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TImage) and ((fVisaoAgenda.Components[i] as TImage).Tag <> 0) then
      (fVisaoAgenda.Components[i] as TImage).Destroy
    else if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TLabel) and ((fVisaoAgenda.Components[i] as TLabel).Tag <> 0) then
      (fVisaoAgenda.Components[i] as TLabel).Destroy
    else if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TShape) and ((fVisaoAgenda.Components[i] as TShape).Tag <> 0) then
      (fVisaoAgenda.Components[i] as TShape).Destroy;

    spVertical1.Height := 0;
    spVertical2.Height := 0;
    spVertical3.Height := 0;
    spVertical4.Height := 0;
    spVertical5.Height := 0;
    spVertical6.Height := 0;
    spVertical7.Height := 0;
    spVertical8.Height := 0;
  end;

  Application.ProcessMessages;

  { Label Colaborador }
  LeftLabelColaborador := 10;
  TopLabelColaborador := 20;

  { Imagem Visita }
  LeftImagemVisita := 175;
  TopImagemVisita := 5;

  Primeiro := True;

  with dmAgenda do
  begin
    qColaborador.Close;
    qColaborador.SQL.Clear;
    qColaborador.SQL.Add(' SELECT CASE UPPER(IDCRMUSUARIO) ' +
                         '          WHEN ' + QuotedStr(UpperCase(fMain.Usuario)) + ' THEN 1 ' +
                         '          ELSE 2 ' +
                         '        END AS INDICE, ' +
                         '        IDCRMCOLABORADOR, UPPER(IDCRMUSUARIO) IDCRMUSUARIO, APELIDO NOME, IDCRMFUNCAO ' +
                         '   FROM CRMCOLABORADOR ' +
                         '  WHERE ISNULL(RECEBEAGENDA, ''S'') = ''S'' ' +
                         '    AND ISNULL(ATIVO, ''N'') = ''S''  ');

    if lcbFuncao.Text <> '' then
      qColaborador.SQL.Add(' AND IDCRMFUNCAO = ' + lcbFuncao.KeyValue);

//    if UsuarioAlteraRatdeOutros = 'N' then
//      qColaborador.SQL.Add(' AND IDCRMCOLABORADOR IN (SELECT A.IDCRMCOLABORADOR FROM CRMCOLABORADOR A, CRMUSUARIO B WHERE A.IDCRMUSUARIO = B.CODUSUARIO AND ISNULL(B.ALTERARATUSUARIO, ''N'') = ''N'')')
//    else if cbSupervisor.Checked then
//      qColaborador.SQL.Add(' AND IDCRMCOLABORADOR IN (SELECT A.IDCRMCOLABORADOR FROM CRMCOLABORADOR A, CRMUSUARIO B WHERE A.IDCRMUSUARIO = B.CODUSUARIO AND ISNULL(B.ALTERARATUSUARIO, ''N'') = ''S'')');

    if Trim(DM.FiltroColaboradorGeral) <> '' then
      qColaborador.SQL.Add(' AND IDCRMCOLABORADOR IN (' + Copy(Trim(DM.FiltroColaboradorGeral), 2, Length(Trim(DM.FiltroColaboradorGeral)) - 2) + ')');

    if lcbFilial.Text <> '' then
      qColaborador.SQL.Add(' AND IDCRMFILIAL = ' + lcbFilial.KeyValue);

    if lcbCliente.Text <> '' then
      qColaborador.SQL.Add(' AND IDCRMCOLABORADOR IN ( SELECT IDCRMCOLABORADOR FROM CRMAGENDA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                                                                                              ' AND IDCRMAGENDASEMANA = ' + lcbSemana.KeyValue +
                                                                                              ' AND IDCRMCLIENTE = ' + lcbCliente.KeyValue + ')');
    if cbDisponivel.Checked then
      qColaborador.SQL.Add(' AND (IDCRMCOLABORADOR NOT IN (SELECT IDCRMCOLABORADOR FROM CRMAGENDA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                           '                                                                        AND IDCRMAGENDASEMANA = ' + IntToStr(IdAgendaSemana) + ') OR ' +
                           ' IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMAGENDA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                           '                                                                AND IDCRMAGENDASEMANA = ' + IntToStr(IdAgendaSemana) +
                           '                                                                AND ISNULL(IDCRMCLIENTE, '''') = '''')) ')
    else if cbAlocada.Checked then
      qColaborador.SQL.Add(' AND IDCRMCOLABORADOR IN (SELECT IDCRMCOLABORADOR FROM CRMAGENDA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                           '                                                                   AND IDCRMAGENDASEMANA = ' + IntToStr(IdAgendaSemana) +
                           '                                                                   AND ISNULL(IDCRMCLIENTE, '''') <> '''')');


    qColaborador.SQL.Add(' ORDER BY INDICE, APELIDO ');
    qColaborador.Open;

    lbTotalConsultores.Caption := IntToStr(qColaborador.RecordCount) + ' Consultor(es)';

    TotalVisita := 0;
    TotalAlocada := 0;

    while not qColaborador.Eof do
    begin
      LabelColaborador := TLabel.Create(Self);
      LabelColaborador.Parent := sbAgenda;
      LabelColaborador.Name := 'lbColaborador_' + qColaborador.FieldByName('IDCRMCOLABORADOR').AsString;
      LabelColaborador.Left := LeftLabelColaborador;
      LabelColaborador.Top := TopLabelColaborador - 5;
      LabelColaborador.Tag := 1;
      LabelColaborador.Transparent := True;
      LabelColaborador.AutoSize := False;
      LabelColaborador.Width := 135;
      LabelColaborador.Font.Size := 9;

      if (Primeiro) and (UpperCase(fMain.Usuario) = qColaborador.FieldByName('IDCRMUSUARIO').AsString) then
      begin
        LabelColaborador.Font.Color := $002626F4;
        Primeiro := False;
      end
      else
        LabelColaborador.Font.Color := $002B6C34;

      LabelColaborador.Font.Name := 'Arial';
      LabelColaborador.Font.Style := [fsBold];
      LabelColaborador.Caption := FormataNome(qColaborador.FieldByName('NOME').AsString);

      LabelFuncaoColaborador := TLabel.Create(Self);
      LabelFuncaoColaborador.Parent := sbAgenda;
      LabelFuncaoColaborador.Name := 'lbFuncaoColaborador_' + qColaborador.FieldByName('IDCRMCOLABORADOR').AsString;
      LabelFuncaoColaborador.Left := LeftLabelColaborador;
      LabelFuncaoColaborador.Top := TopLabelColaborador + 10;
      LabelFuncaoColaborador.Tag := 1;
      LabelFuncaoColaborador.Transparent := True;
      LabelFuncaoColaborador.AutoSize := False;
      LabelFuncaoColaborador.Width := 140;
      LabelFuncaoColaborador.Font.Size := 7;
      LabelFuncaoColaborador.Font.Color := clGrayText;
      LabelFuncaoColaborador.Font.Name := 'Arial';
      LabelFuncaoColaborador.Font.Style := [fsBold, fsItalic];
      LabelFuncaoColaborador.Caption := RetornaFuncao(qColaborador.FieldByName('IDCRMFUNCAO').AsInteger);

      Application.ProcessMessages;

      ShapeHorizontal := TShape.Create(Self);
      ShapeHorizontal.Parent := sbAgenda;
      ShapeHorizontal.Name := 'spColaborador_' + qColaborador.FieldByName('IDCRMCOLABORADOR').AsString;
      ShapeHorizontal.Left := 1;
      ShapeHorizontal.Top := TopLabelColaborador + 35;
      ShapeHorizontal.Tag := 1;
      ShapeHorizontal.Width := 1309;
      ShapeHorizontal.Height := 1;
      ShapeHorizontal.Pen.Color := $00B4B4B4;

      Application.ProcessMessages;
      
      spVertical1.Height := TopLabelColaborador + 35;
      spVertical2.Height := TopLabelColaborador + 35;
      spVertical3.Height := TopLabelColaborador + 35;
      spVertical4.Height := TopLabelColaborador + 35;
      spVertical5.Height := TopLabelColaborador + 35;
      spVertical6.Height := TopLabelColaborador + 35;
      spVertical7.Height := TopLabelColaborador + 35;
      spVertical8.Height := TopLabelColaborador + 35;

      Application.ProcessMessages;

      CarregaSemana;

      Application.ProcessMessages;

      TopImagemVisita := TopImagemVisita + 55;
      TopLabelColaborador := TopLabelColaborador + 55;
      qColaborador.Next;
    end;
  end;

  SumarizaAgenda;

  sbAgenda.Enabled := True;
end;

procedure TfVisaoAgenda.FormCreate(Sender: TObject);
begin
  PosicionaLabelDias;

  BloqueioFechamento := False;
  Application.CreateForm(TdmAgenda, dmAgenda);
  Application.CreateForm(TdmSMTP, dmSMTP);

  Mudou := False;
  ImagemPopUp := Nil;

  if UsuarioAlteraRatdeOutros = 'S' then
  begin
    cbSupervisor.Visible := True;
    lbSupervisor.Visible := True;
  end
  else
  begin
    cbSupervisor.Visible := False;
    lbSupervisor.Visible := False;
  end;

  with dmAgenda do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' UPDATE CRMAGENDASEMANA SET USUARIOBLOQUEIO = NULL WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND UPPER(USUARIOBLOQUEIO) = ' + QuotedStr(UpperCase(fMain.Usuario)));
    qAux.ExecSQL;
  end;
end;

procedure TfVisaoAgenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if UsuarioEditaAgenda then
    BloqueioEdicaoAgenda(fMain.Empresa, dmAgenda.IdAgendaSemana, False);

  fMain.DeletaMenu(fVisaoAgenda);

  if (fRelatorioComissao = Nil) and (fRelatorioDespesas = Nil) and (fRelatorioRepasse = Nil) and (fVisaoRat = Nil) then
    FreeAndNil(dmSMTP);

  FreeAndNil(dmAgenda);
  fVisaoAgenda := Nil;
  Action := caFree;
end;

procedure TfVisaoAgenda.btCarregaAgendaClick(Sender: TObject);
begin
  Mudou := False;

  ReiniciaContagemInatividade;

  if lcbSemana.Text = '' then
  begin
    Application.MessageBox('Favor informar a semana!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if BloqueioFechamento then
    Exit;

  if (UsuarioEditaAgenda) and (AgendaBloqueada(fMain.Empresa, dmAgenda.IdAgendaSemana)) then
  begin
    Application.MessageBox(PChar('Atenção esta semana está em edição pelo usuário ' + UsuarioBloqueio + '!'), 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  with dmAgenda do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' UPDATE CRMAGENDASEMANA SET USUARIOBLOQUEIO = NULL WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND UPPER(USUARIOBLOQUEIO) = ' + QuotedStr(UpperCase(fMain.Usuario)));
    qAux.ExecSQL;
  end;

  BloqueioFechamento := True;

  if (UsuarioEditaAgenda) and (StatusSemana(lcbSemana.KeyValue) = 'S') and (not AgendaBloqueada(fMain.Empresa, dmAgenda.IdAgendaSemana)) then
    BloqueioEdicaoAgenda(fMain.Empresa, dmAgenda.IdAgendaSemana, True);

  sbAgenda.OnMouseWheelUp := Nil;
  sbAgenda.OnMouseWheelDown := Nil;

  sbAgenda.SetFocus;

  CarregaAgenda;

  sbAgenda.SetFocus;

  sbAgenda.OnMouseWheelUp := sbAgendaMouseWheelUp;
  sbAgenda.OnMouseWheelDown := sbAgendaMouseWheelDown;

  BloqueioFechamento := False;
end;

procedure TfVisaoAgenda.FormShow(Sender: TObject);
begin
  Ajustatela( fVisaoAgenda );

  CarregaComboTipoSemana;

  CarregaComboSemana;

//  if Trim(DM.FiltroColaboradorGeral) <> '' then
//    edFiltroColaborador.Text := 'Filtro Ativo'
//  else
  DM.FiltroColaboradorGeral := '';
  edFiltroColaborador.Text := 'Todos';

  if UsuarioEditaAgenda then
  begin
    cbDisponivel.Visible := True;
    cbAlocada.Visible := True;
  end;

  lcbFilial.KeyValue := RetornaFilialColaboradorLogado;

  tmInatividade.Enabled := True;

  btCarregaAgenda.SetFocus;
end;

procedure TfVisaoAgenda.CarregaSemana;
var i : Integer;
begin
  { Label Colaborador }
  with dmAgenda do
    for i := 1 to 6 do
    begin
      Inc(TotalVisita);

      ImagemVisita := TImage.Create(Self);
      ImagemVisita.Parent := sbAgenda;
      ImagemVisita.Width := 45;
      ImagemVisita.Height := 45;
      ImagemVisita.Stretch := True;
      ImagemVisita.Name := 'imageVisita_' + IntToStr(i) + '_' + qColaborador.FieldByName('IDCRMCOLABORADOR').AsString;

      ImagemVisita.Top := TopImagemVisita;
      ImagemVisita.Left := LeftImagemVisita;
      ImagemVisita.Cursor := crHandPoint;
//      ImagemUnidade.OnContextPopup := ImageContextPopup;
      ImagemVisita.OnDblClick := imageVisitaDblClick;
      ImagemVisita.OnMouseMove := imageMouseMove;
      ImagemVisita.Transparent := True;
      ImagemVisita.Tag := 1;
      ImagemVisita.ShowHint := True;
      ImagemVisita.HelpKeyword := '';

      CarregaInfoVisita(i);

      LeftImagemVisita := LeftImagemVisita + 190;
    end;

  LeftImagemVisita := 175;
  Application.ProcessMessages;
end;

procedure TfVisaoAgenda.CarregaInfoVisita(Dia: Integer);
begin
  with dmAgenda do
  begin
    LabelEmpresa := TLabel.Create(Self);
    LabelEmpresa.Parent := sbAgenda;
    LabelEmpresa.Name := 'lbEmpresa_' + IntToStr(Dia) + '_' + qColaborador.FieldByName('IDCRMCOLABORADOR').AsString;
    LabelEmpresa.Left := LeftImagemVisita + 46;
    LabelEmpresa.Top := TopImagemVisita - 3;
    LabelEmpresa.Tag := 1;
    LabelEmpresa.Transparent := True;
    LabelEmpresa.AutoSize := False;
    LabelEmpresa.Width := 138;
    LabelEmpresa.Font.Size := 8;
    LabelEmpresa.Font.Name := 'Arial';
    LabelEmpresa.Font.Style := [fsBold];

    LabelProjeto := TLabel.Create(Self);
    LabelProjeto.Parent := sbAgenda;
    LabelProjeto.Name := 'lbProjeto_' + IntToStr(Dia) + '_' + qColaborador.FieldByName('IDCRMCOLABORADOR').AsString;
    LabelProjeto.Left := LeftImagemVisita + 46;
    LabelProjeto.Top := TopImagemVisita + 17;
    LabelProjeto.Tag := 1;
    LabelProjeto.Transparent := True;
    LabelProjeto.AutoSize := False;
    LabelProjeto.Width := 138;
    LabelProjeto.Font.Size := 6;
    LabelProjeto.Font.Name := 'Arial';
    LabelProjeto.Font.Color:= $00444444;
    LabelProjeto.Font.Style := [fsBold];
    LabelProjeto.Caption := '-';

    LabelTipo := TLabel.Create(Self);
    LabelTipo.Parent := sbAgenda;
    LabelTipo.Name := 'lbTipo_' + IntToStr(Dia) + '_' + qColaborador.FieldByName('IDCRMCOLABORADOR').AsString;
    LabelTipo.Left := LeftImagemVisita + 46;
    LabelTipo.Top := TopImagemVisita + 33;
    LabelTipo.Tag := 1;
    LabelTipo.Transparent := True;
    LabelTipo.AutoSize := False;
    LabelTipo.Width := 138;
    LabelTipo.Font.Size := 8;
    LabelTipo.Font.Color := $00573E33;
    LabelTipo.Font.Name := 'Arial';
    LabelTipo.Font.Style := [fsBold];

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMAGENDA ' +
                 '  WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 '    AND IDCRMAGENDASEMANA = ' + lcbSemana.KeyValue +
                 '    AND DIA = ' + IntToStr(Dia) +
                 '    AND IDCRMCOLABORADOR = ' + IntToStr(qColaborador.FieldByName('IDCRMCOLABORADOR').AsInteger));
    qAux.Open;

    if not qAux.IsEmpty then
    begin
      if qAux.FieldByName('IDCRMCLIENTE').AsString <> '' then
      begin
        { Existe Visita Cadastrada }
        Inc(TotalAlocada);

        if DiadeJogoBrasil(qAux.FieldByName('DATA').AsDateTime) then
          ImagemVisita.Picture.Assign(imgCopa.Picture.Bitmap)
        else
          ImagemVisita.Picture.Assign(imgOcupado.Picture.Bitmap);

        if UsuarioEditaAgenda then
          ImagemVisita.PopupMenu := PopupMenu1;

        if Trim(qAux.FieldByName('OBSERVACAO').Value) <> '' then
        begin
//          if qAux.FieldByName('IDCRMPROJETO').AsInteger <> 0 then
//            ImagemVisita.Hint := 'PROJETO - ' + BuscaInfoProjeto(qAux.FieldByName('IDCRMPROJETO').AsInteger) + #13 + #13 + qAux.FieldByName('OBSERVACAO').Value
//          else
          ImagemVisita.Hint := qAux.FieldByName('OBSERVACAO').Value;
        end;
//        else if qAux.FieldByName('IDCRMPROJETO').AsInteger <> 0 then
//          ImagemVisita.Hint := BuscaInfoProjeto(qAux.FieldByName('IDCRMPROJETO').AsInteger);

        LabelEmpresa.Caption := BuscaInfoCliente(qAux.FieldByName('IDCRMCLIENTE').AsInteger);

        LabelProjeto.Caption := BuscaInfoProjeto(qAux.FieldByName('IDCRMPROJETO').AsInteger);

        if qAux.FieldByName('TIPO').AsString = 'I' then
          LabelTipo.Caption := 'Interno'
        else
          LabelTipo.Caption := 'Externo';

        ImagemVisita.HelpKeyword := qAux.FieldByName('IDCRMAGENDA').AsString;
      end
      else
      begin
        ImagemVisita.HelpKeyword := qAux.FieldByName('IDCRMAGENDA').AsString;
        ImagemVisita.PopupMenu := Nil;

        qAux.Close;
        qAux.SQL.Clear;
        qAux.SQL.Add(' SELECT * FROM CRMAGENDASEMANA ' +
                     '  WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                     '    AND IDCRMAGENDASEMANA = ' + lcbSemana.KeyValue);
        qAux.Open;

        if Feriado(qAux.FieldByName('DATAINICIO').AsDateTime + (Dia - 1)) then
        begin
          ImagemVisita.Picture.Assign(imgFeriado.Picture.Bitmap);
          LabelEmpresa.Caption := 'FERIADO';
          LabelTipo.Caption := '-';
        end
        else
        begin
          ImagemVisita.Picture.Assign(imgLivre.Picture.Bitmap);
          LabelEmpresa.Caption := 'DISPONÍVEL';
          LabelTipo.Caption := '-';
        end;

        if DiadeJogoBrasil(qAux.FieldByName('DATAINICIO').AsDateTime + (Dia - 1)) then
          ImagemVisita.Picture.Assign(imgCopa.Picture.Bitmap);
      end;
    end
    else
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT * FROM CRMAGENDASEMANA ' +
                   '  WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   '    AND IDCRMAGENDASEMANA = ' + lcbSemana.KeyValue);
      qAux.Open;

      if Feriado(qAux.FieldByName('DATAINICIO').AsDateTime + (Dia - 1)) then
      begin
        ImagemVisita.Picture.Assign(imgFeriado.Picture.Bitmap);
        LabelEmpresa.Caption := 'FERIADO';
        LabelTipo.Caption := '-';
      end
      else
      begin
        ImagemVisita.Picture.Assign(imgLivre.Picture.Bitmap);
        LabelEmpresa.Caption := 'DISPONÍVEL';
        LabelTipo.Caption := '-';
      end;

      if DiadeJogoBrasil(qAux.FieldByName('DATAINICIO').AsDateTime + (Dia - 1)) then
        ImagemVisita.Picture.Assign(imgCopa.Picture.Bitmap);
    end;
  end;
end;

function TfVisaoAgenda.BuscaInfoCliente(IdCliente: Integer): String;
begin
  with dmAgenda do
  begin
    qAux2.Close;
    qAux2.SQL.Clear;
    qAux2.SQL.Add(' SELECT * FROM CRMCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCLIENTE = ' + IntToStr(IdCliente));
    qAux2.Open;

    Result := qAux2.FieldByName('NOMEAGENDA').AsString
  end;
end;

procedure TfVisaoAgenda.imageVisitaDblClick(Sender: TObject);
var Aux : String;
begin
  ReiniciaContagemInatividade;

  if not UsuarioEditaAgenda then
    Exit;

  if Mudou then
  begin
    Application.MessageBox('Favor carregar a semana selecionada para editar!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if StatusSemana(lcbSemana.KeyValue) = 'N' then
  begin
    Application.MessageBox('Semana já finalizada!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if StatusSemana(lcbSemana.KeyValue) = 'I' then
  begin
    Application.MessageBox('Semana já suprimida!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if AgendaBloqueada(fMain.Empresa, dmAgenda.IdAgendaSemana) then
  begin
    Application.MessageBox(PChar('Atenção esta semana está em edição pelo usuário ' + UsuarioBloqueio + '!'), 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  Aux := (Sender as TImage).Name;
  Delete(Aux, 1, Pos('_', Aux));

  with dmAgenda do
  begin
    ValorDiaSemana := StrToInt(Copy(Aux, 1, Pos('_', Aux) - 1));

    while Pos('_', Aux) <> 0 do
      Delete(Aux, 1, Pos('_', Aux));

    IdColaboradorAtual := StrToInt(Aux);

    if (Sender as TImage).HelpKeyword = '' then
    begin
      IdAgenda := PegaProximoID('CRMAGENDA', 'IDCRMAGENDA');
      (Sender as TImage).HelpKeyword := IntToStr(IdAgenda);

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' INSERT INTO CRMAGENDA( CODCOLIGADA, ' +
                                          ' IDCRMAGENDA, ' +
                                          ' IDCRMAGENDASEMANA, ' +
                                          ' IDCRMCOLABORADOR, ' +
                                          ' DIA, ' +
                                          ' USUARIOCRIACAO, ' +
                                          ' DATACRIACAO) VALUES ' +
                                          '( ' + IntToStr(fMain.Empresa) + ', ' +
                                                 IntToStr(IdAgenda) + ', ' +
                                                 IntToStr(IdAgendaSemana) + ', ' +
                                                 IntToStr(IdColaboradorAtual) + ', ' +
                                                 IntToStr(ValorDiaSemana) + ', ' +
                                                 QuotedStr(fMain.Usuario) + ', ' +
                                                 QuotedStr(FormatDateTime('YYYY-MM-DD', Now)) + ')');
      qAux.ExecSQL;
    end
    else
      IdAgenda := StrToInt((Sender as TImage).HelpKeyword);

  end;
  
  Application.CreateForm(TfCadastroAgenda, fCadastroAgenda);

  if (Sender as TImage).HelpKeyword <> '' then
    fCadastroAgenda.CarregaAgenda := True;

  fCadastroAgenda.ShowModal;
end;

procedure TfVisaoAgenda.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) and (BloqueioFechamento = False) then
  begin
    if pnlSemana.Visible then
      btSairSemanaClick(Nil)
    else if pnlCorpoEmail.Visible then
      btSairEmailClick(Nil)
    else
      Close;
  end;
end;

procedure TfVisaoAgenda.lcbSemanaChange(Sender: TObject);
begin
  Mudou := True;

  PosicionaLabelDias;
  
  ReiniciaContagemInatividade;

  if Trim(lcbSemana.Text) <> '' then
    dmAgenda.IdAgendaSemana := lcbSemana.KeyValue
  else
    dmAgenda.IdAgendaSemana := 0;

  ChecaBotoes;
end;

procedure TfVisaoAgenda.btFiltroColaboradorClick(Sender: TObject);
begin
  ReiniciaContagemInatividade;

  Application.CreateForm(TfFiltroColaborador, fFiltroColaborador);
  fFiltroColaborador.Tipo := 'GERAL';
  fFiltroColaborador.ShowModal;

  if Trim(DM.FiltroColaboradorGeral) <> '' then
    edFiltroColaborador.Text := 'Filtro Ativo'
  else
    edFiltroColaborador.Text := 'Todos';
end;

procedure TfVisaoAgenda.CarregaComboSemana;
var i : Integer;
begin
  with dmAgenda do
  begin
    for i := Pred(fVisaoAgenda.ComponentCount) downto 0  do
    begin
      if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TImage) and ((fVisaoAgenda.Components[i] as TImage).Tag <> 0) then
        (fVisaoAgenda.Components[i] as TImage).Destroy
      else if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TLabel) and ((fVisaoAgenda.Components[i] as TLabel).Tag <> 0) then
        (fVisaoAgenda.Components[i] as TLabel).Destroy
      else if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TShape) and ((fVisaoAgenda.Components[i] as TShape).Tag <> 0) then
        (fVisaoAgenda.Components[i] as TShape).Destroy;

      spVertical1.Height := 0;
      spVertical2.Height := 0;
      spVertical3.Height := 0;
      spVertical4.Height := 0;
      spVertical5.Height := 0;
      spVertical6.Height := 0;
      spVertical7.Height := 0;
      spVertical8.Height := 0;

      Application.ProcessMessages;
    end;

    TotalVisita := 0;
    TotalAlocada := 0;
    SumarizaAgenda;
    lbTotalConsultores.Caption := '0 Consultor(es)';

    lcbSemana.KeyValue := -1;

    Application.ProcessMessages;

    qSemana.Close;
    qSemana.SQL.Clear;
    qSemana.SQL.Add(sqlSemana);

    if cbTipoSemana.ItemIndex = 0 then
      qSemana.SQL.Add(' AND FLAGATIVA IN (''S'', ''N'') ')
    else if cbTipoSemana.ItemIndex = 1 then
      qSemana.SQL.Add(' AND FLAGATIVA = ''S'' ')
    else if cbTipoSemana.ItemIndex = 2 then
      qSemana.SQL.Add(' AND FLAGATIVA = ''N'' ')
    else if cbTipoSemana.ItemIndex = 3 then
      qSemana.SQL.Add(' AND FLAGATIVA = ''I'' ');

    qSemana.SQL.Add(' ORDER BY DATAINICIO ');
    qSemana.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
    qSemana.Open;
  end;
end;

procedure TfVisaoAgenda.btFinalizaSemanaClick(Sender: TObject);
var Aux : Integer;
begin
  ReiniciaContagemInatividade;

  if Application.MessageBox('Confirma a finalização desta semana?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    with dmAgenda do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMAGENDASEMANA SET FLAGATIVA = ''N'' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMAGENDASEMANA = ' + lcbSemana.KeyValue);
      qAux.ExecSQL;

      Application.MessageBox('Semana finalizada com sucesso!', 'CRMi', MB_ICONINFORMATION);
    end;

    Aux := lcbSemana.KeyValue;
    cbTipoSemana.ItemIndex := 2;
    lcbSemana.KeyValue := Aux;
    lcbSemanaChange(Nil);

    btEnviarEmailClick(Nil);
  end;
end;

procedure TfVisaoAgenda.btReabrirSemanaClick(Sender: TObject);
var Aux : Integer;
begin
  ReiniciaContagemInatividade;

  if Application.MessageBox('Confirma a reabertura desta semana?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    with dmAgenda do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMAGENDASEMANA SET FLAGATIVA = ''S'' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMAGENDASEMANA = ' + lcbSemana.KeyValue);
      qAux.ExecSQL;

      Application.MessageBox('Semana reaberta com sucesso!', 'CRMi', MB_ICONINFORMATION);
    end;

    Aux := lcbSemana.KeyValue;
    cbTipoSemana.ItemIndex := 1;
    lcbSemana.KeyValue := Aux;
    lcbSemanaChange(Nil);
  end;
end;

procedure TfVisaoAgenda.btExcluiSemanaClick(Sender: TObject);
var i : Integer;
begin
  ReiniciaContagemInatividade;

  if Application.MessageBox('Confirma a exclusão desta semana?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    with dmAgenda do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' DELETE FROM CRMAGENDA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMAGENDASEMANA = ' + lcbSemana.KeyValue);
      qAux.ExecSQL;

      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' DELETE FROM CRMAGENDASEMANA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMAGENDASEMANA = ' + lcbSemana.KeyValue);
      qAux.ExecSQL;

      for i := Pred(fVisaoAgenda.ComponentCount) downto 0  do
      begin
        if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TImage) and ((fVisaoAgenda.Components[i] as TImage).Tag <> 0) then
          (fVisaoAgenda.Components[i] as TImage).Destroy
        else if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TLabel) and ((fVisaoAgenda.Components[i] as TLabel).Tag <> 0) then
          (fVisaoAgenda.Components[i] as TLabel).Destroy
        else if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TShape) and ((fVisaoAgenda.Components[i] as TShape).Tag <> 0) then
          (fVisaoAgenda.Components[i] as TShape).Destroy;

        spVertical1.Height := 0;
        spVertical2.Height := 0;
        spVertical3.Height := 0;
        spVertical4.Height := 0;
        spVertical5.Height := 0;
        spVertical6.Height := 0;
        spVertical7.Height := 0;
        spVertical8.Height := 0;

        Application.ProcessMessages;
      end;

      cbTipoSemana.ItemIndex := 0;
      CarregaComboSemana;

      Application.MessageBox('Semana excluída com sucesso!', 'CRMi', MB_ICONINFORMATION);
    end;
  end;
end;

procedure TfVisaoAgenda.SumarizaAgenda;
begin
  if Trim(lcbFilial.Text) <> '' then
    lbFilial.Caption := 'Filial - ' + lcbFilial.Text
  else
    lbFilial.Caption := 'Todas as Filiais';

  lbTotalVisitas.Caption := 'Total de ' + IntToStr(TotalVisita) + ' Visita(s)';
  lbTotalAlocadas.Caption := IntToStr(TotalAlocada) + ' Visita(s) alocada(s)';
  lbTotalDisponiveis.Caption := IntToStr(TotalVisita - TotalAlocada) + ' Visita(s) disponível(is)';

  Application.ProcessMessages;
end;

procedure TfVisaoAgenda.cbTipoSemanaChange(Sender: TObject);
begin
  ReiniciaContagemInatividade;
  CarregaComboSemana;
end;

procedure TfVisaoAgenda.btSairSemanaClick(Sender: TObject);
begin
  pnlSemana.Visible := False;
end;

procedure TfVisaoAgenda.btOkSemanaClick(Sender: TObject);
var IdAux : Integer;
begin
  if DayOfWeek(dtInicio.Date) <> 2 then
  begin
    Application.MessageBox('Favor informar um dia que seja segunda feira!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  with dmAgenda do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMAGENDASEMANA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND DATAINICIO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)));
    qAux.Open;

    if not qAux.IsEmpty then
    begin
      Application.MessageBox('Semana já cadastrada!', 'CRMi', MB_ICONWARNING);
      Exit;
    end;

    IdAux := PegaProximoID('CRMAGENDASEMANA', 'IDCRMAGENDASEMANA');

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' INSERT INTO CRMAGENDASEMANA(CODCOLIGADA, ' +
                                             ' IDCRMAGENDASEMANA, ' +
                                             ' DESCRICAO, ' +
                                             ' FLAGATIVA, ' +
                                             ' USUARIOCRIACAO, ' +
                                             ' DATACRIACAO, ' +
                                             ' DATAINICIO) VALUES (' +
                                               IntToStr(fMain.Empresa) + ', ' +
                                               IntToStr(IdAux) + ', ' +
                                               QuotedStr(edDescricao.Text) + ', ' +
                                               QuotedStr('S') + ', ' +
                                               QuotedStr(fMain.Usuario) + ', ' +
                                               QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ', ' +
                                               QuotedStr(FormatDateTime('YYYY-MM-DD', dtInicio.Date)) + ')');
    qAux.ExecSQL;

    with fVisaoAgenda do
    begin
      cbTipoSemana.ItemIndex := 0;
      CarregaComboSemana;
      lcbSemana.KeyValue := IdAux;
      btSairSemanaClick(Nil);
      btCarregaAgendaClick(Nil);
    end;
  end;
end;

procedure TfVisaoAgenda.dtInicioChange(Sender: TObject);
var Mes : String;
begin
  case StrToInt(FormatDateTime('MM', dtInicio.Date)) of
    1 : Mes := 'Janeiro';
    2 : Mes := 'Fevereiro';
    3 : Mes := 'Março';
    4 : Mes := 'Abril';
    5 : Mes := 'Maio';
    6 : Mes := 'Junho';
    7 : Mes := 'Julho';
    8 : Mes := 'Agosto';
    9 : Mes := 'Setembro';
    10 : Mes := 'Outubro';
    11 : Mes := 'Novembro';
    12 : Mes := 'Dezembro';
  end;

  edDescricao.Text := 'Semana ' + FormatDateTime('DD', dtInicio.Date) + ' de ' + Mes;
end;

procedure TfVisaoAgenda.btInsereSemanaClick(Sender: TObject);
begin
  ReiniciaContagemInatividade;

  pnlSemana.Top := Round(fVisaoAgenda.Height / 2) - Round(pnlSemana.Height / 2) - 20;
  pnlSemana.Left := Round(fVisaoAgenda.Width / 2) - Round(pnlSemana.Width / 2);
  pnlSemana.Visible := true;

  dtInicio.SetFocus;
end;

procedure TfVisaoAgenda.ChecaBotoes;
begin
  btFinalizaSemana.Enabled := False;
  btReabrirSemana.Enabled := False;
  btExcluiSemana.Enabled := False;
  btEsconderSemana.Enabled := False;
  btEnviarEmail.Enabled := False;
  lbStatusSemana.Caption := '';

  if not UsuarioEditaAgenda then
  begin
    if StatusSemana(lcbSemana.KeyValue) = 'S' then
      lbStatusSemana.Caption := 'Semana Aberta'
    else if StatusSemana(lcbSemana.KeyValue) = 'N' then
      lbStatusSemana.Caption := 'Semana Finalizada'
    else if StatusSemana(lcbSemana.KeyValue) = 'I' then
      lbStatusSemana.Caption := 'Semana Suprimida';

    btInsereSemana.Enabled := False;
    Exit;
  end;

  if Trim(lcbSemana.Text) <> '' then
  begin
    if StatusSemana(lcbSemana.KeyValue) = 'S' then
    begin
      btFinalizaSemana.Enabled := True;
      btReabrirSemana.Enabled := False;
      btExcluiSemana.Enabled := True;
      btEnviarEmail.Enabled := False;
      lbStatusSemana.Caption := 'Semana Aberta';
    end
    else if StatusSemana(lcbSemana.KeyValue) = 'N' then
    begin
      btFinalizaSemana.Enabled := False;
      btReabrirSemana.Enabled := True;
      btExcluiSemana.Enabled := True;
      btEnviarEmail.Enabled := True;

      if UsuarioEditaAgenda then
        btEsconderSemana.Enabled := True;

      lbStatusSemana.Caption := 'Semana Finalizada';
    end
    else if StatusSemana(lcbSemana.KeyValue) = 'I' then
    begin
      btFinalizaSemana.Enabled := False;
      btReabrirSemana.Enabled := True;
      btExcluiSemana.Enabled := True;
      btEsconderSemana.Enabled := False;
      btEnviarEmail.Enabled := True;

      lbStatusSemana.Caption := 'Semana Suprimida';
    end;
  end;

  Application.ProcessMessages;
end;

function TfVisaoAgenda.StatusSemana(IdSemana: Integer): String;
begin
  with dmAgenda do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMAGENDASEMANA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMAGENDASEMANA = ' + IntToStr(IdSemana));
    qAux.Open;

    Result := qAux.FieldByName('FLAGATIVA').AsString;
  end;
end;

procedure TfVisaoAgenda.CarregaComboTipoSemana;
begin
  cbTipoSemana.OnChange := Nil;

  cbTipoSemana.Items.Clear;
  cbTipoSemana.Items.Add('Todas');
  cbTipoSemana.Items.Add('Abertas');
  cbTipoSemana.Items.Add('Finalizadas');

  if UsuarioEditaAgenda then
    cbTipoSemana.Items.Add('Invisíveis');

  cbTipoSemana.ItemIndex := 0;

  cbTipoSemana.OnChange := cbTipoSemanaChange;
end;

procedure TfVisaoAgenda.btEsconderSemanaClick(Sender: TObject);
var Aux : Integer;
begin
  ReiniciaContagemInatividade;

  if Application.MessageBox('Confirma suprimir esta semana?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    with dmAgenda do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' UPDATE CRMAGENDASEMANA SET FLAGATIVA = ''I'' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMAGENDASEMANA = ' + lcbSemana.KeyValue);
      qAux.ExecSQL;

      Application.MessageBox('Processo realizado com sucesso!', 'CRMi', MB_ICONINFORMATION);
    end;

    Aux := lcbSemana.KeyValue;
    cbTipoSemana.ItemIndex := 3;
    lcbSemana.KeyValue := Aux;
    lcbSemanaChange(Nil);
  end;
end;

procedure TfVisaoAgenda.edFiltroColaboradorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    DM.FiltroColaboradorGeral := '';
    edFiltroColaborador.Text := 'Todos';
  end;
end;

procedure TfVisaoAgenda.btEnviarEmailClick(Sender: TObject);
begin
  ReiniciaContagemInatividade;

  if Application.MessageBox('Deseja enviar a agenda via email?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    memEmail.Lines.Clear;
    pnlCorpoEmail.Top := Round(fVisaoAgenda.Height / 2) - Round(pnlCorpoEmail.Height / 2) - 20;
    pnlCorpoEmail.Left := Round(fVisaoAgenda.Width / 2) - Round(pnlCorpoEmail.Width / 2);
    pnlCorpoEmail.Visible := true;
    memEmail.SetFocus;
  end;
end;

function TfVisaoAgenda.Feriado(Data: TDate): Boolean;
begin
  with dmAgenda do
  begin
    Result := False;

    qAux2.Close;
    qAux2.SQL.Clear;
    qAux2.SQL.Add('SELECT * FROM CRMFERIADO WHERE DATA = ' + QuotedStr(FormatDateTime('YYYY-MM-DD', Data)));
    qAux2.Open;

    if qAux2.IsEmpty then
    begin
      qAux2.Close;
      qAux2.SQL.Clear;
      qAux2.SQL.Add('SELECT * FROM CRMFERIADO WHERE FERIADOANUAL = ''S'' ');
      qAux2.Open;

      while not QAux2.Eof do
      begin
        if FormatDateTime('MM-DD', Data) = FormatDateTime('MM-DD', QAux2.FieldByName('DATA').Value) then
        begin
          Result := True;
          Break;
        end;

        QAux2.Next;
      end;
    end
    else
      Result := True;
  end;
end;

procedure TfVisaoAgenda.btOkEmailClick(Sender: TObject);
begin
  pnlCorpoEmail.Visible := False;
  dmSMTP.MandaEmailAgenda(lcbSemana.KeyValue);
end;

procedure TfVisaoAgenda.btSairEmailClick(Sender: TObject);
begin
  pnlCorpoEmail.Visible := False;
end;

function TfVisaoAgenda.AgendaBloqueada(Coligada,
  IdCRMAgenda: Integer): Boolean;
begin
  with dmAgenda do
  begin
    UsuarioBloqueio := '';

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMAGENDASEMANA WHERE CODCOLIGADA = ' + IntToStr(Coligada) + ' AND IDCRMAGENDASEMANA = ' + IntToStr(IdCRMAgenda) +
                 ' AND ISNULL(USUARIOBLOQUEIO, '''') <> '''' AND UPPER(USUARIOBLOQUEIO) <> ' + QuotedStr(UpperCase(fMain.Usuario)));
    qAux.Open;

    UsuarioBloqueio := UpperCase(qAux.FieldByName('USUARIOBLOQUEIO').AsString);

    Result := not qAux.IsEmpty;
  end;
end;

function TfVisaoAgenda.UsuarioEditaAgenda: Boolean;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add('SELECT EDITAAGENDA FROM CRMUSUARIO WHERE UPPER(CODUSUARIO) = ' + QuotedStr(UpperCase(fMain.Usuario)));
    QAux.Open;

    Result := QAux.FieldByName('EDITAAGENDA').AsString = 'S';
  end;
end;

procedure TfVisaoAgenda.cbAlocadaClick(Sender: TObject);
begin
  if cbAlocada.Checked then
    cbDisponivel.Checked := False;
end;

procedure TfVisaoAgenda.cbDisponivelClick(Sender: TObject);
begin
  if cbDisponivel.Checked then
    cbAlocada.Checked := False;
end;

procedure TfVisaoAgenda.FormMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  ReiniciaContagemInatividade;
end;

procedure TfVisaoAgenda.tmInatividadeTimer(Sender: TObject);
begin
  if UsuarioEditaAgenda then
    fVisaoAgenda.Close;
end;

procedure TfVisaoAgenda.ReiniciaContagemInatividade;
begin
  tmInatividade.Enabled := False;
  tmInatividade.Enabled := True;
end;

procedure TfVisaoAgenda.sbAgendaMouseWheelUp(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  with sbAgenda.VertScrollBar do
  begin
    if (Position >= 0) then
      Position := Position - Increment
    else
      Position := 0;
  end;
end;

procedure TfVisaoAgenda.sbAgendaMouseWheelDown(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  with sbAgenda.VertScrollBar do
  begin
    if (Position <= Range) then
      Position := Position + Increment
    else
      Position := Range;
  end;
end;

procedure TfVisaoAgenda.sbAgendaClick(Sender: TObject);
begin
  if not sbAgenda.Focused then
    sbAgenda.SetFocus;
end;

procedure TfVisaoAgenda.Replicar1Click(Sender: TObject);
begin
  if Application.MessageBox('Deseja replicar as' + #13 +
                            'visitas a partir deste dia?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = ID_YES then
    ReplicaAgenda;
end;

procedure TfVisaoAgenda.ReplicaAgenda;
var Aux : String;
    i, Contador : Integer;
    DataAux : TDate;
begin
  ReiniciaContagemInatividade;

  if Mudou then
  begin
    Application.MessageBox('Favor carregar a semana selecionada para editar!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if StatusSemana(lcbSemana.KeyValue) = 'N' then
  begin
    Application.MessageBox('Semana já finalizada!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if StatusSemana(lcbSemana.KeyValue) = 'I' then
  begin
    Application.MessageBox('Semana já suprimida!', 'CRMi', MB_ICONWARNING);
    Exit;
  end
  else if AgendaBloqueada(fMain.Empresa, dmAgenda.IdAgendaSemana) then
  begin
    Application.MessageBox(PChar('Atenção esta Semana está em edição pelo usuário ' + UsuarioBloqueio + '!'), 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  Aux := (ImagemPopUp as TImage).Name;
  Delete(Aux, 1, Pos('_', Aux));

  with dmAgenda do
  begin
    ValorDiaSemana := StrToInt(Copy(Aux, 1, Pos('_', Aux) - 1));

    while Pos('_', Aux) <> 0 do
      Delete(Aux, 1, Pos('_', Aux));

    IdColaboradorAtual := StrToInt(Aux);

    if (ImagemPopUp as TImage).HelpKeyword <> '' then
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT * FROM CRMAGENDA WHERE IDCRMAGENDA = ' + (ImagemPopUp as TImage).HelpKeyword + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      qAux.Open;

      DataAux := qAux.FieldByName('DATA').AsDateTime;
      Contador := 0;

      { Replica }
      for i := (ValorDiaSemana) to 5 do
      begin
        if not Feriado(DataAux + Contador) then
        begin
          IdAgenda := PegaProximoID('CRMAGENDA', 'IDCRMAGENDA');

          qAux2.Close;
          qAux2.SQL.Clear;
          qAux2.SQL.Add(' DELETE FROM CRMAGENDA ' +
                        '  WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                        '    AND IDCRMAGENDASEMANA = ' + IntToStr(IdAgendaSemana) +
                        '    AND IDCRMCOLABORADOR = ' + IntToStr(IdColaboradorAtual) +
                        '    AND DIA = ' + IntToStr(i));
          qAux2.ExecSQL;

          qAux2.Close;
          qAux2.SQL.Clear;
          qAux2.SQL.Add(' INSERT INTO CRMAGENDA( CODCOLIGADA, ' +
                                               ' IDCRMAGENDA, ' +
                                               ' IDCRMAGENDASEMANA, ' +
                                               ' IDCRMCOLABORADOR, ' +
                                               ' IDCRMCLIENTE, ' +
                                               ' IDCRMPROJETO, ' +
                                               ' TIPO, ' +
                                               ' DATA, ' +
                                               ' DIA, ' +
                                               ' OBSERVACAO, ' +
                                               ' USUARIOCRIACAO, ' +
                                               ' DATACRIACAO) VALUES ' +
                                               '( ' + IntToStr(fMain.Empresa) + ', ' +
                                                      IntToStr(IdAgenda) + ', ' +
                                                      IntToStr(IdAgendaSemana) + ', ' +
                                                      IntToStr(IdColaboradorAtual) + ', ' +
                                                      qAux.FieldByName('IDCRMCLIENTE').AsString + ', ' +
                                                      qAux.FieldByName('IDCRMPROJETO').AsString + ', ' +
                                                      QuotedStr(qAux.FieldByName('TIPO').AsString) + ', ' +
                                                      QuotedStr(FormatDateTime('YYYY-MM-DD', qAux.FieldByName('DATA').AsDateTime + (Contador))) + ', ' +
                                                      IntToStr(i) + ', ' +
                                                      QuotedStr(Trim(qAux.FieldByName('OBSERVACAO').AsString)) + ', ' +
                                                      QuotedStr(fMain.Usuario) + ', ' +
                                                      QuotedStr(FormatDateTime('YYYY-MM-DD', Now)) + ')');
          qAux2.ExecSQL;

          Inc(Contador);
        end
        else
          Inc(Contador);
      end ;

      btCarregaAgendaClick(Nil);
    end
    else
      Application.MessageBox(PChar('Não foi possível realizar o processo!' + #13 +
                                   'Favor contatar o administrador do sistema.'), 'CRMi', MB_ICONWARNING);

  end;
end;

procedure TfVisaoAgenda.imageMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  ImagemPopUp := (Sender as TImage);
end;

function TfVisaoAgenda.RetornaFuncao(IdFuncao: Integer): String;
begin
  with dmAgenda do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMFUNCAO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMFUNCAO = ' + IntToStr(IdFuncao));
    qAux.Open;

    if not qAux.IsEmpty then
      Result := qAux.FieldByName('DESCRICAO').AsString
    else
      Result := '-';
  end;
end;

function TfVisaoAgenda.BuscaInfoProjeto(IdProjeto: Integer): String;
begin
  with dmAgenda do
  begin
    qAux2.Close;
    qAux2.SQL.Clear;
    qAux2.SQL.Add(' SELECT * FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMPROJETO = ' + IntToStr(IdProjeto));
    qAux2.Open;

    if not qAux2.IsEmpty then
      Result := qAux2.FieldByName('NOME').AsString
    else
      Result := '-';
  end;
end;

procedure TfVisaoAgenda.PosicionaLabelDias;
begin
  if lcbSemana.Text = '' then
  begin
    lbSegunda.Caption := 'Segunda';
    lbTerca.Caption := 'Terça';
    lbQuarta.Caption := 'Quarta';
    lbQuinta.Caption := 'Quinta';
    lbSexta.Caption := 'Sexta';
    lbSabado.Caption := 'Sábado';
  end
  else
  begin
    with dmAgenda do
    begin
      lbSegunda.Caption := 'Segunda - Dia ' + FormatDateTime('DD/MM', qSemanaDATAINICIO.AsDateTime);
      lbTerca.Caption := 'Terça - Dia ' + FormatDateTime('DD/MM', qSemanaDATAINICIO.AsDateTime + 1);
      lbQuarta.Caption := 'Quarta - Dia ' + FormatDateTime('DD/MM', qSemanaDATAINICIO.AsDateTime + 2);
      lbQuinta.Caption := 'Quinta - Dia ' + FormatDateTime('DD/MM', qSemanaDATAINICIO.AsDateTime + 3);
      lbSexta.Caption := 'Sexta - Dia ' + FormatDateTime('DD/MM', qSemanaDATAINICIO.AsDateTime + 4);
      lbSabado.Caption := 'Sábado - Dia ' + FormatDateTime('DD/MM', qSemanaDATAINICIO.AsDateTime + 5);
    end;
  end;
end;

procedure TfVisaoAgenda.ScrollBox1ConstrainedResize(Sender: TObject;
  var MinWidth, MinHeight, MaxWidth, MaxHeight: Integer);
begin
  sbAgenda.HorzScrollBar.Position := ScrollBox1.HorzScrollBar.Position;
end;

procedure TfVisaoAgenda.sbAgendaConstrainedResize(Sender: TObject;
  var MinWidth, MinHeight, MaxWidth, MaxHeight: Integer);
begin
  ScrollBox1.HorzScrollBar.Position := sbAgenda.HorzScrollBar.Position;
end;

end.
