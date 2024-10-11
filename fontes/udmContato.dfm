object dmContato: TdmContato
  OldCreateOrder = False
  Left = 193
  Top = 110
  Height = 184
  Width = 207
  object qContato: TQuery
    AfterInsert = qContatoAfterInsert
    BeforePost = qContatoBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMCONTATO WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 77
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qContatoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCONTATO.CODCOLIGADA'
    end
    object qContatoIDCRMCONTATO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCONTATO'
      Origin = 'BD.CRMCONTATO.IDCRMCONTATO'
    end
    object qContatoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMCONTATO.NOME'
      FixedChar = True
      Size = 100
    end
    object qContatoEMAIL: TStringField
      Tag = 1
      DisplayLabel = 'Email'
      FieldName = 'EMAIL'
      Origin = 'BD.CRMCONTATO.EMAIL'
      FixedChar = True
      Size = 100
    end
    object qContatoSKYPE: TStringField
      Tag = 1
      DisplayLabel = 'Skype'
      FieldName = 'SKYPE'
      Origin = 'BD.CRMCONTATO.SKYPE'
      FixedChar = True
      Size = 25
    end
    object qContatoIDRADIO: TStringField
      Tag = 1
      DisplayLabel = 'Id R'#225'dio'
      FieldName = 'IDRADIO'
      Origin = 'BD.CRMCONTATO.IDRADIO'
      FixedChar = True
      Size = 25
    end
    object qContatoCELULAR: TStringField
      Tag = 1
      DisplayLabel = 'Celular'
      FieldName = 'CELULAR'
      Origin = 'BD.CRMCONTATO.CELULAR'
      EditMask = '!\(99\)99999-9999;1;_'
      FixedChar = True
      Size = 15
    end
    object qContatoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCONTATO.DATACRIACAO'
    end
    object qContatoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCONTATO.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qContatoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCONTATO.DATAALTERACAO'
    end
    object qContatoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCONTATO.USUARIOALTERACAO'
      FixedChar = True
      Size = 40
    end
    object qContatoATIVO: TStringField
      Tag = 2
      DisplayLabel = 'Ativo'
      FieldName = 'ATIVO'
      Origin = 'BD.CRMCONTATO.ATIVO'
      FixedChar = True
      Size = 1
    end
  end
  object dsContato: TDataSource
    DataSet = qContato
    Left = 76
    Top = 24
  end
end
