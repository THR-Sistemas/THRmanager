object dmCustoAdministrativo: TdmCustoAdministrativo
  OldCreateOrder = False
  Left = 193
  Top = 113
  Height = 186
  Width = 194
  object qCustoAdministrativo: TQuery
    AfterInsert = qCustoAdministrativoAfterInsert
    BeforePost = qCustoAdministrativoBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMCUSTOADMINISTRATIVO '
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 76
    Top = 77
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qCustoAdministrativoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCUSTOADMINISTRATIVO.CODCOLIGADA'
    end
    object qCustoAdministrativoIDCRMCUSTOADMINISTRATIVO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCUSTOADMINISTRATIVO'
      Origin = 'BD.CRMCUSTOADMINISTRATIVO.IDCRMCUSTOADMINISTRATIVO'
    end
    object qCustoAdministrativoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMCUSTOADMINISTRATIVO.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qCustoAdministrativoVALOR: TFloatField
      Tag = 1
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      Origin = 'BD.CRMCUSTOADMINISTRATIVO.VALOR'
      DisplayFormat = '###,###,##0.00'
    end
    object qCustoAdministrativoATIVO: TStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Origin = 'BD.CRMCUSTOADMINISTRATIVO.ATIVO'
      FixedChar = True
      Size = 1
    end
    object qCustoAdministrativoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCUSTOADMINISTRATIVO.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qCustoAdministrativoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCUSTOADMINISTRATIVO.DATACRIACAO'
    end
    object qCustoAdministrativoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCUSTOADMINISTRATIVO.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qCustoAdministrativoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCUSTOADMINISTRATIVO.DATAALTERACAO'
    end
  end
  object dsCustoAdministrativo: TDataSource
    DataSet = qCustoAdministrativo
    Left = 76
    Top = 29
  end
end
