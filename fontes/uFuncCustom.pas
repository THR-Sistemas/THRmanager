unit uFuncCustom;
//SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'MC.sql');

interface

Uses
  Forms,SysUtils,DB,dbtables,dialogs,buttons,Graphics, Windows, Messages, Classes, Controls,
  StdCtrls, DBCtrls, Mask, ExtCtrls, Registry, ComCtrls, RXSlider, DBGrids, DateUtils, Printers,
  MapiControl, DbgridEh, ppClass, daDataView, daQueryDataView, daDBBDE, ppModule,
  daDataModule, ppBands, ppCtrls, ppReport, ppStrtch, ppSubRpt, ppPrnabl, RXDBCtrl,
  ppCache, ppComm, ppRelatv, ppProd, daSQl, ppEndUsr, ppVar,  DBCtrlsEh, RxLookup,
  raCodMod, ppRegion, PrViewEh,PrnDbgeh, DBGridEhImpExp, LbCipher, LbClass, DBLookupEh, JvDBRadioPanel,
  ShellAPI, CheckLst, SqlExpr, Variants, JvExControls, JvComponent, JvDBLookup, JvDBCombobox, JvDBControls,
  JvValidateEdit, JvExStdCtrls, ToolWin, ImgList, Grids,
  RXCtrls, ppDB, ppDBPipe, ppTxPipe, RXSplit, formula, ppDBBDE,  ppPDFDevice,
  ppParameter, JvSpeedButton, JvExMask, JvToolEdit,
  ppTypes, TXComp, DBSumLst, Menus, JvExExtCtrls, JvSplit, ToolEdit,
  GridsEh, JvEdit, JvExComCtrls, JvMonthCalendar, JvMemoryDataset, JvExtComponent,
  JvRichEdit;
  Const
    //constantes de referÍncia ao HELP
    HelpFiltro          : String = 'VisaoFiltro';
    HelpBemVindo        : String = 'Welcome';
    HelpConfigColunas   : String = 'ConfigColunas';
    HelpGeradora        : String = 'Geradoras';
    HelpCaminhoes       : String = 'Caminhıes';
    HelpContrato        : String = 'Contratos';
    HelpNoticia         : String = 'Noticia';
    HelpEnquete         : String = 'Enquete';
    HelpCEP             : String = 'CEP';
    HelpAcesso          : String = 'Acesso';
    HelpPerfil          : String = 'Perfil';
    HelpUsuario         : String = 'Usu·rios';
    HelpMov             : String = 'MovContrato';
    HelpModoServer      : String = 'ModoServer';
    HelpPortaria        : String = 'ControlePortaria';
    HelpBalanca         : String = 'ControleBalanca';
    HelpPesagem         : String = 'Pesagem';
    HelpArquivo         : String = 'ImpRetorno';
    HelpEstorno         : String = 'Estorna';
    HelpIntegracao      : String = 'RMNucleus';
    HelpVerificaMov     : String = 'VerificaMov';
    HelpJuncaoContrato  : String = 'JuncaoContrato';
    HelpGerador         : String = 'Gerador';
    HelpCadEnderecoCli  : String = 'CadEnderecoCli';
    HelpTransportadora  : String = 'Trasportadora';
    HelpValorFrete      : String = 'VlFrete';

  function FormAtivo( pForm : TForm ) : Boolean;
  function Dia( dData : TDate ) : String;
  function Ano( dData : TDate ) : String;
  function MesExt( dData : TDate ) : String;
  function EspacosDir( S:String;tam:Integer ) : String;
  function EspacosEsq( S:String;tam:Integer ) : String;
  function ZerosEsq( S:String;tam:Integer ) : String;
  function DiadaSemana( Data : TDateTime ; lReduzido : Boolean ) : String;
  function StrZero( nNum, nTam : Integer ) : String;
  function StrTran( cStr, cProc, cMuda : String ) : String;
  function TxtFindKey( Texto : TStrings; cProcura : String; nColI, nTamanho : Integer ) : Integer;
  function FloatToStrF2( nValor : Real; nTam, nDec : Integer ): String;
  function FloatToStrF3( nValor : Real; nTam, nDec : Integer ): String;
  function StrPict( cStr, cPict : String ) : String;
  function replicate ( cStr : String; nNum : Integer ) : String;
  function InverteData( cStr : String ) : String;
  function DateAdd( cTip : String ; nAdd : Integer; dData : TDate ) : TDate;
  function DataDiff( cTip : String ; dDataIni, dDataFim : TDate ) : Integer;
  function ifs(Expressao: Boolean; CasoVerdadeiro, CasoFalso: String): String;
  function MiniExtenso (trio: string): string;
  function extenso (valor: real): string;
  function iif( lExp : Boolean; vTrue, vFalse : Variant ) : Variant;
  function right( cStr : String; nPos : Integer ) : String;
  function EditaQuery(pQuery:TQuery):Boolean;
  function cpf(num: string): boolean;
  function Cnpj(xCNPJ: String):Boolean;
  function tbFormataCPF(const cpf: string): string;
  function tbFormataCNPJ(const cpf: string): string;
  procedure GeraExtrato( nId : Integer ; dComp : TDateTime );
  procedure GeraExtratoCheque( nId : Integer ; dComp : TDateTime; ccaixa : string );
  procedure CarregaGrid ( dbGrid : TDbGridEh );
  procedure CarregaGridj ( dbGrid : TDBGrid );
  procedure CarregaGridNormal ( dbGrid : TDbGrid );
  procedure SalvaGrid ( dbGrid : TDbGridEh; lSomenteTamColuna : Boolean; flag : integer );
  procedure SalvaGridj ( dbGrid : TDbGrid; lSomenteTamColuna : Boolean; flag : integer );
  function GetDataField( qTab : TQuery ; TypeData : Integer ) : TStrings;
  function RTrim( S: String ) : String;
  function LTrim( S: String ) : String;
  function AllTrim( S: String ) : String;
  function IsTaskbarAutoHideOn : boolean;
  function VerificaAponta(codcustom, cnpj : string): integer;
  function getcomputer : string;
  function VerificaControle(codempresa : integer; computername, codsistema, username : string): integer;
  function VerificaEmpresa(codempresa : integer): integer;
  procedure GeraCompl( cTabela, cChave, cVlrChave : String) ;
  function ColigadaCliente(const codcof: string): string;
  function valorAutomatico(codautoinc, aplicacao : string) : integer;
  function NomeCampo(Nome, tabela: string): string;
  Procedure NomeCampoForm(NomeForm : TForm; query : TQuery; aux, hint : string);
  procedure Imprimir(Orientacao: integer ; dbgrid : TDBGridEh ; print : TPrintDBGridEh );
  function IsInteger(TestaString: String) : boolean;
  function RecortaCampoAntesBarra(Nome: string): string;
  function RetiraCaracter(texto : string) : string;
  procedure InsertMov(Tabela : string; sCampos : String; sValores : Variant );
  procedure geralog( tabela:string; rotina:string; msg_erro:string );
  function CheckCode39(sinpara:string) : boolean;
  procedure Mail(remetentenome: string; remetentemail : string; destinatario : String; assunto : string; Corpo: string);
  function GetSQLObject(aReport: TppCustomReport; var aSQL: TdaSQL): Boolean;
  function DataExtenso( dData : TDate ) : String;
  function extensoNaoMonetario (valor: real): string;
  procedure VerificaLocal (idprd : integer);
  procedure FaturaMovimento (idmov : integer; codtmv : string; qTmovCompl, qTmov, qTributoMovVisao, qTributoMov : TQuery);
  procedure AumentaEstoque (idmov : integer; codloc : string; qVisaoMovimento : TQuery);
  procedure BaixaEstoque (idmov : integer; codloc : string; qVisaoMovimento : TQuery);
  procedure GeraLancamento(idmovimento, filial, pagrec : integer; codpag, codcfo, numedoroc, codtdo, codcxa, codcusto : string; valorliq, valorbruto, valortributo : real; dataemissao : TDateTime);
  Function DifDias(DataVenc:TDateTime; DataAtual:TDateTime): String;
  Function AddDay(Data : TDateTime; Dias : Extended) : TDateTime;
  function EspacoDireito( S:String;tam:Integer ) : String;
  procedure VerificaSQLRel(SQL : String);
  procedure VerificaLancamentos(Tipo : Integer);
  Function CMC7Ok(CMC7 : String) : boolean;
  function FormatSecsToHMS(Secs: LongInt): string;
  Function DecimalHoras( cValor : real): real;
  procedure Ajustatela(Form : TForm);
  procedure AjustatelaMain;
  Function RemoveAcento(Str:String): String;
  procedure AchaComponente (Form : TForm);
  function OrdemGrid ( dbGrid : TDbGridEh ) : String;
  function iifi (lExp : Boolean; vTrue, vFalse : Variant ) : Integer;
  Function DifHora(Inicio,Fim : String):String;
  procedure ColocaFooterValores(Grid : TDbGridEh; sCampos : String );
  function valorAutomaticoEmpresa(codautoinc, aux : string; empresa : integer) : integer;
  function VerificaHorario(usuario: String):Boolean;
  function Acentos(Str:String): String;
  function Datafinal(dataini:tdatetime; dias_uteis:integer):tdatetime;
  function PegaProximoID(Tabela: String; Campo: String; FiltraColigada: Boolean = True): Integer;
  function TeclaPressionada(const Key: Integer): Boolean;
  procedure VerificaRelacionamentoExclusao(Tabela: String; Campo: Array of String; Valor : Array of String; Quoted : Array of Boolean);
  function FormataHora(QtdHoras: Real): String;
  function FormataHorario(HoraInicio: TDateTime; Intervalo: TDateTime; HoraFim: TDateTime; var QtdHoras : Real; Translado: TDatetime = 0): String;
  function RatForadeVigencia(Data: TDateTime): Boolean;
  function RatInterno(Cliente: Integer; Projeto: Integer): Boolean;
  function UsuarioAlteraRatdeOutros: String;
  function ColaboradorAgregado(ColaboradorPai: Integer; ColaboradorAgregado: Integer): Boolean;
  procedure RetornaVigenciaMeta(var DataInicio: TDate; var DataFim: TDate; DataReferencia: TDate);
  procedure RetornaDatasMesCorrente(var DataInicio: TDate; var DataFim: TDate; DataReferencia: TDate = 0);
  function UsuarioEmiteFatura: String;
  function UsuarioPermiteFaturamento: String;
  function FormataNome(Nome: String): String;
  function RetornaColaboradorUsuario: Integer;
  function ColaboradorComissionado(IdColaborador: Integer): Boolean;
  procedure ItemCheckListBox(CheckListBox: TCheckListBox);
  function RetornaInfoColaborador(Colaborador: Integer): String;
  function PegaProximoIDAutoInc(Codigo: String; FiltraColigada: Boolean = True): Integer;
  procedure DefineIntervaloPesquisa(Formulario: String; IdData: String; var DataInicial: TDate; var DataFinal: TDate; Usuario: String);
  procedure BloqueioEdicaoAgenda(Coligada: Integer; IdAgendaSemana: Integer; Bloqueia: Boolean);
  function RetornaEmailSupervisores: String;
  function FormataFloatSQL(Valor: Real): String;
  function RetornaFilialColaboradorLogado: Integer;
  function RetornaContaCaixaCliente(IdCliente: Integer): Integer;
  function RetornaTipoPagamentoCliente(IdCliente: Integer): String;
  function ClienteAtivo(IdCliente: Integer): Boolean;
  function RetornaValorHoraComissao(Coligada: Integer; Filial: Integer; Projeto: Integer): Real;


type
  TFieldDesc = record
    FName, FValue : String;
  end;
  TAccessLevel = (alBasic, alAdvanced, alAdministrator);
  TActionForm = (afNovo, afAbrir);
  TPostRecordType = (prPostCancel, prPostClose, prPostNew, prPostEdit);
  TChkFiltro  = (FLT_CHECKED = 1, FLT_UNCHECKED = -1, FLT_ALL = 0);
  TShowMode = (smInsert,smEdit);

implementation

Uses uMain, uDM, Math;

const
  { Captions }
  mbcWarning                                   = 'Aviso!';
  mbcInformation                               = 'InformaÁ„o';
  mbcError                                     = 'Erro!';
  mbcConfirmation                              = 'ConfirmaÁ„o';

 Unidades: array[1..9] of string = ('Um', 'Dois', 'Tres', 'Quatro', 'Cinco',
                                    'Seis', 'Sete', 'Oito', 'Nove');
 Dez: array[1..9] of string = ('Onze', 'Doze', 'Treze', 'Quatorze', 'Quinze',
                               'Dezesseis', 'Dezessete', 'Dezoito', 'Dezenove');
 Dezenas: array[1..9] of string = ('Dez', 'Vinte', 'Trinta', 'Quarenta',
                                   'Cinquenta', 'Sessenta', 'Setenta',
                                   'Oitenta', 'Noventa');
 Centenas: array[1..9] of string = ('Cento', 'Duzentos', 'Trezentos',
                                    'Quatrocentos', 'Quinhentos', 'Seiscentos',
                                    'Setecentos', 'Oitocentos', 'Novecentos');

 Meses : array[1..12] of String = ( 'Janeiro', 'Fevereiro', 'MarÁo', 'Abril', 'Maio', 'Junho',
                                    'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro' );

 diasemana: array[1..7] of String = ('Domingo', 'Segunda-Feira', 'TerÁa-Feira', 'Quarta-Feira', 'Quinta-Feira',
                                     'Sexta-Feira', 'S·bado');

//*******************************
//Rotina que verifica se determinado form j· foi criado ou n„o.
function valorAutomaticoEmpresa(codautoinc, aux : string; empresa : integer) : integer;
var qUpdate, qUltReg : TQuery;
begin

    qUpdate := TQuery.Create( nil );
    qUpdate.DatabaseName := DM.virux.DatabaseName;

    qUltReg := TQuery.Create( nil );
    qUltReg.DatabaseName := DM.virux.DatabaseName;

    qUltReg.Close;
    qUltReg.SQL.Clear;
    qUltReg.SQL.Add( ' SELECT VALAUTOINC FROM GAUTOINC WHERE CODCOLIGADA = ' );
    qUltReg.SQL.Add( IntToStr ( empresa ) + ' AND CODAUTOINC = ' + QuotedStr( codautoinc ) );
    qUltReg.Open;

    qUpdate.Close;
    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1 ) + ' WHERE ' );
    qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( codautoinc ) + ' AND CODCOLIGADA = ' + IntToStr (  Empresa ) );
    qUpdate.ExecSQL;

    Result := qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1;
end;

function FormAtivo( pForm : TForm ) : Boolean;
var Ativo: Boolean;
    X    : Integer;
begin
  Ativo := False;
  for X := 0 to Screen.FormCount -1 do
      begin
      if Screen.Forms[X] = pForm then
        Ativo := True;
      end;
  if Ativo then
     begin
     Result := True
     end
  else
     begin
     Result := False;
     end;
end;

function EditaQuery(pQuery:TQuery):Boolean;
var i: integer;
begin
  Result := false;
  With pQuery do
  begin
     Repeat
     I:=0;
     Try
     begin
        Edit;
     end;
     Except
     on EDataBaseError do
     Begin
       Result := true;
       i:=1;
       if MessageDlg('[00008] - Aviso: Registro em Uso, Aguardar Assistente ?', mtWarning, [mbOK,mbCancel], 0) = mrCancel then
       //if Application.MessageBox('Registro em Uso, Aguardar','Assistente',MB_YESNO) = IdNo then
            Begin
                Break;
            End;
            Sleep(500);
     End;
     end;
     Until i = 0;
  end;
end;

//Validando o CPF
//Implementation
//uses SysUtils;
function cpf(num: string): boolean;
var
    n1,n2,n3,n4,n5,n6,n7,n8,n9: integer;
   d1,d2: integer;
   digitado, calculado: string;
begin
   n1:=StrToInt(num[1]);
   n2:=StrToInt(num[2]);
   n3:=StrToInt(num[3]);
   n4:=StrToInt(num[4]);
   n5:=StrToInt(num[5]);
   n6:=StrToInt(num[6]);
   n7:=StrToInt(num[7]);
   n8:=StrToInt(num[8]);
   n9:=StrToInt(num[9]);
   d1:=n9*2+n8*3+n7*4+n6*5+n5*6+n4*7+n3*8+n2*9+n1*10;
   d1:=11-(d1 mod 11);
   if d1>=10 then
      d1:=0;
      d2:=d1*2+n9*3+n8*4+n7*5+n6*6+n5*7+n4*8+n3*9+n2*10+n1*11;
      d2:=11-(d2 mod 11);
      if d2>=10 then
         d2:=0;
         calculado:=inttostr(d1)+inttostr(d2);
         digitado:=num[10]+num[11];
         if calculado=digitado then
                  cpf:=true
            else
                  cpf:=false;
end;


//Verificando se um CNPJ È v·lido.
//Passe o valor do CNPJ em quest„o para a funÁ„o abaixo (em forma de string), caso seja retornado o valor de FALSE o CNPJ n„o È v·lido.

