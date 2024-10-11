object dmCondicaoPagto: TdmCondicaoPagto
  OldCreateOrder = False
  Left = 193
  Top = 110
  Height = 184
  Width = 207
  object qCondicaoPagto: TQuery
    AfterInsert = qCondicaoPagtoAfterInsert
    BeforePost = qCondicaoPagtoBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMCONDICAOPAGTO WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 77
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qCondicaoPagtoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCONDICAOPAGTO.CODCOLIGADA'
    end
    object qCondicaoPagtoIDCRMCONDICAOPAGTO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCONDICAOPAGTO'
      Origin = 'BD.CRMCONDICAOPAGTO.IDCRMCONDICAOPAGTO'
    end
    object qCondicaoPagtoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMCONDICAOPAGTO.DESCRICAO'
      FixedChar = True
      Size = 75
    end
    object qCondicaoPagtoATIVO: TStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Origin = 'BD.CRMCONDICAOPAGTO.ATIVO'
      FixedChar = True
      Size = 1
    end
    object qCondicaoPagtoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCONDICAOPAGTO.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qCondicaoPagtoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCONDICAOPAGTO.DATACRIACAO'
    end
    object qCondicaoPagtoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCONDICAOPAGTO.USUARIOALTERACAO'
      FixedChar = True
      Size = 40
    end
    object qCondicaoPagtoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCONDICAOPAGTO.DATAALTERACAO'
    end
  end
  object dsCondicaoPagto: TDataSource
    DataSet = qCondicaoPagto
    Left = 76
    Top = 24
  end
end
