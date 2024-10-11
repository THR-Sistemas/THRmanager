unit uDM;

interface

uses
  SysUtils, Classes, DB, DBTables, TXComp, ppComm, ppRelatv, ppDB,
  ppDBPipe, ppDBBDE, Dialogs, Forms,   Windows, Messages, Variants,
  Graphics, Controls,
  StdCtrls, Buttons, ExtCtrls, ActnList,
  DBGridEh, JvExControls, JvComponent, JvSpeedButton, GridsEh,
  AdvToolBar, AdvToolBarStylers, AdvGlowButton, Menus, AdvMenus,
  ImgList, AdvOfficeHint, AdvMenuStylers,
  AdvShapeButton, AdvPreviewMenu, AdvPreviewMenuStylers, ShellAPI, ppClass,
  daDataView, daQueryDataView, daDBBDE, ppModule, daDataModule, ppBands,
  ppPrnabl, ppCtrls, ppCache, ppProd, ppReport, cxStyles, cxClasses,
  ppParameter, ppVar;


type
  TDM = class(TDataModule)
    virux: TDatabase;
    dsUser: TDataSource;
    qUser: TQuery;
    qUsuario: TQuery;
    dsUsuario: TDataSource;
    dsPerfil: TDataSource;
    qPerfil: TQuery;
    dsAcesso: TDataSource;
    qAcesso: TQuery;
    QAux: TQuery;
    qAjuda1: TQuery;
    qUserSENHA: TStringField;
    qUsuarioCODUSUARIO: TStringField;
    qUsuarioSENHA: TStringField;
    qPerfilCODCOLIGADA: TSmallintField;
    qPerfilMENUS: TMemoField;
    qPerfilAPLICACAO: TStringField;
    qAcessoCODCOLIGADA: TIntegerField;
    qAcessoCODUSUARIO: TStringField;
    qAcessoAPLICACAO: TStringField;
    qParTotal: TQuery;
    dsParametro: TDataSource;
    qParametro: TQuery;
    qParametroCODCOLIGADA: TIntegerField;
    qParametroENTERCOMOTAB: TIntegerField;
    qParametroUSARFILTROANTES: TIntegerField;
    qUsuarioEMAIL: TStringField;
    qPerfilCODPERFIL: TStringField;
    qPerfilNOME: TStringField;
    qUsuarioNOME: TStringField;
    qAcessoCODPERFIL: TStringField;
    qUsuarioESCONDEMENU: TSmallintField;
    qUsuarioAPMENU: TSmallintField;
    qUsuarioAPSTATUS: TSmallintField;
    qParTotalCODCOLIGADA: TIntegerField;
    qParTotalENTERCOMOTAB: TIntegerField;
    qParTotalUSARFILTROANTES: TIntegerField;
    cxCorGrids: TcxStyleRepository;
    cxStyleLinhaImpar: TcxStyle;
    cxStyleLinhaPar: TcxStyle;
    QAux2: TQuery;
    qUsuarioALTERARATUSUARIO: TStringField;
    qUsuarioEMITEFATURA: TStringField;
    qUsuarioPERMITEFATURAMENTO: TStringField;
    dsEmail: TDataSource;
    qEmail: TQuery;
    qEmailCODCOLIGADA: TIntegerField;
    qEmailDE: TStringField;
    qEmailCOPIA: TStringField;
    qEmailCOPIAOCULTA: TStringField;
    qEmailSERVIDORSMTP: TStringField;
    qEmailUSUARIO: TStringField;
    qEmailSENHA: TStringField;
    qEmailPORTA: TBCDField;
    qEmailUTILIZAAUTENTICACAO: TStringField;
    qEmailIDCRMEMAIL: TIntegerField;
    qEmailEMAILSUPERVISOR: TStringField;
    qColaborador: TQuery;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    DateTimeField1: TDateTimeField;
    StringField5: TStringField;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    IntegerField3: TIntegerField;
    StringField6: TStringField;
    DateTimeField2: TDateTimeField;
    StringField7: TStringField;
    DateTimeField3: TDateTimeField;
    dsColaborador: TDataSource;
    qParametroMASCARAPLANOFIN: TStringField;
    qParametroMASCARATIPODOC: TStringField;
    qParametroMASCARANUMDOC: TStringField;
    qPerfilCLIENTEFORNECEDOR: TStringField;
    qParametroHORARIOINICIALENVIOEMAIL: TDateTimeField;
    qUsuarioEDITAAGENDA: TStringField;
    qUsuarioIDCRMFILIALRAT: TSmallintField;
    qFilial: TQuery;
    qFilialIDCRMFILIAL: TIntegerField;
    qFilialCODCOLIGADA: TIntegerField;
    qFilialNOME: TStringField;
    qFilialREPASSEIMPOSTO: TFloatField;
    qFilialUSUARIOCRIACAO: TStringField;
    qFilialDATACRIACAO: TDateTimeField;
    qFilialUSUARIOALTERACAO: TStringField;
    qFilialDATAALTERACAO: TDateTimeField;
    dsFilial: TDataSource;
    dsRelDespesaGeral: TDataSource;
    qRelDespesaGeral: TQuery;
    qRelDespesaGeralNOMEFILIAL: TStringField;
    qRelDespesaGeralNOMECOLABORADOR: TStringField;
    qRelDespesaGeralDESPESAS: TFloatField;
    qRelDespesaGeralCOMISSAO: TFloatField;
    qRelDespesaGeralTOTAL: TFloatField;
    pprDespesasGeral: TppReport;
    ppHeaderBand1: TppHeaderBand;
    ppShape4: TppShape;
    ppLabel1: TppLabel;
    ppImage1: TppImage;
    ppLabel9: TppLabel;
    ppSystemVariable1: TppSystemVariable;
    ppLabel10: TppLabel;
    ppSystemVariable2: TppSystemVariable;
    ppLabel14: TppLabel;
    ppSystemVariable3: TppSystemVariable;
    ppDetailBand1: TppDetailBand;
    ppDBText1: TppDBText;
    ppDBText11: TppDBText;
    ppDBText12: TppDBText;
    ppFooterBand1: TppFooterBand;
    ppLabel15: TppLabel;
    ppGroup1: TppGroup;
    ppGroupHeaderBand1: TppGroupHeaderBand;
    ppLabel2: TppLabel;
    ppLine1: TppLine;
    ppLabel17: TppLabel;
    ppLabel18: TppLabel;
    ppShape2: TppShape;
    ppLabel19: TppLabel;
    pplbPeriodo: TppLabel;
    ppShape5: TppShape;
    ppLabel20: TppLabel;
    ppDBText13: TppDBText;
    ppGroupFooterBand1: TppGroupFooterBand;
    ppLabel21: TppLabel;
    ppDBCalc8: TppDBCalc;
    ppParameterList1: TppParameterList;
    ppbdDespesasGeral: TppBDEPipeline;
    ppShape1: TppShape;
    ppLabel3: TppLabel;
    ppDBText2: TppDBText;
    ppLabel4: TppLabel;
    ppDBCalc1: TppDBCalc;
    ppShape3: TppShape;
    ppLabel5: TppLabel;
    ppDBCalc2: TppDBCalc;
    ppShape6: TppShape;
    procedure DataModuleCreate(Sender: TObject);
    procedure qUsuarioAfterInsert(DataSet: TDataSet);
    procedure qEmailAfterInsert(DataSet: TDataSet);
    procedure viruxAfterConnect(Sender: TObject);
    procedure ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    FiltroColaboradorComissionado, FiltroColaboradorGeral, FiltroColaboradorGrafico,
    SQLColaborador, FiltroColaboradorCliente, PeriodoRelatorio, sqlRelatorioConsolidado : String;
  end;

