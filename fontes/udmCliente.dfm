object dmCliente: TdmCliente
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 552
  Top = 343
  Height = 306
  Width = 747
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 120
    Top = 51
  end
  object qCliente: TQuery
    AfterOpen = qClienteAfterOpen
    AfterInsert = qClienteAfterInsert
    BeforePost = qClienteBeforePost
    AfterScroll = qClienteAfterScroll
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMCLIENTE'
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 36
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qClienteIDCRMCLIENTE: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMCLIENTE.IDCRMCLIENTE'
    end
    object qClienteCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCLIENTE.CODCOLIGADA'
    end
    object qClienteNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMCLIENTE.NOME'
      FixedChar = True
      Size = 100
    end
    object qClienteTIPOPESSOA: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'TIPOPESSOA'
      Origin = 'BD.CRMCLIENTE.TIPOPESSOA'
      OnChange = qClienteTIPOPESSOAChange
      FixedChar = True
      Size = 1
    end
    object qClienteCNPJCPF: TStringField
      Tag = 1
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCLIENTE.CNPJCPF'
      FixedChar = True
    end
    object qClienteIE: TStringField
      Tag = 1
      DisplayLabel = 'IE / RG'
      FieldName = 'IE'
      Origin = 'BD.CRMCLIENTE.IE'
      FixedChar = True
    end
    object qClienteTELEFONE: TStringField
      Tag = 1
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCLIENTE.TELEFONE'
      EditMask = '!\(99\)9999-9999;1;_'
      FixedChar = True
    end
    object qClienteUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCLIENTE.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qClienteDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCLIENTE.DATACRIACAO'
    end
    object qClienteUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCLIENTE.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qClienteDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCLIENTE.DATAALTERACAO'
    end
    object qClienteREPASSAIMPOSTO: TStringField
      FieldName = 'REPASSAIMPOSTO'
      Origin = 'BD.CRMCLIENTE.REPASSAIMPOSTO'
      FixedChar = True
      Size = 1
    end
    object qClienteTIPO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Origin = 'BD.CRMCLIENTE.TIPO'
      FixedChar = True
      Size = 1
    end
    object qClienteMODALIDADE: TStringField
      FieldName = 'MODALIDADE'
      Origin = 'BD.CRMCLIENTE.MODALIDADE'
      FixedChar = True
      Size = 1
    end
    object qClienteESTADO: TStringField
      FieldName = 'ESTADO'
      Origin = 'BD.CRMCLIENTE.ESTADO'
      FixedChar = True
      Size = 2
    end
    object qClienteCIDADE: TStringField
      FieldName = 'CIDADE'
      Origin = 'BD.CRMCLIENTE.CIDADE'
      FixedChar = True
      Size = 50
    end
    object qClienteISENTOFATURAMENTO: TStringField
      FieldName = 'ISENTOFATURAMENTO'
      Origin = 'BD.CRMCLIENTE.ISENTOFATURAMENTO'
      FixedChar = True
      Size = 1
    end
    object qClienteCONTATO: TStringField
      FieldName = 'CONTATO'
      Origin = 'BD.CRMCLIENTE.CONTATO'
      FixedChar = True
      Size = 100
    end
    object qClienteNOMEAGENDA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Agenda'
      FieldName = 'NOMEAGENDA'
      Origin = 'BD.CRMCLIENTE.NOMEAGENDA'
      FixedChar = True
      Size = 50
    end
    object qClientePERMITEDESPESASMULTIPLAS: TStringField
      FieldName = 'PERMITEDESPESASMULTIPLAS'
      Origin = 'BD.CRMCLIENTE.PERMITEDESPESASMULTIPLAS'
      FixedChar = True
      Size = 1
    end
    object qClienteFLAGATIVO: TStringField
      FieldName = 'FLAGATIVO'
      Origin = 'BD.CRMCLIENTE.FLAGATIVO'
      FixedChar = True
      Size = 1
    end
    object qClienteFORMAPAGAMENTO: TStringField
      FieldName = 'FORMAPAGAMENTO'
      Origin = 'BD.CRMCLIENTE.FORMAPAGAMENTO'
      OnChange = qClienteFORMAPAGAMENTOChange
      FixedChar = True
      Size = 1
    end
    object qClienteIDCRMCONTACAIXA: TIntegerField
      FieldName = 'IDCRMCONTACAIXA'
      Origin = 'BD.CRMCLIENTE.IDCRMCONTACAIXA'
    end
    object qClienteEMAIL: TStringField
      FieldName = 'EMAIL'
      ProviderFlags = [pfInUpdate]
      Size = 100
    end
    object qClientePERCENTUALREPASSE: TBCDField
      FieldName = 'PERCENTUALREPASSE'
      Origin = 'BD.CRMCLIENTE.PERCENTUALREPASSE'
      DisplayFormat = '##0.00'
      Precision = 15
    end
  end
  object dsCliente: TDataSource
    DataSet = qCliente
    Left = 36
    Top = 19
  end
  object qVisaoProjeto: TQuery
    AfterScroll = qVisaoProjetoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.*,'
      '       B.NOME RESPONSAVEL '
      
        '  FROM CRMPROJETO A LEFT OUTER JOIN CRMCOLABORADOR B ON A.IDCRMC' +
        'OLABORADOR = B.IDCRMCOLABORADOR'
      ' WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '   AND A.IDCRMCLIENTE = :IDCRMCLIENTE')
    Left = 228
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCLIENTE'
        ParamType = ptInput
      end>
    object qVisaoProjetoIDCRMPROJETO: TIntegerField
      FieldName = 'IDCRMPROJETO'
      Origin = 'BD.CRMPROJETO.IDCRMPROJETO'
    end
    object qVisaoProjetoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMPROJETO.CODCOLIGADA'
    end
    object qVisaoProjetoIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMPROJETO.IDCRMCLIENTE'
    end
    object qVisaoProjetoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMPROJETO.NOME'
      FixedChar = True
      Size = 100
    end
    object qVisaoProjetoVALORHORA: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Hora'
      FieldName = 'VALORHORA'
      Origin = 'BD.CRMPROJETO.VALORHORA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoProjetoVALORKM: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Km'
      FieldName = 'VALORKM'
      Origin = 'BD.CRMPROJETO.VALORKM'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoProjetoQTDHORASPROJETO: TFloatField
      Tag = 1
      DisplayLabel = 'N'#186' Horas'
      FieldName = 'QTDHORASPROJETO'
      Origin = 'BD.CRMPROJETO.QTDHORASPROJETO'
    end
    object qVisaoProjetoKMDESLOCAMENTO: TFloatField
      Tag = 1
      DisplayLabel = 'Km Deslocamento'
      FieldName = 'KMDESLOCAMENTO'
      Origin = 'BD.CRMPROJETO.KMDESLOCAMENTO'
    end
    object qVisaoProjetoPEDAGIODESLOCAMENTO: TFloatField
      Tag = 1
      DisplayLabel = 'Ped'#225'gio Deslocamento'
      FieldName = 'PEDAGIODESLOCAMENTO'
      Origin = 'BD.CRMPROJETO.PEDAGIODESLOCAMENTO'
    end
    object qVisaoProjetoIDCRMCOLABORADOR: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMPROJETO.IDCRMCOLABORADOR'
    end
    object qVisaoProjetoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMPROJETO.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoProjetoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMPROJETO.DATACRIACAO'
    end
    object qVisaoProjetoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMPROJETO.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoProjetoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMPROJETO.DATAALTERACAO'
    end
    object qVisaoProjetoRESPONSAVEL: TStringField
      Tag = 1
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'RESPONSAVEL'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
    object qVisaoProjetoFINALIZADO: TStringField
      DisplayLabel = 'Finalizado'
      FieldName = 'FINALIZADO'
      Origin = 'BD.CRMPROJETO.FINALIZADO'
      FixedChar = True
      Size = 1
    end
    object qVisaoProjetoIDCRMPRODUTO: TIntegerField
      FieldName = 'IDCRMPRODUTO'
      Origin = 'BD.CRMPROJETO.IDCRMPRODUTO'
    end
    object qVisaoProjetoFLAGNF: TStringField
      FieldName = 'FLAGNF'
      Origin = 'BD.CRMPROJETO.FLAGNF'
      FixedChar = True
      Size = 1
    end
    object qVisaoProjetoIDCRMCOLABORADORREPASSE: TIntegerField
      FieldName = 'IDCRMCOLABORADORREPASSE'
      Origin = 'BD.CRMPROJETO.IDCRMCOLABORADORREPASSE'
    end
    object qVisaoProjetoVALORHORAREPASSE: TFloatField
      FieldName = 'VALORHORAREPASSE'
      Origin = 'BD.CRMPROJETO.VALORHORAREPASSE'
    end
    object qVisaoProjetoIDCRMFILIALCOBRANCA: TIntegerField
      FieldName = 'IDCRMFILIALCOBRANCA'
      Origin = 'BD.CRMPROJETO.IDCRMFILIALCOBRANCA'
    end
    object qVisaoProjetoFLAGNAOREPASSADESPESA: TStringField
      FieldName = 'FLAGNAOREPASSADESPESA'
      Origin = 'BD.CRMPROJETO.FLAGNAOREPASSADESPESA'
      FixedChar = True
      Size = 1
    end
    object qVisaoProjetoFLAGDESCONSIDERACARTEIRA: TStringField
      FieldName = 'FLAGDESCONSIDERACARTEIRA'
      Origin = 'BD.CRMPROJETO.FLAGDESCONSIDERACARTEIRA'
      FixedChar = True
      Size = 1
    end
    object qVisaoProjetoQTDHORASTRANSLADO: TFloatField
      FieldName = 'QTDHORASTRANSLADO'
      Origin = 'BD.CRMPROJETO.QTDHORASTRANSLADO'
    end
    object qVisaoProjetoHORARIOTRANSLADO: TDateTimeField
      FieldName = 'HORARIOTRANSLADO'
      Origin = 'BD.CRMPROJETO.HORARIOTRANSLADO'
    end
    object qVisaoProjetoFLAGENVIARATEMAIL: TStringField
      FieldName = 'FLAGENVIARATEMAIL'
      Origin = 'BD.CRMPROJETO.FLAGENVIARATEMAIL'
      FixedChar = True
      Size = 1
    end
    object qVisaoProjetoEMAILRESPONSAVEL: TStringField
      FieldName = 'EMAILRESPONSAVEL'
      Origin = 'BD.CRMPROJETO.EMAILRESPONSAVEL'
      FixedChar = True
      Size = 250
    end
    object qVisaoProjetoFLAGPROJETODIARIO: TStringField
      FieldName = 'FLAGPROJETODIARIO'
      Origin = 'BD.CRMPROJETO.FLAGPROJETODIARIO'
      FixedChar = True
      Size = 1
    end
    object qVisaoProjetoVALORDIARIO: TFloatField
      FieldName = 'VALORDIARIO'
      Origin = 'BD.CRMPROJETO.VALORDIARIO'
    end
    object qVisaoProjetoFLAGVALORDIARIORATEADO: TStringField
      FieldName = 'FLAGVALORDIARIORATEADO'
      Origin = 'BD.CRMPROJETO.FLAGVALORDIARIORATEADO'
      FixedChar = True
      Size = 1
    end
    object qVisaoProjetoISENTOFATURAMENTO: TStringField
      FieldName = 'ISENTOFATURAMENTO'
      Origin = 'BD.CRMPROJETO.ISENTOFATURAMENTO'
      FixedChar = True
      Size = 1
    end
    object qVisaoProjetoCOMPLEMENTO: TFloatField
      FieldName = 'COMPLEMENTO'
      Origin = 'BD.CRMPROJETO.COMPLEMENTO'
    end
    object qVisaoProjetoPORCENTAGEMGERENCIAL: TFloatField
      FieldName = 'PORCENTAGEMGERENCIAL'
      Origin = 'BD.CRMPROJETO.PORCENTAGEMGERENCIAL'
    end
    object qVisaoProjetoIDCRMCOLABORADORGERENCIA: TIntegerField
      FieldName = 'IDCRMCOLABORADORGERENCIA'
      Origin = 'BD.CRMPROJETO.IDCRMCOLABORADORGERENCIA'
    end
    object qVisaoProjetoVALORHORAGERENCIA: TFloatField
      FieldName = 'VALORHORAGERENCIA'
      Origin = 'BD.CRMPROJETO.VALORHORAGERENCIA'
    end
    object qVisaoProjetoFLAGRATINTERNO: TStringField
      FieldName = 'FLAGRATINTERNO'
      Origin = 'BD.CRMPROJETO.FLAGRATINTERNO'
      FixedChar = True
      Size = 1
    end
    object qVisaoProjetoOBSERVACAO: TStringField
      FieldName = 'OBSERVACAO'
      Origin = 'BD.CRMPROJETO.OBSERVACAO'
      FixedChar = True
      Size = 250
    end
    object qVisaoProjetoOUTROS: TFloatField
      FieldName = 'OUTROS'
      Origin = 'BD.CRMPROJETO.OUTROS'
    end
    object qVisaoProjetoVALORHORACOMISSAO: TBCDField
      DisplayLabel = 'Valor Hora Comiss'#227'o'
      FieldName = 'VALORHORACOMISSAO'
      Origin = 'BD.CRMPROJETO.VALORHORACOMISSAO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 2
    end
  end
  object dsVisaoProjeto: TDataSource
    DataSet = qVisaoProjeto
    Left = 228
    Top = 19
  end
  object qProjeto: TQuery
    AfterInsert = qProjetoAfterInsert
    BeforePost = qProjetoBeforePost
    AfterScroll = qProjetoAfterScroll
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMPROJETO'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '      AND IDCRMCLIENTE = :IDCRMCLIENTE'
      ' ')
    Left = 324
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCLIENTE'
        ParamType = ptInput
      end>
    object qProjetoIDCRMPROJETO: TIntegerField
      FieldName = 'IDCRMPROJETO'
      Origin = 'BD.CRMPROJETO.IDCRMPROJETO'
    end
    object qProjetoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMPROJETO.CODCOLIGADA'
    end
    object qProjetoIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMPROJETO.IDCRMCLIENTE'
    end
    object qProjetoNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMPROJETO.NOME'
      FixedChar = True
      Size = 100
    end
    object qProjetoVALORHORA: TFloatField
      FieldName = 'VALORHORA'
      Origin = 'BD.CRMPROJETO.VALORHORA'
      DisplayFormat = '###,###,##0.00'
    end
    object qProjetoVALORKM: TFloatField
      FieldName = 'VALORKM'
      Origin = 'BD.CRMPROJETO.VALORKM'
      DisplayFormat = '###,###,##0.00'
    end
    object qProjetoQTDHORASPROJETO: TFloatField
      FieldName = 'QTDHORASPROJETO'
      Origin = 'BD.CRMPROJETO.QTDHORASPROJETO'
      DisplayFormat = '###,##0.00'
    end
    object qProjetoKMDESLOCAMENTO: TFloatField
      FieldName = 'KMDESLOCAMENTO'
      Origin = 'BD.CRMPROJETO.KMDESLOCAMENTO'
    end
    object qProjetoPEDAGIODESLOCAMENTO: TFloatField
      FieldName = 'PEDAGIODESLOCAMENTO'
      Origin = 'BD.CRMPROJETO.PEDAGIODESLOCAMENTO'
      DisplayFormat = '###,###,##0.00'
    end
    object qProjetoIDCRMCOLABORADOR: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMPROJETO.IDCRMCOLABORADOR'
    end
    object qProjetoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMPROJETO.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qProjetoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMPROJETO.DATACRIACAO'
    end
    object qProjetoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMPROJETO.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qProjetoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMPROJETO.DATAALTERACAO'
    end
    object qProjetoFINALIZADO: TStringField
      FieldName = 'FINALIZADO'
      Origin = 'BD.CRMPROJETO.FINALIZADO'
      FixedChar = True
      Size = 1
    end
    object qProjetoIDCRMPRODUTO: TIntegerField
      FieldName = 'IDCRMPRODUTO'
      Origin = 'BD.CRMPROJETO.IDCRMPRODUTO'
    end
    object qProjetoFLAGNF: TStringField
      FieldName = 'FLAGNF'
      Origin = 'BD.CRMPROJETO.FLAGNF'
      FixedChar = True
      Size = 1
    end
    object qProjetoIDCRMCOLABORADORREPASSE: TIntegerField
      FieldName = 'IDCRMCOLABORADORREPASSE'
      Origin = 'BD.CRMPROJETO.IDCRMCOLABORADORREPASSE'
    end
    object qProjetoVALORHORAREPASSE: TFloatField
      FieldName = 'VALORHORAREPASSE'
      Origin = 'BD.CRMPROJETO.VALORHORAREPASSE'
      DisplayFormat = '###,###,##0.00'
    end
    object qProjetoIDCRMFILIALCOBRANCA: TIntegerField
      FieldName = 'IDCRMFILIALCOBRANCA'
      Origin = 'BD.CRMPROJETO.IDCRMFILIALCOBRANCA'
    end
    object qProjetoFLAGNAOREPASSADESPESA: TStringField
      FieldName = 'FLAGNAOREPASSADESPESA'
      Origin = 'BD.CRMPROJETO.FLAGNAOREPASSADESPESA'
      FixedChar = True
      Size = 1
    end
    object qProjetoFLAGDESCONSIDERACARTEIRA: TStringField
      FieldName = 'FLAGDESCONSIDERACARTEIRA'
      Origin = 'BD.CRMPROJETO.FLAGDESCONSIDERACARTEIRA'
      FixedChar = True
      Size = 1
    end
    object qProjetoQTDHORASTRANSLADO: TFloatField
      FieldName = 'QTDHORASTRANSLADO'
      Origin = 'BD.CRMPROJETO.QTDHORASTRANSLADO'
    end
    object qProjetoHORARIOTRANSLADO: TDateTimeField
      FieldName = 'HORARIOTRANSLADO'
      Origin = 'BD.CRMPROJETO.HORARIOTRANSLADO'
    end
    object qProjetoFLAGENVIARATEMAIL: TStringField
      FieldName = 'FLAGENVIARATEMAIL'
      Origin = 'BD.CRMPROJETO.FLAGENVIARATEMAIL'
      FixedChar = True
      Size = 1
    end
    object qProjetoEMAILRESPONSAVEL: TStringField
      FieldName = 'EMAILRESPONSAVEL'
      Origin = 'BD.CRMPROJETO.EMAILRESPONSAVEL'
      FixedChar = True
      Size = 250
    end
    object qProjetoFLAGPROJETODIARIO: TStringField
      FieldName = 'FLAGPROJETODIARIO'
      Origin = 'BD.CRMPROJETO.FLAGPROJETODIARIO'
      OnChange = qProjetoFLAGPROJETODIARIOChange
      FixedChar = True
      Size = 1
    end
    object qProjetoVALORDIARIO: TFloatField
      FieldName = 'VALORDIARIO'
      Origin = 'BD.CRMPROJETO.VALORDIARIO'
      DisplayFormat = '###,###,##0.00'
    end
    object qProjetoFLAGVALORDIARIORATEADO: TStringField
      FieldName = 'FLAGVALORDIARIORATEADO'
      Origin = 'BD.CRMPROJETO.FLAGVALORDIARIORATEADO'
      OnChange = qProjetoFLAGVALORDIARIORATEADOChange
      FixedChar = True
      Size = 1
    end
    object qProjetoISENTOFATURAMENTO: TStringField
      FieldName = 'ISENTOFATURAMENTO'
      Origin = 'BD.CRMPROJETO.ISENTOFATURAMENTO'
      FixedChar = True
      Size = 1
    end
    object qProjetoCOMPLEMENTO: TFloatField
      FieldName = 'COMPLEMENTO'
      Origin = 'BD.CRMPROJETO.COMPLEMENTO'
      DisplayFormat = '###,###,##0.00'
    end
    object qProjetoPORCENTAGEMGERENCIAL: TFloatField
      FieldName = 'PORCENTAGEMGERENCIAL'
      Origin = 'BD.CRMPROJETO.PORCENTAGEMGERENCIAL'
      DisplayFormat = '###,###,##0.00'
    end
    object qProjetoIDCRMCOLABORADORGERENCIA: TIntegerField
      FieldName = 'IDCRMCOLABORADORGERENCIA'
      Origin = 'BD.CRMPROJETO.IDCRMCOLABORADORGERENCIA'
    end
    object qProjetoVALORHORAGERENCIA: TFloatField
      FieldName = 'VALORHORAGERENCIA'
      Origin = 'BD.CRMPROJETO.VALORHORAGERENCIA'
      DisplayFormat = '###,###,##0.00'
    end
    object qProjetoFLAGRATINTERNO: TStringField
      FieldName = 'FLAGRATINTERNO'
      Origin = 'BD.CRMPROJETO.FLAGRATINTERNO'
      FixedChar = True
      Size = 1
    end
    object qProjetoOBSERVACAO: TStringField
      FieldName = 'OBSERVACAO'
      Origin = 'BD.CRMPROJETO.OBSERVACAO'
      FixedChar = True
      Size = 250
    end
    object qProjetoOUTROS: TFloatField
      FieldName = 'OUTROS'
      Origin = 'BD.CRMPROJETO.OUTROS'
      DisplayFormat = '###,###,##0.00'
    end
    object qProjetoVALORHORACOMISSAO: TBCDField
      DisplayLabel = 'Valor Hora Comiss'#227'o'
      FieldName = 'VALORHORACOMISSAO'
      Origin = 'BD.CRMPROJETO.VALORHORACOMISSAO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 2
    end
    object qProjetoPERMITEDESPESAS: TStringField
      FieldName = 'PERMITEDESPESAS'
      Origin = 'BD.CRMPROJETO.PERMITEDESPESAS'
      FixedChar = True
      Size = 1
    end
    object qProjetoDESCONTOHORACOMISSAO2: TBCDField
      FieldName = 'DESCONTOHORACOMISSAO'
      Origin = 'BD.CRMPROJETO.DESCONTOHORACOMISSAO'
      Precision = 15
      Size = 2
    end
    object qProjetoFLAGHORAMENSAL: TStringField
      FieldName = 'FLAGHORAMENSAL'
      Origin = 'BD.CRMPROJETO.FLAGHORAMENSAL'
      FixedChar = True
      Size = 1
    end
    object qProjetoDIASVENCIMENTO: TIntegerField
      FieldName = 'DIASVENCIMENTO'
      Origin = 'BD.CRMPROJETO.DIASVENCIMENTO'
      ProviderFlags = [pfInUpdate]
    end
    object qProjetoIDCRMFILIAL: TIntegerField
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMPROJETO.IDCRMFILIAL'
    end
    object qProjetoVALORESTACIONAMENTO: TFloatField
      FieldName = 'VALORESTACIONAMENTO'
      Origin = 'BD.CRMPROJETO.VALORESTACIONAMENTO'
      DisplayFormat = '###,###,##0.00'
    end
    object qProjetoVALORALIMENTACAO: TFloatField
      FieldName = 'VALORALIMENTACAO'
      Origin = 'BD.CRMPROJETO.VALORALIMENTACAO'
      DisplayFormat = '###,###,##0.00'
    end
    object qProjetoFLAGGLOBAL: TIntegerField
      FieldName = 'FLAGGLOBAL'
      Origin = 'BD.CRMPROJETO.FLAGGLOBAL'
    end
    object qProjetoMODELOFATURAMENTO: TStringField
      FieldName = 'MODELOFATURAMENTO'
      Size = 1
    end
  end
  object dsProjeto: TDataSource
    DataSet = qProjeto
    Left = 324
    Top = 19
  end
  object qColaborador: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMCOLABORADOR'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '     AND ATIVO = '#39'S'#39
      'ORDER BY NOME')
    Left = 484
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qColaboradorIDCRMCOLABORADOR: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMCOLABORADOR.IDCRMCOLABORADOR'
    end
    object qColaboradorCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCOLABORADOR.CODCOLIGADA'
    end
    object qColaboradorNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
    object qColaboradorTIPOPESSOA: TStringField
      FieldName = 'TIPOPESSOA'
      Origin = 'BD.CRMCOLABORADOR.TIPOPESSOA'
      FixedChar = True
      Size = 1
    end
    object qColaboradorCNPJCPF: TStringField
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCOLABORADOR.CNPJCPF'
      FixedChar = True
    end
    object qColaboradorTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCOLABORADOR.TELEFONE'
      FixedChar = True
    end
    object qColaboradorDATAADMISSAO: TDateTimeField
      FieldName = 'DATAADMISSAO'
      Origin = 'BD.CRMCOLABORADOR.DATAADMISSAO'
    end
    object qColaboradorCOMISSIONADO: TStringField
      FieldName = 'COMISSIONADO'
      Origin = 'BD.CRMCOLABORADOR.COMISSIONADO'
      FixedChar = True
      Size = 1
    end
    object qColaboradorSALARIOFIXO: TFloatField
      FieldName = 'SALARIOFIXO'
      Origin = 'BD.CRMCOLABORADOR.SALARIOFIXO'
    end
    object qColaboradorVALORREPASSEKM: TFloatField
      FieldName = 'VALORREPASSEKM'
      Origin = 'BD.CRMCOLABORADOR.VALORREPASSEKM'
    end
    object qColaboradorIDCRMFUNCAO: TIntegerField
      FieldName = 'IDCRMFUNCAO'
      Origin = 'BD.CRMCOLABORADOR.IDCRMFUNCAO'
    end
    object qColaboradorUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qColaboradorDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCOLABORADOR.DATACRIACAO'
    end
    object qColaboradorUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qColaboradorDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.DATAALTERACAO'
    end
  end
  object dsColaborador: TDataSource
    DataSet = qColaborador
    Left = 484
    Top = 19
  end
  object qProduto: TQuery
    AfterInsert = qProjetoAfterInsert
    BeforePost = qProjetoBeforePost
    AfterScroll = qProjetoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMPRODUTO'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND ISNULL(ATIVO, '#39'N'#39') = '#39'S'#39)
    Left = 404
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qProdutoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
    end
    object qProdutoIDCRMPRODUTO: TIntegerField
      FieldName = 'IDCRMPRODUTO'
    end
    object qProdutoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qProdutoATIVO: TStringField
      FieldName = 'ATIVO'
      FixedChar = True
      Size = 1
    end
    object qProdutoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qProdutoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
    end
    object qProdutoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qProdutoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
    end
  end
  object dsProduto: TDataSource
    DataSet = qProduto
    Left = 404
    Top = 19
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMFILIAL'
      '  WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 548
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFilialIDCRMFILIAL: TIntegerField
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMFILIAL.IDCRMFILIAL'
    end
    object qFilialCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFILIAL.CODCOLIGADA'
    end
    object qFilialNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMFILIAL.NOME'
      FixedChar = True
      Size = 100
    end
    object qFilialREPASSEIMPOSTO: TFloatField
      FieldName = 'REPASSEIMPOSTO'
      Origin = 'BD.CRMFILIAL.REPASSEIMPOSTO'
    end
    object qFilialUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMFILIAL.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qFilialDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMFILIAL.DATACRIACAO'
    end
    object qFilialUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMFILIAL.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qFilialDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMFILIAL.DATAALTERACAO'
    end
  end
  object dsFilial: TDataSource
    DataSet = qFilial
    Left = 548
    Top = 19
  end
  object qContato: TQuery
    AfterInsert = qContatoAfterInsert
    BeforePost = qContatoBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *  '
      '   FROM CRMCLIENTECONTATO'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '   AND IDCRMCLIENTE = :IDCRMCLIENTE')
    Left = 68
    Top = 195
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCLIENTE'
        ParamType = ptInput
      end>
    object qContatoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCLIENTECONTATO.CODCOLIGADA'
    end
    object qContatoIDCRMCLIENTECONTATO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCLIENTECONTATO'
      Origin = 'BD.CRMCLIENTECONTATO.IDCRMCLIENTECONTATO'
    end
    object qContatoIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMCLIENTECONTATO.IDCRMCLIENTE'
    end
    object qContatoNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMCLIENTECONTATO.NOME'
      FixedChar = True
      Size = 250
    end
    object qContatoTELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCLIENTECONTATO.TELEFONE'
      EditMask = '!\(99\)9999-9999;1;_'
      FixedChar = True
      Size = 25
    end
    object qContatoEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'BD.CRMCLIENTECONTATO.EMAIL'
      FixedChar = True
      Size = 100
    end
    object qContatoFUNCAO: TStringField
      DisplayLabel = 'Fun'#231#227'o'
      FieldName = 'FUNCAO'
      Origin = 'BD.CRMCLIENTECONTATO.FUNCAO'
      FixedChar = True
      Size = 100
    end
    object qContatoFLAGASSINATURA: TStringField
      FieldName = 'FLAGASSINATURA'
      Origin = 'BD.CRMCLIENTECONTATO.FLAGASSINATURA'
      FixedChar = True
      Size = 1
    end
    object qContatoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCLIENTECONTATO.DATACRIACAO'
    end
    object qContatoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCLIENTECONTATO.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qContatoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCLIENTECONTATO.DATAALTERACAO'
    end
    object qContatoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCLIENTECONTATO.USUARIOALTERACAO'
      FixedChar = True
      Size = 40
    end
  end
  object dsContato: TDataSource
    DataSet = qContato
    Left = 68
    Top = 147
  end
  object qContaCaixa: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMCONTACAIXA '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      
        '      AND ((ISNULL(FLAGATIVO, '#39'N'#39') = '#39'S'#39') OR (IDCRMCONTACAIXA = ' +
        ':IDCRMCONTACAIXA))')
    Left = 165
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCONTACAIXA'
        ParamType = ptInput
      end>
    object qContaCaixaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCONTACAIXA.CODCOLIGADA'
    end
    object qContaCaixaIDCRMCONTACAIXA: TIntegerField
      Tag = 1
      DisplayLabel = 'Id'
      FieldName = 'IDCRMCONTACAIXA'
      Origin = 'BD.CRMCONTACAIXA.IDCRMCONTACAIXA'
    end
    object qContaCaixaDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMCONTACAIXA.DESCRICAO'
      FixedChar = True
      Size = 50
    end
    object qContaCaixaBANCO: TStringField
      Tag = 1
      DisplayLabel = 'Banco'
      FieldName = 'BANCO'
      Origin = 'BD.CRMCONTACAIXA.BANCO'
      FixedChar = True
      Size = 25
    end
    object qContaCaixaAGENCIA: TStringField
      Tag = 1
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'AGENCIA'
      Origin = 'BD.CRMCONTACAIXA.AGENCIA'
      FixedChar = True
      Size = 25
    end
    object qContaCaixaCONTA: TStringField
      Tag = 1
      DisplayLabel = 'Conta'
      FieldName = 'CONTA'
      Origin = 'BD.CRMCONTACAIXA.CONTA'
      FixedChar = True
      Size = 25
    end
    object qContaCaixaCNPJ: TStringField
      Tag = 1
      DisplayLabel = 'CPF / CNPJ'
      FieldName = 'CNPJ'
      Origin = 'BD.CRMCONTACAIXA.CNPJ'
      FixedChar = True
      Size = 25
    end
    object qContaCaixaUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCONTACAIXA.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qContaCaixaDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCONTACAIXA.DATACRIACAO'
    end
    object qContaCaixaUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCONTACAIXA.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qContaCaixaDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCONTACAIXA.DATAALTERACAO'
    end
    object qContaCaixaDATABASECC: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Base'
      FieldName = 'DATABASECC'
      Origin = 'BD.CRMCONTACAIXA.DATABASECC'
    end
    object qContaCaixaSALDOINICIAL: TFloatField
      Tag = 1
      DisplayLabel = 'Saldo Inicial'
      FieldName = 'SALDOINICIAL'
      Origin = 'BD.CRMCONTACAIXA.SALDOINICIAL'
      DisplayFormat = '###,###,##0.00'
    end
    object qContaCaixaSALDONAOCOMPENSADO: TFloatField
      Tag = 1
      DisplayLabel = 'Saldo N'#227'o Compensado'
      FieldName = 'SALDONAOCOMPENSADO'
      Origin = 'BD.CRMCONTACAIXA.SALDONAOCOMPENSADO'
      DisplayFormat = '###,###,##0.00'
    end
    object qContaCaixaSALDOINSTANTANEO: TFloatField
      Tag = 1
      DisplayLabel = 'Saldo Instant'#226'neo'
      FieldName = 'SALDOINSTANTANEO'
      Origin = 'BD.CRMCONTACAIXA.SALDOINSTANTANEO'
      DisplayFormat = '###,###,##0.00'
    end
    object qContaCaixaFLAGATIVO: TStringField
      FieldName = 'FLAGATIVO'
      Origin = 'BD.CRMCONTACAIXA.FLAGATIVO'
      FixedChar = True
      Size = 1
    end
  end
  object dsContaCaixa: TDataSource
    DataSet = qContaCaixa
    Left = 164
    Top = 136
  end
  object qMalaDireta: TQuery
    AfterInsert = qMalaDiretaAfterInsert
    BeforePost = qMalaDiretaBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *  '
      '   FROM CRMMALADIRETA'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '   AND IDCRMCLIENTE = :IDCRMCLIENTE')
    Left = 260
    Top = 195
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCLIENTE'
        ParamType = ptInput
      end>
    object qMalaDiretaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMMALADIRETA.CODCOLIGADA'
    end
    object qMalaDiretaIDCRMMALADIRETA: TIntegerField
      FieldName = 'IDCRMMALADIRETA'
      Origin = 'BD.CRMMALADIRETA.IDCRMMALADIRETA'
    end
    object qMalaDiretaIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMMALADIRETA.IDCRMCLIENTE'
    end
    object qMalaDiretaNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMMALADIRETA.NOME'
      FixedChar = True
      Size = 25
    end
    object qMalaDiretaEMAIL: TStringField
      Tag = 1
      DisplayLabel = 'Email'
      FieldName = 'EMAIL'
      Origin = 'BD.CRMMALADIRETA.EMAIL'
      FixedChar = True
      Size = 50
    end
    object qMalaDiretaATIVO: TStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Origin = 'BD.CRMMALADIRETA.ATIVO'
      FixedChar = True
      Size = 1
    end
    object qMalaDiretaDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMMALADIRETA.DATACRIACAO'
    end
    object qMalaDiretaUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMMALADIRETA.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qMalaDiretaDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMMALADIRETA.DATAALTERACAO'
    end
    object qMalaDiretaUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMMALADIRETA.USUARIOALTERACAO'
      FixedChar = True
      Size = 40
    end
  end
  object dsMalaDireta: TDataSource
    DataSet = qMalaDireta
    Left = 260
    Top = 147
  end
  object qFilial2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMFILIAL'
      '  WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 620
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFilial2IDCRMFILIAL: TIntegerField
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMFILIAL.IDCRMFILIAL'
    end
    object qFilial2CODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFILIAL.CODCOLIGADA'
    end
    object qFilial2NOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMFILIAL.NOME'
      FixedChar = True
      Size = 100
    end
    object qFilial2REPASSEIMPOSTO: TFloatField
      FieldName = 'REPASSEIMPOSTO'
      Origin = 'BD.CRMFILIAL.REPASSEIMPOSTO'
    end
    object qFilial2USUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMFILIAL.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qFilial2DATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMFILIAL.DATACRIACAO'
    end
    object qFilial2USUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMFILIAL.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qFilial2DATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMFILIAL.DATAALTERACAO'
    end
    object qFilial2FLAGAGENDA: TStringField
      FieldName = 'FLAGAGENDA'
      Origin = 'BD.CRMFILIAL.FLAGAGENDA'
      FixedChar = True
      Size = 1
    end
    object qFilial2FLAGGRAFICOHORAS: TStringField
      FieldName = 'FLAGGRAFICOHORAS'
      Origin = 'BD.CRMFILIAL.FLAGGRAFICOHORAS'
      FixedChar = True
      Size = 1
    end
  end
  object dsFilial2: TDataSource
    DataSet = qFilial2
    Left = 620
    Top = 19
  end
end