function VerificaHorario(usuario: String):Boolean;
VAR AGORA : TTime;
begin
  AGORA := Now;

  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  dm.QAux.SQL.Add( ' SELECT * FROM CRMUSUARIO ' );
  dm.QAux.SQL.Add( ' WHERE CODUSUARIO = ' + QuotedStr( usuario ) );
  dm.QAux.SQL.Add( ' AND ' + QuotedStr( TimeToStr( AGORA ) ) + ' BETWEEN HORAINI AND HORAFIM ' );
  DM.QAux.Open;

  IF ( DM.QAux.IsEmpty ) and ( LowerCase( usuario ) <> 'mestre' ) THEN
     Result := False
  ELSE
     Result := True;


end;
function Cnpj(xCNPJ: String):Boolean;
Var
  d1,d4,xx,nCount,fator,resto,digito1,digito2 : Integer;
   Check : String;
begin
d1 := 0;
d4 := 0;
xx := 1;
for nCount := 1 to Length( xCNPJ )-2 do
    begin
    if Pos( Copy( xCNPJ, nCount, 1 ), '/-.' ) = 0 then
    begin
    if xx < 5 then
    begin
    fator := 6 - xx;
    end
    else
   begin
   fator := 14 - xx;
   end;
   d1 := d1 + StrToInt( Copy( xCNPJ, nCount, 1 ) ) * fator;
   if xx < 6 then
    begin
    fator := 7 - xx;
   end
   else
   begin
   fator := 15 - xx;    end;
   d4 := d4 + StrToInt( Copy( xCNPJ, nCount, 1 ) ) * fator;
   xx := xx+1;
   end;
   end;
   resto := (d1 mod 11);
   if resto < 2 then
   begin
   digito1 := 0;
   end
   else
   begin
   digito1 := 11 - resto;
   end;
   d4 := d4 + 2 * digito1;
   resto := (d4 mod 11);
   if resto < 2 then
    begin
    digito2 := 0;
   end
   else
    begin
    digito2 := 11 - resto;
   end;
    Check := IntToStr(Digito1) + IntToStr(Digito2);
   if Check <> copy(xCNPJ,succ(length(xCNPJ)-2),2) then
    begin
    Result := False;
   end
   else
    begin
    Result := True;
   end;
 end;

function Dia( dData : TDate ) : String;
var cRet : String;
    Year, Month, Day : Word;
begin
   DecodeDate( dData, Year, Month, Day);
   cRet := StrZero( Day, 2 );
   Dia := cRet;
end;

function Ano( dData : TDate ) : String;
var cRet : String;
    Year, Month, Day : Word;
begin
   DecodeDate( dData, Year, Month, Day);
   cRet := StrZero( Year, 4 );
   Ano := cRet;
end;

function MesExt( dData : TDate ) : String;
var cRet : String;
    Year, Month, Day : Word;
begin
   DecodeDate( dData, Year, Month, Day);
   cRet := Meses[Month];
   MesExt := cRet;
end;

function EspacosDir;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:=S+' '
  else delete(S,tam,length(S)-tam);
  result:= S
end;

function EspacosEsq;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:=' '+S
  else delete(S,tam,length(S)-tam);
  result:= S
end;

function ZerosEsq;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:='0'+S
  else delete(S,tam,length(S)-tam);
  result:= S
end;

function DiadaSemana( Data : TDateTime ; lReduzido : Boolean ) : String;
var
  days: array[1..7] of string;
begin

  if lReduzido then
  begin
      days[1] := 'Dom';
      days[2] := 'Seg';
      days[3] := 'Ter';
      days[4] := 'Qua';
      days[5] := 'Qui';
      days[6] := 'Sex';
      days[7] := 'S·b';
  end
  else
  begin
      days[1] := 'Domingo';
      days[2] := 'Segunda';
      days[3] := 'TerÁa';
      days[4] := 'Quarta';
      days[5] := 'Quinta';
      days[6] := 'Sexta';
      days[7] := 'S·bado';
  end;

  DiadaSemana := days[ DayOfWeek(Data) ];

end;

function RTrim( S: String ) : String;
var i : integer; cRet : String;
begin
   cRet := '';
   for i := 1 to Length( s ) do
       if Copy( s, i, 1 ) <> ' ' then break;
   cRet := Copy( s, i, ( Length( s ) - ( i - 1 ) ) );
   RTrim := cRet;
end;

function LTrim( S: String ) : String;
var i : integer; cRet : String;
begin
   cRet := '';
   for i := Length( s ) downto 1 do
       if Copy( s, i, 1 ) <> ' ' then break;
   cRet := Copy( s, 1, i );
   LTrim := cRet;
end;

function AllTrim( S: String ) : String;
begin
    AllTrim := LTrim( RTrim( s ) );
end;

function StrZero( nNum, nTam : Integer ) : String;
var i : Integer; cNum,cRet : String;
begin
  cNum := IntToStr( nNum );
  cRet := cNum;
  for i := Length( cNum ) to nTam - 1 do
      cRet := '0'+cRet;
  StrZero := cRet;
end;

function StrTran( cStr, cProc, cMuda : String ) : String;
var i : Integer; cRet : String;
begin
   for i := 1 to Length( cStr ) do
       if Copy( cStr, i, 1 ) <> cProc then
          cRet := cRet + Copy( cStr, i, 1 );
   StrTran := cRet;
end;

function TxtFindKey( Texto : TStrings; cProcura : String; nColI, nTamanho : Integer ) : Integer;
var i, nRet : Integer;
begin
   nRet := 0;
   for i := 0 to Texto.Count - 1 do
   begin
       if Copy( Texto[i], nColI, nTamanho ) = cProcura then
       begin
          nRet := i;
          break;
       end;
   end;
   TxtFindKey := nRet;
end;

function FloatToStrF2( nValor : Real; nTam, nDec : Integer ): String;
var cAux, cAuxInt, cAuxDec : String;
begin

   DecimalSeparator := '.';
   cAux := EspacosEsq( FloatToStrF( nValor, ffNumber, nTam, nDec ), nTam );
   cAuxInt := Copy( cAux, 1, nTam-nDec-1 );
   cAuxDec := Copy( cAux, nTam-nDec+1, nDec );
   cAuxInt := StrTran( cAuxInt, '.', '' );
   cAux := ZerosEsq( AllTrim( cAuxInt+'.'+cAuxDec ), nTam );

   FloatToStrF2 := cAux;
end;

function FloatToStrF3( nValor : Real; nTam, nDec : Integer ): String;
var cAux, cAuxInt, cAuxDec : String;
begin

   DecimalSeparator := '.';
   cAux := EspacosEsq( FloatToStrF( nValor, ffNumber, nTam, nDec ), nTam );
   cAuxInt := Copy( cAux, 1, nTam-nDec-1 );
   cAuxDec := Copy( cAux, nTam-nDec+1, nDec );
   cAuxInt := StrTran( cAuxInt, '.', '' );
   cAux := EspacosEsq( AllTrim( cAuxInt+'.'+cAuxDec ), nTam );

   FloatToStrF3 := cAux;
end;

function StrPict( cStr, cPict : String ) : String;
var cRet, cRest : String; i : Integer;
begin

   cRet := '';
   cRest := cStr;

   for i := 1 to Length( cPict ) do
   begin

      if Pos( Copy( cPict, i, 1 ), '#9' ) > 0 then
      begin

         if cRest <> '' then
         begin
             cRet := cRet + Copy( cRest, 1, 1 );
             cRest := Copy( cRest, 2, Length( cRest ) );
         end
         else cRet := cRet + ' ';

      end
      else cRet := cRet + Copy( cPict, i, 1 );

   end;

   StrPict := cRet;

end;

function replicate ( cStr : String; nNum : Integer ) : String;
var cRet : String; i : Integer;
begin

   cRet := '';
   for i := 1 to nNum do
   begin
       cRet := cRet + cStr;
   end;

   replicate := cRet;

end;



function InverteData( cStr : String ) : String;
var cRet : String;
begin

   cRet := Copy( cStr, 4, 3 )+Copy( cStr, 1, 3 )+Copy( cStr, 7, 4 );
   InverteData := cRet;

end;

function DateAdd( cTip : String ; nAdd : Integer; dData : TDate ) : TDate;
var dRet : TDate; Ano, Mes, Dia : Word;
begin

   dRet := 0;
   DecodeDate(dData, Ano, Mes, Dia );

   if UpperCase( cTip ) = 'A' then
   begin

      Ano := Ano + 1;
      dRet := StrToDate( StrZero( Dia, 2 )+'/'+StrZero( Mes, 2)+'/'+StrZero( Ano, 4 ) );

   end;

   DateAdd := dRet;
   
end;

function DataDiff( cTip : String ; dDataIni, dDataFim : TDate ) : Integer;
var
  dAux : TDate;
  Ano1, Ano2, Mes1, Mes2, Dia1, Dia2 : Word;
  nRet : Integer;
begin

  nRet := 0;

  DecodeDate(dDataIni, Ano1, Mes1, Dia1);
  DecodeDate(dDataFim, Ano2, Mes2, Dia2);

  if dDataFim < dDataIni then nRet := 0
  else if UpperCase( cTip ) = 'A' then
  begin

     if Ano2 > Ano1 then
     begin

        if Mes2 >= Mes1 then
        begin
           if Dia2 >= Dia1 then nRet := Ano2 - Ano1
           else nRet := Ano2 - Ano1 - 1;
        end
        else nRet := Ano2 - Ano1 - 1;

     end
     else nRet := 0;

     //nAnos := nRet;

  end
  else if UpperCase( cTip ) = 'M' then
  begin

     dAux := dDataIni; nRet := 0;
     while dAux <= dDataFim do
     begin
        nRet := nRet + 1;
        dAux := IncMonth( dAux, 1);
     end;

  end;

  DataDiff := nRet;

end;

function ifs(Expressao: Boolean; CasoVerdadeiro, CasoFalso: String): String;
begin
 if Expressao
  then Result:=CasoVerdadeiro
  else Result:=CasoFalso;
end;

function MiniExtenso (trio: string): string;
var
Unidade, Dezena, Centena: string;
begin
Unidade:='';
Dezena:='';
Centena:='';
if (trio[2]='1') and (trio[3]<>'0') then
 begin
  Unidade:=Dez[strtoint(trio[3])];
  Dezena:='';
 end
else
 begin
  if trio[2]<>'0' then Dezena:=Dezenas[strtoint(trio[2])];
  if trio[3]<>'0' then Unidade:=Unidades[strtoint(trio[3])];
 end;
if (trio[1]='1') and (Unidade='') and (Dezena='')
 then Centena:='cem'
else
 if trio[1]<>'0'
  then Centena:=Centenas[strtoint(trio[1])]
  else Centena:='';
 Result:= Centena + ifs((Centena<>'') and ((Dezena<>'') or (Unidade<>'')), ' e ', '')
          + Dezena + ifs((Dezena<>'') and (Unidade<>''),' e ', '') + Unidade;
end;


function extenso (valor: real): string;
var
 Centavos, Centena, Milhar, Texto : string;
begin
if (valor>999999.99) or (valor<0) then
 begin
  {
  msg:='O valor est· fora do intervalo permitido.';
  msg:=msg+'O n˙mero deve ser maior ou igual a zero e menor que 999.999,99.';
  msg:=msg+' Se n„o for corrigido o n˙mero n„o ser· escrito por extenso.';
  showmessage(msg);
  }
  Result:='';
  exit;
 end;
if valor=0 then
 begin
  Result:='';
  Exit;
 end;
Texto:=formatfloat('000000.00',valor);
Milhar:=MiniExtenso(Copy(Texto,1,3));
Centena:=MiniExtenso(Copy(Texto,4,3));
Centavos:=MiniExtenso('0'+Copy(Texto,8,2));
Result:=Milhar;
if Milhar<>'' then
  if copy(texto,4,3)='000' then
   Result:=Result+' Mil Reais'
  else
   Result:=Result+' Mil, ';
if (((copy(texto,4,2)='00') and (Milhar<>'')
    and (copy(texto,6,1)<>'0')) and (centavos=''))
    and (Centena<>'') then Result:=Result+' e ';
if (Milhar+Centena <>'') then Result:=Result+Centena;
if (Milhar='') and (copy(texto,4,3)='001') then
  Result:=Result+' Real'
 else
  if (copy(texto,4,3)<>'000') then Result:=Result+' Reais';
if Centavos='' then
 begin
  Result:=Result+'.';
  Exit;
 end
else
 begin
  if Milhar+Centena='' then
    Result:=Centavos
   else
    Result:=Result+', e '+Centavos;
if (copy(texto,8,2)='01') and (Centavos<>'') then
  Result:=Result+' Centavo.'
 else
  Result:=Result+' Centavos.';
end;
end;

function iifi (lExp : Boolean; vTrue, vFalse : Variant ) : Integer;
var vRet : Variant;
begin
  if lExp then vRet := vTrue
  else vRet := vFalse;
  iifi := vRet;
end;

function iif( lExp : Boolean; vTrue, vFalse : Variant ) : Variant;
var vRet : Variant;
begin
  if lExp then vRet := vTrue
  else vRet := vFalse;
  iif := vRet;
end;

function right( cStr : String; nPos : Integer ) : String;
var cRet : String;
begin

   cRet := Copy( cStr, Length( cStr ) - nPos + 1, nPos );

   right := cRet;

end;

function tbFormataCPF(const cpf: string): string;
var
I: integer;
begin
  Result := '';
  for I := 1 to Length(cpf) do
  if cpf[I] in ['0'..'9'] then
     Result := Result + cpf[I]
  else if cpf[I] in [' '] then
     Result := Result + '0';
  if Length(Result) <> 11 then
  raise Exception.Create('CPF inv·lido.')
  else

end;

function tbFormataCNPJ(const cpf: string): string;
var
I: integer;
begin
  Result := '';
  for I := 1 to Length(cpf) do
  if cpf[I] in ['0'..'9'] then
     Result := Result + cpf[I]
  else if cpf[I] in [' '] then
     Result := Result + '0';
  if Length(Result) <> 14 then
  raise Exception.Create('CNPJ inv·lido.')
  else

end;

procedure GeraExtrato( nId : Integer ; dComp : TDateTime );
var qCon, qUlt, qSql, qUpdateIDX : TQuery;
    nIdEx, status : Integer;
    cDec : Char;
