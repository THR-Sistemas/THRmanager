object dmTipoDocumento: TdmTipoDocumento
  OldCreateOrder = False
  Left = 193
  Top = 110
  Height = 184
  Width = 207
  object qTipoDocumento: TQuery
    AfterInsert = qTipoDocumentoAfterInsert
    BeforePost = qTipoDocumentoBeforePost
    AfterScroll = qTipoDocumentoAfterScroll
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMTIPODOCUMENTO WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 77
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTipoDocumentoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMTIPODOCUMENTO.CODCOLIGADA'
    end
    object qTipoDocumentoIDCRMTIPODOCUMENTO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMTIPODOCUMENTO'
      Origin = 'BD.CRMTIPODOCUMENTO.IDCRMTIPODOCUMENTO'
    end
    object qTipoDocumentoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMTIPODOCUMENTO.DESCRICAO'
      FixedChar = True
      Size = 50
    end
    object qTipoDocumentoATIVO: TStringField
      Tag = 1
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Origin = 'BD.CRMTIPODOCUMENTO.ATIVO'
      FixedChar = True
      Size = 1
    end
    object qTipoDocumentoTIPO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Origin = 'BD.CRMTIPODOCUMENTO.TIPO'
      FixedChar = True
      Size = 1
    end
    object qTipoDocumentoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMTIPODOCUMENTO.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qTipoDocumentoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMTIPODOCUMENTO.DATACRIACAO'
    end
    object qTipoDocumentoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMTIPODOCUMENTO.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qTipoDocumentoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMTIPODOCUMENTO.DATAALTERACAO'
    end
  end
  object dsTipoDocumento: TDataSource
    DataSet = qTipoDocumento
    Left = 76
    Top = 24
  end
end
