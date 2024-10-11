unit uPesquisaDinamica;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, StdCtrls, AdvToolBar,
  AdvGlowButton, DB;

type
  TfPesquisaDinamica = class(TForm)
    Panel2: TAdvDockPanel;
    AdvToolBar1: TAdvToolBar;
    RxSpeedButton2: TAdvToolBarButton;
    RxSpeedButton3: TAdvToolBarButton;
    RxSpeedButton4: TAdvToolBarButton;
    RxSpeedButton5: TAdvToolBarButton;
    AdvToolBar2: TAdvToolBar;
    btok: TAdvGlowButton;
    btSair: TAdvGlowButton;
    AdvDockPanel1: TAdvDockPanel;
    p2: TAdvToolBar;
    AdvToolBarMenuButton2: TAdvToolBarMenuButton;
    AdvToolBarMenuButton4: TAdvToolBarMenuButton;
    AdvToolBarMenuButton3: TAdvToolBarMenuButton;
    cbPesquisa: TComboBox;
    ePesquisa: TEdit;
    AdvGlowButton1: TAdvGlowButton;
    RxSpeedButton9: TAdvGlowButton;
    RxSpeedButton8: TAdvGlowButton;
    RxSpeedButton7: TAdvGlowButton;
    sbFiltar: TAdvGlowButton;
    dbgGrid: TJvDBGrid;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btSairClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure dbgGridDblClick(Sender: TObject);
    procedure sbFiltarClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ePesquisaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbgGridKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    TipoPesquisa : String;
    CampoRetornoInteiro : TIntegerField;
    CampoRetornoTexto : TStringField;
    VariavelRetornoTexto : String;
  end;

var
  fPesquisaDinamica: TfPesquisaDinamica;

implementation

uses udmPesquisaDinamica, uMain, uVisaoRat, uConsultaHoras, uEvolucaoHoras,
  uRelatorioDespesas, uRelatorioComissao, uRelatorioRat, uEvolucaoKm,
  uRelatorioRepasse, uRelatorioPosicaoProjeto, uVisaoFaturamento, uDM,
  uRelatorioDespesasComercial;

{$R *.dfm}

procedure TfPesquisaDinamica.FormCreate(Sender: TObject);
begin
  Application.CreateForm(TdmPesquisaDinamica, dmPesquisaDinamica);
end;

procedure TfPesquisaDinamica.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  FreeAndNil(dmPesquisaDinamica);
  fPesquisaDinamica := Nil;
  Action := caFree;
end;

procedure TfPesquisaDinamica.btSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfPesquisaDinamica.FormShow(Sender: TObject);
begin
  if Pos('CLIENTE', TipoPesquisa) <> 0 then
  begin
    cbPesquisa.Items.Clear;
    cbPesquisa.Items.Add('Nome');
    cbPesquisa.Items.Add('CNPJ/CPF');
    cbPesquisa.ItemIndex := 0;

    sbFiltarClick(Nil);

    dbgGrid.Columns[0].Width := 30;
    dbgGrid.Columns[1].Width := 350;
    dbgGrid.Columns[2].Width := 100;
  end
  else if Pos('PROJETO', TipoPesquisa) <> 0 then
  begin
    cbPesquisa.Items.Clear;
    cbPesquisa.Items.Add('Cliente');
    cbPesquisa.Items.Add('Projeto');
    cbPesquisa.ItemIndex := 1;

    sbFiltarClick(Nil);

    dbgGrid.Columns[0].Width := 300;
    dbgGrid.Columns[1].Width := 370;
  end;

  ePesquisa.SetFocus;
end;

