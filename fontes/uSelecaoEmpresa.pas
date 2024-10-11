unit uSelecaoEmpresa;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, DBTables, StdCtrls, Buttons, ExtCtrls, ActnList,
  DBGridEh, JvExControls, JvComponent, JvSpeedButton, GridsEh,
  AdvToolBar, AdvToolBarStylers, AdvGlowButton, Menus, AdvMenus,
  ImgList, AdvOfficeHint, AdvMenuStylers,
  AdvShapeButton, AdvPreviewMenu, AdvPreviewMenuStylers, ShellAPI,
  JvExDBGrids, JvDBGrid;

type
  TfSelecaoEmpresa = class(TForm)
    qSelecao: TQuery;
    dsqSelecao: TDataSource;
    qPerfilSel: TQuery;
    qPerfilAcesso: TQuery;
    qPerfilAcessoCODCOLIGADA: TIntegerField;
    qPerfilAcessoCODPERFIL: TStringField;
    qPerfilAcessoNOME: TStringField;
    qPerfilAcessoMENUS: TMemoField;
    qPerfilAcessoAPLICACAO: TStringField;
    qPerfilSelCODCOLIGADA: TIntegerField;
    qPerfilSelCODUSUARIO: TStringField;
    qPerfilSelCODPERFIL: TStringField;
    qPerfilSelAPLICACAO: TStringField;
    AdvDockPanel1: TAdvDockPanel;
    p2: TAdvToolBar;
    AdvToolBarMenuButton4: TAdvToolBarMenuButton;
    AdvToolBarMenuButton1: TAdvToolBarMenuButton;
    AdvToolBarMenuButton2: TAdvToolBarMenuButton;
    AdvToolBarMenuButton3: TAdvToolBarMenuButton;
    AdvToolBarMenuButton5: TAdvToolBarMenuButton;
    AdvToolBarMenuButton6: TAdvToolBarMenuButton;
    cbLista: TComboBox;
    edPes: TEdit;
    sbPrimeiro: TAdvGlowButton;
    sbAnterior: TAdvGlowButton;
    sbProximo: TAdvGlowButton;
    sbUltimo: TAdvGlowButton;
    sbFiltrar: TAdvGlowButton;
    sbOK: TAdvGlowButton;
    dbSelecao: TJvDBGrid;
    qSelecaoCODEMPRESA: TSmallintField;
    qSelecaoNOMEFANTASIA: TStringField;
    qSelecaoRAZAOSOCIAL: TStringField;
    qSelecaoCNPJ: TStringField;
    qSelecaoIE: TStringField;
    qSelecaoIM: TStringField;
    qSelecaoENDERECO: TStringField;
    qSelecaoBAIRRO: TStringField;
    qSelecaoCIDADE: TStringField;
    qSelecaoESTADO: TStringField;
    qSelecaoCEP: TStringField;
    qSelecaoCRPJUROS: TBCDField;
    qSelecaoCRPMULTA: TBCDField;
    qSelecaoCPPJUROS: TBCDField;
    qSelecaoCPPMULTA: TBCDField;
    qSelecaoTELEFONE: TStringField;
    qSelecaoGRUPORELCR: TStringField;
    qSelecaoIDTIPOOPERACAO: TIntegerField;
    qSelecaoDIAS_BX_RETRO: TSmallintField;
    qSelecaoBAIXANORMAL: TSmallintField;
    qSelecaoBAIXACHEQUE: TSmallintField;
    qSelecaoDIASBXADIANTADO: TSmallintField;
    qSelecaoIMAGEMEMPRESA: TBlobField;
    qSelecaoCAMINHOIMG: TStringField;
    qSelecaoCODPLANO: TStringField;
    qSelecaoCODTIPODOCCP: TStringField;
    qSelecaoCODPLANOCP: TStringField;
    qSelecaoCODTIPODOC: TStringField;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbSelecaoDblClick(Sender: TObject);
    procedure cbListaClick(Sender: TObject);
    procedure btPesquisaClick(Sender: TObject);
    procedure edPesKeyPress(Sender: TObject; var Key: Char);
    procedure dbSelecaoKeyPress(Sender: TObject; var Key: Char);
    procedure VerificaPerfil(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure sbPrimeiroClick(Sender: TObject);
    procedure sbAnteriorClick(Sender: TObject);
    procedure sbProximoClick(Sender: TObject);
    procedure sbUltimoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fSelecaoEmpresa: TfSelecaoEmpresa;
  cAcessos : string;

implementation

uses uDM, uMain, uFuncCustom;

{$R *.dfm}

procedure TfSelecaoEmpresa.FormShow(Sender: TObject);
var i : integer;
begin
  qSELECAO.Active := True ;
  fMain.Enabled := False;
  dbSelecao.SetFocus;

  for i := 0 to fMain.ComponentCount -1 do
  if fMain.Components[i] is TAction then
  begin
    TAction(fMain.Components[i]).Enabled := false;
  end;
end;

procedure TfSelecaoEmpresa.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  dbSelecaoDblClick(Self);
  qSELECAO.Active := False;
  Action := caFree;
end;

procedure TfSelecaoEmpresa.dbSelecaoDblClick(Sender: TObject);
var x : integer;
    movimentos, credito : string;
    BarraIniciar, Janela: HWND; {Barra Iniciar}
    tmAltura, tmFixo: Integer;
    tmRect: TRect;
begin

  //localiza o Handle da janela iniciar
  BarraIniciar := FindWindow('Shell_TrayWnd', nil);
  //Pega o "retângulo" que envolve a barra e sua altura
  GetWindowRect(BarraIniciar, tmRect);

  tmAltura := tmRect.Bottom - tmRect.Top;

  DM.QAux.Close;
  DM.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT ESCONDEMENU, APMENU, APSTATUS FROM CRMUSUARIO ' );
  DM.QAux.SQL.Add( ' WHERE CODUSUARIO = ' + QuotedStr(fMain.Usuario));
  DM.QAux.Open;

  IF DM.QAux.FieldByName('ESCONDEMENU').Value = 1 then
  begin
     fMain.flag_collaps := true;
     fMain.AdvToolBarPager1.Collaps;
  end
  else
  begin
     fMain.AdvToolBarPager1.Expand;
     fMain.flag_collaps := false;
  end;

  fMain.MudaCor;

  x := 1;//VerificaEmpresa(qSelecao.fieldByname('CODCOLIGADA').asinteger);
  if x = 1 then
    begin
      fMain.Empresa := qSelecao.fieldByname('CODEMPRESA').asinteger;
      fMain.Caption := ' CRMi '+ fMain.versao_aplicativo + fMain.versao_intermediaria + ' | '+'Alias: '+ fMain.AliasName+
                       ' | EMPRESA: ' + InttoStr(qSelecao.fieldByname('CODEMPRESA').asinteger)+' - '+ qSelecao.fieldByname('NOMEFANTASIA').asstring;
      fmain.AdvToolBarPager1.Caption.Caption := fMain.Caption;
      fMain.Enabled := True;
      VerificaPerfil ( Sender ) ;


      fSelecaoEmpresa.Close;
    end
   else
    begin
      fSelecaoEmpresa.Close;
      fMain.Close;
    end;

    fMain.Esconde_Barra_Tarefa(True);

    fMain.Height := FMAIN.Height - ( tmAltura ) + tmAltura;
end;

procedure TfSelecaoEmpresa.cbListaClick(Sender: TObject);
begin
  edPes.SetFocus;
end;

procedure TfSelecaoEmpresa.btPesquisaClick(Sender: TObject);
Var cCampo :String;
begin
  cCampo := '';
  if cbLista.Text = 'Código da Empresa' then
   cCampo := 'CODEMPRESA';
  if cbLista.Text = 'Nome da Empresa' then
   cCampo := 'NOME';
  if cbLista.Text = 'CNPJ da Empresa' then
   cCampo := 'CNPJ';

  if qSelecao.Locate( cCampo, edPes.Text, [ loPartialKey, loCaseInsensitive ] ) then
     dbSelecao.SetFocus;
end;

procedure TfSelecaoEmpresa.edPesKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then btPesquisaClick(Self);
end;

procedure TfSelecaoEmpresa.dbSelecaoKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
     dbSelecaoDblClick( Self );
end;

procedure TfSelecaoEmpresa.VerificaPerfil(Sender: TObject);
var j : integer;
    cAux : string;
begin
    With QPerfilSel do
    begin
      Close;
      Params[0].Value := fMain.Usuario;
      Params[1].Value := fMain.aplicacao;
      Params[2].Value := fMain.Empresa;
      Open;
      First;

      For j := 1 To QPerfilSel.RecordCount do
      begin
          With QPerfilAcesso do
          begin
            Close;
            Params[0].Value := qPerfilSelCODPERFIL.Value;
            Params[1].Value := fMain.Empresa;
            Params[2].Value := fMain.aplicacao;
            Open;
          end;


          cAcessos := QPerfilAcessoMENUS.Value;

          while cAcessos <> '' do
          begin

             if Pos( '.', cAcessos ) > 0 then
             begin
                cAux := Copy( cAcessos, 1, Pos( '.', cAcessos ) - 1 );
                cAcessos := Copy( cAcessos, Pos( '.', cAcessos ) + 1, Length( cAcessos ) );
             end
             else
             begin
               cAux := cAcessos;
               cAcessos := '';
             end;

             if fMain.FindComponent(cAux) is TAction then
                TAction( fMain.FindComponent(cAux) ).Enabled := True;
          end;

          QPerfilSel.Next;
     end;
   end;
end;


procedure TfSelecaoEmpresa.btOKClick(Sender: TObject);
begin
  dbSelecao.OnDblClick (Sender);
end;

procedure TfSelecaoEmpresa.sbPrimeiroClick(Sender: TObject);
begin
  qSelecao.First;
end;

procedure TfSelecaoEmpresa.sbAnteriorClick(Sender: TObject);
begin
  qSelecao.Prior;
end;

procedure TfSelecaoEmpresa.sbProximoClick(Sender: TObject);
begin
  qSelecao.Next;
end;

procedure TfSelecaoEmpresa.sbUltimoClick(Sender: TObject);
begin
  qSelecao.Last;
end;

end.
