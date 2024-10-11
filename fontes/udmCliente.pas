unit udmCliente;

interface

uses
  SysUtils, Classes, DB, DBTables, Variants, Graphics;

type
  TdmCliente = class(TDataModule)
    qAux: TQuery;
    dsCliente: TDataSource;
    qCliente: TQuery;
    qClienteIDCRMCLIENTE: TIntegerField;
    qClienteCODCOLIGADA: TIntegerField;
    qClienteNOME: TStringField;
    qClienteTIPOPESSOA: TStringField;
    qClienteCNPJCPF: TStringField;
    qClienteIE: TStringField;
    qClienteTELEFONE: TStringField;
    qClienteUSUARIOCRIACAO: TStringField;
    qClienteDATACRIACAO: TDateTimeField;
    qClienteUSUARIOALTERACAO: TStringField;
    qClienteDATAALTERACAO: TDateTimeField;
    qVisaoProjeto: TQuery;
    dsVisaoProjeto: TDataSource;
    qProjeto: TQuery;
    dsProjeto: TDataSource;
    qProjetoIDCRMPROJETO: TIntegerField;
    qProjetoCODCOLIGADA: TIntegerField;
    qProjetoIDCRMCLIENTE: TIntegerField;
    qProjetoNOME: TStringField;
    qProjetoVALORHORA: TFloatField;
    qProjetoVALORKM: TFloatField;
    qProjetoQTDHORASPROJETO: TFloatField;
    qProjetoKMDESLOCAMENTO: TFloatField;
    qProjetoPEDAGIODESLOCAMENTO: TFloatField;
    qProjetoIDCRMCOLABORADOR: TIntegerField;
    qProjetoUSUARIOCRIACAO: TStringField;
    qProjetoDATACRIACAO: TDateTimeField;
    qProjetoUSUARIOALTERACAO: TStringField;
    qProjetoDATAALTERACAO: TDateTimeField;
    qVisaoProjetoIDCRMPROJETO: TIntegerField;
    qVisaoProjetoCODCOLIGADA: TIntegerField;
    qVisaoProjetoIDCRMCLIENTE: TIntegerField;
    qVisaoProjetoNOME: TStringField;
    qVisaoProjetoVALORHORA: TFloatField;
    qVisaoProjetoVALORKM: TFloatField;
    qVisaoProjetoQTDHORASPROJETO: TFloatField;
    qVisaoProjetoKMDESLOCAMENTO: TFloatField;
    qVisaoProjetoPEDAGIODESLOCAMENTO: TFloatField;
    qVisaoProjetoIDCRMCOLABORADOR: TIntegerField;
    qVisaoProjetoUSUARIOCRIACAO: TStringField;
    qVisaoProjetoDATACRIACAO: TDateTimeField;
    qVisaoProjetoUSUARIOALTERACAO: TStringField;
    qVisaoProjetoDATAALTERACAO: TDateTimeField;
    qVisaoProjetoRESPONSAVEL: TStringField;
    qColaborador: TQuery;
    dsColaborador: TDataSource;
    qColaboradorIDCRMCOLABORADOR: TIntegerField;
    qColaboradorCODCOLIGADA: TIntegerField;
    qColaboradorNOME: TStringField;
    qColaboradorTIPOPESSOA: TStringField;
    qColaboradorCNPJCPF: TStringField;
    qColaboradorTELEFONE: TStringField;
    qColaboradorDATAADMISSAO: TDateTimeField;
    qColaboradorCOMISSIONADO: TStringField;
    qColaboradorSALARIOFIXO: TFloatField;
    qColaboradorVALORREPASSEKM: TFloatField;
    qColaboradorIDCRMFUNCAO: TIntegerField;
    qColaboradorUSUARIOCRIACAO: TStringField;
    qColaboradorDATACRIACAO: TDateTimeField;
    qColaboradorUSUARIOALTERACAO: TStringField;
    qColaboradorDATAALTERACAO: TDateTimeField;
    qProjetoFINALIZADO: TStringField;
    qVisaoProjetoFINALIZADO: TStringField;
    qProjetoIDCRMPRODUTO: TIntegerField;
    qProduto: TQuery;
    dsProduto: TDataSource;
    qProdutoCODCOLIGADA: TIntegerField;
    qProdutoIDCRMPRODUTO: TIntegerField;
    qProdutoDESCRICAO: TStringField;
    qProdutoATIVO: TStringField;
    qProdutoUSUARIOCRIACAO: TStringField;
    qProdutoDATACRIACAO: TDateTimeField;
    qProdutoUSUARIOALTERACAO: TStringField;
    qProdutoDATAALTERACAO: TDateTimeField;
    qProjetoFLAGNF: TStringField;
    qProjetoIDCRMCOLABORADORREPASSE: TIntegerField;
    qProjetoVALORHORAREPASSE: TFloatField;
    qClienteREPASSAIMPOSTO: TStringField;
    qClienteTIPO: TStringField;
    qClienteMODALIDADE: TStringField;
    qClienteESTADO: TStringField;
    qClienteCIDADE: TStringField;
    qClienteISENTOFATURAMENTO: TStringField;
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
    qProjetoIDCRMFILIALCOBRANCA: TIntegerField;
    qProjetoFLAGNAOREPASSADESPESA: TStringField;
    qProjetoFLAGDESCONSIDERACARTEIRA: TStringField;
    qClienteCONTATO: TStringField;
    qProjetoQTDHORASTRANSLADO: TFloatField;
    qProjetoHORARIOTRANSLADO: TDateTimeField;
    qProjetoFLAGENVIARATEMAIL: TStringField;
    qProjetoEMAILRESPONSAVEL: TStringField;
    qContato: TQuery;
    dsContato: TDataSource;
    qContatoCODCOLIGADA: TIntegerField;
    qContatoIDCRMCLIENTECONTATO: TIntegerField;
    qContatoIDCRMCLIENTE: TIntegerField;
    qContatoNOME: TStringField;
    qContatoTELEFONE: TStringField;
    qContatoEMAIL: TStringField;
    qContatoFUNCAO: TStringField;
    qContatoFLAGASSINATURA: TStringField;
    qContatoDATACRIACAO: TDateTimeField;
    qContatoUSUARIOCRIACAO: TStringField;
    qContatoDATAALTERACAO: TDateTimeField;
    qContatoUSUARIOALTERACAO: TStringField;
    qClienteNOMEAGENDA: TStringField;
    qClientePERMITEDESPESASMULTIPLAS: TStringField;
    qProjetoFLAGPROJETODIARIO: TStringField;
    qProjetoVALORDIARIO: TFloatField;
    qProjetoFLAGVALORDIARIORATEADO: TStringField;
    qProjetoISENTOFATURAMENTO: TStringField;
    qProjetoCOMPLEMENTO: TFloatField;
    qProjetoPORCENTAGEMGERENCIAL: TFloatField;
    qVisaoProjetoIDCRMPRODUTO: TIntegerField;
    qVisaoProjetoFLAGNF: TStringField;
    qVisaoProjetoIDCRMCOLABORADORREPASSE: TIntegerField;
    qVisaoProjetoVALORHORAREPASSE: TFloatField;
    qVisaoProjetoIDCRMFILIALCOBRANCA: TIntegerField;
    qVisaoProjetoFLAGNAOREPASSADESPESA: TStringField;
    qVisaoProjetoFLAGDESCONSIDERACARTEIRA: TStringField;
    qVisaoProjetoQTDHORASTRANSLADO: TFloatField;
    qVisaoProjetoHORARIOTRANSLADO: TDateTimeField;
    qVisaoProjetoFLAGENVIARATEMAIL: TStringField;
    qVisaoProjetoEMAILRESPONSAVEL: TStringField;
    qVisaoProjetoFLAGPROJETODIARIO: TStringField;
    qVisaoProjetoVALORDIARIO: TFloatField;
    qVisaoProjetoFLAGVALORDIARIORATEADO: TStringField;
    qVisaoProjetoISENTOFATURAMENTO: TStringField;
    qVisaoProjetoCOMPLEMENTO: TFloatField;
    qVisaoProjetoPORCENTAGEMGERENCIAL: TFloatField;
    qProjetoIDCRMCOLABORADORGERENCIA: TIntegerField;
    qProjetoVALORHORAGERENCIA: TFloatField;
    qProjetoFLAGRATINTERNO: TStringField;
    qClienteFLAGATIVO: TStringField;
    qClienteFORMAPAGAMENTO: TStringField;
    qClienteIDCRMCONTACAIXA: TIntegerField;
    qContaCaixa: TQuery;
    qContaCaixaCODCOLIGADA: TIntegerField;
    qContaCaixaIDCRMCONTACAIXA: TIntegerField;
    qContaCaixaDESCRICAO: TStringField;
    qContaCaixaBANCO: TStringField;
    qContaCaixaAGENCIA: TStringField;
    qContaCaixaCONTA: TStringField;
    qContaCaixaCNPJ: TStringField;
    qContaCaixaUSUARIOCRIACAO: TStringField;
    qContaCaixaDATACRIACAO: TDateTimeField;
    qContaCaixaUSUARIOALTERACAO: TStringField;
    qContaCaixaDATAALTERACAO: TDateTimeField;
    qContaCaixaDATABASECC: TDateTimeField;
    qContaCaixaSALDOINICIAL: TFloatField;
    qContaCaixaSALDONAOCOMPENSADO: TFloatField;
    qContaCaixaSALDOINSTANTANEO: TFloatField;
    qContaCaixaFLAGATIVO: TStringField;
    dsContaCaixa: TDataSource;
    qProjetoOBSERVACAO: TStringField;
    qProjetoOUTROS: TFloatField;
    qMalaDireta: TQuery;
    dsMalaDireta: TDataSource;
    qMalaDiretaCODCOLIGADA: TIntegerField;
    qMalaDiretaIDCRMMALADIRETA: TIntegerField;
    qMalaDiretaIDCRMCLIENTE: TIntegerField;
    qMalaDiretaNOME: TStringField;
    qMalaDiretaEMAIL: TStringField;
    qMalaDiretaATIVO: TStringField;
    qMalaDiretaDATACRIACAO: TDateTimeField;
    qMalaDiretaUSUARIOCRIACAO: TStringField;
    qMalaDiretaDATAALTERACAO: TDateTimeField;
    qMalaDiretaUSUARIOALTERACAO: TStringField;
    qVisaoProjetoIDCRMCOLABORADORGERENCIA: TIntegerField;
    qVisaoProjetoVALORHORAGERENCIA: TFloatField;
    qVisaoProjetoFLAGRATINTERNO: TStringField;
    qVisaoProjetoOBSERVACAO: TStringField;
    qVisaoProjetoOUTROS: TFloatField;
    qProjetoVALORHORACOMISSAO: TBCDField;
    qVisaoProjetoVALORHORACOMISSAO: TBCDField;
    qProjetoPERMITEDESPESAS: TStringField;
    qClienteEMAIL: TStringField;
    qProjetoDESCONTOHORACOMISSAO2: TBCDField;
    qProjetoFLAGHORAMENSAL: TStringField;
    qClientePERCENTUALREPASSE: TBCDField;
    qProjetoDIASVENCIMENTO: TIntegerField;
    qProjetoIDCRMFILIAL: TIntegerField;
    qFilial2: TQuery;
    dsFilial2: TDataSource;
    qFilial2IDCRMFILIAL: TIntegerField;
    qFilial2CODCOLIGADA: TIntegerField;
    qFilial2NOME: TStringField;
    qFilial2REPASSEIMPOSTO: TFloatField;
    qFilial2USUARIOCRIACAO: TStringField;
    qFilial2DATACRIACAO: TDateTimeField;
    qFilial2USUARIOALTERACAO: TStringField;
    qFilial2DATAALTERACAO: TDateTimeField;
    qFilial2FLAGAGENDA: TStringField;
    qFilial2FLAGGRAFICOHORAS: TStringField;
    qProjetoVALORESTACIONAMENTO: TFloatField;
    qProjetoVALORALIMENTACAO: TFloatField;
    qProjetoFLAGGLOBAL: TIntegerField;
    qProjetoMODELOFATURAMENTO: TStringField;
    procedure qClienteAfterInsert(DataSet: TDataSet);
    procedure qClienteBeforePost(DataSet: TDataSet);
    procedure qClienteAfterScroll(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qClienteTIPOPESSOAChange(Sender: TField);
    procedure qProjetoAfterInsert(DataSet: TDataSet);
    procedure qProjetoBeforePost(DataSet: TDataSet);
    procedure qVisaoProjetoAfterScroll(DataSet: TDataSet);
    procedure qProjetoAfterScroll(DataSet: TDataSet);
    procedure qClienteAfterOpen(DataSet: TDataSet);
    procedure qContatoAfterInsert(DataSet: TDataSet);
    procedure qContatoBeforePost(DataSet: TDataSet);
    procedure qProjetoFLAGPROJETODIARIOChange(Sender: TField);
    procedure qProjetoFLAGVALORDIARIORATEADOChange(Sender: TField);
    procedure qClienteFORMAPAGAMENTOChange(Sender: TField);
    procedure qMalaDiretaAfterInsert(DataSet: TDataSet);
    procedure qMalaDiretaBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    SQLPadrao, sqlProjeto : String;
  end;

var
  dmCliente: TdmCliente;

implementation

uses uFuncCustom, uMain, uCadastroCliente, uCadastroProjeto, uVisaoCliente;

{$R *.dfm}

procedure TdmCliente.qClienteAfterInsert(DataSet: TDataSet);
begin
  qClienteIDCRMCLIENTE.Value := PegaProximoID('CRMCLIENTE', 'IDCRMCLIENTE');
  qClienteTIPOPESSOA.Value := 'J';
  qClienteREPASSAIMPOSTO.Value := 'N';
  qClienteTIPO.Value := 'C';
  qClienteISENTOFATURAMENTO.Value := 'N';
  qClientePERMITEDESPESASMULTIPLAS.Value := 'N';
  qClienteUSUARIOCRIACAO.Value := fMain.Usuario;
  qClienteDATACRIACAO.Value := Now();

  if fVisaoCliente <> Nil then
    with fVisaoCliente do
    begin
      if rbProspeccao.Checked then
        qClienteMODALIDADE.Value := 'P'
      else
        qClienteMODALIDADE.Value := 'N';
    end;

  if fCadastroCliente <> Nil then
    fCadastroCliente.rbReceber.Checked := True;
end;

procedure TdmCliente.qClienteBeforePost(DataSet: TDataSet);
begin
  if fCadastroCliente <> Nil then
    with fCadastroCliente do
    begin
      if cbEstado.ItemIndex <> 0 then
        qClienteESTADO.Value := Trim(cbEstado.Text)
      else
        qClienteESTADO.Value := '';

      if rbPagar.Checked then
        qClienteTIPO.Value := 'F'
      else if rbAmbos.Checked then
        qClienteTIPO.Value := 'A'
      else
        qClienteTIPO.Value := 'C';

      if rbNormal.Checked then
        qClienteMODALIDADE.Value := 'N'
      else if rbProspeccao.Checked then
        qClienteMODALIDADE.Value := 'P';
    end;

  if qCliente.state = dsInsert then
    qClienteIDCRMCLIENTE.Value := PegaProximoID('CRMCLIENTE', 'IDCRMCLIENTE');

  qClienteUSUARIOALTERACAO.Value := fMain.Usuario;
  qClienteDATAALTERACAO.Value := Date();
end;

procedure TdmCliente.qClienteAfterScroll(DataSet: TDataSet);
var FiltroProjeto : String;
begin
  FiltroProjeto := '';

  if fCadastroCliente <> Nil then
  begin
    qClienteFORMAPAGAMENTOChange(Nil);
    
    if fCadastroCliente.rbFinalizados.Checked then
      FiltroProjeto := ' AND A.FINALIZADO = ''S'' '
    else if fCadastroCliente.rbNaoFinalizados.Checked then
      FiltroProjeto := ' AND A.FINALIZADO = ''N'' ';

    if qClienteTIPOPESSOA.Value = 'F' then
    begin
      fCadastroCliente.cbTipoPessoa.ItemIndex := 0;
      qClienteCNPJCPF.EditMask := '999\.999\.999\-99;1;_';
    end
    else
    begin
      fCadastroCliente.cbTipoPessoa.ItemIndex := 1;
      qClienteCNPJCPF.EditMask := '99\.999\.999\/9999\-99;1;_';
    end;

    if qClienteTIPO.Value = 'F' then
      fCadastroCliente.rbPagar.Checked := True
    else if qClienteTIPO.Value = 'A' then
      fCadastroCliente.rbAmbos.Checked := True
    else
      fCadastroCliente.rbReceber.Checked := True;

    if qClienteMODALIDADE.Value = 'P' then
      fCadastroCliente.rbProspeccao.Checked := True
    else
      fCadastroCliente.rbNormal.Checked := True;

    fCadastroCliente.ChecaEstado;
  end;

  qVisaoProjeto.Close;
  qVisaoProjeto.SQL.Clear;
  qVisaoProjeto.SQL.Add(dmCliente.sqlProjeto);
  qVisaoProjeto.SQL.Add(FiltroProjeto);
  qVisaoProjeto.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qVisaoProjeto.ParamByName('IDCRMCLIENTE').Value := qClienteIDCRMCLIENTE.Value;
  qVisaoProjeto.Open;

  qContaCaixa.Close;
  qContaCaixa.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qContaCaixa.ParamByName('IDCRMCONTACAIXA').Value := qClienteIDCRMCONTACAIXA.AsInteger;
  qContaCaixa.Open;

  qContato.Close;
  qContato.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qContato.ParamByName('IDCRMCLIENTE').Value := qClienteIDCRMCLIENTE.Value;
  qContato.Open;

  qMalaDireta.Close;
  qMalaDireta.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qMalaDireta.ParamByName('IDCRMCLIENTE').Value := qClienteIDCRMCLIENTE.Value;
  qMalaDireta.Open;

  qVisaoProjetoAfterScroll(Nil);
end;

procedure TdmCliente.DataModuleCreate(Sender: TObject);
begin
  qFilial.Close;
  qFilial.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial.Open;

  qFilial2.Close;
  qFilial2.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qFilial2.Open;

  qColaborador.Close;
  qColaborador.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qColaborador.Open;

  qContaCaixa.Close;
  qContaCaixa.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qContaCaixa.ParamByName('IDCRMCONTACAIXA').Value := -1;
  qContaCaixa.Open;

  qProduto.Close;
  qProduto.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qProduto.Open;

  SQLPadrao := ' SELECT * FROM CRMCLIENTE ' +
               ' WHERE CODCOLIGADA = :CODCOLIGADA ';

  sqlProjeto := ' SELECT A.*, ' +
                '        B.NOME RESPONSAVEL ' +
                '   FROM CRMPROJETO A LEFT OUTER JOIN CRMCOLABORADOR B ON A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR ' +
                '  WHERE A.CODCOLIGADA = :CODCOLIGADA ' +
                '    AND A.IDCRMCLIENTE = :IDCRMCLIENTE ';
end;

procedure TdmCliente.qClienteTIPOPESSOAChange(Sender: TField);
begin
  if qClienteTIPOPESSOA.Value = 'F' then
    qClienteCNPJCPF.EditMask := '999\.999\.999\-99;1;_'
  else if qClienteTIPOPESSOA.Value = 'J' then
    qClienteCNPJCPF.EditMask := '99\.999\.999\/9999\-99;1;_';
end;

procedure TdmCliente.qProjetoAfterInsert(DataSet: TDataSet);
begin
  qProjetoIDCRMPROJETO.Value := PegaProximoID('CRMPROJETO', 'IDCRMPROJETO');
  qProjetoIDCRMCLIENTE.Value := qClienteIDCRMCLIENTE.Value;
  qProjetoCODCOLIGADA.Value := fMain.Empresa;
  qProjetoVALORDIARIO.Value := 0;
  qProjetoVALORHORA.Value := 0;
  qProjetoVALORKM.Value := 0;
  qProjetoQTDHORASPROJETO.Value := 0;
  qProjetoCOMPLEMENTO.Value := 0;
  qProjetoKMDESLOCAMENTO.Value := 0;
  qProjetoPEDAGIODESLOCAMENTO.Value := 0;
  qProjetoPORCENTAGEMGERENCIAL.Value := 0;
  qProjetoVALORHORACOMISSAO.Value := 0;
  qProjetoOUTROS.Value := 0;
  qProjetoFINALIZADO.Value := 'N';
  qProjetoFLAGNF.Value := 'N';
  qProjetoFLAGPROJETODIARIO.Value := 'N';
  qProjetoFLAGHORAMENSAL.Value := 'N';
  qProjetoUSUARIOCRIACAO.Value := fMain.Usuario;
  qProjetoDATACRIACAO.Value := Now();
  qProjetoVALORHORAREPASSE.Value := 0;
  qProjetoFLAGNAOREPASSADESPESA.Value := 'N';
  qProjetoFLAGDESCONSIDERACARTEIRA.Value := 'N';
  qProjetoISENTOFATURAMENTO.Value := 'N';
  qProjetoPERMITEDESPESAS.Value := 'S';
end;

procedure TdmCliente.qProjetoBeforePost(DataSet: TDataSet);
begin
  if qProjeto.state = dsInsert then
    qProjetoIDCRMPROJETO.Value := PegaProximoID('CRMPROJETO', 'IDCRMPROJETO');

  qProjetoUSUARIOALTERACAO.Value := fMain.Usuario;
  qProjetoDATAALTERACAO.Value := Date();
end;

procedure TdmCliente.qVisaoProjetoAfterScroll(DataSet: TDataSet);
begin
  qProjeto.Close;
  qProjeto.ParamByName('CODCOLIGADA').Value := fMain.Empresa;
  qProjeto.ParamByName('IDCRMCLIENTE').Value := qClienteIDCRMCLIENTE.Value;
  qProjeto.Open;

  if not qVisaoProjeto.IsEmpty then
    qProjeto.Locate('IDCRMPROJETO;IDCRMCLIENTE;CODCOLIGADA', VarArrayOf([qVisaoProjetoIDCRMPROJETO.Value, qVisaoProjetoIDCRMCLIENTE.Value, qVisaoProjetoCODCOLIGADA.Value]), []);

  if fCadastroCliente <> Nil then
    fCadastroCliente.lbValorProjeto.Caption := 'Valor Projeto - ' + FormatFloat('R$ ###,###,##0.00', qVisaoProjetoVALORHORA.Value * qVisaoProjetoQTDHORASPROJETO.Value);
end;

procedure TdmCliente.qProjetoAfterScroll(DataSet: TDataSet);
begin
  if fCadastroProjeto <> Nil then
  begin
    with fCadastroProjeto do
    begin
      edValorProjeto.Text := FormatFloat('###,###,##0.00', qProjetoVALORHORA.Value * qProjetoQTDHORASPROJETO.Value);

      try
        TotalHorasTranslado := qProjetoQTDHORASTRANSLADO.Value;
        HoraTranslado := 0;
        MinutoTranslado := 0;

        edtHoraTranslado.Text := FormatFloat('00', Int(TotalHorasTranslado));
        HoraTranslado := Round(Int(TotalHorasTranslado));

        TotalHorasTranslado := TotalHorasTranslado - Int(TotalHorasTranslado);

        if TotalHorasTranslado = 0.5 then
        begin
          edtMinutoTranslado.Text := '30';
          MinutoTranslado := 30;
        end
        else
          edtMinutoTranslado.Text := '00';

        TotalHorasTranslado := qProjetoQTDHORASTRANSLADO.Value;

        dbcProjetoDiarioClick(Nil);
      except
        TotalHorasTranslado := qProjetoQTDHORASTRANSLADO.Value;
      end;
    end;
  end;
end;

procedure TdmCliente.qClienteAfterOpen(DataSet: TDataSet);
begin
  if qCliente.IsEmpty then
    qClienteAfterScroll(Nil);
end;

procedure TdmCliente.qContatoAfterInsert(DataSet: TDataSet);
begin
  qContatoIDCRMCLIENTECONTATO.Value := PegaProximoID('CRMCLIENTECONTATO', 'IDCRMCLIENTECONTATO');
  qContatoIDCRMCLIENTE.Value := qClienteIDCRMCLIENTE.Value;
  qContatoCODCOLIGADA.Value := fMain.Empresa;
  qContatoFLAGASSINATURA.Value := 'N';
  qContatoUSUARIOCRIACAO.Value := fMain.Usuario;
  qContatoDATACRIACAO.Value := Now();
end;

procedure TdmCliente.qContatoBeforePost(DataSet: TDataSet);
begin
  qContatoUSUARIOALTERACAO.Value := fMain.Usuario;
  qContatoDATAALTERACAO.Value := Now();
end;

procedure TdmCliente.qProjetoFLAGPROJETODIARIOChange(Sender: TField);
begin
  if qProjetoFLAGPROJETODIARIO.AsString = 'N' then
    qProjetoFLAGVALORDIARIORATEADO.AsString := 'N';
end;

procedure TdmCliente.qProjetoFLAGVALORDIARIORATEADOChange(Sender: TField);
begin
  if qProjetoFLAGVALORDIARIORATEADO.AsString = 'S' then
    qProjetoFLAGPROJETODIARIO.AsString := 'S';
end;

procedure TdmCliente.qClienteFORMAPAGAMENTOChange(Sender: TField);
begin
  if fCadastroCliente <> Nil then
  begin
    if fCadastroCliente.cbTipoPagamento.Text = 'Depósito' then
    begin
      fCadastroCliente.dbCodContaCaixa.Enabled := True;
      fCadastroCliente.dbCodContaCaixa.Color := clInfoBk;
      fCadastroCliente.lcbContaCaixa.Enabled := True;
      fCadastroCliente.lcbContaCaixa.Color := clInfoBk;
    end
    else
    begin
      if qCliente.State <> dsBrowse then
        qClienteIDCRMCONTACAIXA.Clear;
        
      fCadastroCliente.dbCodContaCaixa.Enabled := False;
      fCadastroCliente.dbCodContaCaixa.Color := clBtnFace;
      fCadastroCliente.lcbContaCaixa.Enabled := False;
      fCadastroCliente.lcbContaCaixa.Color := clBtnFace;
    end;
  end;
end;

procedure TdmCliente.qMalaDiretaAfterInsert(DataSet: TDataSet);
begin
  qMalaDiretaIDCRMMALADIRETA.Value := PegaProximoID('CRMMALADIRETA', 'IDCRMMALADIRETA');
  qMalaDiretaIDCRMCLIENTE.Value := qClienteIDCRMCLIENTE.Value;
  qMalaDiretaATIVO.Value := 'S';
  qMalaDiretaCODCOLIGADA.Value := fMain.Empresa;
  qMalaDiretaUSUARIOCRIACAO.Value := fMain.Usuario;
  qMalaDiretaDATACRIACAO.Value := Now();
end;

procedure TdmCliente.qMalaDiretaBeforePost(DataSet: TDataSet);
begin
  qMalaDiretaUSUARIOALTERACAO.Value := fMain.Usuario;
  qMalaDiretaDATAALTERACAO.Value := Now();
end;

end.