procedure TfPesquisaDinamica.btokClick(Sender: TObject);
begin
  if (fVisaoRat = Nil) and (fConsultaHoras = Nil) and (fEvolucaoHoras = Nil) and (fRelatorioDespesas = Nil)
     and (fRelatorioComissao = Nil) and (fRelatorioRat = Nil) and (fEvolucaoKm = Nil)
     and (fRelatorioRepasse = Nil) and (fRelatorioPosicaoProjeto = Nil) and (fVisaoFaturamento = Nil)
     and (fRelatorioDespesasComercial = Nil) then
    Exit;

  if TipoPesquisa = 'CLIENTE' then
  begin
    fVisaoRat.edtCliente.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Nome').AsString;
    fVisaoRat.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'PROJETO' then
  begin
    fVisaoRat.edtProjeto.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Projeto').AsString;
    fVisaoRat.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'CLIENTE2' then
  begin
    fConsultaHoras.edtCliente.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Nome').AsString;
    fConsultaHoras.IdCliente := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fConsultaHoras.edtProjeto.Clear;
    fConsultaHoras.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'PROJETO2' then
  begin
    fConsultaHoras.edtProjeto.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Projeto').AsString;
    fConsultaHoras.IdProjeto := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fConsultaHoras.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'CLIENTE3' then
  begin
    fEvolucaoHoras.edtCliente.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Nome').AsString;
    fEvolucaoHoras.IdCliente := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fEvolucaoHoras.edtProjeto.Clear;
    fEvolucaoHoras.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'PROJETO3' then
  begin
    fEvolucaoHoras.edtProjeto.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Projeto').AsString;
    fEvolucaoHoras.IdProjeto := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fEvolucaoHoras.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'CLIENTE4' then
  begin
    fRelatorioDespesas.edtCliente.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Nome').AsString;
    fRelatorioDespesas.IdCliente := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fRelatorioDespesas.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'CLIENTE5' then
  begin
    fRelatorioComissao.edtCliente.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Nome').AsString;
    fRelatorioComissao.IdCliente := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fRelatorioComissao.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'CLIENTE6' then
  begin
    fRelatorioRat.edtCliente.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Nome').AsString;
    fRelatorioRat.IdCliente := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fRelatorioRat.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'PROJETO6' then
  begin
    fRelatorioRat.edtProjeto.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Projeto').AsString;
    fRelatorioRat.IdProjeto := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fRelatorioRat.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'CLIENTE7' then
  begin
    fEvolucaoKm.edtCliente.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Nome').AsString;
    fEvolucaoKm.IdCliente := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;

    fEvolucaoKm.edtProjeto.Clear;
    fEvolucaoKm.IdProjeto := -1;

    fEvolucaoKm.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'PROJETO7' then
  begin
    fEvolucaoKm.edtProjeto.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Projeto').AsString;
    fEvolucaoKm.IdProjeto := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fEvolucaoKm.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'CLIENTE8' then
  begin
    fRelatorioRepasse.edtCliente.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Nome').AsString;
    fRelatorioRepasse.IdCliente := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fRelatorioRepasse.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'CLIENTE9' then
  begin
    fRelatorioPosicaoProjeto.edtCliente.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Nome').AsString;
    fRelatorioPosicaoProjeto.IdCliente := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;

    fRelatorioPosicaoProjeto.edtProjeto.Clear;
    fRelatorioPosicaoProjeto.IdProjeto := -1;

    fRelatorioPosicaoProjeto.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'PROJETO9' then
  begin
    fRelatorioPosicaoProjeto.edtProjeto.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Projeto').AsString;
    fRelatorioPosicaoProjeto.IdProjeto := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fRelatorioPosicaoProjeto.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'CLIENTE10' then
  begin
    fVisaoFaturamento.edtCliente.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Nome').AsString;
    fVisaoFaturamento.IdCliente := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;

    fVisaoFaturamento.edtProjeto.Clear;
    fVisaoFaturamento.IdProjeto := -1;

    fVisaoFaturamento.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'PROJETO10' then
  begin
    fVisaoFaturamento.edtProjeto.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Projeto').AsString;
    fVisaoFaturamento.IdProjeto := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fVisaoFaturamento.btPesquisarClick(Nil);
  end
  else if TipoPesquisa = 'CLIENTE11' then
  begin
    fRelatorioDespesasComercial.edtCliente.Text := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsString + ' - ' + dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Nome').AsString;
    fRelatorioDespesasComercial.IdCliente := dmPesquisaDinamica.qPesquisaDinamica.FieldByName('Código').AsInteger;
    fRelatorioDespesasComercial.btPesquisarClick(Nil);
  end;

  Close;
end;

procedure TfPesquisaDinamica.dbgGridDblClick(Sender: TObject);
begin
  btokClick(Nil);
end;

