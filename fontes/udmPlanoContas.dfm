object dmPlanoContas: TdmPlanoContas
  OldCreateOrder = False
  Left = 193
  Top = 110
  Height = 184
  Width = 207
  object qPlanoContas: TQuery
    AfterInsert = qPlanoContasAfterInsert
    BeforePost = qPlanoContasBeforePost
    AfterScroll = qPlanoContasAfterScroll
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMPLANOCONTAS WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 77
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qPlanoContasCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMPLANOCONTAS.CODCOLIGADA'
    end
    object qPlanoContasIDCRMPLANOCONTAS: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMPLANOCONTAS'
      Origin = 'BD.CRMPLANOCONTAS.IDCRMPLANOCONTAS'
    end
    object qPlanoContasDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMPLANOCONTAS.DESCRICAO'
      FixedChar = True
      Size = 50
    end
    object qPlanoContasATIVO: TStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Origin = 'BD.CRMPLANOCONTAS.ATIVO'
      FixedChar = True
      Size = 1
    end
    object qPlanoContasTIPO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Origin = 'BD.CRMPLANOCONTAS.TIPO'
      FixedChar = True
      Size = 1
    end
    object qPlanoContasUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMPLANOCONTAS.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qPlanoContasDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMPLANOCONTAS.DATACRIACAO'
    end
    object qPlanoContasUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMPLANOCONTAS.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qPlanoContasDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMPLANOCONTAS.DATAALTERACAO'
    end
  end
  object dsPlanoContas: TDataSource
    DataSet = qPlanoContas
    Left = 76
    Top = 24
  end
end
