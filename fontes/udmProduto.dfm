object dmProduto: TdmProduto
  OldCreateOrder = False
  Left = 193
  Top = 113
  Height = 186
  Width = 194
  object qProduto: TQuery
    AfterInsert = qProdutoAfterInsert
    BeforePost = qProdutoBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMPRODUTO '
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 76
    Top = 77
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qProdutoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMPRODUTO.CODCOLIGADA'
    end
    object qProdutoIDCRMPRODUTO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMPRODUTO'
      Origin = 'BD.CRMPRODUTO.IDCRMPRODUTO'
    end
    object qProdutoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMPRODUTO.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qProdutoATIVO: TStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Origin = 'BD.CRMPRODUTO.ATIVO'
      FixedChar = True
      Size = 1
    end
    object qProdutoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMPRODUTO.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qProdutoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMPRODUTO.DATACRIACAO'
    end
    object qProdutoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMPRODUTO.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qProdutoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMPRODUTO.DATAALTERACAO'
    end
  end
  object dsProduto: TDataSource
    DataSet = qProduto
    Left = 76
    Top = 29
  end
end