var
  DM: TDM;

implementation

uses uSeleciona, uMain, uFuncCustom;

{$R *.dfm}

procedure TDM.DataModuleCreate(Sender: TObject);
begin
  sqlRelatorioConsolidado := qRelDespesaGeral.SQL.Text;

  FiltroColaboradorComissionado := '';
  FiltroColaboradorGeral := '';
  FiltroColaboradorGrafico := '';

  SQLColaborador := ' SELECT * ' +
                    '   FROM CRMCOLABORADOR ' +
                    '  WHERE CODCOLIGADA = :CODCOLIGADA ' +
                    '    AND ATIVO = ''S'' ';

  FSeleciona:= TFSeleciona.Create(Self);
  Application.CreateForm(TfMain, fMain);
  fMain.Show;

  FSeleciona.ShowModal;

  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;
end;

procedure TDM.qUsuarioAfterInsert(DataSet: TDataSet);
begin
  qUsuarioALTERARATUSUARIO.Value := 'N';
  qUsuarioEMITEFATURA.Value := 'N';
  qUsuarioPERMITEFATURAMENTO.Value := 'N';
end;

procedure TDM.qEmailAfterInsert(DataSet: TDataSet);
begin
  qEmailUTILIZAAUTENTICACAO.Value := 'N';
end;

procedure TDM.viruxAfterConnect(Sender: TObject);
var QryAuxiliar : TQuery;
begin
  QryAuxiliar := TQuery.Create(Self);
  QryAuxiliar.DataBasename := DM.virux.DatabaseName;

  FiltroColaboradorCliente := '';

  QryAuxiliar.Close;
  QryAuxiliar.SQL.Clear;
  QryAuxiliar.SQL.Add(' SELECT * FROM CRMCOLABORADORCLIENTE WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMCOLABORADOR = ' +
               ' ( SELECT IDCRMCOLABORADOR FROM CRMCOLABORADOR WHERE CODCOLIGADA = ' + IntToStr(fMain.Empresa) + ' AND IDCRMUSUARIO = ' + QuotedStr(fMain.Usuario) + ')');
  QryAuxiliar.Open;

  while not QryAuxiliar.Eof do
  begin
    FiltroColaboradorCliente := FiltroColaboradorCliente + QryAuxiliar.FieldByName('IDCRMCLIENTE').AsString + ',';
    QryAuxiliar.Next;
  end;

  Delete(FiltroColaboradorCliente, Length(FiltroColaboradorCliente), 1);
  QryAuxiliar.Free;
end;

procedure TDM.ppGroupHeaderBand1BeforeGenerate(Sender: TObject);
begin
  pplbPeriodo.Caption := PeriodoRelatorio;
end;

end.



