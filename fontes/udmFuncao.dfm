object dmFuncao: TdmFuncao
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 398
  Top = 348
  Height = 166
  Width = 171
  object qFuncao: TQuery
    AfterInsert = qFuncaoAfterInsert
    BeforePost = qFuncaoBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMFUNCAO'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 52
    Top = 64
    object qFuncaoIDCRMFUNCAO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMFUNCAO'
      Origin = 'BD.CRMFUNCAO.IDCRMFUNCAO'
    end
    object qFuncaoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFUNCAO.CODCOLIGADA'
    end
    object qFuncaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMFUNCAO.DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
  object dsFuncao: TDataSource
    DataSet = qFuncao
    Left = 52
    Top = 16
  end
end
