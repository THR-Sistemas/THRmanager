object dmContaCaixa: TdmContaCaixa
  OldCreateOrder = False
  Left = 193
  Top = 110
  Height = 184
  Width = 207
  object qContaCaixa: TQuery
    AfterInsert = qContaCaixaAfterInsert
    BeforePost = qContaCaixaBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMCONTACAIXA WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 77
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qContaCaixaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCONTACAIXA.CODCOLIGADA'
    end
    object qContaCaixaIDCRMCONTACAIXA: TIntegerField
      Tag = 1
      DisplayLabel = 'Id'
      FieldName = 'IDCRMCONTACAIXA'
      Origin = 'BD.CRMCONTACAIXA.IDCRMCONTACAIXA'
    end
    object qContaCaixaDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMCONTACAIXA.DESCRICAO'
      FixedChar = True
      Size = 50
    end
    object qContaCaixaBANCO: TStringField
      Tag = 1
      DisplayLabel = 'Banco'
      FieldName = 'BANCO'
      Origin = 'BD.CRMCONTACAIXA.BANCO'
      FixedChar = True
      Size = 25
    end
    object qContaCaixaAGENCIA: TStringField
      Tag = 1
      DisplayLabel = 'Ag'#234'ncia'
      FieldName = 'AGENCIA'
      Origin = 'BD.CRMCONTACAIXA.AGENCIA'
      FixedChar = True
      Size = 25
    end
    object qContaCaixaCONTA: TStringField
      Tag = 1
      DisplayLabel = 'Conta'
      FieldName = 'CONTA'
      Origin = 'BD.CRMCONTACAIXA.CONTA'
      FixedChar = True
      Size = 25
    end
    object qContaCaixaCNPJ: TStringField
      Tag = 1
      DisplayLabel = 'CPF / CNPJ'
      FieldName = 'CNPJ'
      Origin = 'BD.CRMCONTACAIXA.CNPJ'
      FixedChar = True
      Size = 25
    end
    object qContaCaixaUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCONTACAIXA.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qContaCaixaDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCONTACAIXA.DATACRIACAO'
    end
    object qContaCaixaUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCONTACAIXA.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qContaCaixaDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCONTACAIXA.DATAALTERACAO'
    end
    object qContaCaixaDATABASECC: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Base'
      FieldName = 'DATABASECC'
      Origin = 'BD.CRMCONTACAIXA.DATABASECC'
    end
    object qContaCaixaSALDOINICIAL: TFloatField
      Tag = 1
      DisplayLabel = 'Saldo Inicial'
      FieldName = 'SALDOINICIAL'
      Origin = 'BD.CRMCONTACAIXA.SALDOINICIAL'
      DisplayFormat = '###,###,##0.00'
    end
    object qContaCaixaSALDONAOCOMPENSADO: TFloatField
      Tag = 1
      DisplayLabel = 'Saldo N'#227'o Compensado'
      FieldName = 'SALDONAOCOMPENSADO'
      Origin = 'BD.CRMCONTACAIXA.SALDONAOCOMPENSADO'
      DisplayFormat = '###,###,##0.00'
    end
    object qContaCaixaSALDOINSTANTANEO: TFloatField
      Tag = 1
      DisplayLabel = 'Saldo Instant'#226'neo'
      FieldName = 'SALDOINSTANTANEO'
      Origin = 'BD.CRMCONTACAIXA.SALDOINSTANTANEO'
      DisplayFormat = '###,###,##0.00'
    end
    object qContaCaixaFLAGATIVO: TStringField
      FieldName = 'FLAGATIVO'
      Origin = 'BD.CRMCONTACAIXA.FLAGATIVO'
      FixedChar = True
      Size = 1
    end
  end
  object dsContaCaixa: TDataSource
    DataSet = qContaCaixa
    Left = 76
    Top = 24
  end
end
