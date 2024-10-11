object dmProposta: TdmProposta
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 193
  Top = 110
  Height = 232
  Width = 745
  object qProposta: TQuery
    AfterInsert = qPropostaAfterInsert
    BeforePost = qPropostaBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMPROPOSTA '
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 225
    Top = 93
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qPropostaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMPROPOSTA.CODCOLIGADA'
    end
    object qPropostaIDCRMPROPOSTA: TIntegerField
      FieldName = 'IDCRMPROPOSTA'
      Origin = 'BD.CRMPROPOSTA.IDCRMPROPOSTA'
    end
    object qPropostaIDCRMFILIAL: TIntegerField
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMPROPOSTA.IDCRMFILIAL'
    end
    object qPropostaDATA: TDateTimeField
      FieldName = 'DATA'
      Origin = 'BD.CRMPROPOSTA.DATA'
    end
    object qPropostaSTATUS: TStringField
      FieldName = 'STATUS'
      Origin = 'BD.CRMPROPOSTA.STATUS'
      FixedChar = True
      Size = 1
    end
    object qPropostaIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMPROPOSTA.IDCRMCLIENTE'
      OnChange = qPropostaIDCRMCLIENTEChange
    end
    object qPropostaAC: TStringField
      FieldName = 'AC'
      Origin = 'BD.CRMPROPOSTA.AC'
      FixedChar = True
      Size = 100
    end
    object qPropostaIDCRMPROJETO: TIntegerField
      FieldName = 'IDCRMPROJETO'
      Origin = 'BD.CRMPROPOSTA.IDCRMPROJETO'
    end
    object qPropostaUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMPROPOSTA.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qPropostaDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMPROPOSTA.DATACRIACAO'
    end
    object qPropostaUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMPROPOSTA.USUARIOALTERACAO'
      FixedChar = True
      Size = 40
    end
    object qPropostaDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMPROPOSTA.DATAALTERACAO'
    end
  end
  object dsProposta: TDataSource
    DataSet = qProposta
    Left = 224
    Top = 45
  end
  object qVisaoProposta: TQuery
    AfterScroll = qVisaoPropostaAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT B.NOME NOMEFILIAL,'
      '       C.NOME NOMECLIENTE,'
      '       D.NOME NOMEPROJETO,'
      '       A.* '
      '  FROM CRMPROPOSTA A,'
      '       CRMFILIAL B,'
      '       CRMCLIENTE C,'
      '       CRMPROJETO D'
      ' WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '   AND A.CODCOLIGADA = B.CODCOLIGADA'
      '   AND A.IDCRMFILIAL = B.IDCRMFILIAL'
      '   AND A.CODCOLIGADA = C.CODCOLIGADA'
      '   AND A.IDCRMCLIENTE = C.IDCRMCLIENTE'
      '   AND A.CODCOLIGADA = D.CODCOLIGADA'
      '   AND A.IDCRMPROJETO = D.IDCRMPROJETO')
    Left = 137
    Top = 93
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qVisaoPropostaNOMEFILIAL: TStringField
      Tag = 1
      DisplayLabel = 'Filial'
      FieldName = 'NOMEFILIAL'
      Origin = 'BD.CRMPROPOSTA.CODCOLIGADA'
      FixedChar = True
      Size = 100
    end
    object qVisaoPropostaNOMECLIENTE: TStringField
      Tag = 1
      DisplayLabel = 'Cliente'
      FieldName = 'NOMECLIENTE'
      Origin = 'BD.CRMPROPOSTA.IDCRMPROPOSTA'
      FixedChar = True
      Size = 100
    end
    object qVisaoPropostaNOMEPROJETO: TStringField
      Tag = 1
      DisplayLabel = 'Projeto'
      FieldName = 'NOMEPROJETO'
      Origin = 'BD.CRMPROPOSTA.IDCRMFILIAL'
      FixedChar = True
      Size = 100
    end
    object qVisaoPropostaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMPROPOSTA.DATA'
    end
    object qVisaoPropostaIDCRMPROPOSTA: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMPROPOSTA'
      Origin = 'BD.CRMPROPOSTA.STATUS'
    end
    object qVisaoPropostaIDCRMFILIAL: TIntegerField
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMPROPOSTA.IDCRMCLIENTE'
    end
    object qVisaoPropostaDATA: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data'
      FieldName = 'DATA'
      Origin = 'BD.CRMPROPOSTA.AC'
    end
    object qVisaoPropostaSTATUS: TStringField
      Tag = 1
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Origin = 'BD.CRMPROPOSTA.IDCRMPROJETO'
      FixedChar = True
      Size = 1
    end
    object qVisaoPropostaIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMPROPOSTA.USUARIOCRIACAO'
    end
    object qVisaoPropostaAC: TStringField
      Tag = 1
      DisplayLabel = 'A/C'
      FieldName = 'AC'
      Origin = 'BD.CRMPROPOSTA.DATACRIACAO'
      FixedChar = True
      Size = 100
    end
    object qVisaoPropostaIDCRMPROJETO: TIntegerField
      FieldName = 'IDCRMPROJETO'
      Origin = 'BD.CRMPROPOSTA.USUARIOALTERACAO'
    end
    object qVisaoPropostaUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMPROPOSTA.DATAALTERACAO'
      FixedChar = True
      Size = 40
    end
    object qVisaoPropostaDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMFILIAL.NOME'
    end
    object qVisaoPropostaUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCLIENTE.NOME'
      FixedChar = True
      Size = 40
    end
    object qVisaoPropostaDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMPROJETO.NOME'
    end
  end
  object dsVisaoProposta: TDataSource
    DataSet = qVisaoProposta
    Left = 136
    Top = 45
  end
  object qFilial2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMFILIAL '
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 312
    Top = 95
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMFILIAL.IDCRMFILIAL'
    end
    object IntegerField2: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFILIAL.CODCOLIGADA'
    end
    object StringField1: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMFILIAL.NOME'
      FixedChar = True
      Size = 100
    end
    object FloatField1: TFloatField
      FieldName = 'REPASSEIMPOSTO'
      Origin = 'BD.CRMFILIAL.REPASSEIMPOSTO'
    end
    object StringField2: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMFILIAL.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMFILIAL.DATACRIACAO'
    end
    object StringField3: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMFILIAL.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMFILIAL.DATAALTERACAO'
    end
  end
  object dsFilial2: TDataSource
    DataSet = qFilial2
    Left = 312
    Top = 43
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMFILIAL '
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 52
    Top = 95
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFilialIDCRMFILIAL: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMFILIAL.IDCRMFILIAL'
    end
    object qFilialCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFILIAL.CODCOLIGADA'
    end
    object qFilialNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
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
    OnDataChange = dsFilialDataChange
    Left = 52
    Top = 43
  end
  object qCliente: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCOLIGADA, IDCRMCLIENTE, NOME FROM CRMCLIENTE '
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 400
    Top = 95
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qClienteCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCLIENTE.CODCOLIGADA'
    end
    object qClienteIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMCLIENTE.IDCRMCLIENTE'
    end
    object qClienteNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMCLIENTE.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsCliente: TDataSource
    DataSet = qCliente
    Left = 400
    Top = 43
  end
  object qProjeto: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMPROJETO'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '  AND IDCRMCLIENTE = :IDCRMCLIENTE'
      '  AND ISNULL(FINALIZADO, '#39'N'#39') = '#39'N'#39)
    Left = 469
    Top = 92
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
    end
    object qProjetoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
    end
    object qProjetoIDCRMCLIENTE: TIntegerField
      FieldName = 'IDCRMCLIENTE'
    end
    object qProjetoNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 100
    end
    object qProjetoVALORHORA: TFloatField
      FieldName = 'VALORHORA'
    end
    object qProjetoVALORKM: TFloatField
      FieldName = 'VALORKM'
    end
    object qProjetoQTDHORASPROJETO: TFloatField
      FieldName = 'QTDHORASPROJETO'
    end
    object qProjetoKMDESLOCAMENTO: TFloatField
      FieldName = 'KMDESLOCAMENTO'
    end
    object qProjetoPEDAGIODESLOCAMENTO: TFloatField
      FieldName = 'PEDAGIODESLOCAMENTO'
    end
    object qProjetoIDCRMCOLABORADOR: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
    end
    object qProjetoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qProjetoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
    end
    object qProjetoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qProjetoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
    end
    object qProjetoFINALIZADO: TStringField
      FieldName = 'FINALIZADO'
      FixedChar = True
      Size = 1
    end
    object qProjetoIDCRMPRODUTO: TIntegerField
      FieldName = 'IDCRMPRODUTO'
    end
    object qProjetoFLAGNF: TStringField
      FieldName = 'FLAGNF'
      FixedChar = True
      Size = 1
    end
    object qProjetoIDCRMCOLABORADORREPASSE: TIntegerField
      FieldName = 'IDCRMCOLABORADORREPASSE'
    end
    object qProjetoVALORHORAREPASSE: TFloatField
      FieldName = 'VALORHORAREPASSE'
    end
  end
  object dsProjeto: TDataSource
    DataSet = qProjeto
    Left = 469
    Top = 44
  end
end
