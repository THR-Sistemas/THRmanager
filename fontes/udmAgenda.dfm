object dmAgenda: TdmAgenda
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 265
  Top = 212
  Height = 180
  Width = 663
  object qColaborador: TQuery
    DatabaseName = 'BD'
    Left = 112
    Top = 19
  end
  object qSemana: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMAGENDASEMANA'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '       AND FLAGATIVA = '#39'S'#39
      'ORDER BY DATAINICIO')
    Left = 196
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qSemanaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMAGENDASEMANA.CODCOLIGADA'
    end
    object qSemanaIDCRMAGENDASEMANA: TIntegerField
      FieldName = 'IDCRMAGENDASEMANA'
      Origin = 'BD.CRMAGENDASEMANA.IDCRMAGENDASEMANA'
    end
    object qSemanaDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMAGENDASEMANA.DESCRICAO'
      FixedChar = True
      Size = 50
    end
    object qSemanaFLAGATIVA: TStringField
      FieldName = 'FLAGATIVA'
      Origin = 'BD.CRMAGENDASEMANA.FLAGATIVA'
      FixedChar = True
      Size = 1
    end
    object qSemanaUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMAGENDASEMANA.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qSemanaDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMAGENDASEMANA.DATACRIACAO'
    end
    object qSemanaUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMAGENDASEMANA.USUARIOALTERACAO'
      FixedChar = True
      Size = 4
    end
    object qSemanaDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMAGENDASEMANA.DATAALTERACAO'
    end
    object qSemanaDATAINICIO: TDateTimeField
      FieldName = 'DATAINICIO'
      Origin = 'BD.CRMAGENDASEMANA.DATAINICIO'
    end
  end
  object dsSemana: TDataSource
    DataSet = qSemana
    Left = 196
    Top = 19
  end
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 40
    Top = 20
  end
  object qAux2: TQuery
    DatabaseName = 'BD'
    Left = 40
    Top = 76
  end
  object qColaborador2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMCOLABORADOR'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '       AND ATIVO = '#39'S'#39
      'ORDER BY NOME')
    Left = 268
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qColaborador2IDCRMCOLABORADOR: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMCOLABORADOR.IDCRMCOLABORADOR'
    end
    object qColaborador2CODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCOLABORADOR.CODCOLIGADA'
    end
    object qColaborador2NOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
    object qColaborador2TIPOPESSOA: TStringField
      FieldName = 'TIPOPESSOA'
      Origin = 'BD.CRMCOLABORADOR.TIPOPESSOA'
      FixedChar = True
      Size = 1
    end
    object qColaborador2CNPJCPF: TStringField
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCOLABORADOR.CNPJCPF'
      FixedChar = True
    end
    object qColaborador2TELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCOLABORADOR.TELEFONE'
      FixedChar = True
    end
    object qColaborador2DATAADMISSAO: TDateTimeField
      FieldName = 'DATAADMISSAO'
      Origin = 'BD.CRMCOLABORADOR.DATAADMISSAO'
    end
    object qColaborador2COMISSIONADO: TStringField
      FieldName = 'COMISSIONADO'
      Origin = 'BD.CRMCOLABORADOR.COMISSIONADO'
      FixedChar = True
      Size = 1
    end
    object qColaborador2SALARIOFIXO: TFloatField
      FieldName = 'SALARIOFIXO'
      Origin = 'BD.CRMCOLABORADOR.SALARIOFIXO'
    end
    object qColaborador2VALORREPASSEKM: TFloatField
      FieldName = 'VALORREPASSEKM'
      Origin = 'BD.CRMCOLABORADOR.VALORREPASSEKM'
    end
    object qColaborador2IDCRMFUNCAO: TIntegerField
      FieldName = 'IDCRMFUNCAO'
      Origin = 'BD.CRMCOLABORADOR.IDCRMFUNCAO'
    end
    object qColaborador2USUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qColaborador2DATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCOLABORADOR.DATACRIACAO'
    end
    object qColaborador2USUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qColaborador2DATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.DATAALTERACAO'
    end
    object qColaborador2ATIVO: TStringField
      FieldName = 'ATIVO'
      Origin = 'BD.CRMCOLABORADOR.ATIVO'
      FixedChar = True
      Size = 1
    end
    object qColaborador2IDCRMUSUARIO: TStringField
      FieldName = 'IDCRMUSUARIO'
      Origin = 'BD.CRMCOLABORADOR.IDCRMUSUARIO'
      FixedChar = True
      Size = 25
    end
    object qColaborador2CUSTOMEDIOHORA: TFloatField
      FieldName = 'CUSTOMEDIOHORA'
      Origin = 'BD.CRMCOLABORADOR.CUSTOMEDIOHORA'
    end
    object qColaborador2IDCRMFILIAL: TIntegerField
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMCOLABORADOR.IDCRMFILIAL'
    end
    object qColaborador2PARTICIPAGRAFICO: TStringField
      FieldName = 'PARTICIPAGRAFICO'
      Origin = 'BD.CRMCOLABORADOR.PARTICIPAGRAFICO'
      FixedChar = True
      Size = 1
    end
    object qColaborador2APELIDO: TStringField
      FieldName = 'APELIDO'
      Origin = 'BD.CRMCOLABORADOR.APELIDO'
      FixedChar = True
      Size = 25
    end
    object qColaborador2FLAGREPASSE: TStringField
      FieldName = 'FLAGREPASSE'
      Origin = 'BD.CRMCOLABORADOR.FLAGREPASSE'
      FixedChar = True
      Size = 1
    end
  end
  object dsColaborador2: TDataSource
    DataSet = qColaborador2
    Left = 268
    Top = 19
  end
  object qCliente2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT *,'
      '               CASE ISNULL(NOMEAGENDA, '#39#39')'
      '                 WHEN '#39#39' THEN NOME'
      '                 ELSE NOMEAGENDA + '#39' | '#39' + NOME'
      '               END AS NOMEAGENDACOMBO '
      '  FROM CRMCLIENTE'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '   AND MODALIDADE = '#39'N'#39
      '   AND ISNULL(FLAGATIVO, '#39'N'#39') = '#39'S'#39
      'ORDER BY NOMEAGENDACOMBO ')
    Left = 340
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qCliente2IDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMCLIENTE.IDCRMCLIENTE'
    end
    object qCliente2CODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCLIENTE.CODCOLIGADA'
    end
    object qCliente2NOME: TStringField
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
    object qCliente2REPASSAIMPOSTO: TStringField
      FieldName = 'REPASSAIMPOSTO'
      Origin = 'BD.CRMCLIENTE.REPASSAIMPOSTO'
      FixedChar = True
      Size = 1
    end
    object qCliente2TIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'BD.CRMCLIENTE.TIPO'
      FixedChar = True
      Size = 1
    end
    object qCliente2MODALIDADE: TStringField
      FieldName = 'MODALIDADE'
      Origin = 'BD.CRMCLIENTE.MODALIDADE'
      FixedChar = True
      Size = 1
    end
    object qCliente2ESTADO: TStringField
      FieldName = 'ESTADO'
      Origin = 'BD.CRMCLIENTE.ESTADO'
      FixedChar = True
      Size = 2
    end
    object qCliente2CIDADE: TStringField
      FieldName = 'CIDADE'
      Origin = 'BD.CRMCLIENTE.CIDADE'
      FixedChar = True
      Size = 50
    end
    object qCliente2ISENTOFATURAMENTO: TStringField
      FieldName = 'ISENTOFATURAMENTO'
      Origin = 'BD.CRMCLIENTE.ISENTOFATURAMENTO'
      FixedChar = True
      Size = 1
    end
    object qCliente2CONTATO: TStringField
      FieldName = 'CONTATO'
      Origin = 'BD.CRMCLIENTE.CONTATO'
      FixedChar = True
      Size = 100
    end
    object qCliente2NOMEAGENDA: TStringField
      FieldName = 'NOMEAGENDA'
      Origin = 'BD.CRMCLIENTE.NOMEAGENDA'
      FixedChar = True
      Size = 50
    end
    object qCliente2PERMITEDESPESASMULTIPLAS: TStringField
      FieldName = 'PERMITEDESPESASMULTIPLAS'
      Origin = 'BD.CRMCLIENTE.PERMITEDESPESASMULTIPLAS'
      FixedChar = True
      Size = 1
    end
    object qCliente2NOMEAGENDACOMBO2: TStringField
      FieldName = 'NOMEAGENDACOMBO'
      FixedChar = True
      Size = 153
    end
  end
  object dsCliente2: TDataSource
    DataSet = qCliente2
    Left = 340
    Top = 19
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMFILIAL '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '   AND ISNULL(FLAGAGENDA, '#39'N'#39') = '#39'S'#39)
    Left = 404
    Top = 71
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
    Left = 404
    Top = 19
  end
  object qProjeto: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMPROJETO'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '  AND IDCRMCLIENTE = :IDCRMCLIENTE'
      '  AND ISNULL(FINALIZADO, '#39'N'#39') = '#39'N'#39)
    Left = 463
    Top = 68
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
    end
    object qProjetoVALORKM: TFloatField
      FieldName = 'VALORKM'
      Origin = 'BD.CRMPROJETO.VALORKM'
    end
    object qProjetoQTDHORASPROJETO: TFloatField
      FieldName = 'QTDHORASPROJETO'
      Origin = 'BD.CRMPROJETO.QTDHORASPROJETO'
    end
    object qProjetoKMDESLOCAMENTO: TFloatField
      FieldName = 'KMDESLOCAMENTO'
      Origin = 'BD.CRMPROJETO.KMDESLOCAMENTO'
    end
    object qProjetoPEDAGIODESLOCAMENTO: TFloatField
      FieldName = 'PEDAGIODESLOCAMENTO'
      Origin = 'BD.CRMPROJETO.PEDAGIODESLOCAMENTO'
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
  end
  object dsProjeto: TDataSource
    DataSet = qProjeto
    Left = 463
    Top = 20
  end
  object qFuncao: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMFUNCAO'
      'ORDER BY DESCRICAO'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 524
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
    Left = 524
    Top = 19
  end
end
