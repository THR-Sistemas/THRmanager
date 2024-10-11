object dmTabelaComissao: TdmTabelaComissao
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 193
  Top = 110
  Height = 200
  Width = 618
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 136
    Top = 51
  end
  object qTabelaComissao: TQuery
    AfterInsert = qTabelaComissaoAfterInsert
    BeforePost = qTabelaComissaoBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMTABELA'
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 52
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTabelaComissaoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMTABELA.CODCOLIGADA'
    end
    object qTabelaComissaoIDCRMTABELA: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMTABELA'
      Origin = 'BD.CRMTABELA.IDCRMTABELA'
    end
    object qTabelaComissaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMTABELA.DESCRICAO'
      FixedChar = True
      Size = 50
    end
    object qTabelaComissaoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMTABELA.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qTabelaComissaoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMTABELA.DATACRIACAO'
    end
    object qTabelaComissaoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMTABELA.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qTabelaComissaoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMTABELA.DATAALTERACAO'
    end
    object qTabelaComissaoATIVA: TStringField
      Tag = 2
      DisplayLabel = 'Ativa'
      FieldName = 'ATIVA'
      Origin = 'BD.CRMTABELA.ATIVA'
      FixedChar = True
      Size = 1
    end
    object qTabelaComissaoFREELANCER: TStringField
      Tag = 1
      DisplayLabel = 'Freelancer'
      FieldName = 'FREELANCER'
      Origin = 'BD.CRMTABELA.FREELANCER'
      FixedChar = True
      Size = 1
    end
  end
  object dsTabelaComissao: TDataSource
    DataSet = qTabelaComissao
    OnDataChange = dsTabelaComissaoDataChange
    Left = 52
    Top = 19
  end
  object qVisaoTabelaColaborador: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.IDCRMCOLABORADOR,'
      '       B.NOME, '
      '       A.CODCOLIGADA,'
      '       A.IDCRMTABELA'
      '  FROM CRMTABELACOLABORADOR A,'
      '       CRMCOLABORADOR B'
      'WHERE A.CODCOLIGADA = B.CODCOLIGADA'
      '  AND A.IDCRMCOLABORADOR = B.IDCRMCOLABORADOR'
      '  AND A.CODCOLIGADA = :CODCOLIGADA'
      '  AND A.IDCRMTABELA = :IDCRMTABELA')
    Left = 236
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMTABELA'
        ParamType = ptInput
      end>
    object qVisaoTabelaColaboradorIDCRMCOLABORADOR: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMTABELACOLABORADOR.IDCRMCOLABORADOR'
    end
    object qVisaoTabelaColaboradorNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
    object qVisaoTabelaColaboradorCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMTABELACOLABORADOR.CODCOLIGADA'
    end
    object qVisaoTabelaColaboradorIDCRMTABELA: TIntegerField
      FieldName = 'IDCRMTABELA'
      Origin = 'BD.CRMTABELACOLABORADOR.IDCRMTABELA'
    end
  end
  object dsVisaoTabelaColaborador: TDataSource
    DataSet = qVisaoTabelaColaborador
    Left = 236
    Top = 19
  end
  object qColaborador: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMCOLABORADOR'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '      AND ISNULL(COMISSIONADO, '#39'N'#39') = '#39'S'#39)
    Left = 540
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qColaboradorIDCRMCOLABORADOR: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMCOLABORADOR.IDCRMCOLABORADOR'
    end
    object qColaboradorCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCOLABORADOR.CODCOLIGADA'
    end
    object qColaboradorNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
    object qColaboradorTIPOPESSOA: TStringField
      FieldName = 'TIPOPESSOA'
      Origin = 'BD.CRMCOLABORADOR.TIPOPESSOA'
      FixedChar = True
      Size = 1
    end
    object qColaboradorCNPJCPF: TStringField
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCOLABORADOR.CNPJCPF'
      FixedChar = True
    end
    object qColaboradorTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCOLABORADOR.TELEFONE'
      FixedChar = True
    end
    object qColaboradorDATAADMISSAO: TDateTimeField
      FieldName = 'DATAADMISSAO'
      Origin = 'BD.CRMCOLABORADOR.DATAADMISSAO'
    end
    object qColaboradorCOMISSIONADO: TStringField
      FieldName = 'COMISSIONADO'
      Origin = 'BD.CRMCOLABORADOR.COMISSIONADO'
      FixedChar = True
      Size = 1
    end
    object qColaboradorSALARIOFIXO: TFloatField
      FieldName = 'SALARIOFIXO'
      Origin = 'BD.CRMCOLABORADOR.SALARIOFIXO'
    end
    object qColaboradorVALORREPASSEKM: TFloatField
      FieldName = 'VALORREPASSEKM'
      Origin = 'BD.CRMCOLABORADOR.VALORREPASSEKM'
    end
    object qColaboradorIDCRMFUNCAO: TIntegerField
      FieldName = 'IDCRMFUNCAO'
      Origin = 'BD.CRMCOLABORADOR.IDCRMFUNCAO'
    end
    object qColaboradorUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qColaboradorDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCOLABORADOR.DATACRIACAO'
    end
    object qColaboradorUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qColaboradorDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.DATAALTERACAO'
    end
  end
  object dsColaborador: TDataSource
    DataSet = qColaborador
    Left = 540
    Top = 19
  end
  object qFaixa: TQuery
    AfterInsert = qFaixaAfterInsert
    BeforePost = qFaixaBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      
        'SELECT * FROM CRMTABELAFAIXA WHERE CODCOLIGADA = :CODCOLIGADA AN' +
        'D IDCRMTABELA = :IDCRMTABELA ORDER BY FAIXAINICIAL, VALORCOMISSA' +
        'O')
    Left = 340
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMTABELA'
        ParamType = ptInput
      end>
    object qFaixaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMTABELAFAIXA.CODCOLIGADA'
    end
    object qFaixaIDCRMTABELAFAIXA: TIntegerField
      FieldName = 'IDCRMTABELAFAIXA'
      Origin = 'BD.CRMTABELAFAIXA.IDCRMTABELAFAIXA'
    end
    object qFaixaIDCRMTABELA: TIntegerField
      FieldName = 'IDCRMTABELA'
      Origin = 'BD.CRMTABELAFAIXA.IDCRMTABELA'
    end
    object qFaixaFAIXAINICIAL: TFloatField
      FieldName = 'FAIXAINICIAL'
      Origin = 'BD.CRMTABELAFAIXA.FAIXAINICIAL'
      DisplayFormat = '0'
    end
    object qFaixaFAIXAFINAL: TFloatField
      FieldName = 'FAIXAFINAL'
      Origin = 'BD.CRMTABELAFAIXA.FAIXAFINAL'
      DisplayFormat = '0'
    end
    object qFaixaVALORCOMISSAO: TFloatField
      FieldName = 'VALORCOMISSAO'
      Origin = 'BD.CRMTABELAFAIXA.VALORCOMISSAO'
      DisplayFormat = '###,###,##0.00'
    end
  end
  object dsFaixa: TDataSource
    DataSet = qFaixa
    Left = 340
    Top = 19
  end
end