procedure TfPesquisaDinamica.sbFiltarClick(Sender: TObject);
begin
  if Pos('CLIENTE', TipoPesquisa) <> 0 then
  begin
    with dmPesquisaDinamica do
    begin
      qPesquisaDinamica.Close;
      qPesquisaDinamica.SQL.Clear;
      qPesquisaDinamica.SQL.Add(SQLCliente);

      if Trim(ePesquisa.Text) <> '' then
      begin
        if cbPesquisa.ItemIndex = 0 then
          { Nome }
          qPesquisaDinamica.SQL.Add(' AND A.NOME LIKE ' + QuotedStr('%' + Trim(ePesquisa.Text) + '%'))
        else
          { CNPJ }
          qPesquisaDinamica.SQL.Add(' AND A.CNPJCPF LIKE ' + QuotedStr('%' + Trim(ePesquisa.Text) + '%'));
      end;

      if TipoPesquisa = 'CLIENTE11' then
        qPesquisaDinamica.SQL.Add('    AND A.MODALIDADE = ''P'' ')
      else
        qPesquisaDinamica.SQL.Add('    AND A.MODALIDADE = ''N'' ');

      if Trim(DM.FiltroColaboradorCliente) <> '' then
        qPesquisaDinamica.SQL.Add(' AND A.IDCRMCLIENTE IN (' + DM.FiltroColaboradorCliente + ')');

      qPesquisaDinamica.SQL.Add(' ORDER BY A.NOME ');
      qPesquisaDinamica.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qPesquisaDinamica.Open;

      dbgGrid.Columns[0].Width := 30;
      dbgGrid.Columns[1].Width := 350;
      dbgGrid.Columns[2].Width := 80;
    end;
  end
  else if Pos('PROJETO', TipoPesquisa) <> 0 then
  begin
    with dmPesquisaDinamica do
    begin
      qPesquisaDinamica.Close;
      qPesquisaDinamica.SQL.Clear;
      qPesquisaDinamica.SQL.Add(SQLProjeto);

      if Trim(ePesquisa.Text) <> '' then
      begin
        if cbPesquisa.ItemIndex = 1 then
          { Projeto }
          qPesquisaDinamica.SQL.Add(' AND A.NOME LIKE ' + QuotedStr('%' + Trim(ePesquisa.Text) + '%'))
        else if cbPesquisa.ItemIndex = 0 then
          { Cliente }
          qPesquisaDinamica.SQL.Add(' AND B.NOME LIKE ' + QuotedStr('%' + Trim(ePesquisa.Text) + '%'));
      end;

      if Trim(DM.FiltroColaboradorCliente) <> '' then
        qPesquisaDinamica.SQL.Add(' AND B.IDCRMCLIENTE IN (' + DM.FiltroColaboradorCliente + ')');

      if (TipoPesquisa = 'PROJETO') and (fVisaoRat <> Nil) then
        if Trim(fVisaoRat.edtCliente.Text) <> '' then
          qPesquisaDinamica.SQL.Add(' AND B.NOME LIKE ' + QuotedStr('%' + Trim(fVisaoRat.edtCliente.Text) + '%'));

      if (TipoPesquisa = 'PROJETO2') and (fConsultaHoras <> Nil) then
        if Trim(fConsultaHoras.edtCliente.Text) <> '' then
          qPesquisaDinamica.SQL.Add(' AND B.NOME LIKE ' + QuotedStr('%' + Trim(Copy(fConsultaHoras.edtCliente.Text, Pos('-', fConsultaHoras.edtCliente.Text) + 1, Length(fConsultaHoras.edtCliente.Text))) + '%'));

      if (TipoPesquisa = 'PROJETO3') and (fEvolucaoHoras <> Nil) then
        if Trim(fEvolucaoHoras.edtCliente.Text) <> '' then
          qPesquisaDinamica.SQL.Add(' AND B.NOME LIKE ' + QuotedStr('%' + Trim(Copy(fEvolucaoHoras.edtCliente.Text, Pos('-', fEvolucaoHoras.edtCliente.Text) + 1, Length(fEvolucaoHoras.edtCliente.Text))) + '%'));

      if (TipoPesquisa = 'PROJETO6') and (fRelatorioRat <> Nil) then
        if Trim(fRelatorioRat.edtCliente.Text) <> '' then
          qPesquisaDinamica.SQL.Add(' AND B.NOME LIKE ' + QuotedStr('%' + Trim(Copy(fRelatorioRat.edtCliente.Text, Pos('-', fRelatorioRat.edtCliente.Text) + 1, Length(fRelatorioRat.edtCliente.Text))) + '%'));

      if (TipoPesquisa = 'PROJETO7') and (fEvolucaoKm <> Nil) then
        if Trim(fEvolucaoKm.edtCliente.Text) <> '' then
          qPesquisaDinamica.SQL.Add(' AND B.NOME LIKE ' + QuotedStr('%' + Trim(Copy(fEvolucaoKm.edtCliente.Text, Pos('-', fEvolucaoKm.edtCliente.Text) + 1, Length(fEvolucaoKm.edtCliente.Text))) + '%'));

      if (TipoPesquisa = 'PROJETO9') and (fRelatorioPosicaoProjeto <> Nil) then
        if Trim(fRelatorioPosicaoProjeto.edtCliente.Text) <> '' then
          qPesquisaDinamica.SQL.Add(' AND B.NOME LIKE ' + QuotedStr('%' + Trim(Copy(fRelatorioPosicaoProjeto.edtCliente.Text, Pos('-', fRelatorioPosicaoProjeto.edtCliente.Text) + 1, Length(fRelatorioPosicaoProjeto.edtCliente.Text))) + '%'));

      if (TipoPesquisa = 'PROJETO10') and (fVisaoFaturamento <> Nil) then
        if Trim(fVisaoFaturamento.edtCliente.Text) <> '' then
          qPesquisaDinamica.SQL.Add(' AND B.NOME LIKE ' + QuotedStr('%' + Trim(Copy(fVisaoFaturamento.edtCliente.Text, Pos('-', fVisaoFaturamento.edtCliente.Text) + 1, Length(fVisaoFaturamento.edtCliente.Text))) + '%'));

      qPesquisaDinamica.SQL.Add(' ORDER BY B.NOME ');
      qPesquisaDinamica.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
      qPesquisaDinamica.Open;

      dbgGrid.Columns[0].Width := 300;
      dbgGrid.Columns[1].Width := 370;
    end;
  end;
end;

procedure TfPesquisaDinamica.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #27 then
     Self.Close;
end;

procedure TfPesquisaDinamica.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F5 then
     sbFiltarClick( Nil );
end;

procedure TfPesquisaDinamica.ePesquisaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
    sbFiltarClick(Nil);
end;

procedure TfPesquisaDinamica.dbgGridKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
    btokClick(Nil);
end;

end.
