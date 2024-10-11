object dmColaborador: TdmColaborador
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 213
  Top = 248
  Height = 254
  Width = 951
  object qVisaoColaborador: TQuery
    AfterScroll = qVisaoColaboradorAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.*, B.DESCRICAO FROM CRMCOLABORADOR A, CRMFUNCAO B'
      'WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '  AND A.CODCOLIGADA = B.CODCOLIGADA'
      '  AND A.IDCRMFUNCAO = B.IDCRMFUNCAO')
    Left = 52
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qVisaoColaboradorIDCRMCOLABORADOR: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMCOLABORADOR.IDCRMCOLABORADOR'
    end
    object qVisaoColaboradorNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
    object qVisaoColaboradorCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCOLABORADOR.CODCOLIGADA'
    end
    object qVisaoColaboradorTIPOPESSOA: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Pessoa'
      FieldName = 'TIPOPESSOA'
      Origin = 'BD.CRMCOLABORADOR.TIPOPESSOA'
      FixedChar = True
      Size = 1
    end
    object qVisaoColaboradorCNPJCPF: TStringField
      Tag = 1
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCOLABORADOR.CNPJCPF'
      FixedChar = True
    end
    object qVisaoColaboradorTELEFONE: TStringField
      Tag = 1
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCOLABORADOR.TELEFONE'
      FixedChar = True
    end
    object qVisaoColaboradorDATAADMISSAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Admiss'#227'o'
      FieldName = 'DATAADMISSAO'
      Origin = 'BD.CRMCOLABORADOR.DATAADMISSAO'
    end
    object qVisaoColaboradorCOMISSIONADO: TStringField
      Tag = 1
      DisplayLabel = 'Comissionado'
      FieldName = 'COMISSIONADO'
      Origin = 'BD.CRMCOLABORADOR.COMISSIONADO'
      FixedChar = True
      Size = 1
    end
    object qVisaoColaboradorSALARIOFIXO: TFloatField
      Tag = 1
      DisplayLabel = 'Sal'#225'rio Fixo'
      FieldName = 'SALARIOFIXO'
      Origin = 'BD.CRMCOLABORADOR.SALARIOFIXO'
    end
    object qVisaoColaboradorVALORREPASSEKM: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Repasse (KM)'
      FieldName = 'VALORREPASSEKM'
      Origin = 'BD.CRMCOLABORADOR.VALORREPASSEKM'
    end
    object qVisaoColaboradorIDCRMFUNCAO: TIntegerField
      FieldName = 'IDCRMFUNCAO'
      Origin = 'BD.CRMCOLABORADOR.IDCRMFUNCAO'
    end
    object qVisaoColaboradorDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Fun'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMFUNCAO.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qVisaoColaboradorUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoColaboradorDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCOLABORADOR.DATACRIACAO'
    end
    object qVisaoColaboradorUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoColaboradorDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.DATAALTERACAO'
    end
    object qVisaoColaboradorATIVO: TStringField
      FieldName = 'ATIVO'
      Origin = 'BD.CRMCOLABORADOR.ATIVO'
      FixedChar = True
      Size = 1
    end
    object qVisaoColaboradorIDCRMUSUARIO: TStringField
      FieldName = 'IDCRMUSUARIO'
      Origin = 'BD.CRMCOLABORADOR.IDCRMUSUARIO'
      FixedChar = True
      Size = 25
    end
    object qVisaoColaboradorCUSTOMEDIOHORA: TFloatField
      FieldName = 'CUSTOMEDIOHORA'
      Origin = 'BD.CRMCOLABORADOR.CUSTOMEDIOHORA'
    end
    object qVisaoColaboradorIDCRMFILIAL: TIntegerField
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMCOLABORADOR.IDCRMFILIAL'
    end
    object qVisaoColaboradorPARTICIPAGRAFICO: TStringField
      FieldName = 'PARTICIPAGRAFICO'
      Origin = 'BD.CRMCOLABORADOR.PARTICIPAGRAFICO'
      FixedChar = True
      Size = 1
    end
    object qVisaoColaboradorAPELIDO: TStringField
      FieldName = 'APELIDO'
      Origin = 'BD.CRMCOLABORADOR.APELIDO'
      FixedChar = True
      Size = 25
    end
    object qVisaoColaboradorFLAGREPASSE: TStringField
      FieldName = 'FLAGREPASSE'
      Origin = 'BD.CRMCOLABORADOR.FLAGREPASSE'
      FixedChar = True
      Size = 1
    end
    object qVisaoColaboradorRECEBEAGENDA: TStringField
      FieldName = 'RECEBEAGENDA'
      Origin = 'BD.CRMCOLABORADOR.RECEBEAGENDA'
      FixedChar = True
      Size = 1
    end
    object qVisaoColaboradorFLAGRESUMOCOMISSAO: TStringField
      FieldName = 'FLAGRESUMOCOMISSAO'
      Origin = 'BD.CRMCOLABORADOR.FLAGRESUMOCOMISSAO'
      FixedChar = True
      Size = 1
    end
    object qVisaoColaboradorTIPOCOMISSIONAMENTO: TStringField
      FieldName = 'TIPOCOMISSIONAMENTO'
      Origin = 'BD.CRMCOLABORADOR.TIPOCOMISSIONAMENTO'
      FixedChar = True
      Size = 15
    end
  end
  object dsVisaoColaborador: TDataSource
    DataSet = qVisaoColaborador
    Left = 52
    Top = 19
  end
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 232
    Top = 51
  end
  object qColaborador: TQuery
    AfterInsert = qColaboradorAfterInsert
    BeforePost = qColaboradorBeforePost
    AfterScroll = qColaboradorAfterScroll
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMCOLABORADOR'
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 148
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
      OnChange = qColaboradorTIPOPESSOAChange
      FixedChar = True
      Size = 1
    end
    object qColaboradorCNPJCPF: TStringField
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCOLABORADOR.CNPJCPF'
      EditMask = '999\.999\.999\-99;1;_'
      FixedChar = True
    end
    object qColaboradorTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCOLABORADOR.TELEFONE'
      EditMask = '!\(99\)9999-9999;1;_'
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
      DisplayFormat = '###,###,##0.00'
    end
    object qColaboradorVALORREPASSEKM: TFloatField
      FieldName = 'VALORREPASSEKM'
      Origin = 'BD.CRMCOLABORADOR.VALORREPASSEKM'
      DisplayFormat = '###,###,##0.00'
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
    object qColaboradorATIVO: TStringField
      FieldName = 'ATIVO'
      Origin = 'BD.CRMCOLABORADOR.ATIVO'
      FixedChar = True
      Size = 1
    end
    object qColaboradorIDCRMUSUARIO: TStringField
      FieldName = 'IDCRMUSUARIO'
      Origin = 'BD.CRMCOLABORADOR.IDCRMUSUARIO'
      FixedChar = True
      Size = 25
    end
    object qColaboradorIDCRMFILIAL: TIntegerField
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMCOLABORADOR.IDCRMFILIAL'
    end
    object qColaboradorCUSTOMEDIOHORA: TFloatField
      FieldName = 'CUSTOMEDIOHORA'
      Origin = 'BD.CRMCOLABORADOR.CUSTOMEDIOHORA'
      DisplayFormat = '###,###,##0.00'
    end
    object qColaboradorPARTICIPAGRAFICO: TStringField
      FieldName = 'PARTICIPAGRAFICO'
      Origin = 'BD.CRMCOLABORADOR.PARTICIPAGRAFICO'
      FixedChar = True
      Size = 1
    end
    object qColaboradorAPELIDO: TStringField
      FieldName = 'APELIDO'
      Origin = 'BD.CRMCOLABORADOR.APELIDO'
      FixedChar = True
      Size = 25
    end
    object qColaboradorFLAGREPASSE: TStringField
      FieldName = 'FLAGREPASSE'
      Origin = 'BD.CRMCOLABORADOR.FLAGREPASSE'
      FixedChar = True
      Size = 1
    end
    object qColaboradorRECEBEAGENDA: TStringField
      FieldName = 'RECEBEAGENDA'
      Origin = 'BD.CRMCOLABORADOR.RECEBEAGENDA'
      FixedChar = True
      Size = 1
    end
    object qColaboradorFLAGRESUMOCOMISSAO: TStringField
      FieldName = 'FLAGRESUMOCOMISSAO'
      Origin = 'BD.CRMCOLABORADOR.FLAGRESUMOCOMISSAO'
      FixedChar = True
      Size = 1
    end
    object qColaboradorTIPOCOMISSIONAMENTO: TStringField
      FieldName = 'TIPOCOMISSIONAMENTO'
      Origin = 'BD.CRMCOLABORADOR.TIPOCOMISSIONAMENTO'
      FixedChar = True
      Size = 15
    end
  end
  object dsColaborador: TDataSource
    DataSet = qColaborador
    Left = 148
    Top = 19
  end
  object qFuncao: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMFUNCAO'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 316
    Top = 67
    object qFuncaoIDCRMFUNCAO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMFUNCAO'
      Origin = 'BD.CRMFUNCAO.IDCRMFUNCAO'
    end
    object qFuncaoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFUNCAO.CODCOLIGADA'
    end
    object qFuncaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMFUNCAO.DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
  object dsFuncao: TDataSource
    DataSet = qFuncao
    Left = 316
    Top = 19
  end
  object qUsuario: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMUSUARIO')
    Left = 396
    Top = 67
    object qUsuarioCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Origin = 'BD.CRMUSUARIO.CODUSUARIO'
      FixedChar = True
      Size = 30
    end
    object qUsuarioNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMUSUARIO.NOME'
      FixedChar = True
      Size = 50
    end
    object qUsuarioSENHA: TStringField
      FieldName = 'SENHA'
      Origin = 'BD.CRMUSUARIO.SENHA'
      FixedChar = True
      Size = 100
    end
    object qUsuarioEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'BD.CRMUSUARIO.EMAIL'
      FixedChar = True
      Size = 255
    end
    object qUsuarioCODRPR: TStringField
      FieldName = 'CODRPR'
      Origin = 'BD.CRMUSUARIO.CODRPR'
      FixedChar = True
      Size = 15
    end
    object qUsuarioAPMENU: TSmallintField
      FieldName = 'APMENU'
      Origin = 'BD.CRMUSUARIO.APMENU'
    end
    object qUsuarioAPSTATUS: TSmallintField
      FieldName = 'APSTATUS'
      Origin = 'BD.CRMUSUARIO.APSTATUS'
    end
    object qUsuarioESCONDEMENU: TSmallintField
      FieldName = 'ESCONDEMENU'
      Origin = 'BD.CRMUSUARIO.ESCONDEMENU'
    end
  end
  object dsUsuario: TDataSource
    DataSet = qUsuario
    Left = 396
    Top = 19
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMFILIAL'
      '  WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 476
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
    Left = 476
    Top = 19
  end
  object qCliente2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMCLIENTE'
      ' WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 639
    Top = 66
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qCliente2IDCRMCLIENTE: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMCLIENTE.IDCRMCLIENTE'
    end
    object qCliente2CODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCLIENTE.CODCOLIGADA'
    end
    object qCliente2NOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMCLIENTE.NOME'
      FixedChar = True
      Size = 100
    end
    object qCliente2TIPOPESSOA: TStringField
      FieldName = 'TIPOPESSOA'
      Origin = 'BD.CRMCLIENTE.TIPOPESSOA'
      FixedChar = True
      Size = 1
    end
    object qCliente2CNPJCPF: TStringField
      DisplayLabel = 'CNPJ / CPF'
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCLIENTE.CNPJCPF'
      FixedChar = True
    end
    object qCliente2IE: TStringField
      FieldName = 'IE'
      Origin = 'BD.CRMCLIENTE.IE'
      FixedChar = True
    end
    object qCliente2TELEFONE: TStringField
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCLIENTE.TELEFONE'
      FixedChar = True
    end
    object qCliente2USUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCLIENTE.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qCliente2DATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCLIENTE.DATACRIACAO'
    end
    object qCliente2USUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCLIENTE.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qCliente2DATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCLIENTE.DATAALTERACAO'
    end
  end
  object dsCliente2: TDataSource
    DataSet = qCliente2
    Left = 639
    Top = 18
  end
  object qVisaoCliente: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.CODCOLIGADA,'
      '       A.IDCRMCLIENTE,'
      '       A.IDCRMCOLABORADOR,'
      '       A.IDCRMCOLABORADORCLIENTE,'
      '       B.NOME,'
      '       B.CNPJCPF'
      '  FROM CRMCOLABORADORCLIENTE A,'
      '       CRMCLIENTE B'
      'WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '  AND A.IDCRMCOLABORADOR = :IDCRMCOLABORADOR'
      '  AND A.CODCOLIGADA = B.CODCOLIGADA'
      '  AND A.IDCRMCLIENTE = B.IDCRMCLIENTE'
      'ORDER BY B.NOME')
    Left = 562
    Top = 66
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCOLABORADOR'
        ParamType = ptInput
      end>
    object qVisaoClienteIDCRMCLIENTE: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMCOLABORADORCLIENTE.IDCRMCLIENTE'
    end
    object qVisaoClienteNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMCLIENTE.NOME'
      FixedChar = True
      Size = 100
    end
    object qVisaoClienteCNPJCPF: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCLIENTE.CNPJCPF'
      EditMask = '99\.999\.999\/9999\-99;1;_'
      FixedChar = True
    end
    object qVisaoClienteIDCRMCOLABORADORCLIENTE: TIntegerField
      FieldName = 'IDCRMCOLABORADORCLIENTE'
      Origin = 'BD.CRMCOLABORADORCLIENTE.IDCRMCOLABORADORCLIENTE'
    end
    object qVisaoClienteCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCOLABORADORCLIENTE.CODCOLIGADA'
    end
    object qVisaoClienteIDCRMCOLABORADOR: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMCOLABORADORCLIENTE.IDCRMCOLABORADOR'
    end
  end
  object dsVisaoCliente: TDataSource
    DataSet = qVisaoCliente
    Left = 562
    Top = 18
  end
  object qColaborador2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDCRMCOLABORADOR, NOME '
      'FROM CRMCOLABORADOR'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      
        '    AND IDCRMCOLABORADOR NOT IN (SELECT IDCRMCOLABORADORAGREGADO' +
        ' FROM CRMCOLABORADORAGREGADO WHERE CODCOLIGADA = :CODCOLIGADA)'
      '    AND ATIVO = '#39'S'#39
      'ORDER BY NOME')
    Left = 716
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMCOLABORADOR.IDCRMCOLABORADOR'
    end
    object StringField1: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsColaborador2: TDataSource
    DataSet = qColaborador2
    Left = 716
    Top = 19
  end
  object qColaboradorAgregado: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.IDCRMCOLABORADORAGREGADO, '
      '       B.NOME, '
      '       A.VALORHORA,'
      '       A.CODCOLIGADA'
      'FROM CRMCOLABORADORAGREGADO A, '
      '     CRMCOLABORADOR B'
      'WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '  AND A.CODCOLIGADA = B.CODCOLIGADA'
      '  AND A.IDCRMCOLABORADORAGREGADO = B.IDCRMCOLABORADOR'
      '  AND A..IDCRMCOLABORADOR = :IDCRMCOLABORADOR'
      'ORDER BY B.NOME')
    Left = 812
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCOLABORADOR'
        ParamType = ptInput
      end>
    object StringField2: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
    object qColaboradorAgregadoIDCRMCOLABORADORAGREGADO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCOLABORADORAGREGADO'
      Origin = 'BD.CRMCOLABORADORAGREGADO.IDCRMCOLABORADORAGREGADO'
    end
    object qColaboradorAgregadoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
    end
    object qColaboradorAgregadoVALORHORA: TBCDField
      DisplayLabel = 'Valor Hora'
      FieldName = 'VALORHORA'
      DisplayFormat = '###,##0.00'
      Precision = 15
      Size = 2
    end
  end
  object dsColaboradorAgregado: TDataSource
    DataSet = qColaboradorAgregado
    Left = 812
    Top = 19
  end
  object dsVisaoHabilidade: TDataSource
    DataSet = qVisaoHabilidade
    Left = 250
    Top = 114
  end
  object qVisaoHabilidade: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.CODCOLIGADA,'
      '       A.IDHABILIDADE,'
      '       A.IDCRMCOLABORADOR,'
      '       A.IDCRMCOLABORADORHABILIDADE,'
      '       B.DESCRICAO'
      '  FROM CRMCOLABORADORHABILIDADE A,'
      '       CRMHABILIDADE B'
      'WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '  AND A.IDCRMCOLABORADOR = :IDCRMCOLABORADOR'
      '  AND A.IDHABILIDADE = B.IDHABILIDADE'
      'ORDER BY B.DESCRICAO')
    Left = 250
    Top = 162
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCOLABORADOR'
        ParamType = ptInput
      end>
    object qVisaoHabilidadeCODCOLIGADA: TIntegerField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCOLABORADORHABILIDADE.CODCOLIGADA'
    end
    object qVisaoHabilidadeIDHABILIDADE: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDHABILIDADE'
      Origin = 'BD.CRMCOLABORADORHABILIDADE.IDHABILIDADE'
      FixedChar = True
      Size = 10
    end
    object qVisaoHabilidadeIDCRMCOLABORADOR: TIntegerField
      DisplayLabel = 'C'#243'd.Colaborador'
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMCOLABORADORHABILIDADE.IDCRMCOLABORADOR'
    end
    object qVisaoHabilidadeIDCRMCOLABORADORHABILIDADE: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'IDCRMCOLABORADORHABILIDADE'
      Origin = 'BD.CRMCOLABORADORHABILIDADE.IDCRMCOLABORADORHABILIDADE'
    end
    object qVisaoHabilidadeDESCRICAO: TStringField
      DisplayLabel = 'Habilidade'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMHABILIDADE.DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
  object dsHabilidade: TDataSource
    DataSet = qHabilidade
    Left = 343
    Top = 114
  end
  object qHabilidade: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDHABILIDADE, DESCRICAO'
      '  FROM CRMHABILIDADE')
    Left = 343
    Top = 162
    object qHabilidadeIDHABILIDADE: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDHABILIDADE'
      Origin = 'BD.CRMHABILIDADE.IDHABILIDADE'
      FixedChar = True
      Size = 10
    end
    object qHabilidadeDESCRICAO: TStringField
      DisplayLabel = 'Habilidade'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMHABILIDADE.DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
end
