object dmVisita: TdmVisita
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 193
  Top = 110
  Height = 184
  Width = 673
  object qVisita: TQuery
    AfterInsert = qVisitaAfterInsert
    BeforePost = qVisitaBeforePost
    AfterScroll = qVisitaAfterScroll
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMVISITA '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      'AND IDCRMVISITA = :IDCRMVISITA')
    Left = 109
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMVISITA'
        ParamType = ptInput
      end>
    object qVisitaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMVISITA.CODCOLIGADA'
    end
    object qVisitaIDCRMVISITA: TIntegerField
      FieldName = 'IDCRMVISITA'
      Origin = 'BD.CRMVISITA.IDCRMVISITA'
    end
    object qVisitaIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMVISITA.IDCRMCLIENTE'
      OnChange = qVisitaIDCRMCLIENTEChange
    end
    object qVisitaDATA: TDateTimeField
      FieldName = 'DATA'
      Origin = 'BD.CRMVISITA.DATA'
    end
    object qVisitaDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMVISITA.DESCRICAO'
      BlobType = ftMemo
    end
    object qVisitaKMDESLOCAMENTO: TFloatField
      FieldName = 'KMDESLOCAMENTO'
      Origin = 'BD.CRMVISITA.KMDESLOCAMENTO'
    end
    object qVisitaVALORALIMENTACAO: TFloatField
      FieldName = 'VALORALIMENTACAO'
      Origin = 'BD.CRMVISITA.VALORALIMENTACAO'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisitaVALORPEDAGIO: TFloatField
      FieldName = 'VALORPEDAGIO'
      Origin = 'BD.CRMVISITA.VALORPEDAGIO'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisitaVALORHOTEL: TFloatField
      FieldName = 'VALORHOTEL'
      Origin = 'BD.CRMVISITA.VALORHOTEL'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisitaVALORESTACIONAMENTO: TFloatField
      FieldName = 'VALORESTACIONAMENTO'
      Origin = 'BD.CRMVISITA.VALORESTACIONAMENTO'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisitaOUTRASDESPESAS: TFloatField
      FieldName = 'OUTRASDESPESAS'
      Origin = 'BD.CRMVISITA.OUTRASDESPESAS'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisitaOBS: TStringField
      FieldName = 'OBS'
      Origin = 'BD.CRMVISITA.OBS'
      FixedChar = True
      Size = 100
    end
    object qVisitaDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMVISITA.DATACRIACAO'
    end
    object qVisitaUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMVISITA.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qVisitaDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMVISITA.DATAALTERACAO'
    end
    object qVisitaUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMVISITA.USUARIOALTERACAO'
      FixedChar = True
      Size = 40
    end
    object qVisitaIDCRMCOLABORADOR: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMVISITA.IDCRMCOLABORADOR'
    end
    object qVisitaIDCRMTIPOVISITA: TIntegerField
      FieldName = 'IDCRMTIPOVISITA'
      Origin = 'BD.CRMVISITA.IDCRMTIPOVISITA'
    end
    object qVisitaIDCRMFILIAL: TIntegerField
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMVISITA.IDCRMFILIAL'
    end
  end
  object dsVisita: TDataSource
    DataSet = qVisita
    Left = 108
    Top = 24
  end
  object qCliente: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMCLIENTE'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '     AND MODALIDADE IN ('#39'N'#39', '#39'P'#39')'
      'ORDER BY NOME')
    Left = 210
    Top = 73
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
    Left = 210
    Top = 25
  end
  object qVisaoVisita: TQuery
    AfterScroll = qVisaoVisitaAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.*, B.NOME, C.NOME NOMECOLABORADOR '
      '  FROM CRMVISITA A,'
      '       CRMCLIENTE B,'
      '       CRMCOLABORADOR C'
      ' WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '   AND A.CODCOLIGADA = B.CODCOLIGADA'
      '   AND A.IDCRMCLIENTE = B.IDCRMCLIENTE'
      '   AND A.CODCOLIGADA = C.CODCOLIGADA'
      '   AND A.IDCRMCOLABORADOR = C.IDCRMCOLABORADOR')
    Left = 37
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qVisaoVisitaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMVISITA.CODCOLIGADA'
    end
    object qVisaoVisitaIDCRMVISITA: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMVISITA'
      Origin = 'BD.CRMVISITA.IDCRMVISITA'
    end
    object qVisaoVisitaIDCRMCLIENTE: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo Cliente'
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMVISITA.IDCRMCLIENTE'
    end
    object qVisaoVisitaDATA: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data'
      FieldName = 'DATA'
      Origin = 'BD.CRMVISITA.DATA'
    end
    object qVisaoVisitaDESCRICAO: TMemoField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMVISITA.DESCRICAO'
      BlobType = ftMemo
    end
    object qVisaoVisitaKMDESLOCAMENTO: TFloatField
      FieldName = 'KMDESLOCAMENTO'
      Origin = 'BD.CRMVISITA.KMDESLOCAMENTO'
    end
    object qVisaoVisitaVALORALIMENTACAO: TFloatField
      FieldName = 'VALORALIMENTACAO'
      Origin = 'BD.CRMVISITA.VALORALIMENTACAO'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoVisitaVALORPEDAGIO: TFloatField
      FieldName = 'VALORPEDAGIO'
      Origin = 'BD.CRMVISITA.VALORPEDAGIO'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoVisitaVALORHOTEL: TFloatField
      FieldName = 'VALORHOTEL'
      Origin = 'BD.CRMVISITA.VALORHOTEL'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoVisitaVALORESTACIONAMENTO: TFloatField
      FieldName = 'VALORESTACIONAMENTO'
      Origin = 'BD.CRMVISITA.VALORESTACIONAMENTO'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoVisitaOUTRASDESPESAS: TFloatField
      FieldName = 'OUTRASDESPESAS'
      Origin = 'BD.CRMVISITA.OUTRASDESPESAS'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoVisitaOBS: TStringField
      FieldName = 'OBS'
      Origin = 'BD.CRMVISITA.OBS'
      FixedChar = True
      Size = 100
    end
    object qVisaoVisitaDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMVISITA.DATACRIACAO'
    end
    object qVisaoVisitaUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMVISITA.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qVisaoVisitaDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMVISITA.DATAALTERACAO'
    end
    object qVisaoVisitaUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMVISITA.USUARIOALTERACAO'
      FixedChar = True
      Size = 40
    end
    object qVisaoVisitaNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome Cliente'
      FieldName = 'NOME'
      Origin = 'BD.CRMCLIENTE.NOME'
      FixedChar = True
      Size = 100
    end
    object qVisaoVisitaIDCRMCOLABORADOR: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMVISITA.IDCRMCOLABORADOR'
    end
    object qVisaoVisitaNOMECOLABORADOR: TStringField
      Tag = 1
      DisplayLabel = 'Colaborador'
      FieldName = 'NOMECOLABORADOR'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsVisaoVisita: TDataSource
    DataSet = qVisaoVisita
    Left = 36
    Top = 24
  end
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 277
    Top = 56
  end
  object qColaborador: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMCOLABORADOR'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '       AND ATIVO = '#39'S'#39
      'ORDER BY NOME')
    Left = 347
    Top = 75
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMCOLABORADOR.IDCRMCOLABORADOR'
    end
    object IntegerField2: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCOLABORADOR.CODCOLIGADA'
    end
    object StringField1: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
    object StringField2: TStringField
      FieldName = 'TIPOPESSOA'
      Origin = 'BD.CRMCOLABORADOR.TIPOPESSOA'
      FixedChar = True
      Size = 1
    end
    object StringField3: TStringField
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCOLABORADOR.CNPJCPF'
      FixedChar = True
    end
    object StringField4: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCOLABORADOR.TELEFONE'
      FixedChar = True
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATAADMISSAO'
      Origin = 'BD.CRMCOLABORADOR.DATAADMISSAO'
    end
    object StringField5: TStringField
      FieldName = 'COMISSIONADO'
      Origin = 'BD.CRMCOLABORADOR.COMISSIONADO'
      FixedChar = True
      Size = 1
    end
    object FloatField1: TFloatField
      FieldName = 'SALARIOFIXO'
      Origin = 'BD.CRMCOLABORADOR.SALARIOFIXO'
    end
    object FloatField2: TFloatField
      FieldName = 'VALORREPASSEKM'
      Origin = 'BD.CRMCOLABORADOR.VALORREPASSEKM'
    end
    object IntegerField3: TIntegerField
      FieldName = 'IDCRMFUNCAO'
      Origin = 'BD.CRMCOLABORADOR.IDCRMFUNCAO'
    end
    object StringField6: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCOLABORADOR.DATACRIACAO'
    end
    object StringField7: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.DATAALTERACAO'
    end
  end
  object dsColaborador: TDataSource
    DataSet = qColaborador
    Left = 347
    Top = 27
  end
  object qTipoVisita: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMTIPOVISITA'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      
        '       AND ((ATIVO = '#39'S'#39') OR (IDCRMTIPOVISITA = :IDCRMTIPOVISITA' +
        '))'
      'ORDER BY DESCRICAO')
    Left = 443
    Top = 75
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMTIPOVISITA'
        ParamType = ptInput
      end>
    object qTipoVisitaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMTIPOVISITA.CODCOLIGADA'
    end
    object qTipoVisitaIDCRMTIPOVISITA: TIntegerField
      FieldName = 'IDCRMTIPOVISITA'
      Origin = 'BD.CRMTIPOVISITA.IDCRMTIPOVISITA'
    end
    object qTipoVisitaDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMTIPOVISITA.DESCRICAO'
      FixedChar = True
      Size = 50
    end
    object qTipoVisitaATIVO: TStringField
      FieldName = 'ATIVO'
      Origin = 'BD.CRMTIPOVISITA.ATIVO'
      FixedChar = True
      Size = 1
    end
    object qTipoVisitaUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMTIPOVISITA.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qTipoVisitaDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMTIPOVISITA.DATACRIACAO'
    end
    object qTipoVisitaUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMTIPOVISITA.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qTipoVisitaDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMTIPOVISITA.DATAALTERACAO'
    end
  end
  object dsTipoVisita: TDataSource
    DataSet = qTipoVisita
    Left = 443
    Top = 27
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMFILIAL '
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 516
    Top = 79
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object IntegerField4: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMFILIAL.IDCRMFILIAL'
    end
    object IntegerField5: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFILIAL.CODCOLIGADA'
    end
    object StringField8: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMFILIAL.NOME'
      FixedChar = True
      Size = 100
    end
    object FloatField3: TFloatField
      FieldName = 'REPASSEIMPOSTO'
      Origin = 'BD.CRMFILIAL.REPASSEIMPOSTO'
    end
    object StringField9: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMFILIAL.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField4: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMFILIAL.DATACRIACAO'
    end
    object StringField10: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMFILIAL.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField5: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMFILIAL.DATAALTERACAO'
    end
  end
  object dsFilial: TDataSource
    DataSet = qFilial
    Left = 516
    Top = 27
  end
end
