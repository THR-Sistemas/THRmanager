unit uCadastroAgenda;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DBCtrls, StdCtrls, JvExControls, JvDBLookup, Mask, JvExMask,
  JvToolEdit, JvDBControls, ExtCtrls, AdvGlowButton, AdvToolBar;

type
  TfCadastroAgenda = class(TForm)
    Panel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btSalvar: TAdvGlowButton;
    btSair: TAdvGlowButton;
    Panel1: TPanel;
    RxLabel1: TLabel;
    Label1: TLabel;
    dtData: TJvDBDateEdit;
    lcbColaborador: TJvDBLookupCombo;
    Label2: TLabel;
    cbTipoVisita: TComboBox;
    Label3: TLabel;
    lcbCliente: TJvDBLookupCombo;
    Label4: TLabel;
    memObs: TMemo;
    btCancelar: TAdvGlowButton;
    Label5: TLabel;
    lcbProjeto: TJvDBLookupCombo;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btSairClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure AtualizaAgenda(Tipo: String);
    procedure FormCreate(Sender: TObject);
    procedure memObsKeyPress(Sender: TObject; var Key: Char);
    procedure btCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure lcbClienteChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    CarregaAgenda : Boolean;
  end;

var
  fCadastroAgenda: TfCadastroAgenda;

implementation

uses udmAgenda, uMain, DB, uFuncCustom, uVisaoAgenda;

{$R *.dfm}

procedure TfCadastroAgenda.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
    btSairClick(Nil);
end;

procedure TfCadastroAgenda.btSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfCadastroAgenda.FormShow(Sender: TObject);
begin
  memObs.Lines.Clear;

  with dmAgenda do
  begin
    dtData.Date := qSemana.FieldByName('DATAINICIO').Value + (ValorDiaSemana - 1);

    lcbColaborador.KeyValue := IdColaboradorAtual;
  end;

  if CarregaAgenda then
  begin
    with dmAgenda do
    begin
      qAux.Close;
      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT * FROM CRMAGENDA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                   ' AND IDCRMAGENDASEMANA = ' + IntToStr(dmAgenda.IdAgendaSemana) +
                   ' AND IDCRMCOLABORADOR = ' + IntToStr(dmAgenda.IdColaboradorAtual) +
                   ' AND DIA = ' + IntToStr(dmAgenda.ValorDiaSemana));
      qAux.Open;

      if qAux.FieldByName('TIPO').AsString = 'I' then
        cbTipoVisita.ItemIndex := 1
      else
        cbTipoVisita.ItemIndex := 0;

      lcbCliente.KeyValue := qAux.FieldByName('IDCRMCLIENTE').AsInteger;
      lcbProjeto.KeyValue := qAux.FieldByName('IDCRMPROJETO').AsInteger;

      if Trim(qAux.FieldByName('OBSERVACAO').Value) <> '' then
        memObs.Lines.Add(qAux.FieldByName('OBSERVACAO').Value);
    end;
  end;

  cbTipoVisita.SetFocus;
end;

procedure TfCadastroAgenda.btSalvarClick(Sender: TObject);
var Tipo : String;
begin
  if Trim(lcbCliente.Text) = '' then
  begin
    Application.MessageBox('Favor informar o Cliente!', 'CRMi', MB_ICONWARNING);
    Abort;
  end
  else if Trim(lcbProjeto.Text) = '' then
  begin
    Application.MessageBox('Favor informar o Projeto!', 'CRMi', MB_ICONWARNING);
    Abort;
  end;

  if cbTipoVisita.ItemIndex = 1 then
    Tipo := 'I'
  else
    Tipo := 'E';

  if Trim(memObs.Lines.Text) <> '' then
    memObs.Lines.Text := UpperCase(memObs.Lines.Text);

  with dmAgenda do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' DELETE FROM CRMAGENDA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND IDCRMAGENDASEMANA = ' + IntToStr(dmAgenda.IdAgendaSemana) +
                 ' AND IDCRMCOLABORADOR = ' + IntToStr(dmAgenda.IdColaboradorAtual) +
                 ' AND DIA = ' + IntToStr(dmAgenda.ValorDiaSemana));
    qAux.ExecSQL;

    dmAgenda.IdAgenda := PegaProximoID('CRMAGENDA', 'IDCRMAGENDA');

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' INSERT INTO CRMAGENDA( CODCOLIGADA, ' +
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
                                        ' DATACRIACAO, ' +
                                        ' USUARIOALTERACAO, ' +
                                        ' DATAALTERACAO) VALUES ' +
                                        '( ' + IntToStr(fMain.Empresa) + ', ' +
                                               IntToStr(IdAgenda) + ', ' +
                                               IntToStr(IdAgendaSemana) + ', ' +
                                               IntToStr(IdColaboradorAtual) + ', ' +
                                               IntToStr(lcbCliente.KeyValue) + ', ' +
                                               IntToStr(lcbProjeto.KeyValue) + ', ' +
                                               QuotedStr(Tipo) + ', ' +
                                               QuotedStr(FormatDateTime('YYYY-MM-DD', dtData.Date)) + ', ' +
                                               IntToStr(ValorDiaSemana) + ', ' +
                                               QuotedStr(memObs.Text) + ', ' +
                                               QuotedStr(fMain.Usuario) + ', ' +
                                               QuotedStr(FormatDateTime('YYYY-MM-DD', Now)) + ', ' +
                                               QuotedStr(fMain.Usuario) + ', ' +
                                               QuotedStr(FormatDateTime('YYYY-MM-DD', Now)) + ')');
    qAux.ExecSQL;

