unit uDefaultsContabeis;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, JvExDBGrids, JvDBGrid, AdvGlowButton,
  AdvToolBar, ExtCtrls, DB, DBTables;

type
  TfDefaultsContabeis = class(TForm)
    pDebito: TPanel;
    pGridDeb: TPanel;
    pbtDebito: TPanel;
    pCredito: TPanel;
    pbtCredito: TPanel;
    pdGridCred: TPanel;
    Panel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btCancelar: TAdvGlowButton;
    JvDBGrid1: TJvDBGrid;
    JvDBGrid2: TJvDBGrid;
    AdvDockPanel1: TAdvDockPanel;
    AdvToolBar4: TAdvToolBar;
    sbNovoDeb: TAdvGlowButton;
    sbEditarDeb: TAdvGlowButton;
    sbExcluirDeb: TAdvGlowButton;
    AdvDockPanel2: TAdvDockPanel;
    AdvToolBar3: TAdvToolBar;
    sbNovoCred: TAdvGlowButton;
    sbEditarCred: TAdvGlowButton;
    sbExcluirCred: TAdvGlowButton;
    dsDebito: TDataSource;
    qDebito: TQuery;
    qDebitoCODCONTA: TStringField;
    qDebitoREDUZIDO: TStringField;
    qDebitoDESCRICAO: TStringField;
    qDebitoPERCENTUAL: TBCDField;
    qDebitoCODFILIAL: TSmallintField;
    qDebitoCODHISTP: TStringField;
    qDebitoCLASSCONTA: TStringField;
    qCredito: TQuery;
    dsCredito: TDataSource;
    qDebitoIDCFOCONT: TIntegerField;
    qCreditoIDCFOCONT: TIntegerField;
    qCreditoCODCONTA: TStringField;
    qCreditoREDUZIDO: TStringField;
    qCreditoDESCRICAO: TStringField;
    qCreditoPERCENTUAL: TBCDField;
    qCreditoCODFILIAL: TSmallintField;
    qCreditoCODHISTP: TStringField;
    qCreditoCLASSCONTA: TStringField;
    procedure sbNovoDebClick(Sender: TObject);
    procedure sbEditarDebClick(Sender: TObject);
    procedure sbExcluirDebClick(Sender: TObject);
    procedure sbNovoCredClick(Sender: TObject);
    procedure sbEditarCredClick(Sender: TObject);
    procedure sbExcluirCredClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btokClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure sbAtualizarClick(Sender: TObject);
    procedure JvDBGrid1DblClick(Sender: TObject);
    procedure JvDBGrid2DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    pagrec : integer;
    { Public declarations }
  end;

var
  fDefaultsContabeis: TfDefaultsContabeis;


implementation

uses uDM, uMain, uTelasGeraisModal, uFuncCustom;

{$R *.dfm}

procedure TfDefaultsContabeis.sbNovoDebClick(Sender: TObject);
begin
  Application.CreateForm( TfTelasGeraisModal, fTelasGeraisModal );
  fTelasGeraisModal.view := 9;
  fTelasGeraisModal.qConta.Close;
  fTelasGeraisModal.qConta.Open;

  fTelasGeraisModal.qConta.Append;
  fTelasGeraisModal.qContaPAGREC.Value := pagrec;
  fTelasGeraisModal.qContaCODCOLIGADA.Value := fMain.Empresa;
  fTelasGeraisModal.qContaIDCFOCONT.Value := valorAutomatico( 'IDCFOCONT' , 'F' );
  fTelasGeraisModal.qContaTIPO.Value := 1;
  fTelasGeraisModal.dbPerc.Value := 100;
  fTelasGeraisModal.qContaCODCFO.Value := DM.qFCFOCODCFO.Value;
  fTelasGeraisModal.qContaCODCOLCFO.Value := DM.qFCFOCODCOLIGADA.Value;

  fTelasGeraisModal.ShowModal;

end;

procedure TfDefaultsContabeis.sbEditarDebClick(Sender: TObject);
begin
  Application.CreateForm( TfTelasGeraisModal, fTelasGeraisModal );
  fTelasGeraisModal.view := 9;
  fTelasGeraisModal.qConta.Close;
  fTelasGeraisModal.qConta.Params[0].Value := DM.qFCFOCODCFO.Value;
  fTelasGeraisModal.qConta.Params[1].Value := FMAIN.Empresa;
  fTelasGeraisModal.qConta.Params[2].Value := 1;
  fTelasGeraisModal.qConta.Params[3].Value := qDebitoIDCFOCONT.Value;
  fTelasGeraisModal.qConta.Open;

  fTelasGeraisModal.qConta.edit;
  fTelasGeraisModal.dbPerc.Value := qDebitoPERCENTUAL.Value;


  fTelasGeraisModal.ShowModal;

end;

procedure TfDefaultsContabeis.sbExcluirDebClick(Sender: TObject);
begin
  if ( Application.MessageBox( '[00433] - Aviso: Confirma Exclusão?','CRMi',MB_YESNO+MB_ICONQUESTION ) = mrYes ) then
  begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FCFOCONT WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDCFOCONT = ' + IntToStr( qDebitoIDCFOCONT.VALUE ) );
    DM.QAux.ExecSQL;
  end;
  qDebito.Close;
  qDebito.Open;
end;

