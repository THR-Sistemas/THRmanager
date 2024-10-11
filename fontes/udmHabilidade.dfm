object dmHabilidade: TdmHabilidade
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 228
  Top = 139
  Height = 150
  Width = 215
  object qVisaoHabilidade: TQuery
    AfterScroll = qVisaoHabilidadeAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDHABILIDADE, DESCRICAO'
      'FROM CRMHABILIDADE')
    Left = 36
    Top = 59
    object qVisaoHabilidadeIDHABILIDADE: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDHABILIDADE'
      Origin = 'BD.CRMHABILIDADE.IDHABILIDADE'
      FixedChar = True
      Size = 10
    end
    object qVisaoHabilidadeDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMHABILIDADE.DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
  object dsVisaoHabilidade: TDataSource
    DataSet = qVisaoHabilidade
    Left = 36
    Top = 11
  end
  object dsHabilidade: TDataSource
    DataSet = qHabilidade
    Left = 132
    Top = 11
  end
  object qHabilidade: TQuery
    AfterInsert = qHabilidadeAfterInsert
    BeforePost = qHabilidadeBeforePost
    AfterScroll = qHabilidadeAfterScroll
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMHABILIDADE')
    Left = 132
    Top = 59
    object qHabilidadeIDHABILIDADE: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDHABILIDADE'
      Origin = 'BD.CRMHABILIDADE.IDHABILIDADE'
      FixedChar = True
      Size = 10
    end
    object qHabilidadeDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMHABILIDADE.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qHabilidadeUSUARIOCRIACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMHABILIDADE.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qHabilidadeDATACRIACAO: TDateTimeField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMHABILIDADE.DATACRIACAO'
    end
    object qHabilidadeUSUARIOALTERACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMHABILIDADE.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qHabilidadeDATAALTERACAO: TDateTimeField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMHABILIDADE.DATAALTERACAO'
    end
  end
end