(*    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' UPDATE CRMAGENDA SET IDCRMCLIENTE = ' + IntToStr(lcbCliente.KeyValue) + ', ' +
                                        ' TIPO = ' + QuotedStr(Tipo) + ', ' +
                                        ' OBSERVACAO = ' + QuotedStr(memObs.Text) + ', ' +
                                        ' USUARIOALTERACAO = ' + QuotedStr(fMain.Usuario) + ', ' +
                                        ' DATAALTERACAO = ' + QuotedStr(FormatDateTime('YYYY-MM-DD', Now)) + 
                 ' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMAGENDASEMANA = ' + IntToStr(IdAgendaSemana) + ' AND IDCRMAGENDA = ' + IntToStr(IdAgenda));

    qAux.ExecSQL;*)

    Inc(fVisaoAgenda.TotalAlocada);
  end;

  AtualizaAgenda('INSERÇÃO');

  fVisaoAgenda.SumarizaAgenda;

  btSairClick(Nil);
end;

procedure TfCadastroAgenda.AtualizaAgenda(Tipo: String);
var i : Integer;
begin
  for i := Pred(fVisaoAgenda.ComponentCount) downto 0  do
  begin
    if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TImage) and ((fVisaoAgenda.Components[i] as TImage).Tag <> 0) and ((fVisaoAgenda.Components[i] as TImage).Name = 'imageVisita_' + IntToStr(dmAgenda.ValorDiaSemana) + '_' + IntToStr(dmAgenda.IdColaboradorAtual)) then
    begin
      if Tipo = 'INSERÇÃO' then
      begin
        if dmAgenda.DiadeJogoBrasil(dtData.Date) then
          (fVisaoAgenda.Components[i] as TImage).Picture.Assign(fVisaoAgenda.imgCopa.Picture.Bitmap)
        else
          (fVisaoAgenda.Components[i] as TImage).Picture.Assign(fVisaoAgenda.imgOcupado.Picture.Bitmap);

        if Trim(memObs.Text) <> '' then
          (fVisaoAgenda.Components[i] as TImage).Hint := Trim(memObs.Text);