procedure TfDefaultsContabeis.sbNovoCredClick(Sender: TObject);
begin
  Application.CreateForm( TfTelasGeraisModal, fTelasGeraisModal );
  fTelasGeraisModal.view := 9;
  fTelasGeraisModal.qConta.Close;
  fTelasGeraisModal.qConta.Open;

  fTelasGeraisModal.qConta.Append;
  fTelasGeraisModal.qContaPAGREC.Value := PAGREC;
  fTelasGeraisModal.qContaCODCOLIGADA.Value := fMain.Empresa;
  fTelasGeraisModal.qContaIDCFOCONT.Value := valorAutomatico( 'IDCFOCONT' , 'F' );
  fTelasGeraisModal.qContaTIPO.Value := 2;
  fTelasGeraisModal.dbPerc.Value := 100;
  fTelasGeraisModal.qContaCODCFO.Value := DM.qFCFOCODCFO.Value;
  fTelasGeraisModal.qContaCODCOLCFO.Value := DM.qFCFOCODCOLIGADA.Value;

  fTelasGeraisModal.ShowModal;

end;

procedure TfDefaultsContabeis.sbEditarCredClick(Sender: TObject);
begin
  Application.CreateForm( TfTelasGeraisModal, fTelasGeraisModal );
  fTelasGeraisModal.view := 9;
  fTelasGeraisModal.qConta.Close;
  fTelasGeraisModal.qConta.Params[0].Value := DM.qFCFOCODCFO.Value;
  fTelasGeraisModal.qConta.Params[1].Value := FMAIN.Empresa;
  fTelasGeraisModal.qConta.Params[2].Value := 2;
  fTelasGeraisModal.qConta.Params[3].Value := qCreditoIDCFOCONT.Value;
  fTelasGeraisModal.qConta.Open;

  fTelasGeraisModal.qConta.edit;

  fTelasGeraisModal.dbPerc.Value := qCreditoPERCENTUAL.Value;

  fTelasGeraisModal.ShowModal;

end;

procedure TfDefaultsContabeis.sbAtualizarClick(Sender: TObject);
begin
  qCredito.Close;
  qCredito.Open;

  qDebito.Close;
  qDebito.Open;
end;


procedure TfDefaultsContabeis.sbExcluirCredClick(Sender: TObject);
begin
  if ( Application.MessageBox( '[00433] - Aviso: Confirma Exclusão?','CRMi',MB_YESNO+MB_ICONQUESTION ) = mrYes ) then
  begin
    DM.QAux.Close;
    DM.QAux.SQL.Clear;
    DM.QAux.SQL.Add( ' DELETE FCFOCONT WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
    DM.QAux.SQL.Add( ' AND IDCFOCONT = ' + IntToStr( qCreditoIDCFOCONT.VALUE ) );
    DM.QAux.ExecSQL;
  end;

  qCredito.Close;
  qCredito.Open;
end;

procedure TfDefaultsContabeis.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fDefaultsContabeis := nil;
  Action := caFree;
end;

procedure TfDefaultsContabeis.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ( fMain.A060803.Enabled ) and ( JvDBGrid1.Focused ) then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46)  Then
        sbExcluirDebClick( Sender );
  end;
  if ( fMain.A060806.Enabled ) and ( JvDBGrid2.Focused ) then
  begin
    if (Shift = [ssCtrl]) and (Key = 46)  Then
        sbExcluirCredClick( Sender );
  end;

  if ( fMain.A060803.Enabled ) or ( fMain.A060806.Enabled ) then
  begin
     //impede a função das teclas Ctrl->Delete
    if (Shift = [ssCtrl]) and (Key = 46) then
        abort;
  end;

  if ( fMain.A060802.Enabled ) and ( JvDBGrid1.Focused ) then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarDebClick( sender );
  end;

  if ( fMain.A060805.Enabled ) and ( JvDBGrid2.Focused ) then
  begin
     //tecla-se Enter para assumir Alteração de Registro
    if (Shift = [ssCtrl]) and (Key = 13) Then
       sbEditarCredClick( sender );
  end;

  if ( fMain.A060801.Enabled ) and ( JvDBGrid1.Focused ) then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoDebClick( sender );
  end;

  if ( fMain.A060804.Enabled ) and ( JvDBGrid2.Focused ) then
  begin
  //tecla-se Enter para assumir Insercao de Registro
    if (Shift = [ssCtrl]) and (Key = 45) Then
      sbNovoCredClick( sender );
  end;

  if key = VK_ESCAPE then
     Close;

end;

procedure TfDefaultsContabeis.FormKeyPress(Sender: TObject; var Key: Char);
begin
  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and (DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1) then
  begin
      Key := #0;
      Perform(Wm_NextDlgCtl,0,0);
  end;

  if key = #27 then
     Close;

end;

procedure TfDefaultsContabeis.FormShow(Sender: TObject);
begin
  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

//  Ajustatela( fDefaultsContabeis );

  sbNovoDeb.Caption         := '';
  sbEditarDeb.Caption       := '';
  sbExcluirDeb.Caption      := '';
  sbNovoCred.Caption         := '';
  sbEditarCred.Caption       := '';
  sbExcluirCred.Caption      := '';

  qDebito.Close;
  qDebito.Open;

  qCredito.Close;
  qCredito.Open;

end;

procedure TfDefaultsContabeis.btSalvarClick(Sender: TObject);
begin
  Close;
end;

procedure TfDefaultsContabeis.btokClick(Sender: TObject);
begin
  btSalvarClick( Sender );
end;

procedure TfDefaultsContabeis.btCancelarClick(Sender: TObject);
begin
  btSalvarClick( Sender );
end;

procedure TfDefaultsContabeis.JvDBGrid1DblClick(Sender: TObject);
begin
  sbEditarDebClick(Sender);
end;

procedure TfDefaultsContabeis.JvDBGrid2DblClick(Sender: TObject);
begin
  sbEditarCredClick(Sender);
end;

end.






