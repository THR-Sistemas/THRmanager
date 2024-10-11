unit uCadastroPerfil;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Mask, DBCtrls,ActnList, Buttons, RXCtrls, ExtCtrls,
  RxLookup, DB, DBTables, ComCtrls, JvListView, JvComCtrls, DBCtrlsEh,
  DBLookupEh, DBGridEh, JvExControls, JvComponent, JvDBLookup,
  AdvGlowButton, AdvToolBar, ImgList;

type
  TfCadastroPerfil = class(TForm)
    qEmpresa: TQuery;
    dsEmpresa: TDataSource;
    Panel2: TAdvDockPanel;
    AdvToolBar2: TAdvToolBar;
    btSalvar: TAdvGlowButton;
    btok: TAdvGlowButton;
    btSair: TAdvGlowButton;
    qEmpresaCODEMPRESA: TSmallintField;
    qEmpresaNOMEFANTASIA: TStringField;
    pgcPrincipal: TPageControl;
    TabSheet1: TTabSheet;
    GroupBox1: TGroupBox;
    RxLabel1: TLabel;
    RxLabel2: TLabel;
    RxLabel5: TLabel;
    dbCodPerfil: TDBEdit;
    dbNomePerfil: TDBEdit;
    lcbNomeColigada: TJvDBLookupCombo;
    lcbCodColigada: TJvDBLookupCombo;
    GroupBox2: TGroupBox;
    AdvToolBar1: TAdvToolBar;
    sbVolta: TAdvGlowButton;
    AdvToolBar3: TAdvToolBar;
    sbVai: TAdvGlowButton;
    lbItens: TListBox;
    lbItensPermitidos: TListBox;
    TabSheet2: TTabSheet;
    ImageList1: TImageList;
    GroupBox3: TGroupBox;
    rbNormal: TRadioButton;
    rbProspeccao: TRadioButton;
    rbTodos: TRadioButton;
  procedure VerificaAcesso;
    procedure FormShow(Sender: TObject);
    procedure sbVaiClick(Sender: TObject);
    procedure sbVoltaClick(Sender: TObject);
    procedure lbItensDblClick(Sender: TObject);
    procedure lbItensPermitidosDblClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btSalvarClick(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbCodPerfilChange(Sender: TObject);
    procedure dbNomePerfilChange(Sender: TObject);
    procedure lcbCodColigadaChange(Sender: TObject);
    procedure lcbNomeColigadaChange(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormResize(Sender: TObject);
    procedure pgcPrincipalChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fCadastroPerfil: TfCadastroPerfil;
  cAcessos : String;
  flag_altera : boolean;

implementation

uses uDM, uMain, uVisaoPerfil, uFuncCustom;


{$R *.dfm}


procedure TfCadastroPerfil.VerificaAcesso;
var i, x : Integer;
    cAux : String;
    lDireito : Boolean;
begin
  // verifica os acessos do perfil ao sistema
  cAcessos := dm.qPerfilMENUS.Value;

  with fMain.Lista do
  begin
      lbItens.Items.Clear;
      lbItensPermitidos.Items.Clear;
      for i := 0 to ActionCount -1 do
      begin
          for x := 0 to fMain.ComponentCount - 1 do
          begin
            if fMain.Components[x] is TAction then
                 if ( ( fMain.Components[x].Name = Actions[i].Name  ) and  ( TAction( fMain.Components[x] ).Caption <> 'A' ) ) then
                 begin
                     lDireito := False;
                     cAux := cAcessos;
                     while Length( cAux ) > 0 do
                     begin
                         if Pos('.', cAux ) > 0 then
                         begin
                            if Copy( cAux, 1, Pos( '.', cAux ) - 1 ) = Actions[i].Name then
                               lDireito := True;
                            cAux := Copy( cAux, Pos( '.', cAux )+1, 3000 );
                         end
                         else
                         begin
                            if cAux = Actions[i].Name then lDireito := True;
                            cAux := '';
                         end;
                     end;
                     // nao copiar essas linhas
                     if lDireito then
                     begin
                        lbItensPermitidos.Items.Add( Actions[i].Name+'. '+TAction( fMain.Components[x] ).Caption );
                        //tvTeste.Items.Add( nil, Actions[i].Name+'. '+TAction( fMain.Components[x] ).Caption );
                     end
                     else
                        lbItens.Items.Add( Actions[i].Name+'. '+TAction( fMain.Components[x] ).Caption );
                     /////////////////////////

                     // habilitar a linha abaixo
//                     if lDireito then TAction( FormPrincipal.Components[x] ).Enabled := True;

                 end;
          end;
      end;
  end;
  ///////////////////////////////////////////////////
end;

procedure TfCadastroPerfil.FormShow(Sender: TObject);
begin
  VerificaAcesso;
  qEmpresa.Close;
  qEmpresa.Open;
  flag_altera := false;

  if fMain.A020202.Enabled = false then
     btSalvar.Enabled := false;

  Ajustatela( fCadastroPerfil );

  if DM.qPerfilCLIENTEFORNECEDOR.Value = 'N' then
    rbNormal.Checked := True
  else if DM.qPerfilCLIENTEFORNECEDOR.Value = 'P' then
    rbProspeccao.Checked := True
  else if DM.qPerfilCLIENTEFORNECEDOR.Value = 'T' then
    rbTodos.Checked := True;

{
  If (Screen.Width = 800) and (Screen.Height = 600) then
  begin
    lbItens.Width := 340;
    pBotao.Left := 380;
    lbItensPermitidos.Width := 340;
  end
  else
  If (Screen.Width = 1440) and (Screen.Height = 900) then
  begin
    lbItens.Width := 660;
    pBotao.Left := 700;
    lbItensPermitidos.Width := 660;
  end
  else
  If (Screen.Width = 1280) and (Screen.Height = 800) then
  begin
    lbItens.Width := 580;
    pBotao.Left := 620;
    lbItensPermitidos.Width := 580;
  end
  else
  If (Screen.Width = 1024) and (Screen.Height = 768) then
  begin
    lbItens.Width := 450;
    pBotao.Left := 492;
    lbItensPermitidos.Width := 450;
  end
  else
  If (Screen.Width = 1366) and (Screen.Height = 768) then
  begin
    gbNaoPermitidos.Width := 600;
    pBotao.Left := 663;
    gbPermitidos.Width := 600;
  end;
}
  pgcPrincipal.ActivePageIndex := 0;
end;

procedure TfCadastroPerfil.sbVaiClick(Sender: TObject);
var i : Integer;
    StrList : TStringList;
begin
  StrList := TStringList.Create;
  for i := 0 to lbItens.Items.Count - 1 do
      if lbItens.Selected[i] then
      begin
         lbItensPermitidos.Items.Add( lbItens.Items[i] );
         if cAcessos <> '' then
            cAcessos := cAcessos + '.' + Copy( lbItens.Items[i], 1, Pos('.', lbItens.Items[i] ) - 1 )
         else cAcessos := Copy( lbItens.Items[i], 1, Pos('.', lbItens.Items[i] ) - 1 )
      end
      else StrList.Add( lbItens.Items[i] );
  lbItens.Items.Clear;
  lbItens.Items := StrList;
  flag_altera := true;
end;

procedure TfCadastroPerfil.sbVoltaClick(Sender: TObject);
var i : Integer;
    StrList : TStringList;
    cAux, cAux2 : String;
begin
  StrList := TStringList.Create;
  for i := 0 to lbItensPermitidos.Items.Count - 1 do
      if lbItensPermitidos.Selected[i] then
      begin
         lbItens.Items.Add( lbItensPermitidos.Items[i] );
         cAux := Copy( lbItensPermitidos.Items[i], 1, Pos( '.', lbItensPermitidos.Items[i] ) - 1 );
         cAux2 := cAcessos;
         if Pos( cAux, cAcessos ) > 1 then
         begin
            cAux2 := Copy( cAcessos, Pos( cAux, cAcessos ), 3000 );
            cAcessos := Copy( cAcessos, 1, Pos( cAux, cAcessos )-2 );
            if Pos( '.', cAux2 ) > 0 then
               cAcessos := cAcessos + '.' + Copy( cAux2, Pos( '.', cAux2 )+1, 3000 );
         end
         else
         begin
            if Pos( '.', cAcessos ) > 0 then
               cAcessos := Copy( cAcessos, Pos( '.', cAcessos )+1, 3000 )
            else cAcessos := '';
         end;
      end
      else StrList.Add( lbItensPermitidos.Items[i] );
  lbItensPermitidos.Items.Clear;
  lbItensPermitidos.Items := StrList;
  flag_altera := true;
end;

procedure TfCadastroPerfil.lbItensDblClick(Sender: TObject);
begin
  sbVaiClick( sender );
end;

procedure TfCadastroPerfil.lbItensPermitidosDblClick(Sender: TObject);
begin
  sbVoltaClick( sender );
end;

procedure TfCadastroPerfil.btSairClick(Sender: TObject);
begin
  if flag_altera then
  begin
    if (Application.MessageBox('Aviso: Salvar as Alterações?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idYes) then
      btSalvarClick( sender )
    else
    begin
      DM.qPerfil.Cancel;
      fCadastroPerfil.Close;
    end;
  end
  else
  begin
    DM.qPerfil.Cancel;
    fCadastroPerfil.Close;
  end;
end;

procedure TfCadastroPerfil.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  fMain.DeletaMenu( fCadastroPerfil );
  fVisaoPerfil.sbAtualizarClick( sender );
  fCadastroPerfil := nil;
  Action := caFree;
end;

procedure TfCadastroPerfil.btSalvarClick(Sender: TObject);
begin
  if fMain.A020202.Enabled = true then
  begin
    DM.qPerfil.Edit;
    DM.qPerfilAPLICACAO.Value  := fMain.aplicacao;
    DM.qPerfilMENUS.Value := cAcessos;

    if rbNormal.Checked then
      DM.qPerfilCLIENTEFORNECEDOR.Value := 'N'
    else if rbProspeccao.Checked then
      DM.qPerfilCLIENTEFORNECEDOR.Value := 'P'
    else if rbTodos.Checked then
      DM.qPerfilCLIENTEFORNECEDOR.Value := 'T';

    DM.qPerfil.Post;
    flag_altera := false;
  end;
end;

procedure TfCadastroPerfil.btOKClick(Sender: TObject);
begin
  btSalvarClick( sender );
  fCadastroPerfil.Close;
end;

procedure TfCadastroPerfil.FormKeyPress(Sender: TObject; var Key: Char);
begin
   fmain.flag_comp := false;
   fmain.flag_comp_enter := false;

   AchaComponente( Self );

  //Move para o próximo campo no formulário se a função 'Enter como Tab' estiver
  //setada como true no banco, por consequencia no menu
  if (Key = #13) and ( DM.qParTotal.FieldByName('ENTERCOMOTAB').AsInteger = 1 ) and
  (not fmain.flag_comp_enter) then
  begin
    Key := #0;
    Perform(Wm_NextDlgCtl,0,0);
  end;

  if (key = #27)  then
     btSairClick( sender );
end;

procedure TfCadastroPerfil.dbCodPerfilChange(Sender: TObject);
begin
  flag_altera := true;
end;

procedure TfCadastroPerfil.dbNomePerfilChange(Sender: TObject);
begin
  flag_altera := true;
end;

procedure TfCadastroPerfil.lcbCodColigadaChange(Sender: TObject);
begin
  flag_altera := true;
end;

procedure TfCadastroPerfil.lcbNomeColigadaChange(Sender: TObject);
begin
  flag_altera := true;
end;

procedure TfCadastroPerfil.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfCadastroPerfil.FormResize(Sender: TObject);
begin
  GroupBox1.Width := fCadastroPerfil.Width - 26;

  GroupBox2.Width := fCadastroPerfil.Width - 26;
  
  lbItens.Width := Round(GroupBox2.Width / 2) - 39;
  lbItensPermitidos.Width := Round(GroupBox2.Width / 2) - 39;
  lbItensPermitidos.Left := GroupBox2.Width - lbItens.Width - 10;

  GroupBox2.Height := fCadastroPerfil.Height - 161;

  AdvToolBar1.Left := Round(GroupBox2.Width / 2) - Round(AdvToolBar1.Width / 2);
  AdvToolBar3.Left := Round(GroupBox2.Width / 2) - Round(AdvToolBar3.Width / 2);

  AdvToolBar1.Top := Round(GroupBox2.Height / 2) - 50;
  AdvToolBar3.Top := Round(GroupBox2.Height / 2) + 50;
end;

procedure TfCadastroPerfil.pgcPrincipalChange(Sender: TObject);
begin
  if pgcPrincipal.ActivePageIndex = 0 then
    lcbCodColigada.SetFocus
  else if pgcPrincipal.ActivePageIndex = 1 then
    GroupBox3.SetFocus;
end;

end.
