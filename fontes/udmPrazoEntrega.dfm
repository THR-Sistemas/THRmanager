object dmPrazoEntrega: TdmPrazoEntrega
  OldCreateOrder = False
  Left = 193
  Top = 110
  Height = 184
  Width = 207
  object qPrazoEntrega: TQuery
    AfterInsert = qPrazoEntregaAfterInsert
    BeforePost = qPrazoEntregaBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMPRAZOENTREGA WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 77
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qPrazoEntregaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMPRAZOENTREGA.CODCOLIGADA'
    end
    object qPrazoEntregaIDCRMPRAZOENTREGA: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMPRAZOENTREGA'
      Origin = 'BD.CRMPRAZOENTREGA.IDCRMPRAZOENTREGA'
    end
    object qPrazoEntregaDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMPRAZOENTREGA.DESCRICAO'
      FixedChar = True
      Size = 75
    end
    object qPrazoEntregaATIVO: TStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Origin = 'BD.CRMPRAZOENTREGA.ATIVO'
      FixedChar = True
      Size = 1
    end
    object qPrazoEntregaUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMPRAZOENTREGA.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qPrazoEntregaDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMPRAZOENTREGA.DATACRIACAO'
    end
    object qPrazoEntregaUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMPRAZOENTREGA.USUARIOALTERACAO'
      FixedChar = True
      Size = 40
    end
    object qPrazoEntregaDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMPRAZOENTREGA.DATAALTERACAO'
    end
  end
  object dsPrazoEntrega: TDataSource
    DataSet = qPrazoEntrega
    Left = 76
    Top = 24
  end
end
