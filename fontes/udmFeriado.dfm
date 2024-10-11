object dmFeriado: TdmFeriado
  OldCreateOrder = False
  Left = 193
  Top = 113
  Height = 186
  Width = 194
  object qFeriado: TQuery
    AfterInsert = qFeriadoAfterInsert
    BeforePost = qFeriadoBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMFERIADO')
    Left = 49
    Top = 77
    object qFeriadoDATA: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data'
      FieldName = 'DATA'
      Origin = 'BD.CRMFERIADO.DATA'
    end
    object qFeriadoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMFERIADO.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qFeriadoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMFERIADO.DATACRIACAO'
    end
    object qFeriadoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMFERIADO.USUARIOALTERACAO'
      FixedChar = True
      Size = 40
    end
    object qFeriadoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMFERIADO.DATAALTERACAO'
    end
    object qFeriadoFERIADOANUAL: TStringField
      Tag = 1
      DisplayLabel = 'Anual'
      FieldName = 'FERIADOANUAL'
      Origin = 'BD.CRMFERIADO.FERIADOANUAL'
      FixedChar = True
      Size = 1
    end
    object qFeriadoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMFERIADO.DESCRICAO'
      FixedChar = True
      Size = 50
    end
  end
  object dsFeriado: TDataSource
    DataSet = qFeriado
    Left = 49
    Top = 29
  end
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 120
    Top = 59
  end
end