begin

   if ( dComp = 0 )  then
      status := 0
   else
    status := 1;

   cDec := DecimalSeparator;
   DecimalSeparator := '.';

   qSql := TQuery.Create( nil );
   qCon := TQuery.Create( nil );
   qUlt := TQuery.Create( nil );
   qUpdateIDX := TQuery.Create( nil );

   qSql.DataBaseName := 'BD';
   qCon.DataBaseName := 'BD';
   qUlt.DataBaseName := 'BD';
   qUpdateIDX.DataBaseName := 'BD';

   qSql.SQL.Clear;
   qCon.SQL.Clear;
   qUlt.SQL.Clear;
   qUpdateIDX.SQL.Clear;

   qUlt.SQL.Add( 'SELECT MAX ( ISNULL ( IDXCX,0 ) ) ULT FROM FXCX ' );
   qUlt.Open;

   nIdEx := qUlt.FieldByName( 'ULT' ).AsInteger + 1;
   qUlt.Close;

   qUpdateIDX.SQL.Add( 'UPDATE FLAN SET IDXCX = ' + IntToStr ( nIdEx ) + ' WHERE IDLAN = ' + IntToStr ( nId ) );
   qUpdateIDX.ExecSQL;


   qCon.SQL.Add( 'SELECT * FROM FLAN ' );
   qCon.SQL.Add( ' WHERE IDLAN = ' + IntToStr( nId ) );
   qCon.Open;



   qSql.SQL.Add( ' INSERT INTO FXCX ( CODEMPRESA, IDXCX, PAGREC, STATUSFXCX, CODCXA, DATA, DATACOMPENSACAO, NUMERODOCUMENTO, VALORLIQUIDO, HIST ) ' );
   qSql.SQL.Add( ' VALUES ( ' + IntToStr ( fMain.Empresa ) + ' , ' );
   qSql.SQL.Add( IntToStr( nIdEx ) + ' , ' );
   qSql.SQL.Add( qCon.FieldByName( 'PAGREC' ).AsString + ', ' );
   qSql.SQL.Add( IntToStr ( status ) + ', ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'CODCXA' ).AsString ) + ' , ' );
   qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', Trunc(Now) ) ) + ' , ' );
   if Trunc( dComp ) > 0 then qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', dComp ) ) + ' , ' )
   else qSql.SQL.Add( 'null , ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'NUMERODOCUMENTO' ).AsString ) + ' , ' );
   qSql.SQL.Add( FloatToStrF( qCon.FieldByName( 'VALORBAIXADO' ).AsFloat, ffGeneral, 15, 2) + ' , ' );
   qSql.SQL.Add( 'null ) ' );
   qSql.ExecSql;
   qCon.Close;

   DecimalSeparator := cDec;

end;

procedure GeraExtratoCheque( nId : Integer ; dComp : TDateTime; ccaixa : string );
var qCon, qUlt, qSql, qUpdateIDX : TQuery;
    nIdEx, status : Integer;
    cDec : Char;
begin

   if ( dComp = 0 )  then
      status := 0
   else
    status := 1;

   cDec := DecimalSeparator;
   DecimalSeparator := '.';

   qSql := TQuery.Create( nil );
   qCon := TQuery.Create( nil );
   qUlt := TQuery.Create( nil );
   qUpdateIDX := TQuery.Create( nil );

   qSql.DataBaseName := DM.virux.DatabaseName;
   qCon.DataBaseName := DM.virux.DatabaseName;
   qUlt.DataBaseName := DM.virux.DatabaseName;
   qUpdateIDX.DataBaseName := DM.virux.DatabaseName;

   qSql.SQL.Clear;
   qCon.SQL.Clear;
   qUlt.SQL.Clear;
   qUpdateIDX.SQL.Clear;

   qUlt.SQL.Add( 'SELECT MAX ( ISNULL ( IDXCX,0 ) ) ULT FROM FXCX ' );
   qUlt.Open;

   nIdEx := qUlt.FieldByName( 'ULT' ).AsInteger + 1;
   qUlt.Close;

   qUpdateIDX.SQL.Add( 'UPDATE FLAN SET IDXCX = ' + IntToStr ( nIdEx ) + ' WHERE IDLAN = ' + IntToStr ( nId ) );
   qUpdateIDX.ExecSQL;


   qCon.SQL.Add( 'SELECT * FROM FLAN ' );
   qCon.SQL.Add( ' WHERE IDLAN = ' + IntToStr( nId ) );
   qCon.Open;



   qSql.SQL.Add( ' INSERT INTO FXCX ( CODEMPRESA, IDXCX, PAGREC, STATUSFXCX, CODCXA, DATA, DATACOMPENSACAO, NUMERODOCUMENTO, VALORLIQUIDO, HIST) ' );
   qSql.SQL.Add( ' VALUES ( ' + IntToStr ( fMain.Empresa ) + ', ' );
   qSql.SQL.Add( IntToStr( nIdEx ) + ' , ' );
   qSql.SQL.Add( qCon.FieldByName( 'PAGREC' ).AsString + ', ' );
   qSql.SQL.Add( IntToStr ( status ) + ', ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'CODCXA' ).AsString ) + ' , ' );
   qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', date ) ) + ' , ' );
   if dComp > 0 then qSql.SQL.Add( QuotedStr( FormatDateTime( 'mm/dd/yyyy', dComp ) ) + ' , ' )
   else qSql.SQL.Add( 'null , ' );
   qSql.SQL.Add( QuotedStr( qCon.FieldByName( 'NUMERODOCUMENTO' ).AsString ) + ' , ' );
   qSql.SQL.Add( FloatToStrF( qCon.FieldByName( 'VALORBAIXADO' ).AsFloat, ffGeneral, 15, 2) + ' , ' );
   qSql.SQL.Add( 'null ) ' );
   qSql.ExecSql;
   qCon.Close;

   DecimalSeparator := cDec;

end;


procedure CarregaGrid ( dbGrid : TDbGridEh );
var qSql, qQuery : TQuery;
    i : Integer;
    lVisivel, lTag : Boolean;
    cColOrd : String;
    mArq : TStringList;
    cTagOK : String;
    ColFixa : integer;
begin
  ColFixa           := dbgrid.FrozenCols;
  dbGrid.FrozenCols := 0;

  qSql   := TQuery.Create( nil );
  qQuery := TQuery.Create( nil );
  qSql.DataBasename   := DM.virux.DatabaseName;
  qQuery.DataBasename := DM.virux.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM CRMCONFIGCOL' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
  qSQL.SQL.Add( ' ORDER BY SEQ' );
  qSQL.Open;

  if qSQL.Eof then
  begin
     For i := 0 to dbGrid.Columns.Count - 1 do
     begin
         try
           lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
         except
           lTag := True;
         end;

         if lTag then
         begin
             if dbGrid.Columns[i].Visible then
             begin

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
                 qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );

                 // caso for o indice corrente
                 if dbGrid.Columns[i].Title.Font.Color = clRed then
                    qSQL.SQL.Add( '1' )
                 else qSQL.SQL.Add( '0' );

                 qSQL.SQL.Add( ' ) ' );

                 qSQL.ExecSQL;

             end;
         end
         else
         begin
             dbGrid.Columns[i].Visible := False;
         end;


     end;

  end
  else
  begin

     mArq := TStringList.Create;
     mArq.Clear;
     cTagOK := '';

     
     for i := 0 to dbGrid.Columns.Count - 1 do
     begin

         if dbGrid.Columns[i].Title.Font.Color = clRed then
            cColOrd := dbGrid.Columns[i].FieldName;

         lVisivel := False;
         lTag := False;
         qSQL.First;
         while not qSQL.Eof do
         begin

             if qSQL.FieldByName( 'COLUNA' ).AsString =
                dbGrid.Columns[i].FieldName then
             begin

               try
                  lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
               except
                  lTag := True;
               end;
               if lTag then
               begin
                  lVisivel := True;
                  cTagOK := cTagOK + '.'+dbGrid.Columns[i].FieldName;
               end;
               break;

             end;
             qSQL.Next;

         end;

         if ( not lVisivel ) and ( not lTag ) then
            mArq.Add( EspacosDir( dbGrid.Columns[i].FieldName, 50 )+IntToStr( dbGrid.Columns[i].Width )  );

     end;

     dbGrid.Columns.Clear;

     qSQL.First;
     while not qSQL.Eof do
     begin

         if Pos( qSql.FieldByName( 'COLUNA' ).AsString, cTagOK ) > 0 then
         begin
             dbGrid.Columns.Add;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    qSql.FieldByName( 'COLUNA' ).AsString;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                    qSql.FieldByName( 'TAMANHO' ).AsInteger;

             if cColOrd = qSql.FieldByName( 'COLUNA' ).AsString then
                dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Title.Font.Color := clRed;
         end;

         qSQL.Next;

     end;

     // colunas que v„o ficar invisivel
     For i := 0 to mArq.Count - 1 do
     begin

         dbGrid.Columns.Add;
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    AllTrim( Copy( mArq[i],1,50 ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                StrToInt( AllTrim( Copy( mArq[i],51,5 ) ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Visible := False;

     end;


  end;

  dbGrid.FrozenCols := ColFixa;
end;

procedure CarregaGridj ( dbGrid : TDbGrid );
var qSql, qQuery : TQuery;
    i : Integer;
    lVisivel, lTag : Boolean;
    cColOrd : String;
    mArq : TStringList;
    cTagOK : String;
    ColFixa : integer;
begin
//  ColFixa           := dbgrid.FrozenCols;
//  dbGrid.FrozenCols := 0;

  qSql   := TQuery.Create( nil );
  qQuery := TQuery.Create( nil );
  qSql.DataBasename   := DM.virux.DatabaseName;
  qQuery.DataBasename := DM.virux.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM CRMCONFIGCOL' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
  qSQL.SQL.Add( ' ORDER BY SEQ' );
  qSQL.Open;

  if qSQL.Eof then
  begin
     For i := 0 to dbGrid.Columns.Count - 1 do
     begin
         try
           lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
         except
           lTag := True;
         end;

         if lTag then
         begin
             if dbGrid.Columns[i].Visible then
             begin

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr ( fMain.Empresa ) + ', ' );
                 qSQL.SQL.Add( quotedstr( fMain.usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );

                 // caso for o indice corrente
                 if dbGrid.Columns[i].Title.Font.Color = clRed then
                    qSQL.SQL.Add( '1' )
                 else qSQL.SQL.Add( '0' );

                 qSQL.SQL.Add( ' ) ' );

                 qSQL.ExecSQL;

             end;
         end
         else
         begin
             dbGrid.Columns[i].Visible := False;
         end;


     end;

  end
  else
  begin

     mArq := TStringList.Create;
     mArq.Clear;
     cTagOK := '';

     
     for i := 0 to dbGrid.Columns.Count - 1 do
     begin

         if dbGrid.Columns[i].Title.Font.Color = clRed then
            cColOrd := dbGrid.Columns[i].FieldName;

         lVisivel := False;
         lTag := False;
         qSQL.First;
         while not qSQL.Eof do
         begin

             if qSQL.FieldByName( 'COLUNA' ).AsString =
                dbGrid.Columns[i].FieldName then
             begin

               try
                  lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
               except
                  lTag := True;
               end;
               if lTag then
               begin
                  lVisivel := True;
                  cTagOK := cTagOK + '.'+dbGrid.Columns[i].FieldName;
               end;
               break;

             end;
             qSQL.Next;

         end;

         if ( not lVisivel ) and ( not lTag ) then
            mArq.Add( EspacosDir( dbGrid.Columns[i].FieldName, 50 )+IntToStr( dbGrid.Columns[i].Width )  );

     end;

     dbGrid.Columns.Clear;

     qSQL.First;
     while not qSQL.Eof do
     begin

         if Pos( qSql.FieldByName( 'COLUNA' ).AsString, cTagOK ) > 0 then
         begin
             dbGrid.Columns.Add;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    qSql.FieldByName( 'COLUNA' ).AsString;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                    qSql.FieldByName( 'TAMANHO' ).AsInteger;

             if cColOrd = qSql.FieldByName( 'COLUNA' ).AsString then
                dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Title.Font.Color := clRed;
         end;

         qSQL.Next;

     end;

     // colunas que v„o ficar invisivel
     For i := 0 to mArq.Count - 1 do
     begin

         dbGrid.Columns.Add;
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    AllTrim( Copy( mArq[i],1,50 ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                StrToInt( AllTrim( Copy( mArq[i],51,5 ) ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Visible := False;

     end;


  end;

//  dbGrid.FrozenCols := ColFixa;
end;


procedure CarregaGridNormal ( dbGrid : TDbGrid );
var qSql, qQuery : TQuery;
    i : Integer;
    lVisivel, lTag : Boolean;
    cColOrd : String;
    mArq : TStringList;
    cTagOK : String;
begin


  qSql   := TQuery.Create( nil );
  qQuery := TQuery.Create( nil );
  qSql.DataBasename   := DM.virux.DatabaseName;
  qQuery.DataBasename := DM.virux.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM MCCONFIGCOL' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
  qSQL.SQL.Add( ' ORDER BY SEQ' );
  qSQL.Open;

  if qSQL.Eof then
  begin
     For i := 0 to dbGrid.Columns.Count - 1 do
     begin
         try
           lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
         except
           lTag := True;
         end;

         if lTag then
         begin
             if dbGrid.Columns[i].Visible then
             begin

                 qSQL.SQL.Clear;
                 qSQL.SQL.Add( 'INSERT INTO MCCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
                 qSQL.SQL.Add( IntToStr( fMain.Empresa ) + ', ' + quotedstr( fMain.Usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
                 qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
                 qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
                 qSQL.SQL.Add( IntToStr( i )+ ' , ' );

                 // caso for o indice corrente
                 if dbGrid.Columns[i].Title.Font.Color = clRed then
                    qSQL.SQL.Add( '1' )
                 else qSQL.SQL.Add( '0' );

                 qSQL.SQL.Add( ' ) ' );

                 qSQL.ExecSQL;

             end;
         end
         else
         begin
             dbGrid.Columns[i].Visible := False;
         end;


     end;

  end
  else
  begin

     mArq := TStringList.Create;
     mArq.Clear;
     cTagOK := '';


     for i := 0 to dbGrid.Columns.Count - 1 do
     begin

         if dbGrid.Columns[i].Title.Font.Color = clRed then
            cColOrd := dbGrid.Columns[i].FieldName;

         lVisivel := False;
         lTag := False;
         qSQL.First;
         while not qSQL.Eof do
         begin

             if qSQL.FieldByName( 'COLUNA' ).AsString =
                dbGrid.Columns[i].FieldName then
             begin

               try
                  lTag := dbGrid.DataSource.DataSet.FieldByName(dbGrid.Columns[i].FieldName).Tag <> 0;
               except
                  lTag := True;
               end;
               if lTag then
               begin
                  lVisivel := True;
                  cTagOK := cTagOK + '.'+dbGrid.Columns[i].FieldName;
               end;
               break;

             end;
             qSQL.Next;

         end;

         if ( not lVisivel ) and ( not lTag ) then
            mArq.Add( EspacosDir( dbGrid.Columns[i].FieldName, 50 )+IntToStr( dbGrid.Columns[i].Width )  );

     end;

     dbGrid.Columns.Clear;

     qSQL.First;
     while not qSQL.Eof do
     begin

         if Pos( qSql.FieldByName( 'COLUNA' ).AsString, cTagOK ) > 0 then
         begin
             dbGrid.Columns.Add;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                    qSql.FieldByName( 'COLUNA' ).AsString;
             dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                    qSql.FieldByName( 'TAMANHO' ).AsInteger;

             if cColOrd = qSql.FieldByName( 'COLUNA' ).AsString then
                dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Title.Font.Color := clRed;
         end;

         qSQL.Next;

     end;

     // colunas que v„o ficar invisivel
     For i := 0 to mArq.Count - 1 do
     begin

         dbGrid.Columns.Add;
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].FieldName :=
                AllTrim( Copy( mArq[i],1,50 ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Width :=
                StrToInt( AllTrim( Copy( mArq[i],51,5 ) ) );
         dbGrid.Columns.Items[ dbGrid.Columns.Count - 1 ].Visible := False;

     end;


  end;


end;

function GetDataField( qTab : TQuery ; TypeData : Integer ) : TStrings;
var cCampos : TStrings; i : Integer;
begin

  cCampos := TStringList.create;

  for i := 0 to QTab.Fields.Count - 1 do
  begin

     If QTab.Fields[i].Tag = 1 then
     Begin

        if TypeData = 1 then cCampos.Add( QTab.Fields[i].FieldName )
        else if TypeData = 2 then cCampos.Add( QTab.Fields[i].DisplayLabel )
        else
        begin
           if ( QTab.Fields[i].DataType = ftDate ) or ( QTab.Fields[i].DataType = ftDateTime ) then
              cCampos.Add( 'DATA' )
           else cCampos.Add( 'OUTROS' );
        end;

     end;

  end;
  GetDataField := cCampos;

end;


procedure SalvaGrid ( dbGrid : TDbGridEh; lSomenteTamColuna : Boolean; flag : integer );
var qSql : TQuery;
    i, nSeq : Integer;
begin

  nSeq := 0;
  qSql := TQuery.Create( nil );
  qSql.DataBasename := DM.virux.DatabaseName;

  if not lSomenteTamColuna then
  begin

      qSQL.SQL.Clear;
      qSQL.SQL.Add( ' DELETE FROM CRMCONFIGCOL' );
      qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
      qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
      qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
      qSQL.ExecSql;

       nSeq := 0;

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
               qSQL.SQL.Add( IntToStr( fMain.Empresa ) + ', ' + quotedstr( fMain.Usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
               qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
               qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
               qSQL.SQL.Add( IntToStr( nSeq )+ ' , ' );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( '2' )
                 else
                    qSQL.SQL.Add( '1' )
               end
               else
                 qSQL.SQL.Add( '0' );

               qSQL.SQL.Add( ' ) ' );
               qSQL.ExecSQL;

           end;

       end;

  end
  else
  begin

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'UPDATE CRMCONFIGCOL SET TAMANHO = '+IntToStr( dbGrid.Columns[i].Width ) );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( ', ORDINDICE = 2' )
                 else
                    qSQL.SQL.Add( ', ORDINDICE = 1' );
               end
               else
                  qSQL.SQL.Add( ', ORDINDICE = 0' );

               qSQL.SQL.Add( ', SEQ = ' + IntToStr (nSeq) + ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
               qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
               qSQL.SQL.Add( 'AND COLUNA = '+quotedstr( dbGrid.Columns[i].FieldName ) );
               qSQL.SQL.Add( 'AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
               qSQL.ExecSQL;

           end;

       end;

  end;
end;

procedure SalvaGridj ( dbGrid : TDbGrid; lSomenteTamColuna : Boolean; flag : integer );
var qSql : TQuery;
    i, nSeq : Integer;
begin

  nSeq := 0;
  qSql := TQuery.Create( nil );
  qSql.DataBasename := DM.virux.DatabaseName;

  if not lSomenteTamColuna then
  begin

      qSQL.SQL.Clear;
      qSQL.SQL.Add( ' DELETE FROM CRMCONFIGCOL' );
      qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
      qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
      qSQL.SQL.Add( ' AND CODCOLIGADA = '+IntToStr( fMain.Empresa ) );
      qSQL.ExecSql;

       nSeq := 0;

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'INSERT INTO CRMCONFIGCOL ( CODCOLIGADA, CODUSUARIO, TAGGRID, COLUNA, TAMANHO, SEQ, ORDINDICE ) VALUES (' );
               qSQL.SQL.Add( IntToStr( fMain.Empresa ) + ', ' + quotedstr( fMain.Usuario )+', '+IntToStr( dbGrid.Tag )+', ' );
               qSQL.SQL.Add( quotedstr( dbGrid.Columns[i].FieldName )+', ' );
               qSQL.SQL.Add( IntToStr( dbGrid.Columns[i].Width )+' , ' );
               qSQL.SQL.Add( IntToStr( nSeq )+ ' , ' );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( '2' )
                 else
                    qSQL.SQL.Add( '1' )
               end
               else
                 qSQL.SQL.Add( '0' );

               qSQL.SQL.Add( ' ) ' );
               qSQL.ExecSQL;

           end;

       end;

  end
  else
  begin

       For i := 0 to dbGrid.Columns.Count - 1 do
       begin

           if dbGrid.Columns[i].Visible then
           begin
               nSeq := nSeq + 1;
               qSQL.SQL.Clear;
               qSQL.SQL.Add( 'UPDATE CRMCONFIGCOL SET TAMANHO = '+IntToStr( dbGrid.Columns[i].Width ) );

               // caso for o indice corrente
               if dbGrid.Columns[i].Title.Font.Color = clRed then
               begin
                 if flag = 0 then
                    qSQL.SQL.Add( ', ORDINDICE = 2' )
                 else
                    qSQL.SQL.Add( ', ORDINDICE = 1' );
               end
               else
                  qSQL.SQL.Add( ', ORDINDICE = 0' );

               qSQL.SQL.Add( ', SEQ = ' + IntToStr (nSeq) + ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
               qSQL.SQL.Add( 'AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
               qSQL.SQL.Add( 'AND COLUNA = '+quotedstr( dbGrid.Columns[i].FieldName ) );
               qSQL.SQL.Add( 'AND CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
               qSQL.ExecSQL;

           end;

       end;

  end;
end;


function VerificaAponta(codcustom, cnpj : string): integer;
var senha : TLbBlowfish;
    qVerifica, qUpdate : TQuery;
begin

  result := 0;

  senha := TLbBlowfish.Create( nil );
  senha.GenerateKey('Three can keep a secret, if two are dead.CUSTOM');

  qVerifica := TQuery.Create( nil );
  qVerifica.Close;
  qVerifica.SQL.Clear;
  qVerifica.SQL.Add( 'SELECT * FROM SYSDATAFILE2 WHERE CODCUSTOM = ''' + senha.EncryptString ( codcustom ) + '''' );
  try
  begin
    qVerifica.Open;
    if ( senha.DecryptString ( qVerifica.FieldByName( 'ATIVO' ).AsString ) = '2' )then
    begin
     Result := 2;
    end
    else if ( senha.DecryptString ( qVerifica.FieldByName( 'ATIVO' ).AsString ) = '1' )then
    begin
      if ( senha.DecryptString ( qVerifica.FieldByName('CNPJ').AsString )= CNPJ ) and
         ( senha.DecryptString ( qVerifica.FieldByName('CODCUSTOM').AsString )= codcustom )  then
      begin
        Result := 1;
      end
      else
      begin
        MessageDlg('[00009] - Aviso: CustomizaÁ„o n„o autorizada para esta empresa !!!'+#13+#10+'Favor entrar em contato com a RM Limeira !!!', mtWarning, [mbOK], 0);
      end;
    end
    else
    begin
//      ShowMessage('Data Controle: '+ DateTimetoStr( CorporeRM.DataSistema ));
//      ShowMessage('Data Inicial: '+ ( senha.DecryptString ( qVerifica.FieldByName( 'DATAINICIAL' ).AsString ) ));

      if DateTimeToStr( TRUNC(NOW) ) < ( senha.DecryptString ( qVerifica.FieldByName( 'DATAINICIAL' ).AsString ) ) then
      begin
        MessageDlg('[00010] - Aviso: CustomizaÁ„o n„o autorizada para esta empresa !!!'+#13+#10+'Favor entrar em contato com a RM Limeira !!!', mtWarning, [mbOK], 0);
        Result := 2;
      end
      else
      begin
        // Atualiza a Data de Controle
        qUpdate := TQuery.Create( nil );
        qUpdate.Close;
        qUpdate.SQL.Clear;
        qUpdate.SQL.Add('UPDATE SYSDATAFILE2 SET DATACONTROLE='+ QuotedStr( senha.EncryptString ( DateTimetoStr( Trunc(Now) )))+'');
        qUpdate.ExecSQL;

         if ( senha.DecryptString ( qVerifica.FieldByName( 'DATACONTROLE' ).AsString ) ) <= ( senha.DecryptString ( qVerifica.FieldByName( 'DATAEXPIRA' ).AsString ) ) then
         begin
           if ( senha.DecryptString ( qVerifica.FieldByName( 'DATACONTROLE' ).AsString ) ) >= ( senha.DecryptString ( qVerifica.FieldByName( 'DATAINICIAL' ).AsString ) ) then
           begin
              Result := 0;
           end;
         end
         else
         begin
           MessageDlg('[00011] - Aviso: Expirou a data de validade para DemonstraÁ„o !!!'+#13+#10+'Favor entrar em contato com a RM Limeira !!!', mtWarning, [mbOK], 0);
           Result := 2;
         end;
      end;
    end;
  end;
  except
   begin
    ShowMessage('[00003] - Erro: Aponta N„o Importado !!' + #13 + 'Favor Entrar em Contato com o Departamento de CustomizaÁ„o !!');
    result := 3;
   end;
 end;

end;


function getcomputer : string;
var
registro : tregistry;
// see windows.pas and WIN32 Help for details
VersionInfo : TOSVersionInfo;

begin
  //  we _must_ set size field, or it won't work
  VersionInfo.dwOSVersionInfoSize := SizeOf(VersionInfo);
  if  GetVersionEx( VersionInfo ) then
  with VersionInfo do
  begin
    case dwPlatformID of
     //Windows 98 ou 95
     //------------------------
     VER_PLATFORM_WIN32_WINDOWS:
        begin
          registro:=tregistry.create;
          registro.RootKey:=HKEY_LOCAL_MACHINE;
          registro.openkey('System\CurrentControlSet\Services\VXD\VNETSUP',false);
          result:=registro.readstring('ComputerName');
        end;
     //Windows 2000
     //-------------------
     VER_PLATFORM_WIN32_NT     :
        begin
          registro:=tregistry.create;
          registro.RootKey:=HKEY_LOCAL_MACHINE;
          registro.openkey('System\CurrentControlSet\Control\ComputerName\ComputerName',false);
          result:=registro.readstring('ComputerName');
        end;
    end;
  end;
end;


function VerificaControle(codempresa : integer; computername, codsistema, username : string): integer;
var senha : TLbBlowfish;
    qVerifica, qLogin, qMaxLogin, qInsereLogin, qNroLogin : TQuery;
    vcontrole1, vcontrole2, vcontrole3, vcontrolecgc : integer;
begin

  senha := TLbBlowfish.Create( nil );
  senha.GenerateKey('Three can keep a secret, if two are dead.CUSTOM');

  qVerifica := TQuery.Create( nil );
  qVerifica.DatabaseName := DM.virux.DatabaseName;
  qVerifica.Close;
  qVerifica.SQL.Clear;
  qVerifica.SQL.Add( 'SELECT * FROM GEMPRESAS' );
  qVerifica.SQL.Add( 'WHERE CODEMPRESA = 1 ');
//  qVerifica.SQL.SaveToFile('c:\empresa.sql');
  try
  begin
    qVerifica.Open;

    if qVerifica.FieldByName('TIPOEMPRESA').AsInteger = 1 then
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,17,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,8,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end
     else
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,13,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,5,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end;

    if (( qVerifica.FieldByName( 'CONTROLE1' ).AsInteger = vcontrole1 ) and
        ( qVerifica.FieldByName( 'CONTROLE2' ).AsInteger = vcontrole2 ) and
        ( qVerifica.FieldByName( 'CONTROLE3' ).AsInteger = vcontrole3 ) and
        ( qVerifica.FieldByName( 'CONTROLACGC' ).AsInteger = vcontrolecgc )) then
      begin

        qMaxLogin := TQuery.Create( nil );
        qMaxLogin.DatabaseName := DM.virux.DatabaseName;
        qMaxLogin.Close;
        qMaxLogin.SQL.Clear;
        qMaxLogin.SQL.Add( 'SELECT COUNT(*) MAXACESSOS FROM SYSLOGIN' );
        qMaxLogin.Open;

        if qMaxLogin.Fieldbyname('MAXACESSOS').AsInteger < qVerifica.Fieldbyname('MAXACESSOS').AsInteger then
          begin
            qLogin := TQuery.Create( nil );
            qLogin.DatabaseName := DM.virux.DatabaseName;
            qLogin.Close;
            qLogin.SQL.Clear;
            qLogin.SQL.Add( 'SELECT * FROM SYSLOGIN' );
            qLogin.SQL.Add( 'WHERE COMPUTERNAME = ' + quotedstr(computername) );
            qLogin.SQL.Add( 'AND CODSISTEMA = ' + quotedstr(codsistema) );
            qLogin.Open;

            if qLogin.RecordCount > 0 then
              begin
               ShowMessage('[00004] - Aviso: Este Computador ja Esta com Uma EstaÁ„o' + #13 + ' Deste Aplicativo em Uso !!');
               Result := 2;
              end
             else
              begin
                qNroLogin := TQuery.Create( nil );
                qNroLogin.DatabaseName := DM.virux.DatabaseName;
                qNroLogin.Close;
                qNroLogin.SQL.Clear;
                qNroLogin.SQL.Add( 'SELECT (ISNULL(MAX(LOGINID),0) + 1) AS IDLOGIN FROM SYSLOGIN' );
                qNroLogin.Open;

                qInsereLogin := TQuery.Create( nil );
                qInsereLogin.DatabaseName := DM.virux.DatabaseName;
                qInsereLogin.Close;
                qInsereLogin.SQL.Clear;
                qInsereLogin.SQL.Add( 'INSERT INTO SYSLOGIN (LOGINID,USERNAME,COMPUTERNAME,CODSISTEMA,LOGINTIME)' );
                qInsereLogin.SQL.Add( 'VALUES (' + qNroLogin.Fieldbyname('IDLOGIN').AsString + ',' + quotedstr(username) + ',' + quotedstr(getcomputer) + ',' + QuotedStr ( codsistema ) + ',' + 'getdate()' + ')' );
                qInsereLogin.SQL.SaveToFile( 'C:\tgeste.sql' );
                qInsereLogin.ExecSQL;

                Result := 1;
              end;
          end
         else
          begin
            ShowMessage('[00005] - Erro: Exedeu o N˙mero de Acessos Simultaneos !!');
            Result := 2;
          end;
      end
     else
      begin
        MessageDlg('[00012] - Erro: Parametros Globais Inv·lidos !!', mtError, [mbOK], 0);
        Result := 2;
      end;
   end;
  except
   begin
    ShowMessage('[00006] - Erro: Aponta N„o Importado !!' + #13 + 'Favor Entrar em Contato com o Departamento de Inform·tica !!');
    Result := 2;
   end;
 end;

end;


function VerificaEmpresa(codempresa : integer): integer;
var qVerifica : TQuery;
    vcontrole1, vcontrole2, vcontrole3, vcontrolecgc : integer;
begin

  qVerifica := TQuery.Create( nil );
  qVerifica.DatabaseName := DM.virux.DatabaseName;
  qVerifica.Close;
  qVerifica.SQL.Clear;
  qVerifica.SQL.Add( 'SELECT * FROM GEMPRESAS' );
  qVerifica.SQL.Add( 'WHERE CODEMPRESA = ' + inttostr(codempresa) );
  try
  begin
    qVerifica.Open;

    if qVerifica.FieldByName('TIPOEMPRESA').AsInteger = 1 then
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,17,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,8,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end
     else
      begin
        vcontrole1   := ( ( ( qVerifica.Fieldbyname('MAXACESSOS').AsInteger * 560 ) + ( ( 1200 - 240 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-89) );
        vcontrole2   := ( ( ( qVerifica.Fieldbyname('CODEMPRESA').AsInteger * 890 ) + ( ( 1200 - 640 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (98) );
        vcontrole3   := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,13,2 ) ) * 60 ) + ( ( 1500 - 233 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (-75) );
        vcontrolecgc := ( ( ( strtoint ( copy ( qVerifica.Fieldbyname('CNPJ').AsString,5,3 ) ) * 45 ) + ( ( 1400 - 322 ) * ( 2 + qVerifica.FieldByName('TIPOEMPRESA').AsInteger ) ) ) * (23) );
      end;

    if (( qVerifica.FieldByName( 'CONTROLE1' ).AsInteger = vcontrole1 ) and
        ( qVerifica.FieldByName( 'CONTROLE2' ).AsInteger = vcontrole2 ) and
        ( qVerifica.FieldByName( 'CONTROLE3' ).AsInteger = vcontrole3 ) and
        ( qVerifica.FieldByName( 'CONTROLACGC' ).AsInteger = vcontrolecgc )) then
      begin
        Result := 1;
      end
     else
      begin
        MessageDlg('[00013] - Erro: Parametros Globais Inv·lidos !!', mtError, [mbOK], 0);
        Result := 2;
      end;
   end;
  except
   begin
    ShowMessage('[00007] - Erro: Aponta N„o Importado !!' + #13 + 'Favor Entrar em Contato com o Departamento de Inform·tica !!');
    Result := 2;
   end;
 end;

end;

procedure GeraCompl( cTabela, cChave, cVlrChave : String) ;
var qDados, qAux, qAux2 : TQuery; cDec : Char;
begin
   //try
   begin
     cDec := DecimalSeparator;
     DecimalSeparator := '.';

     qAux   := Tquery.Create( nil );
     qAux2  := Tquery.Create( nil );
     qDados := Tquery.Create( nil );

     qAux.DataBaseName   := dm.virux.DataBaseName;
     qAux2.DataBaseName  := dm.virux.DataBaseName;
     qDados.DataBaseName := dm.virux.DataBaseName;

     qAux2.Close;
     qAux2.SQL.Clear;
     qAux2.SQL.Add( 'INSERT INTO '+cTabela+' ( ' + cChave );
     qAux2.SQL.Add( ' ) VALUES ( '+cVlrChave );
     qAux2.SQL.Add( ' ) ' );
     //qAux2.SQL.SaveToFile( 'c:\teste.sql');
     qAux2.ExecSql;

     DecimalSeparator := cDec;


     qAux := nil;
     qAux.Free;

     qAux2 := nil;
     qAux2.Free;

     qDados.Close;
     qDados := nil;
     qDados.Free;
   end
//   Except
//   begin

//   end
//   end;
end;

function ColigadaCliente(const codcof: string): string;
var qSelect : TQuery;
begin

  Result := '';

  qSelect := TQuery.Create( nil );
  qSelect.DatabaseName := DM.virux.DatabaseName;
  qSelect.Close;
  qSelect.SQL.Clear;
  qSelect.SQL.Add( ' SELECT CODCOLIGADA FROM FCFO WHERE CODCFO = ' + QuotedStr ( codcof ) );
  qSelect.Open;

  Result := qSelect.FieldByName ( 'CODCOLIGADA' ).AsString;

end;

function valorAutomatico(codautoinc, aplicacao : string) : integer;
var qUpdate, qUltReg : TQuery;
begin

    qUpdate := TQuery.Create( nil );
    qUpdate.DatabaseName := DM.virux.DatabaseName;

    qUltReg := TQuery.Create( nil );
    qUltReg.DatabaseName := DM.virux.DatabaseName;

    qUltReg.Close;
    qUltReg.SQL.Clear;
    qUltReg.SQL.Add( ' SELECT VALAUTOINC, CODCOLIGADA FROM GAUTOINC WHERE CODSISTEMA = ' + QuotedStr ( aplicacao ) );
    qUltReg.SQL.Add( ' AND CODAUTOINC = ' + QuotedStr( codautoinc ) + ' AND CODCOLIGADA = 0' );
    qUltReg.Open;

    if qUltReg.RecordCount > 0 then
    begin
      qUpdate.Close;
      qUpdate.SQL.Clear;
      qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1 ) + ' WHERE ' );
      qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( codautoinc ) + ' AND CODCOLIGADA = 0' );
      qUpdate.SQL.Add( ' AND CODSISTEMA = ' + QuotedStr(aplicacao) );
      qUpdate.ExecSQL;
      Result := qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1;
    end
    else
    begin
      qUltReg.Close;
      qUltReg.SQL.Clear;
      qUltReg.SQL.Add( ' SELECT VALAUTOINC FROM GAUTOINC WHERE CODSISTEMA = ' + QuotedStr ( aplicacao ) );
      qUltReg.SQL.Add( ' AND CODAUTOINC = ' + QuotedStr( codautoinc ) + ' AND CODCOLIGADA = ' + IntToStr (fmain.Empresa) );
      qUltReg.Open;

      qUpdate.Close;
      qUpdate.SQL.Clear;
      qUpdate.SQL.Add( ' UPDATE GAUTOINC SET VALAUTOINC = ' + IntToStr ( qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1 ) + ' WHERE ' );
      qUpdate.SQL.Add( ' CODAUTOINC = ' + QuotedStr ( codautoinc ) + ' AND CODCOLIGADA = ' + IntToStr ( fMain.Empresa ) );
      qUpdate.SQL.Add( ' AND CODSISTEMA = ' + QuotedStr(aplicacao) );
      qUpdate.ExecSQL;
      Result := qUltReg.FieldByName ('VALAUTOINC').AsInteger + 1;
    end;

end;

function NomeCampo(Nome, tabela: string): string;
var aux, NomeTabela : string;
    Aux1 : integer;
begin

    aux1 := Pos ('FROM', UpperCase ( Tabela ) );

    NomeTabela := Copy( Tabela, aux1 + 5, 30 );

    aux1 := Pos ('WHERE', UpperCase ( NomeTabela ) );

    if aux1 > 0 then
       NomeTabela := Copy( NomeTabela, 0, Aux1 - 1 );

    aux1 := Pos (#13, UpperCase ( NomeTabela ) );

    if aux1 > 0 then
       NomeTabela := Copy( NomeTabela, 0, Aux1 - 1 );

    aux := UpperCase ( AllTrim ( NomeTabela ) ) + '.' + Nome;

    result := aux;
end;

Procedure NomeCampoForm(NomeForm : TForm; query : TQuery; aux, hint : string);
var i : integer;

begin
  for i := 0 to NomeForm.ComponentCount -1 do
  begin
    if NomeForm.Components[i] is TDBEdit then
    begin
       if aux = NomeForm.Components[i].Name then
          fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBEdit(NomeForm.Components[i]).DataField, query.Text ) ) );
    end
    else if NomeForm.Components[i] is TDBText then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBText(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBImage then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBImage(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBDateEdit then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBDateEdit(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBComboBoxEh then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBComboBoxEh(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBMemo then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBMemo(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBCheckBox then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBCheckBox(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TRxDBLookupCombo then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TRxDBLookupCombo(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TJvDBLookupCombo then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TJvDBLookupCombo(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBRichEdit then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBRichEdit(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TJvDBComboBox then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TJvDBComboBox(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TJvDBDateEdit then
    begin
         if aux = NomeForm.Components[i].Name then
            fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TJvDBDateEdit(NomeForm.Components[i]).DataField, query.Text )  ) );
    end
    else if NomeForm.Components[i] is TDBLookupComboboxEh then
    begin
       if aux = NomeForm.Components[i].Name then
          fMain.stb.Panels.Items[0].Text := hint + ' - ' + UpperCase ( AllTrim ( NomeCampo ( TDBLookupComboboxEh(NomeForm.Components[i]).DataField, query.Text ) ) );
    end;
  end;
end;

procedure Imprimir(Orientacao: integer ; dbgrid : TDBGridEh ; print : TPrintDBGridEh );
var qColigada : TQuery;
begin

    qColigada := TQuery.Create( nil );

    with qColigada do
    begin
      Close;
      DatabaseName := DM.virux.DatabaseName;
      SQL.Clear;
      SQL.Text := 'Select * from EMPRESA WHERE CODEMPRESA = ' + '''' + IntToStr(fMain.Empresa) + '''';
      Open;

      With Print.PageHeader.LeftText do
      begin
        Clear;
        Add(FieldByName('NOMEFANTASIA').AsString + ' - C.N.P.J.:' + FieldByName('CGC').AsString + ' - I.E.:' + FieldByName('INSCRICAOESTADUAL').AsString);
        Add(FieldByName('RUA').AsString + ', ' + FieldByName('NUMERO').AsString + ' - ' + FieldByName('COMPLEMENTO').AsString + '  ' + FieldByName('BAIRRO').AsString + ' - CEP ' + FieldByName('CEP').AsString);
        Add(FieldByName('CIDADE').AsString + ' / ' + FieldByName('ESTADO').AsString + ' - ' + 'FONE/FAX ' + FieldByName('TELEFONE').AsString + ' / ' + FieldByName('FAX').AsString);
        Add('');
    end;
  end;

  If Orientacao = 0 then
     PrinterPreview.Orientation := poLandscape
  Else
     PrinterPreview.Orientation := poPortrait;

  Print.Preview;
end;

function IsInteger(TestaString: String) : boolean;
begin
  try
    result := true;
    StrToInt(TestaString);
  except
    On EConvertError do
       result := False;
    else
       result := True;
    end;
end;

function RecortaCampoAntesBarra(Nome: string): string;
var Campo : string;
    Aux1 : integer;
begin

    aux1 := Pos ('/', UpperCase ( nome ) );

    Campo := Copy( nome, 1, aux1 - 1 );

    result := Campo;
end;

//retira caracteres especÌficos de uma string...
function RetiraCaracter(texto : string) : string;
var i: integer;
    s: string;
begin
  s := '';
  for i := 1 To Length(texto) Do
  begin
    if not (texto[I] in ['-', '.', '/']) then
    begin
      S := S + Copy(texto, I, 1);
    end;
  end;
  result := S;
end;

procedure InsertMov(Tabela : string; sCampos : String; sValores : Variant );
var qInsere : TQuery;
    aux : string;
    i, j, maxTam : Integer;
    FDesc : Array[0..1000] of TFieldDesc;
begin

    DecimalSeparator  := '.';
    ThousandSeparator := ',';

    //FDesc := Nil;
    if sCampos <> '' then maxTam := 1 else maxTam := 0;
    for i := 1 to Length(sCampos) do if sCampos[i] = ';' then inc(maxTam);

    for i := 0  to maxTam - 1 do begin
      if pos(';',sCampos) > 0 then
        j := pos(';',sCampos) - 1
      else
        j := Length(sCampos);

      FDesc[i].FName := Copy(sCampos,1,j);
      Delete(sCampos,1,j+1);
      if VarIsArray(sValores) then FDesc[i].FValue := QuotedStr(sValores[i]);
    end;

    qInsere := TQuery.Create( nil );
    qInsere.DatabaseName := DM.virux.DatabaseName;
    qInsere.SQL.Text := 'INSERT INTO ' + Tabela +' ( ';

    for i:=0 to maxTam - 1 do
    begin
      if i = 0 then
         qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FName
      else
         qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FName;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ') VALUES ( ';

    for i:=0 to maxTam - 1 do
    begin
     if i = 0 then
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + aux;
            //qInsere.SQL.Text := qInsere.SQL.Text + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
     end
     else
     begin
        aux := iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue));
        if (pos('TO_CHAR', aux) > 0 ) or (pos('TO_DATE', aux) > 0) then
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + StringReplace ( copy (aux, 2, length(aux) -2), '''''', '''', [rfReplaceAll, rfIgnoreCase] )
        else
           qInsere.SQL.Text := qInsere.SQL.Text + ', ' + aux;
     //      qInsere.SQL.Text := qInsere.SQL.Text + ', ' + iif( FDesc[i].FValue='''''','NULL',iif( FDesc[i].FValue='''','NULL',FDesc[i].FValue))
      end;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ')';
    qInsere.SQL.SaveToFile( ExtractFilePath(Application.ExeName) + fMain.usuario + 'CRMi.sql');
    qInsere.ExecSQL;

    DecimalSeparator  := ',';
    ThousandSeparator := '.';

{    //FDesc := Nil;
    if sCampos <> '' then maxTam := 1 else maxTam := 0;
    for i := 1 to Length(sCampos) do if sCampos[i] = ';' then inc(maxTam);

    for i := 0  to maxTam - 1 do begin
      if pos(';',sCampos) > 0 then
        j := pos(';',sCampos) - 1
      else
        j := Length(sCampos);

      FDesc[i].FName := Copy(sCampos,1,j);
      Delete(sCampos,1,j+1);
      if VarIsArray(sValores) then FDesc[i].FValue := QuotedStr(sValores[i]);
    end;

    qInsere := TQuery.Create( nil );
    qInsere.DatabaseName := DM.virux.DatabaseName;
    qInsere.SQL.Text := 'INSERT INTO ' + Tabela +' ( ';

    for i:=0 to maxTam - 1 do
    begin
      if i = 0 then
         qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FName
      else
         qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FName;
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ') VALUES ( ';

    for i:=0 to maxTam - 1 do
    begin
     if i = 0 then
        qInsere.SQL.Text := qInsere.SQL.Text + FDesc[i].FValue
     else
        qInsere.SQL.Text := qInsere.SQL.Text + ', ' + FDesc[i].FValue
    end;

    qInsere.SQL.Text := qInsere.SQL.Text + ')';

    qInsere.ExecSQL;
}
end;



procedure geralog( tabela:string; rotina:string; msg_erro:string );
var qInsLog : TQuery;
begin
  qInsLog := TQuery.Create( nil );
  try
  begin
      qInsLog.Close;
      qInsLog.SQL.Clear;
      qInsLog.SQL.Text :=
        'if not exists (select 1 from  sysobjects where  id = object_id(''ZLOGINTEGRACAO'') and type = ''U'') ' +
        'begin ' +
          'CREATE TABLE ZLOGINTEGRACAO ( ' +
            'IDLOG       INT NOT NULL, ' +
            'CODCOLIGADA SMALLINT NOT NULL, ' +
            'USUARIO     VARCHAR(150) NULL, ' +
            'TABELA      VARCHAR(100) NULL, ' +
            'APLICATIVO  VARCHAR(100) NULL, ' +
            'ROTINA      VARCHAR(150) NULL, ' +
            'DATA_ERRO   DATETIME NULL, ' +
            'MSG_ERRO    TEXT NULL, ' +
            'CONSTRAINT PK_LOG PRIMARY KEY (IDLOG) ' +
          ') ' +
        'end ';
    end;
    qInsLog.ExecSQL;

    qInsLog.Close;
    qInsLog.SQL.Clear;
    qInsLog.SQL.Text := 'INSERT INTO ZLOGINTEGRACAO VALUES( '+ IntToStr (valorAutomatico('IDLOG', ''))+','+ IntToStr( fMain.Empresa )+','+
                        QuotedStr( fMain.Usuario ) +','+ QuotedStr( Tabela ) +','+ QuotedStr( fMain.aplicacao )+','+ QuotedStr(Rotina)+
                        ','+ QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(now) ))+','+ QuotedStr( MSG_ERRO )+')';
    //qInsLog.SQL.SaveToFile('C:\qInsLOG.sql');
    qInsLog.ExecSQL;

  Finally
    qInsLog.Close;
    qInsLog.Free;
  end;

end;

function CheckCode39(sinpara:string) : boolean;
var
  dig : char;
  charSet, mappingSet, output, inpara : String;
  i, checkSum, charPos : integer;
  charToEncode:char;
  Code39Mod43 : string;
begin
  dig := sinpara[length(Sinpara)];
  delete(sinpara,length(Sinpara),1);
  inpara:='';
  checkSum:=0;
  output:='';
  charSet:='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%';
  mappingSet:= '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-.=$/+%';
  for i:=1 to length(Sinpara) do begin
    charPos:=POS(sinpara[i],charSet);
    if charPos>0 then inpara:=inpara+sinpara[i];
  end;
  for i := 1 To Length(inpara) do begin
    charToEncode :=inpara[i];
    charPos := POS(charToEncode,charSet);
    checkSum := checkSum + (charPos - 1);
    output := output + copy(mappingSet, charPos, 1);
  end;
  checkSum := checkSum Mod 43;
  Code39Mod43 := '*' +output + copy(mappingSet, checkSum + 1, 1) + '*';
  Result := (copy(mappingSet, checkSum + 1, 1)) = dig;
end;

procedure Mail(remetentenome: string; remetentemail : string; destinatario : String; assunto : string; Corpo:string );
Var MailObj : TMapiControl;
    qAux2   : TQuery;
begin

                {
  slAnexo := TStringList.Create;
  slAnexo.Add( Anexo );}

  MailObj := TMapiControl.Create(nil);
  MailObj.UseAppHandle := true;

  qAux2 := TQuery.Create( nil );
  qAux2.DataBaseName := DM.virux.DataBaseName;
  qAux2.SQL.Clear;
  qAux2.SQL.Add( 'SELECT SMTP FROM CRMPARAMETROS WHERE' );
  qAux2.SQL.Add( ' CODEMPRESA = ' + IntToStr (fMain.Empresa) );

  Try
  begin

    qAux2.Open;

    If qAux2.RecordCount > 0 then
    begin
      With MailObj Do
      Begin

        //mail remetente
        FromAdress  := remetentemail;
        //nome rementente
        FromName    := remetentenome;
        //assunto
        Subject     := assunto;

        //mensagem
        MailObj.Body := Corpo;

      End;

      //destinat·rio(s)
      MailObj.Recipients.Add( destinatario );
      //destinat·rio(s)
      //MailObj.Recipients.Add('guerreiro@rmlimeira.com.br');

      //sending
      try
      begin
        MailObj.SendMail;
      end
      Except
      begin
        MessageDlg('[00014] - Erro: Erro ao Enviar E-Mail !', mtError, [mbOK], 0);
        Exit;
        MailObj.Free;
      end;
      MessageDlg('[00015] - Aviso: E-Mail Enviado Com Sucesso !', mtWarning, [mbOK], 0);

    end;
  end
  end
  Finally
    MailObj.Free;
  End;

  //qAux2 := nil;

end;

function GetSQLObject(aReport: TppCustomReport; var aSQL: TdaSQL): Boolean;
var
  liIndex: Integer;
  lDataModule: TdaDataModule;
  lDataView: TdaDataView;
  
begin

  aSQL := nil;

  {get the datamodule}
  lDataModule := daGetDataModule(aReport.MainReport);

  if (lDataModule <> nil) then
    begin

      liIndex := 0;

      while (liIndex < lDatamodule.DataViewCount) and (aSQL = nil) do
        begin

          lDataView := lDataModule.DataViews[liIndex];

          if (lDataView <> nil) and (lDataView is TdaQueryDataView) and (aReport.Datapipeline <> nil) and (aReport.DataPipeline.Dataview = lDataview) then
            aSQL := TdaQueryDataView(lDataView).SQL;

          Inc(liIndex);

        end;

    end;

  Result := ( aSQL <> nil);

end;

function DataExtenso( dData : TDate ) : String;
var dia, mes, ano : Word;
    semana : integer;
begin
   DecodeDate( dData, ano, mes, dia);
   semana := DayOfWeek(dData);
   DataExtenso := diasemana[semana] + ', ' + FloatToStr(dia) + ' de ' + meses[mes] + ' de ' + FloatToStr(ano);
end;

function extensoNaoMonetario (valor: real): string;
var
 Centavos, Centena, Milhar, Texto : string;
begin
if (valor>999999.99) or (valor<0) then
 begin
  {
  msg:='O valor est· fora do intervalo permitido.';
  msg:=msg+'O n˙mero deve ser maior ou igual a zero e menor que 999.999,99.';
  msg:=msg+' Se n„o for corrigido o n˙mero n„o ser· escrito por extenso.';
  showmessage(msg);
  }
  Result:='';
  exit;
 end;
if valor=0 then
 begin
  Result:='';
  Exit;
 end;
Texto:=formatfloat('000000.00',valor);
Milhar:=MiniExtenso(Copy(Texto,1,3));
Centena:=MiniExtenso(Copy(Texto,4,3));
Centavos:=MiniExtenso('0'+Copy(Texto,8,2));
Result:=Milhar;
if Milhar<>'' then
  if copy(texto,4,3)='000' then
   Result:=Result+' Mil '
  else
   Result:=Result+' Mil, ';
if (((copy(texto,4,2)='00') and (Milhar<>'')
    and (copy(texto,6,1)<>'0')) and (centavos=''))
    and (Centena<>'') then Result:=Result+' e ';
if (Milhar+Centena <>'') then Result:=Result+Centena;
if (Milhar='') and (copy(texto,4,3)='001') then
  Result:=Result
 else
  if (copy(texto,4,3)<>'000') then Result:=Result;
if Centavos='' then
 begin
  Result:=Result+'.';
  Exit;
 end
else
 begin
  if Milhar+Centena='' then
    Result:=Centavos
   else
    Result:=Result+', e '+Centavos;
if (copy(texto,8,2)='01') and (Centavos<>'') then
  Result:=Result
 else
  Result:=Result;
end;
end;

procedure VerificaLocal (idprd : integer);
var qLocal, qSelect, qUpdate : TQuery;
begin

   qLocal  := TQuery.Create( nil );
   qSelect := TQuery.Create( nil );
   qUpdate := TQuery.Create( nil );

   qLocal.DatabaseName  := DM.virux.DatabaseName;
   qSelect.DatabaseName := DM.virux.DatabaseName;
   qUpdate.DatabaseName := DM.virux.DatabaseName;

   qLocal.Close;
   qLocal.SQL.Add( ' SELECT CODLOC FROM TLOCALESTOQUE WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
   qLocal.Open;

   while not qLocal.Eof do
   begin

     qSelect.Close;
     qSelect.SQL.Clear;
     qSelect.SQL.Add( ' SELECT * FROM TPRDLOC WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
     qSelect.SQL.Add( ' AND IDPRD = ' + IntToStr(idprd) );
     qSelect.SQL.Add( ' AND CODLOC = ' + QuotedStr( qLocal.FieldByName('CODLOC').AsString) );
     qSelect.Open;

     if qSelect.IsEmpty then
     begin
        InsertMov('TPRDLOC', 'CODEMPRESA;IDPRD;CODLOC;SALDOFISICO',
                  VarArrayOf( [fMain.Empresa, idprd, qLocal.FieldByName('CODLOC').AsString, 0 ]) );
     end;

     qLocal.Next;
   end;
end;

procedure FaturaMovimento (idmov : integer; codtmv : string; qTmovCompl, qTmov, qTributoMovVisao, qTributoMov : TQuery );
var qUltReg, qUpdate, qInsertMov, qInsertItmMov, qInsert, qItens, qTMovRelac, qMovimentoDestino, qStatus, qSelectCompl, qSelCompl, qMovimento : TQuery;
    status, campos : string;
    idmovdestino : integer;
begin

    DecimalSeparator := '.';

    qUltReg           := TQuery.Create( nil );
    qUpdate           := TQuery.Create( nil );
    qInsertMov        := TQuery.Create( nil );
    qInsertItmMov     := TQuery.Create( nil );
    qInsert           := TQuery.Create( nil );
    qItens            := TQuery.Create( nil );
    qTMovRelac        := TQuery.Create( nil );
    qMovimentoDestino := TQuery.Create( nil );
    qStatus           := TQuery.Create( nil );
    qSelectCompl      := TQuery.Create( nil );
    qSelCompl         := TQuery.Create( nil );
    qMovimento        := TQuery.Create( nil );

    qUltReg.close;
    qUpdate.close;
    qInsertMov.close;
    qInsertItmMov.Close;
    qInsert.Close;
    qItens.Close;
    qTMovRelac.Close;
    qMovimentoDestino.close;
    qStatus.Close;
    qSelectCompl.Close;
    qSelCompl.Close;
    qMovimento.Close;

    qUltReg.DatabaseName           := dm.virux.DatabaseName;
    qUpdate.DatabaseName           := dm.virux.DatabaseName;
    qInsertMov.DatabaseName        := DM.virux.DatabaseName;
    qInsertItmMov.DatabaseName     := DM.virux.DatabaseName;
    qInsert.DatabaseName           := DM.virux.DatabaseName;
    qItens.DatabaseName            := DM.virux.DatabaseName;
    qTMovRelac.DatabaseName        := DM.virux.DatabaseName;
    qMovimentoDestino.DatabaseName := DM.virux.DatabaseName;
    qStatus.DatabaseName           := DM.virux.DatabaseName;
    qSelectCompl.DatabaseName      := DM.virux.DatabaseName;
    qSelCompl.DatabaseName         := DM.virux.DatabaseName;
    qMovimento.DatabaseName        := DM.virux.DatabaseName;

    qMovimento.SQL.Clear;
    qMovimento.SQL.Add( ' SELECT * FROM TMOV WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) + ' AND IDMOV = ' + IntToStr(idmov) );
    qMovimento.Open;

    qMovimentoDestino.SQL.Clear;
    qMovimentoDestino.SQL.Add( ' SELECT * FROM TTMV WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) + ' AND CODTMV = ' + QuotedStr (codtmv) );
    qMovimentoDestino.Open;

    qStatus.SQL.Clear;
    qStatus.SQL.Add( ' SELECT ISNULL(FATURAMENTO, 0) FAT FROM TTMV WHERE CODEMPRESA = ' + IntToStr (fMain.Empresa) );
    qStatus.SQL.Add( ' AND CODTMV = ' + QuotedStr ( qMovimentoDestino.FieldByName('MOVIMENTODESTINO').AsString ) );
    qStatus.Open;

    if qStatus.FieldByName('FAT').AsInteger = 0 then
       status := 'N'
    else
       status := 'A';

    qItens.SQL.Clear;
    qItens.SQL.Add( 'SELECT * FROM TITMMOV WHERE CODEMPRESA = ' + IntToStr ( fMain.Empresa ) + ' AND IDMOV = ' + IntToStr ( idmov ) );
    qItens.Open;

    qSelectCompl.SQL.Clear;
    qSelectCompl.SQL.Add( 'SELECT * FROM TMOVCOMPL WHERE CODEMPRESA = ' + IntToStr ( fMain.Empresa ) + ' AND IDMOV = ' + IntToStr ( idmov ) );
    qSelectCompl.Open;

    idmovdestino := valorAutomatico( 'IDMOV', '');

    fmain.idmovdest := idmovdestino;

    InsertMov( 'TMOV', 'CODEMPRESA;CODFILIAL;IDMOV;CODCFO;NUMEROMOV;CODTMV;STATUS;NOTAFISCAL;DATAEMISSAO;CODRPR;CODCPG;VALORFRETE;' +
               'PERCENTUALFRETE;PERCENTUALDESC;VALORDESC;DATAMOVIMENTO;CODLOC;OBSERVACAO;VALORBRUTO;VALORLIQUIDO',
               VarArrayOf( [fMain.Empresa, fMain.Filial, idmovdestino, qMovimento.FieldByName('CODCFO').AsString,
                            qMovimento.FieldByName('NUMEROMOV').AsString, qMovimentoDestino.FieldByName('MOVIMENTODESTINO').AsString,
                            status, qMovimento.FieldByName('NOTAFISCAL').AsString, FormatDateTime('MM/DD/YYYY', trunc(date)),
                            qMovimento.FieldByName('CODRPR').AsString, qMovimento.FieldByName('CODCPG').AsString,
                            qMovimento.FieldByName('VALORFRETE').AsFloat,
                            qMovimento.FieldByName('PERCENTUALFRETE').AsFloat, qMovimento.FieldByName('PERCENTUALDESC').AsFloat,
                            qMovimento.FieldByName('VALORDESC').AsFloat,
                            FormatDateTime('MM/DD/YYYY', trunc(date)), qMovimento.FieldByName('CODLOC').AsString,
                            qMovimento.FieldByName('OBSERVACAO').AsString, qMovimento.FieldByName('VALORBRUTO').AsString,
                            qMovimento.FieldByName('VALORLIQUIDO').AsString ] ));

    qUpdate.SQL.Clear;
    qUpdate.SQL.Add( 'UPDATE TMOV SET STATUS = ''F'' WHERE CODEMPRESA = ' + IntToStr ( fMain.Empresa ) + 'AND IDMOV = ' + IntToStr ( idmov ) );
    qUpdate.ExecSQL;

    InsertMov( 'TMOVRELAC', 'CODEMPRESA;IDMOVORIGEM;IDMOVDESTINO;TIPO',
               VarArrayOf( [fMain.Empresa, idmov, idmovdestino, 'P'] ) );


    if  qSelectCompl.RecordCount > 0 then
    begin
      qTmovCompl.Close;
      qTmovCompl.Open;

      while not qTmovCompl.Eof do
      begin
         qSelCompl.SQL.Clear;
         qSelCompl.SQL.Add( ' SELECT ' + qTmovCompl.FieldByName('NOMECOLUNA').AsString + ' FROM TMOVCOMPL ');
         qSelCompl.SQL.Add( ' WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
         qSelCompl.SQL.Add( ' AND IDMOV = ' + IntToStr(qTmov.FieldByName('IDMOV').AsInteger) );
         //qSelCompl.SQL.SaveToFile( 'c:\teste.sql' );
         qSelCompl.Open;

         if campos <> '' then campos := campos + ' , ';

         if UpperCase (qTmovCompl.FieldByName('NAME').AsString) = 'DATETIME' then
          campos := campos + QuotedStr (FormatDateTime('MM/DD/YYYY', qSelCompl.FieldByName(qTmovCompl.FieldByName('NOMECOLUNA').AsString).AsDateTime) )
         else campos := campos + QuotedStr (qSelCompl.FieldByName(qTmovCompl.FieldByName('NOMECOLUNA').AsString).AsString);

         qTmovCompl.Next;
      end;

      qInsertMov.SQL.Clear;
      qInsertMov.SQL.Add( ' INSERT INTO TMOVCOMPL VALUES( ');
      qInsertMov.SQL.Add( IntToStr (fMain.Empresa) + ', ' );
      qInsertMov.SQL.Add( IntToStr (idmovdestino) + ', ' );
      qInsertMov.SQL.Add( campos + ')' );
//      qInsertMov.SQL.SaveToFile( 'C:\test1.sql' );
      qInsertMov.ExecSQL;
    end;

    qItens.First;
    while not qItens.Eof do
    begin

      InsertMov( 'TITMMOV', 'CODEMPRESA;IDMOV;NSEQITMMOV;IDPRD;QUANTIDADE;PRECOUNITARIO;PERCENTUALDESC;VALORDESC;DATAEMISSAO;CODUND',
                 VarArrayOf( [fMain.Empresa, idmovdestino, qItens.FieldByName ( 'NSEQITMMOV' ).AsInteger,
                 qItens.FieldByName ( 'IDPRD' ).AsInteger, qItens.FieldByName ( 'QUANTIDADE' ).AsFloat,
                 qItens.FieldByName ( 'PRECOUNITARIO' ).AsFloat, qItens.FieldByName ( 'PERCENTUALDESC' ).AsFloat,
                 qItens.FieldByName ( 'VALORDESC' ).AsFloat, FormatDateTime ('MM/DD/YYYY', TRUNC(Date)),
                 qItens.FieldByName ( 'CODUND' ).AsString] ));

      qItens.Next;
    end;

  qTributoMovVisao.Close;
  qTributoMovVisao.Params[0].Value := qMovimentoDestino.FieldByName('MOVIMENTODESTINO').AsString;
  qTributoMovVisao.Params[1].Value := fMain.Empresa;
  qTributoMovVisao.Open;

  if qTributoMovVisao.RecordCount > 0 then
  begin
      //fCadastroMovimento.Trubutos.TabVisible := true;
      DecimalSeparator := '.';
      qTributoMovVisao.First;
      while not qTributoMovVisao.Eof do
      begin
        InsertMov ('TTRBMOV', 'CODEMPRESA;IDMOV;CODTRB;ALIQUOTA',
                   VarArrayOf ( [fmain.Empresa, idmovdestino, qTributoMovVisao.FieldByName('CODTRB').AsString, qTributoMovVisao.FieldByName('PORCENTAGEM').AsFloat] ) );
        qTributoMovVisao.Next;
      end;
    end;

    qTributoMov.Close;
    qTributoMov.Open;

    fmain.TipoMov := qMovimentoDestino.FieldByName('MOVIMENTODESTINO').AsString;
end;

procedure AumentaEstoque (idmov : integer; codloc : string; qVisaoMovimento : TQuery);
var qUpdate, qSelect : TQuery;
begin

  DecimalSeparator := '.';

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.virux.DatabaseName;

  qSelect := TQuery.Create( nil );
  qSelect.DatabaseName := DM.virux.DatabaseName;
  qSelect.SQL.Clear;
  qSelect.SQL.Add( ' SELECT * FROM TITMMOV WHERE CODEMPRESA  = ' + IntToStr(fMain.Empresa) );
  qSelect.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
  qSelect.Open;

  while not qSelect.Eof do
  begin
     qUpdate.SQL.Clear;
     qUpdate.SQL.Add( ' UPDATE TPRDLOC SET SALDOFISICO = SALDOFISICO + ' + FloatToStr(qSelect.FieldByName('QUANTIDADE').AsFloat) );
     qUpdate.SQL.Add( ' WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa));
     qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qSelect.FieldByName('IDPRD').AsInteger) );
     qUpdate.SQL.Add( ' AND CODLOC = ' + QuotedStr(qVisaoMovimento.FieldByName('CODLOC').AsString) );
     //qUpdate.SQL.SaveToFile( 'c:\update.sql' );
     qUpdate.ExecSQL;

     qSelect.Next;
  end;

  DecimalSeparator := ',';
end;

procedure BaixaEstoque (idmov : integer; codloc : string; qVisaoMovimento: TQuery);
var qUpdate, qSelect : TQuery;
begin
  DecimalSeparator := '.';

  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.virux.DatabaseName;

  qSelect := TQuery.Create( nil );
  qSelect.DatabaseName := DM.virux.DatabaseName;
  qSelect.SQL.Clear;
  qSelect.SQL.Add( ' SELECT * FROM TITMMOV WHERE CODEMPRESA  = ' + IntToStr(fMain.Empresa) );
  qSelect.SQL.Add( ' AND IDMOV = ' + IntToStr(idmov) );
  qSelect.Open;

  while not qSelect.Eof do
  begin
     qUpdate.SQL.Clear;
     qUpdate.SQL.Add( ' UPDATE TPRDLOC SET SALDOFISICO = SALDOFISICO - ' + FloatToStr(qSelect.FieldByName('QUANTIDADE').AsFloat) );
     qUpdate.SQL.Add( ' WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa));
     qUpdate.SQL.Add( ' AND IDPRD = ' + IntToStr(qSelect.FieldByName('IDPRD').AsInteger) );
     qUpdate.SQL.Add( ' AND CODLOC = ' + QuotedStr(qVisaoMovimento.FieldByName('CODLOC').AsString) );
     //qUpdate.SQL.SaveToFile( 'c:\update.sql' );
     qUpdate.ExecSQL;

     qSelect.Next;
  end;

  DecimalSeparator := ',';
end;

procedure GeraLancamento(idmovimento, filial, pagrec : integer; codpag, codcfo, numedoroc, codtdo, codcxa, codcusto : string; valorliq, valorbruto, valortributo : real; dataemissao : TDateTime);
var qSelcpg, qUpdate : TQuery;
    idlan, i : integer;
    dataaux : TDateTime;
begin

  qSelcpg := TQuery.Create( nil );
  qSelcpg.DatabaseName := DM.virux.DatabaseName;
  qSelcpg.SQL.Clear;
  qSelcpg.SQL.Add( ' SELECT DIASPARCELA1, QUANTASVEZES, PERIODOEMDIAS FROM TCPG WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
  qSelcpg.SQL.Add( ' AND CODCPG = ' + QuotedStr(codpag) );
  qSelcpg.Open;

  idlan := valorAutomatico('IDLAN', '' );

  if qSelcpg.FieldByName('QUANTASVEZES').AsInteger = 1 then
  begin

     dataaux := AddDay(dataemissao, qSelcpg.FieldByName('DIASPARCELA1').AsVariant);

     InsertMov('FLAN', 'CODEMPRESA;CODFILIAL;IDLAN;PAGREC;STATUSLAN;CODCFO;NUMERODOCUMENTO;CODTDO;DATAEMISSAO;DATAVENCIMENTO;VALORLIQUIDO;VALORORIGINAL;VALORTRIBUTOS;IDMOV;CODCXA;CODCUSTO',
               VarArrayOf( [ fMain.Empresa, filial, idlan, pagrec, 0, codcfo, numedoroc, codtdo,
                             FormatDateTime('MM/DD/YYYY', dataaux), FormatDateTime('MM/DD/YYYY', dataaux), valorbruto, valorbruto, valortributo, idmovimento, codcxa, codcusto ] ));
  end
  else
  if qSelcpg.FieldByName('QUANTASVEZES').AsInteger > 1 then
  begin

     dataaux := AddDay(dataemissao, qSelcpg.FieldByName('DIASPARCELA1').AsVariant);

     InsertMov('FLAN', 'CODEMPRESA;CODFILIAL;IDLAN;PAGREC;STATUSLAN;CODCFO;NUMERODOCUMENTO;CODTDO;DATAEMISSAO;DATAVENCIMENTO;VALORLIQUIDO;VALORORIGINAL;VALORTRIBUTOS;IDMOV;CODCXA;CODCUSTO',
               VarArrayOf( [ fMain.Empresa, filial, idlan, pagrec, 0, codcfo, numedoroc, codtdo,
                             FormatDateTime('MM/DD/YYYY', dataaux), FormatDateTime('MM/DD/YYYY', dataaux), valorbruto, valorbruto, valortributo, idmovimento, codcxa, codcusto ] ));


     for i := 0 to qSelcpg.FieldByName('QUANTASVEZES').AsInteger - 2 do
     begin

     end;
  end;
  qUpdate := TQuery.Create( nil );
  qUpdate.DatabaseName := DM.virux.DatabaseName;
  qUpdate.SQL.Clear;
  qUpdate.SQL.Add( ' UPDATE TMOV SET FINANCEIROGERADO = 1 WHERE CODEMPRESA = ' + IntToStr(fMain.Empresa) );
  qUpdate.SQL.Add( ' AND IDMOV = ' + IntToStr(idmovimento) );
  qUpdate.ExecSQL;

end;

Function DifDias(DataVenc:TDateTime; DataAtual:TDateTime): String;
Var Data: TDateTime;
dia, mes, ano: Word;
begin
  if DataAtual < DataVenc then
  begin
    Result := '[00024] - Erro: A data data atual n„o pode ser menor que a data inicial';
  end
  else
  begin
    Data := DataAtual - DataVenc;
    DecodeDate( Data, ano, mes, dia);
    Result := FloatToStr(Data);
 end;
end;

Function AddDay(Data : TDateTime; Dias : Extended) : TDateTime;
begin
   Result := Data + Dias;
end;

function EspacoDireito;
var i:integer;
begin
  if tam>length(S)
  then  for i:=1 to tam-length(S)
        do S:=S + ' '
  else delete(S,tam,length(S)-tam);
  result:= S
end;

procedure VerificaSQLRel(SQL : String);
begin
   while pos('SET ', SQL) > 0 do
   begin
      fMain.flag_verRel := true;
      exit;
   end;
end;

procedure VerificaLancamentos(Tipo : Integer);
var qDelete : TQuery;
begin

  qDelete := TQuery.Create( nil );
  qDelete.Close;
  qDelete.DatabaseName := DM.virux.DatabaseName;

  if tipo = 0 then
  begin
   qDelete.SQL.Clear;
   qDelete.SQL.Add( ' DELETE FROM MCRECEBIMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ' );
   qDelete.SQL.Add( ' IDLAN IN (SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND PAGREC = 1) ' );
   qDelete.ExecSQL;
  end
  else
  begin
   qDelete.SQL.Clear;
   qDelete.SQL.Add( ' DELETE FROM MCPAGAMENTO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND ' );
   qDelete.SQL.Add( ' IDLAN IN (SELECT IDLAN FROM FLAN WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND PAGREC = 2) ' );
   qDelete.ExecSQL;
  end;

  qDelete.Close;
  qDelete.Free;
end;

Function CMC7Ok(CMC7 : String) : boolean;
var I: Integer;
    vVal1, vVal2, vVal3, vVal4, vSoma, vPeso :Real;
    vCampo, vDv1, vDv2, vDv3 : string;
    vExt1 : extended;
    vRetorno : boolean;
begin

// contador: 1234 5678 9. 123 456789 . 1 2 3456789.12 3 4
// conteudo: <745 0030 2< 018 000379 5 > 7 0030079144 9 :
// --- ---- - --- ------ - - ---------- -
// | | | | | | | | |
// | | | | | | | | -> digito verificador 3
// | ; | | | | | | -------> conta corrente
// | | | | | | --------------> digito verificador 1
// | | | | | ------------------> TipificaÁ„o ( 5 padrao/normal, 8 ch tribut·rio, 9 administrativo )
// | | | | ----------------------> cheque
// | | | ----------------------------> compe ( camara de comp ensaÁ„o )
// | | --------------------------------> digito verificador 2
// | -----------------------------------> agÍncia
// ----------------------------------------> banco

// calculo do digito (2)

  vRetorno:=False;
  vcampo:=copy(CMC7,11,3)+copy(CMC7,14,6)+copy(CMC7,20,1);
  vSoma:=0;
  for I:=1 to Length(vcampo) do
  begin
    if (i div 2 = i/2) then
      vPeso:=2
    else
      vPeso:=1;

    if vcampo[I] in ['0'..'9'] then
    begin
      vVal1:=StrToFloat(vcampo[I])*vPeso;
      if (vVal1>9) then
          vVal2:=StrToFloat(copy(formatFloat('0',vVal1),1,1))+ StrToFloat(copy(formatFloat('0',vVal1),length(formatFloat('0',vVal1)),1))
      else
          vVal2:=vVal1;

      vSoma:=vSoma+vVal2;
    end;
  end;

  vVal3:=round((10-(vSoma/10))*100)/100;
  vExt1:=vVal3;
  vVal4:=Int(vExt1);

  if frac(vVal3)<>0 then
     vDv2:=copy(formatFloat('0.0',frac(vVal3)),3,1)
  else
     vDv2:=copy(formatFloat('0',vVal4),length(formatFloat('0',vVal4)),1);

  if vDv2=copy(CMC7,9,1) then
     vRetorno:= true;

  // calculo do digito (1)
  if vRetorno then
  begin
    vRetorno:=False;
    vcampo:=copy(CMC7,2,7);
    vSoma:=0;
    for I:=1 to Length(vcampo) do
    begin
      if (i div 2 = i/2) then
         vPeso:=1
      else
         vPeso:=2;

    if vcampo[I] in ['0'..'9'] then
    begin
      vVal1:=StrToFloat(vcampo[I])*vPeso;
      if (vVal1>9) then
        vVal2:=StrToFloat(copy(formatFloat('0',vVal1),1,1))+ StrToFloat(copy(formatFloat('0',vVal1),length(formatFloat('0',vVal1)),1))
     else
       vVal2:=vVal1;

     vSoma:=vSoma+vVal2;
    end;
  end;

  vVal3:=round((10-(vSoma/10))*100)/100;
  vExt1:=vVal3;
  vVal4:=Int(vExt1);

  if frac(vVal3)<>0 then
     vDv1:=copy(formatFloat('0.0',frac(vVal3)),3,1)
  else
     vDv1:=copy(formatFloat('0',vVal4),length(formatFloat('0',vVal4)),1);

  if vDv1=copy(CMC7,22,1) then
     vRetorno:= true;
  end;

  // calculo do digito (3)
  if vRetorno then
  begin
    vRetorno:=False;
    vcampo:=copy(CMC7,23,10);
    vSoma:=0;
    for I:=1 to Length(vcampo) do
    begin
    if (i div 2 = i/2) then
      vPeso:=2
    else
      vPeso:=1;

    if vcampo[I] in ['0'..'9'] then
    begin
      vVal1:=StrToFloat(vcampo[I])*vPeso;
      if (vVal1>9) then
        vVal2:=StrToFloat(copy(formatFloat('0',vVal1),1,1))+ StrToFloat(copy(formatFloat('0',vVal1),length(formatFloat('0',vVal1)),1))
      else
        vVal2:=vVal1;

    vSoma:=vSoma+vVal2;
    end;
  end;
  vVal3:=round((10-(vSoma/10))*100)/100;
  vExt1:=vVal3;
  vVal4:=Int(vExt1);

  if frac(vVal3)<>0 then
    vDv3:=copy(formatFloat('0.0',frac(vVal3)),3,1)
  else
    vDv3:=copy(formatFloat('0',vVal4),length(formatFloat('0',vVal4)),1);

  if vDv3=copy(CMC7,33,1) then
     vRetorno:= true;
  end;

  result := vRetorno;

end;

function FormatSecsToHMS(Secs: LongInt): string;
var Hrs, Min: Word;
begin

  Hrs := Secs div 3600;

  Secs := Secs mod 3600;

  Min := Secs div 60;

  Secs := Secs mod 60;

  Result := Format('%d:%d:%d', [Hrs, Min, Secs]);

end;

Function DecimalHoras( cValor : real): real;
begin
ShowMessage(FormatDateTime('HH:MM', FloatToDateTime((1000 + (cValor/1.666666)))));
result := (1000 + (cValor/1.666666));
end;

function IsTaskbarAutoHideOn : boolean;
var ABData : TAppBarData;
begin
  ABData.cbSize := sizeof(ABData);
  Result := (SHAppBarMessage(ABM_GETSTATE, ABData) and ABS_AUTOHIDE) > 0;
end;

procedure Ajustatela(Form : TForm);
var BarraIniciar, Janela: HWND; {Barra Iniciar}
    tmAltura, tmFixo: Integer;
    tmRect: TRect;
begin
  fmain.nomeForm := Form;
  //localiza o Handle da janela iniciar
  BarraIniciar := FindWindow('Shell_TrayWnd', nil);
  //Pega o "ret‚ngulo" que envolve a barra e sua altura
  GetWindowRect(BarraIniciar, tmRect);

  IF IsTaskbarAutoHideOn THEN
     tmAltura := 0
  ELSE
     tmAltura := tmRect.Bottom - tmRect.Top;

  tmFixo := fMain.AdvToolBarPager1.Height + fMain.stb.Height + fMain.AdvToolBarPager1.Caption.Height - 16;

  Form.Top := 0;
  Form.Left := 0;

  Form.Height := Screen.Height - (tmAltura + tmFixo);
  Form.Width  := Screen.Width - 4;

{
  If (Screen.Width = 1280) and (Screen.Height = 800) then
  begin
    Form.Height := 672;
    Form.Width  := 1276;
  end
  else
  If (Screen.Width = 1600) and (Screen.Height = 900) then
  begin
    //Form.Height := 776;
    //Form.Width  := 1596;

    Form.Height := Screen.Height - (tmAltura + tmFixo);
    Form.Width  := Screen.Width - 4;

  end
  else
  If (Screen.Width = 1280) and (Screen.Height = 768) then
  begin
    Form.Height := 640;
    Form.Width  := 1276;
  end
  else
  If (Screen.Width = 1280) and (Screen.Height = 720) then
  begin
    Form.Height := 595;
    Form.Width  := 1276;
  end
  else If (Screen.Width = 1024) and (Screen.Height = 768) then
  begin
    Form.Height := 640;
    Form.Width  := 1020;
  end
  else If (Screen.Width = 1440) and (Screen.Height = 900) then
  begin
    Form.Height := 772;
    Form.Width  := 1436;
  end
  Else If (Screen.Width = 1152) and (Screen.Height = 864) then
  begin
    Form.Height := 736;
    Form.Width  := 1148;
  end
  else
  begin
    Form.Height := 472;
    Form.Width  := 796;
  end;
}
end;

procedure AjustatelaMain;
var BarraIniciar, Janela: HWND; {Barra Iniciar}
    tmAltura, tmFixo: Integer;
    tmRect: TRect;
begin
  //localiza o Handle da janela iniciar
  BarraIniciar := FindWindow('Shell_TrayWnd', nil);
  //Pega o "ret‚ngulo" que envolve a barra e sua altura
  GetWindowRect(BarraIniciar, tmRect);

  tmAltura := tmRect.Bottom - tmRect.Top;

  fmain.Height := fmain.Height - tmAltura;

  //fmain.Label11.Top := ( fmain.stb.Top - 24 );
  //fmain.Label11.Width := fmain.stb.Width;

end;


Function RemoveAcento(Str:String): String;
Const
  ComAcento = '‡‚ÍÙ˚„ı·ÈÌÛ˙Á¸¿¬ ‘€√’¡…Õ”⁄«‹';
  SemAcento = 'aaeouaoaeioucuAAEOUAOAEIOUCU';
Var x : Integer;
Begin
  For x := 1 to Length(Str) do
  begin
    if Pos(Str[x],ComAcento)<>0 Then
       Str[x] := SemAcento[Pos(Str[x],ComAcento)];
  end;
Result := Str;
end;

procedure AchaComponente (Form : TForm);
var i : integer;
    Comp : TJvDBLookupCombo;
begin
 for i := 0 to Form.ComponentCount -1 do
    if Form.Components[i] is TJvDBLookupCombo then
    begin
      if (TJvDBLookupCombo(Form.Components[i]).Focused) and (TJvDBLookupCombo(Form.Components[i]).IsDropDown) then
      begin
         Fmain.flag_comp_Enter := true;
         fMain.flag_comp       := true;
         exit;
      end
      else
      if (TJvDBLookupCombo(Form.Components[i]).Focused) and (TJvDBLookupCombo(Form.Components[i]).Text = '') then
      begin
         Fmain.flag_comp := false;
         exit;
      end
      else
      if (TJvDBLookupCombo(Form.Components[i]).Focused) or (TJvDBLookupCombo(Form.Components[i]).IsDropDown) then
      begin
         Fmain.flag_comp := true;
         exit;
      end;
    end
    else
    if Form.Components[i] is TJvDBDateEdit then
    begin
      if (TJvDBDateEdit(Form.Components[i]).Focused) and (TJvDBDateEdit(Form.Components[i]).PopupVisible) then
      begin
         Fmain.flag_comp_Enter := true;
         fMain.flag_comp       := true;
         exit;
      end;
    end
    else
    if Form.Components[i] is TJvDateEdit then
    begin
      if (TJvDBDateEdit(Form.Components[i]).Focused) and (TJvDBDateEdit(Form.Components[i]).PopupVisible) then
      begin
         Fmain.flag_comp_Enter := true;
         fMain.flag_comp       := true;
         exit;
      end;
    end;
end;

function OrdemGrid ( dbGrid : TDbGridEh ) : String;
var qSql: TQuery;
    cOrdem : String;
    aux : integer;
begin

  qSql := TQuery.Create( nil );
  qSql.DataBasename := DM.virux.DatabaseName;

  qSQL.SQL.Clear;
  qSQL.SQL.Add( ' SELECT * FROM CRMCONFIGCOL ' );
  qSQL.SQL.Add( ' WHERE CODUSUARIO = '+quotedstr( fMain.Usuario ) );
  qSQL.SQL.Add( ' AND TAGGRID = '+IntToStr( dbGrid.Tag ) );
  qSQL.SQL.Add( ' AND ORDINDICE > 0' );
  qSQL.SQL.Add( ' ORDER BY ORDINDICE' );
  qSQL.Open;

  cOrdem := '';
  while not qSQL.Eof do
  begin

     if cOrdem <> '' then cOrdem := cOrdem + ',';
     cOrdem := cOrdem + qSQL.FieldByName( 'COLUNA' ).AsString;

     qSQL.Next;

  end;

  for aux := 0 to TQuery(dbGrid.DataSource.DataSet).FieldCount - 1 do
  begin
     if cOrdem = TQuery(dbGrid.DataSource.DataSet).Fields[aux].FieldName then
        fMain.indice_campo := aux;
  end;

  if qSql.FieldByName('ORDINDICE').AsInteger = 1 then
     OrdemGrid := cOrdem + ' DESC '
  else
     OrdemGrid := cOrdem;

  qSQL.Close;
  qSQL.Free;
end;

Function DifHora(Inicio,Fim : String):String;
{Retorna a diferenÁa entre duas horas}
var
  FIni,FFim : TDateTime;
begin
  Fini := StrTotime(Inicio);
  FFim := StrToTime(Fim);
  If (Inicio > Fim) then
    begin
    Result := TimeToStr((StrTotime('23:59:59')-Fini)+FFim)
    end
  else
  begin
    Result := TimeToStr(FFim-Fini);
  end;
end;

procedure ColocaFooterValores(Grid : TDbGridEh; sCampos : String );
var qInsere : TQuery;
    aux : string;
    i, j, maxTam : Integer;
begin
  Grid.FooterRowCount := 1;
  Grid.FooterColor := clBtnFace;

  For i := 0 to Grid.Columns.Count - 1 do
  begin

     Grid.Columns[i].Footer.Font.Style := [fsBold];
     Grid.Columns[i].Footer.Font.Color := clBlack;
     Grid.Columns[i].Footer.Font.Name := 'Arial';
     Grid.Columns[i].Footer.Color := clBtnFace;

     if Pos(Grid.Columns[i].FieldName, sCampos) > 0 then
        Grid.Columns[i].Footer.ValueType := fvtSum
     else
        Grid.Columns[i].Footer.ValueType := fvtNon;
  end;
end;

function Acentos(Str:String): String;
Const ComAcento = '‡‚ÍÙ˚„ı·ÈÌÛ˙Á¸';
      SemAcento = '¿¬ ‘€√’¡…Õ”⁄«‹';
Var x : Integer;
Begin
  For x := 1 to Length(Str) do
  Begin
    if Pos(Str[x],ComAcento)<>0 Then
    begin
      Str[x] := SemAcento[Pos(Str[x],ComAcento)];
    end;
  end;
  Result := Str;
end;

Function Datafinal(dataini:tdatetime; dias_uteis:integer):tdatetime;
// Retorna uma data acresÁida de mais um certo n˙mero de dias 
// uteis descontando os fins de semana 
var dw:integer; 
begin 
  dw := DayOfWeek(dataini)-1; 
  result := dataini+dias_uteis+((dias_uteis-1+dw) div 5)*2; 
end;

function PegaProximoID(Tabela: String; Campo: String; FiltraColigada: Boolean = True): Integer;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add('SELECT ISNULL(MAX(' + Campo + '), 0) + 1 PROXIMO FROM ' + Tabela);

    if FiltraColigada then
      QAux.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa));

    QAux.Open;

    if QAux.IsEmpty then
      Result := 1
    else
      Result := QAux.FieldByName('PROXIMO').AsInteger;
  end;
end;

function TeclaPressionada(const Key: Integer): Boolean;
begin
  Result := GetKeyState(Key) and 128 > 0;
end;

procedure VerificaRelacionamentoExclusao(Tabela: String; Campo: Array of String; Valor : Array of String; Quoted : Array of Boolean);
var i : Integer;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;

    if Quoted[0] then
      QAux.SQL.Add(' SELECT * FROM ' + Tabela + ' WHERE ' + Campo[0] + ' = ' + QuotedStr(Valor[0]))
    else
      QAux.SQL.Add(' SELECT * FROM ' + Tabela + ' WHERE ' + Campo[0] + ' = ' + Valor[0]);

    for i := 1 to High(Campo) do
    begin
      if Quoted[i] then
        QAux.SQL.Add(' AND ' + Campo[i] + ' = ' + QuotedStr(Valor[i]))
      else
        QAux.SQL.Add(' AND ' + Campo[i] + ' = ' + Valor[i]);
    end;

    QAux.Open;

    if not QAux.IsEmpty then
    begin
      Application.MessageBox(PChar('Este registro n„o pode ser excluÌdo' + #13 +
                                   'devido ‡ relacionamento(s) com a tabela ' + Tabela + '.'), 'CRMi', MB_ICONWARNING);
      Abort;
    end;
  end;
end;

function FormataHora(QtdHoras: Real): String;
var Hora : Integer;
    Minuto: Real;
begin
  Hora := 0;
  Minuto := 0;

  Hora := Trunc(QtdHoras);
  Minuto := Abs(QtdHoras - Trunc(QtdHoras)) * 60;
  //if Abs(QtdHoras - Trunc(QtdHoras)) = 0.5 then
    //Minuto := 30;

  Result := FormatFloat('##00', Hora) + ':' + FormatFloat('00', Minuto);
end;

function FormataHorario(HoraInicio: TDateTime; Intervalo: TDateTime; HoraFim: TDateTime; var QtdHoras : Real; Translado: TDatetime = 0): String;
var Hora, Minuto : Integer;
    InicioAux, FimAux : TTime;
begin
  InicioAux := HoraInicio;
  FimAux := (HoraFim - StrToDateTime(FormatDateTime('DD/MM/YYYY', 0) + ' ' + FormatDateTime('HH:NN:SS', Intervalo))) + StrToDateTime(FormatDateTime('DD/MM/YYYY', 0) + ' ' + FormatDateTime('HH:NN:SS', Translado));

  Hora := 0;
  Minuto := 0;

  while (FormatDateTime('DD/MM/YYYY HH:NN:SS', InicioAux) <> FormatDateTime('DD/MM/YYYY HH:NN:SS', FimAux)) do
  begin
    InicioAux := InicioAux + EncodeTime(0, 1, 0, 0);

    if Minuto = 59 then
    begin
      Inc(Hora);
      Minuto := 0;
    end
    else
      Inc(Minuto);
  end;

  QtdHoras := Hora + (Minuto / 60);

  Result := FormatFloat('###00', Hora) + ':' + FormatFloat('00', Minuto);
end;

function RatForadeVigencia(Data: TDateTime): Boolean;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add('SELECT * FROM CRMVIGENCIARAT WHERE ' + QuotedStr(FormatDateTime('MM/DD/YYYY', Data)) + ' BETWEEN DATAINICIAL AND DATAFINAL ');
    QAux.Open;

    Result := QAux.IsEmpty;
  end;
end;

function RatInterno(Cliente: Integer; Projeto: Integer): Boolean;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT FLAGRATINTERNO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND IDCRMCLIENTE = ' + IntToStr(Cliente) + ' AND IDCRMPROJETO = ' + IntToStr(Projeto));
    QAux.Open;

    Result := QAux.FieldByName('FLAGRATINTERNO').AsString = 'S';
  end;
end;

function UsuarioAlteraRatdeOutros: String;
begin
  with DM do
  begin
    Result := 'N';

    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add('SELECT ISNULL(ALTERARATUSUARIO, ''N'') ALTERARATUSUARIO FROM CRMUSUARIO WHERE UPPER(CODUSUARIO) = ' + QuotedStr(UpperCase(fMain.Usuario)));
    QAux.Open;

    if not QAux.IsEmpty then
      Result := QAux.FieldByName('ALTERARATUSUARIO').AsString;
  end;
end;

function ColaboradorAgregado(ColaboradorPai: Integer; ColaboradorAgregado: Integer): Boolean;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT * FROM CRMCOLABORADORAGREGADO WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND IDCRMCOLABORADOR = ' + IntToStr(ColaboradorPai));

    if ColaboradorAgregado <> -1 then
      QAux.SQL.Add(' AND IDCRMCOLABORADORAGREGADO = ' + IntToStr(ColaboradorAgregado));
      
    QAux.Open;

    Result := not QAux.IsEmpty;
  end;
end;

procedure RetornaVigenciaMeta(var DataInicio: TDate; var DataFim: TDate; DataReferencia: TDate);
var DiaInicioMeta, DiaFimMeta, DiaIniAux, MesIniAux, AnoIniAux,
    DiaFimAux, MesFimAux, AnoFimAux : Integer;
begin
  with DM do
  begin
    try
      QAux.Close;
      QAux.SQL.Clear;
      QAux.SQL.Add(' SELECT ISNULL(DIAINICIOMETA, 1) DIAINICIOMETA, ISNULL(DIAFIMMETA, 31) DIAFIMMETA FROM CRMVIGENCIARAT WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa));
      QAux.Open;

      DiaInicioMeta := QAux.FieldByName('DIAINICIOMETA').AsInteger;
      DiaFimMeta := QAux.FieldByName('DIAFIMMETA').AsInteger;

      DiaIniAux := DiaInicioMeta;
      MesIniAux := StrToInt(FormatDateTime('MM', DataReferencia));
      AnoIniAux := StrToInt(FormatDateTime('YYYY', DataReferencia));

      DiaFimAux := DiaFimMeta;
      MesFimAux := StrToInt(FormatDateTime('MM', DataReferencia));
      AnoFimAux := StrToInt(FormatDateTime('YYYY', DataReferencia));

      if StrToInt(FormatDateTime('DD', DataReferencia)) < DiaInicioMeta then
        Dec(MesIniAux)
      else if (DiaInicioMeta <> 1) and (DiaFimMeta <> 31) then
        Inc(MesFimAux);

      if MesIniAux = 0 then
      begin
        MesIniAux := 12;
        Dec(AnoIniAux);
      end
      else if MesFimAux = 13 then
      begin
        MesFimAux := 1;
        Inc(AnoFimAux);
      end;

      if MesIniAux = 2 then
      begin
        if ((DiaIniAux = 29) and (not IsLeapYear(AnoIniAux))) or (DiaIniAux > 29) then
        begin
          DiaIniAux := 1;
          Inc(MesIniAux);
        end;
      end
      else if not (MesIniAux in [1, 3, 5, 7, 8, 10, 12]) then
      begin
        { Meses com 30 dias }
        if (DiaIniAux = 31) then
        begin
          DiaIniAux := 1;
          Inc(MesIniAux);
        end;
      end;

      if MesFimAux = 2 then
      begin
        if (DiaFimAux >= 29) and (IsLeapYear(AnoFimAux)) then
          DiaFimAux := 29
        else
          DiaFimAux := 28;
      end
      else if not (MesFimAux in [1, 3, 5, 7, 8, 10, 12]) then
      begin
        { Meses com 30 dias }
        if (DiaFimAux = 31) then
          DiaFimAux := 30;
      end;

      DataInicio := StrToDate(IntToStr(DiaIniAux) + '/' + IntToStr(MesIniAux) + '/' + IntToStr(AnoIniAux));
      DataFim := StrToDate(IntToStr(DiaFimAux) + '/' + IntToStr(MesFimAux) + '/' + IntToStr(AnoFimAux));
    except
      DataInicio := DataReferencia;
      DataFim := DataReferencia;
    end;
  end;
end;

procedure RetornaDatasMesCorrente(var DataInicio: TDate; var DataFim: TDate; DataReferencia: TDate = 0);
var DiaIniAux, MesIniAux, AnoIniAux,
    DiaFimAux, MesFimAux, AnoFimAux : Integer;
begin
  try
    if DataReferencia = 0 then
      DataReferencia := Date;
      
    DiaIniAux := 1;
    MesIniAux := StrToInt(FormatDateTime('MM', DataReferencia));
    AnoIniAux := StrToInt(FormatDateTime('YYYY', DataReferencia));

    DiaFimAux := StrToInt(FormatDateTime('DD', DataReferencia));;
    MesFimAux := StrToInt(FormatDateTime('MM', DataReferencia));
    AnoFimAux := StrToInt(FormatDateTime('YYYY', DataReferencia));

    if MesFimAux = 2 then
    begin
      if IsLeapYear(AnoFimAux) then
        DiaFimAux := 29
      else
        DiaFimAux := 28;
    end
    else if (MesFimAux in [1, 3, 5, 7, 8, 10, 12]) then
      { Meses com 30 dias }
      DiaFimAux := 31
    else
      DiaFimAux := 30;

    DataInicio := StrToDate(IntToStr(DiaIniAux) + '/' + IntToStr(MesIniAux) + '/' + IntToStr(AnoIniAux));
    DataFim := StrToDate(IntToStr(DiaFimAux) + '/' + IntToStr(MesFimAux) + '/' + IntToStr(AnoFimAux));
  except
    DataInicio := DataReferencia;
    DataFim := DataReferencia;
  end;
end;

function UsuarioEmiteFatura: String;
begin
  with DM do
  begin
    Result := 'N';

    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add('SELECT ISNULL(EMITEFATURA, ''N'') EMITEFATURA FROM CRMUSUARIO WHERE UPPER(CODUSUARIO) = ' + QuotedStr(UpperCase(fMain.Usuario)));
    QAux.Open;

    if not QAux.IsEmpty then
      Result := QAux.FieldByName('EMITEFATURA').AsString;
  end;
end;

function UsuarioPermiteFaturamento: String;
begin
  with DM do
  begin
    Result := 'N';

    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add('SELECT ISNULL(PERMITEFATURAMENTO, ''N'') PERMITEFATURAMENTO FROM CRMUSUARIO WHERE UPPER(CODUSUARIO) = ' + QuotedStr(UpperCase(fMain.Usuario)));
    QAux.Open;

    if not QAux.IsEmpty then
      Result := QAux.FieldByName('PERMITEFATURAMENTO').AsString;
  end;
end;

function FormataNome(Nome: String): String;
var Aux, Aux2 : String;
begin
  Result := '';

  if Pos(' ', Nome) = 0 then
    Result := UpperCase(Copy(Nome, 1, 1)) + LowerCase(Copy(Nome, 2, Length(Nome)))
  else
  begin
    Aux := Nome;

    while Aux <> '' do
    begin
      if Pos(' ', Aux) <> 0 then
      begin
        Aux2 := Trim(Copy(Aux, 1, Pos(' ', Aux) - 1));
        Delete(Aux, 1, Pos(' ', Aux));
      end
      else
      begin
        Aux2 := Trim(Aux);
        Aux := '';
      end;

      if (LowerCase(Aux2) = 'da') or (LowerCase(Aux2) = 'das') or (LowerCase(Aux2) = 'de') or
         (LowerCase(Aux2) = 'di') or (LowerCase(Aux2) = 'do') or (LowerCase(Aux2) = 'dos') or
         (LowerCase(Aux2) = 'du') then
        Result := Result + LowerCase(Aux2) + ' '
      else if (UpperCase(Aux2) = 'CRM') then
        Result := Result + Aux2 + ' '
      else
        Result := Result + UpperCase(Copy(Aux2, 1, 1)) + LowerCase(Copy(Aux2, 2, Length(Aux2))) + ' ';
    end;
  end;

  Result := StringReplace(Result, '¿', '‡', [rfReplaceAll]);
  Result := StringReplace(Result, '¡', '·', [rfReplaceAll]);
  Result := StringReplace(Result, '…', 'È', [rfReplaceAll]);
  Result := StringReplace(Result, 'Õ', 'Ì', [rfReplaceAll]);
  Result := StringReplace(Result, '”', 'Û', [rfReplaceAll]);
  Result := StringReplace(Result, '⁄', '˙', [rfReplaceAll]);
  Result := StringReplace(Result, '√', '„', [rfReplaceAll]);
  Result := StringReplace(Result, '’', 'ı', [rfReplaceAll]);
  Result := StringReplace(Result, 'À', 'Î', [rfReplaceAll]);
  Result := StringReplace(Result, '‹', '¸', [rfReplaceAll]);
  Result := StringReplace(Result, '«', 'Á', [rfReplaceAll]);

  Result := Trim(Result);
end;

function RetornaColaboradorUsuario: Integer;
begin
  with DM do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT * FROM CRMCOLABORADOR WHERE IDCRMUSUARIO = ' + QuotedStr(fMain.Usuario));
    qAux.Open;

    if not qAux.IsEmpty then
      Result := qAux.FieldByName('IDCRMCOLABORADOR').AsInteger
    else
      Result := -1;
  end;
end;

function ColaboradorComissionado(IdColaborador: Integer): Boolean;
begin
  with DM do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('SELECT TIPOCOMISSIONAMENTO FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa)  + ' AND IDCRMCOLABORADOR = ' + IntToStr(IdColaborador));
    qAux.Open;

    Result := ((qAux.FieldByName('TIPOCOMISSIONAMENTO').AsString = 'MENSAL') or (qAux.FieldByName('TIPOCOMISSIONAMENTO').AsString = 'QUINZENAL'));
  end;
end;

procedure ItemCheckListBox(CheckListBox: TCheckListBox);
var todos : Boolean;
    i : Integer;

  procedure ChecaTodos;
  var i : Integer;
  begin
    todos := True;

    for i := 1 to Pred(CheckListBox.Items.Count) do
      if CheckListBox.Checked[i] = False then
      begin
        todos := False;
        Break;
      end;

    if todos = True then
      CheckListBox.Checked[0] := True
    else
      CheckListBox.Checked[0] := False;
  end;
begin
  if CheckListBox.ItemIndex = 0 then
    if CheckListBox.Checked[0] then
      for i := 1 to Pred(CheckListBox.Items.Count) do
        CheckListBox.Checked[i] := True
      else
        for i := 1 to Pred(CheckListBox.Items.Count) do
          CheckListBox.Checked[i] := False;

  ChecaTodos;
end;

function RetornaInfoColaborador(Colaborador: Integer): String;
begin
  with DM do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add(' SELECT * FROM CRMCOLABORADOR WHERE IDCRMCOLABORADOR = ' + IntToStr(Colaborador) + ' AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    qAux.Open;

    if not qAux.IsEmpty then
      Result := qAux.FieldByName('IDCRMCOLABORADOR').AsString + ' - ' + FormataNome(qAux.FieldByName('APELIDO').AsString)
    else
      Result := 'Colaborador N„o Identificado';
  end;
end;

function PegaProximoIDAutoInc(Codigo: String; FiltraColigada: Boolean = True): Integer;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add('SELECT * FROM CRMAUTOINC WHERE CODIGO = ' + QuotedStr(Codigo));

    if FiltraColigada then
      QAux.SQL.Add('AND CODCOLIGADA = ' + IntToStr(fMain.Empresa));
    QAux.Open;

    Result := QAux.FieldByName('VALOR').Value + 1;

    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add('UPDATE CRMAUTOINC SET VALOR = ' + IntToStr(Result) + ' WHERE CODIGO = ' + QuotedStr(Codigo));
    QAux.ExecSQL;
  end;
end;

procedure DefineIntervaloPesquisa(Formulario: String; IdData: String; var DataInicial: TDate; var DataFinal: TDate; Usuario: String);
var UltimoDia : Integer;
begin
  with DM do
  begin
    DataInicial := Now;
    DataFinal := Now;

    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT * FROM CRMINTERVALODATA WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) +
                 ' AND FORM = ' + QuotedStr(Formulario) +
                 ' AND DATA = ' + QuotedStr(IdData) +
                 ' AND USUARIO = ' + QuotedStr(Usuario));
    QAux.Open;

    if QAux.FieldByName('INTERVALOMENSAL').AsString = 'S' then
    begin                                                                             
      DataInicial := StrToDate('01/' + FormatDateTime('MM/YYYY', Now));

      if StrToInt(FormatDateTime('MM', Now)) in [1, 3, 5, 7, 8, 10, 12] then
        UltimoDia := 31
      else if StrToInt(FormatDateTime('MM', Now)) in [4, 6, 9, 11] then
        UltimoDia := 30
      else
      begin
        if IsLeapYear(StrToInt(FormatDateTime('YYYY', Now))) then
          UltimoDia := 29
        else
          UltimoDia := 28;
      end;

      DataFinal := StrToDate(FormatFloat('00', UltimoDia) +  '/' + FormatDateTime('MM/YYYY', Now));
    end
    else
    begin
      DataInicial := DataInicial + QAux.FieldByName('INCREMENTODATAINICIAL').AsInteger;
      DataFinal := DataFinal + QAux.FieldByName('INCREMENTODATAFINAL').AsInteger;
    end;
  end;
end;

procedure BloqueioEdicaoAgenda(Coligada: Integer; IdAgendaSemana: Integer; Bloqueia: Boolean);
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;

    if Bloqueia = True then
      QAux.SQL.Add(' UPDATE CRMAGENDASEMANA SET USUARIOBLOQUEIO = ' + QuotedStr(UpperCase(fMain.Usuario)) + ' WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMAGENDASEMANA = ' + IntToStr(IdAgendaSemana))
    else
      QAux.SQL.Add(' UPDATE CRMAGENDASEMANA SET USUARIOBLOQUEIO = NULL WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMAGENDASEMANA = ' + IntToStr(IdAgendaSemana));

    QAux.ExecSQL;
  end;
end;

function RetornaEmailSupervisores: String;
begin
  Result := '';

  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT ISNULL(EMAIL, '''') EMAIL ' +
                 '   FROM CRMUSUARIO ' +
                 ' WHERE ISNULL(ALTERARATUSUARIO, ''N'') = ''S'' ' +
                 '   AND ISNULL(EMAIL, '''') <> '''' ');
    QAux.Open;

    while not qAux.Eof do
    begin
      Result := Result + QAux.FieldByName('EMAIL').AsString + ';';

      qAux.Next;
    end;

    if Trim(Result) <> '' then
      Result := Copy(Result, 1, Length(Result) - 1);
  end;
end;

function FormataFloatSQL(Valor: Real): String;
begin
  Result := StringReplace(StringReplace(FloatToStr(Valor), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll]);
end;

function RetornaFilialColaboradorLogado: Integer;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT IDCRMFILIAL FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMUSUARIO = ' + QuotedStr(fMain.Usuario));
    QAux.Open;

    Result := QAux.FieldByName('IDCRMFILIAL').AsInteger;
  end;
end;

function RetornaContaCaixaCliente(IdCliente: Integer): Integer;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT IDCRMCONTACAIXA FROM CRMCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCLIENTE = ' + IntToStr(IdCliente));
    QAux.Open;

    Result := QAux.FieldByName('IDCRMCONTACAIXA').AsInteger;
  end;
end;

function RetornaTipoPagamentoCliente(IdCliente: Integer): String;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT FORMAPAGAMENTO FROM CRMCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCLIENTE = ' + IntToStr(IdCliente));
    QAux.Open;

    Result := QAux.FieldByName('FORMAPAGAMENTO').AsString;
  end;
end;

function ClienteAtivo(IdCliente: Integer): Boolean;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT FLAGATIVO FROM CRMCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCLIENTE = ' + IntToStr(IdCliente));
    QAux.Open;

    Result := QAux.FieldByName('FLAGATIVO').AsString = 'S';
  end;
end;

function RetornaValorHoraComissao(Coligada: Integer; Filial: Integer; Projeto: Integer): Real;
begin
  with DM do
  begin
    QAux.Close;
    QAux.SQL.Clear;
    QAux.SQL.Add(' SELECT VALORHORACOMISSAO FROM CRMPROJETO WHERE CODCOLIGADA = ' + IntToStr(Coligada) + ' AND IDCRMFILIAL = ' + IntToStr(Filial) + ' AND IDCRMPROJETO = ' + IntToStr(Projeto));
    QAux.Open;

    Result := QAux.FieldByName('VALORHORACOMISSAO').AsFloat;
  end;
end;

end.





