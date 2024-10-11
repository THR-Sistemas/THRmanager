object dmFilial: TdmFilial
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 398
  Top = 348
  Height = 166
  Width = 171
  object qFilial: TQuery
    AfterInsert = qFilialAfterInsert
    BeforePost = qFilialBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMFILIAL WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 52
    Top = 64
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
      Tag = 1
      DisplayLabel = '% Repasse Imposto'
      FieldName = 'REPASSEIMPOSTO'
      Origin = 'BD.CRMFILIAL.REPASSEIMPOSTO'
      DisplayFormat = '###,###0.00'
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
    object qFilialFLAGAGENDA: TStringField
      FieldName = 'FLAGAGENDA'
      Origin = 'BD.CRMFILIAL.FLAGAGENDA'
      FixedChar = True
      Size = 1
    end
    object qFilialFLAGGRAFICOHORAS: TStringField
      FieldName = 'FLAGGRAFICOHORAS'
      Origin = 'BD.CRMFILIAL.FLAGGRAFICOHORAS'
      FixedChar = True
      Size = 1
    end
  end
  object dsFilial: TDataSource
    DataSet = qFilial
    Left = 52
    Top = 16
  end
end