//          (fVisaoAgenda.Components[i] as TImage).Hint := 'PROJETO - ' + fVisaoAgenda.BuscaInfoProjeto(lcbProjeto.KeyValue) + #13 + #13 + Trim(memObs.Text)
//        else
//          (fVisaoAgenda.Components[i] as TImage).Hint := 'PROJETO - ' + fVisaoAgenda.BuscaInfoProjeto(lcbProjeto.KeyValue);

        (fVisaoAgenda.Components[i] as TImage).HelpKeyWord := IntToStr(dmAgenda.IdAgenda);

        if fVisaoAgenda.UsuarioEditaAgenda then
          (fVisaoAgenda.Components[i] as TImage).PopupMenu := fVisaoAgenda.PopupMenu1;
      end
      else if Tipo = 'CANCELAMENTO' then
      begin
        if dmAgenda.DiadeJogoBrasil(dtData.Date) then
          (fVisaoAgenda.Components[i] as TImage).Picture.Assign(fVisaoAgenda.imgCopa.Picture.Bitmap)
        else if fVisaoAgenda.Feriado(dtData.Date) then
          (fVisaoAgenda.Components[i] as TImage).Picture.Assign(fVisaoAgenda.imgFeriado.Picture.Bitmap)
        else
          (fVisaoAgenda.Components[i] as TImage).Picture.Assign(fVisaoAgenda.imgLivre.Picture.Bitmap);
          
        (fVisaoAgenda.Components[i] as TImage).Hint := '';
        (fVisaoAgenda.Components[i] as TImage).HelpKeyWord := '';
        (fVisaoAgenda.Components[i] as TImage).PopupMenu := Nil;
      end;
    end
    else if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TLabel) and ((fVisaoAgenda.Components[i] as TLabel).Tag <> 0) and ((fVisaoAgenda.Components[i] as TLabel).Name = 'lbTipo_' + IntToStr(dmAgenda.ValorDiaSemana) + '_' + IntToStr(dmAgenda.IdColaboradorAtual)) then
    begin
      if Tipo = 'INSERÇÃO' then
      begin
        if cbTipoVisita.ItemIndex = 1 then
          (fVisaoAgenda.Components[i] as TLabel).Caption := 'Interno'
        else
          (fVisaoAgenda.Components[i] as TLabel).Caption := 'Externo';
      end
      else if Tipo = 'CANCELAMENTO' then
        (fVisaoAgenda.Components[i] as TLabel).Caption := '-';
    end
    else if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TLabel) and ((fVisaoAgenda.Components[i] as TLabel).Tag <> 0) and ((fVisaoAgenda.Components[i] as TLabel).Name = 'lbEmpresa_' + IntToStr(dmAgenda.ValorDiaSemana) + '_' + IntToStr(dmAgenda.IdColaboradorAtual)) then
    begin
      if Tipo = 'INSERÇÃO' then
       (fVisaoAgenda.Components[i] as TLabel).Caption := dmAgenda.RetornaNomeAgenda(lcbCliente.KeyValue)
      else if Tipo = 'CANCELAMENTO' then
      begin
        if fVisaoAgenda.Feriado(dtData.Date) then
          (fVisaoAgenda.Components[i] as TLabel).Caption := 'FERIADO'
        else
          (fVisaoAgenda.Components[i] as TLabel).Caption := 'DISPONÍVEL';
      end;
    end
    else if ((fVisaoAgenda.Components[i] as TComponent).ClassType = TLabel) and ((fVisaoAgenda.Components[i] as TLabel).Tag <> 0) and ((fVisaoAgenda.Components[i] as TLabel).Name = 'lbProjeto_' + IntToStr(dmAgenda.ValorDiaSemana) + '_' + IntToStr(dmAgenda.IdColaboradorAtual)) then
    begin
      if Tipo = 'INSERÇÃO' then
       (fVisaoAgenda.Components[i] as TLabel).Caption := fVisaoAgenda.BuscaInfoProjeto(lcbProjeto.KeyValue)
      else if Tipo = 'CANCELAMENTO' then
       (fVisaoAgenda.Components[i] as TLabel).Caption := '-';
    end;
  end;
end;

procedure TfCadastroAgenda.FormCreate(Sender: TObject);
begin
  CarregaAgenda := False;
end;

procedure TfCadastroAgenda.memObsKeyPress(Sender: TObject; var Key: Char);
begin
  Key := AnsiUpperCase(Key)[Length(Key)];
end;

procedure TfCadastroAgenda.btCancelarClick(Sender: TObject);
var Tipo : String;
begin
  if Application.MessageBox('Confirma o cancelamento desta agenda?', 'CRMi', MB_YESNO + MB_ICONQUESTION) = idNo then
    Exit;

  with dmAgenda do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMAGENDA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND IDCRMAGENDA = ' + IntToStr(dmAgenda.IdAgenda) + ' AND IDCRMCLIENTE IS NOT NULL ');
    qAux.Open;

    if not qAux.Isempty then
      Dec(fVisaoAgenda.TotalAlocada);

    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' DELETE FROM CRMAGENDA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND IDCRMAGENDA = ' + IntToStr(dmAgenda.IdAgenda));
    qAux.ExecSQL;
  end;

  AtualizaAgenda('CANCELAMENTO');

  fVisaoAgenda.SumarizaAgenda;

  btSairClick(Nil);
end;

procedure TfCadastroAgenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fCadastroAgenda := Nil;
  Action := caFree;
end;

procedure TfCadastroAgenda.lcbClienteChange(Sender: TObject);
begin
  if lcbCliente.KeyValue = 14 then
    cbTipoVisita.ItemIndex := 1
  else
    cbTipoVisita.ItemIndex := 0;

  with dmAgenda do
  begin
    qProjeto.Close;
    qProjeto.ParamByName('CODCOLIGADA').AsInteger := fMain.Empresa;

    if lcbCliente.Text <> '' then
      qProjeto.ParamByName('IDCRMCLIENTE').AsInteger := lcbCliente.KeyValue
    else
      qProjeto.ParamByName('IDCRMCLIENTE').AsInteger := 0;

    qProjeto.Open;
  end;
end;

end.
                                                                                                                                                   