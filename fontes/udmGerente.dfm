object dmGerente: TdmGerente
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 346
  Top = 325
  Height = 298
  Width = 520
  object qVisaoGerente: TQuery
    AfterOpen = qVisaoGerenteAfterOpen
    AfterScroll = qVisaoGerenteAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.*,'
      '       B.NOME,'
      '       C.NOME NOMECLIENTE '
      '  FROM CRMGERENTE A,'
      '       CRMCOLABORADOR B,'
      '       CRMCLIENTE C'
      '  WHERE A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR'
      '    AND A.CODCOLIGADA = B.CODCOLIGADA'
      '    AND A.CODCOLIGADA = :CODCOLIGADA'
      '    AND A.CODCOLIGADA = C.CODCOLIGADA'
      '    AND A.IDCRMCLIENTE = C.IDCRMCLIENTE')
    Left = 52
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qVisaoGerenteIDCRMGERENTE: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMGERENTE'
      Origin = 'BD.CRMGERENTE.IDCRMGERENTE'
    end
    object qVisaoGerenteIDCRMCOLABORADOR: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo Colaborador'
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMGERENTE.IDCRMCOLABORADOR'
    end
    object qVisaoGerenteCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMGERENTE.CODCOLIGADA'
    end
    object qVisaoGerenteUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMGERENTE.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoGerenteDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMGERENTE.DATACRIACAO'
    end
    object qVisaoGerenteUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMGERENTE.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoGerenteDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMGERENTE.DATAALTERACAO'
    end
    object qVisaoGerenteNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome Colaborador'
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
    object qVisaoGerenteIDCRMCLIENTE: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo Cliente'
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMGERENTE.IDCRMCLIENTE'
    end
    object qVisaoGerenteNOMECLIENTE: TStringField
      Tag = 1
      DisplayLabel = 'Nome Cliente'
      FieldName = 'NOMECLIENTE'
      Origin = 'BD.CRMCLIENTE.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsVisaoGerente: TDataSource
    DataSet = qVisaoGerente
    Left = 52
    Top = 19
  end
  object qGerente: TQuery
    AfterInsert = qGerenteAfterInsert
    BeforePost = qGerenteBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMGERENTE'
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 148
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qGerenteIDCRMGERENTE: TIntegerField
      FieldName = 'IDCRMGERENTE'
      Origin = 'BD.CRMGERENTE.IDCRMGERENTE'
    end
    object qGerenteIDCRMCOLABORADOR: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMGERENTE.IDCRMCOLABORADOR'
    end
    object qGerenteCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMGERENTE.CODCOLIGADA'
    end
    object qGerenteUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMGERENTE.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qGerenteDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMGERENTE.DATACRIACAO'
    end
    object qGerenteUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMGERENTE.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qGerenteDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMGERENTE.DATAALTERACAO'
    end
    object qGerenteIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMGERENTE.IDCRMCLIENTE'
    end
  end
  object dsGerente: TDataSource
    DataSet = qGerente
    Left = 148
    Top = 19
  end
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 232
    Top = 51
  end
  object qCliente: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '   FROM CRMCLIENTE'
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 340
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qClienteIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMCLIENTE.IDCRMCLIENTE'
    end
    object qClienteCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCLIENTE.CODCOLIGADA'
    end
    object qClienteNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMCLIENTE.NOME'
      FixedChar = True
      Size = 100
    end
    object qClienteTIPOPESSOA: TStringField
      FieldName = 'TIPOPESSOA'
      Origin = 'BD.CRMCLIENTE.TIPOPESSOA'
      FixedChar = True
      Size = 1
    end
    object qClienteCNPJCPF: TStringField
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCLIENTE.CNPJCPF'
      FixedChar = True
    end
    object qClienteIE: TStringField
      FieldName = 'IE'
      Origin = 'BD.CRMCLIENTE.IE'
      FixedChar = True
    end
    object qClienteTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCLIENTE.TELEFONE'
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
  end
  object dsCliente: TDataSource
    DataSet = qCliente
    Left = 340
    Top = 19
  end
  object qColaborador: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMCOLABORADOR'
      ' WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 412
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
    Left = 412
    Top = 19
  end
  object qVisaoSubordinado: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.*,'
      '       B.NOME NOMECOLABORADOR'
      '  FROM CRMSUBORDINADO A,'
      '       CRMCOLABORADOR B'
      ' WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '   AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR'
      '   AND A.CODCOLIGADA = B.CODCOLIGADA'
      '   AND A.IDCRMGERENTE = :IDCRMGERENTE')
    Left = 52
    Top = 187
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMGERENTE'
        ParamType = ptInput
      end>
    object qVisaoSubordinadoIDCRMCOLABORADOR: TIntegerField
      DisplayLabel = 'C'#243'digo Colaborador'
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMSUBORDINADO.IDCRMCOLABORADOR'
    end
    object qVisaoSubordinadoIDCRMGERENTE: TIntegerField
      FieldName = 'IDCRMGERENTE'
      Origin = 'BD.CRMSUBORDINADO.IDCRMGERENTE'
    end
    object qVisaoSubordinadoIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMSUBORDINADO.IDCRMCLIENTE'
    end
    object qVisaoSubordinadoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMSUBORDINADO.CODCOLIGADA'
    end
    object qVisaoSubordinadoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMSUBORDINADO.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoSubordinadoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMSUBORDINADO.DATACRIACAO'
    end
    object qVisaoSubordinadoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMSUBORDINADO.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoSubordinadoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMSUBORDINADO.DATAALTERACAO'
    end
    object qVisaoSubordinadoNOMECOLABORADOR: TStringField
      DisplayLabel = 'Nome Colaborador'
      FieldName = 'NOMECOLABORADOR'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsSubordinado: TDataSource
    DataSet = qVisaoSubordinado
    Left = 52
    Top = 139
  end
end
