object dmTipoVisita: TdmTipoVisita
  OldCreateOrder = False
  Left = 193
  Top = 110
  Height = 184
  Width = 207
  object qTipoVisita: TQuery
    AfterInsert = qTipoVisitaAfterInsert
    BeforePost = qTipoVisitaBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMTIPOVISITA WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 77
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTipoVisitaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMTIPOVISITA.CODCOLIGADA'
    end
    object qTipoVisitaIDCRMTIPOVISITA: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMTIPOVISITA'
      Origin = 'BD.CRMTIPOVISITA.IDCRMTIPOVISITA'
    end
    object qTipoVisitaDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMTIPOVISITA.DESCRICAO'
      FixedChar = True
      Size = 50
    end
    object qTipoVisitaATIVO: TStringField
      Tag = 1
      DisplayLabel = 'Ativo'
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
    Left = 76
    Top = 24
  end
end
