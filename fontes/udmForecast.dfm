object dmForecast: TdmForecast
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 357
  Top = 222
  Height = 292
  Width = 762
  object dsForecast: TDataSource
    DataSet = qForecast
    Left = 108
    Top = 19
  end
  object qForecast: TQuery
    AfterInsert = qForecastAfterInsert
    BeforePost = qForecastBeforePost
    AfterPost = qForecastAfterPost
    AfterScroll = qForecastAfterScroll
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMFORECAST'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '  AND IDCRMFORECAST = :IDCRMFORECAST')
    Left = 108
    Top = 75
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMFORECAST'
        ParamType = ptInput
      end>
    object qForecastIDCRMFORECAST: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMFORECAST'
      Origin = 'BD.CRMFORECAST.IDCRMFORECAST'
    end
    object qForecastCODCOLIGADA: TIntegerField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFORECAST.CODCOLIGADA'
    end
    object qForecastIDCRMCOLABORADOR: TIntegerField
      Tag = 1
      DisplayLabel = 'Colaborador'
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMFORECAST.IDCRMCOLABORADOR'
    end
    object qForecastIDCRMCLIENTE: TIntegerField
      Tag = 1
      DisplayLabel = 'Prospect'
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMFORECAST.IDCRMCLIENTE'
    end
    object qForecastIDCRMPRODUTO: TIntegerField
      Tag = 1
      DisplayLabel = 'Produto'
      FieldName = 'IDCRMPRODUTO'
      Origin = 'BD.CRMFORECAST.IDCRMPRODUTO'
    end
    object qForecastNOMECONTATO: TStringField
      Tag = 1
      DisplayLabel = 'Contato'
      FieldName = 'NOMECONTATO'
      Origin = 'BD.CRMFORECAST.NOMECONTATO'
      FixedChar = True
      Size = 100
    end
    object qForecastNOMEDECISOR: TStringField
      Tag = 1
      DisplayLabel = 'Decisor'
      FieldName = 'NOMEDECISOR'
      Origin = 'BD.CRMFORECAST.NOMEDECISOR'
      FixedChar = True
      Size = 100
    end
    object qForecastTIPO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Origin = 'BD.CRMFORECAST.TIPO'
      FixedChar = True
      Size = 1
    end
    object qForecastMESPREVISAOFECHAMENTO: TSmallintField
      Tag = 1
      DisplayLabel = 'M'#234's Previs'#227'o Fechamento'
      FieldName = 'MESPREVISAOFECHAMENTO'
      Origin = 'BD.CRMFORECAST.MESPREVISAOFECHAMENTO'
    end
    object qForecastANOPREVISAOFECHAMENTO: TIntegerField
      Tag = 1
      DisplayLabel = 'Ano Previs'#227'o Fechamento'
      FieldName = 'ANOPREVISAOFECHAMENTO'
      Origin = 'BD.CRMFORECAST.ANOPREVISAOFECHAMENTO'
    end
    object qForecastOBSERVACAO: TStringField
      Tag = 1
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBSERVACAO'
      Origin = 'BD.CRMFORECAST.OBSERVACAO'
      FixedChar = True
      Size = 200
    end
    object qForecastUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMFORECAST.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qForecastDATACRIACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMFORECAST.DATACRIACAO'
    end
    object qForecastUSUARIOALTERACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMFORECAST.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qForecastDATAALTERACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMFORECAST.DATAALTERACAO'
    end
    object qForecastVALORHORA: TBCDField
      FieldName = 'VALORHORA'
      DisplayFormat = '###,###,##0.00'
    end
    object qForecastVALORLICENCA: TBCDField
      FieldName = 'VALORLICENCA'
      DisplayFormat = '###,###,##0.00'
    end
    object qForecastVALORMANUTENCAO: TBCDField
      FieldName = 'VALORMANUTENCAO'
      DisplayFormat = '###,###,##0.00'
    end
    object qForecastDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMFORECAST.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qForecastIMPOSTO: TIntegerField
      Tag = 1
      DisplayLabel = 'Imposto'
      FieldName = 'IMPOSTO'
      Origin = 'BD.CRMFORECAST.IMPOSTO'
    end
  end
  object dsItem: TDataSource
    DataSet = qItem
    Left = 108
    Top = 147
  end
  object qItem: TQuery
    AfterInsert = qItemAfterInsert
    BeforePost = qItemBeforePost
    AfterPost = qItemAfterPost
    AfterDelete = qItemAfterDelete
    OnCalcFields = qItemCalcFields
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *  '
      '   FROM CRMFORECASTITEM'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '   AND IDCRMFORECAST = :IDCRMFORECAST'
      '   AND IDCRMFORECASTITEM = :IDCRMFORECASTITEM')
    Left = 108
    Top = 203
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMFORECAST'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMFORECASTITEM'
        ParamType = ptInput
      end>
    object qItemCODCOLIGADA: TIntegerField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFORECASTITEM.CODCOLIGADA'
    end
    object qItemIDCRMFORECAST: TIntegerField
      DisplayLabel = 'Forecast'
      FieldName = 'IDCRMFORECAST'
      Origin = 'BD.CRMFORECASTITEM.IDCRMFORECAST'
    end
    object qItemIDCRMFORECASTITEM: TIntegerField
      DisplayLabel = 'Item'
      FieldName = 'IDCRMFORECASTITEM'
      Origin = 'BD.CRMFORECASTITEM.IDCRMFORECASTITEM'
    end
    object qItemIDHABILIDADE: TStringField
      DisplayLabel = 'Habilidade'
      FieldName = 'IDHABILIDADE'
      Origin = 'BD.CRMFORECASTITEM.IDHABILIDADE'
      FixedChar = True
      Size = 10
    end
    object qItemIDCRMFILIAL: TIntegerField
      DisplayLabel = 'Filial'
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMFORECASTITEM.IDCRMFILIAL'
    end
    object qItemQTDEHORAS: TBCDField
      DisplayLabel = 'Qtde. Horas'
      FieldName = 'QTDEHORAS'
    end
    object qItemUSUARIOCRIACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMFORECASTITEM.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qItemDATACRIACAO: TDateTimeField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMFORECASTITEM.DATACRIACAO'
    end
    object qItemUSUARIOALTERACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMFORECASTITEM.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qItemDATAALTERACAO: TDateTimeField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMFORECASTITEM.DATAALTERACAO'
    end
    object qItemTOTALITEM: TBCDField
      DisplayLabel = 'Total Item'
      FieldKind = fkCalculated
      FieldName = 'TOTALITEM'
      DisplayFormat = '###,###,##0.00'
      Size = 6
      Calculated = True
    end
  end
  object dsEnvioProposta: TDataSource
    DataSet = qEnvioProposta
    Left = 212
    Top = 147
  end
  object qEnvioProposta: TQuery
    AfterInsert = qEnvioPropostaAfterInsert
    BeforePost = qEnvioPropostaBeforePost
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT *  '
      '   FROM CRMFORECASTENVIOPROPOSTA'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '   AND IDCRMFORECAST = :IDCRMFORECAST')
    Left = 212
    Top = 203
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMFORECAST'
        ParamType = ptInput
      end>
    object qEnvioPropostaCODCOLIGADA: TIntegerField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFORECASTENVIOPROPOSTA.CODCOLIGADA'
    end
    object qEnvioPropostaIDCRMFORECAST: TIntegerField
      DisplayLabel = 'Forecast'
      FieldName = 'IDCRMFORECAST'
      Origin = 'BD.CRMFORECASTENVIOPROPOSTA.IDCRMFORECAST'
    end
    object qEnvioPropostaIDCRMENVIOPROPOSTA: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMENVIOPROPOSTA'
      Origin = 'BD.CRMFORECASTENVIOPROPOSTA.IDCRMENVIOPROPOSTA'
    end
    object qEnvioPropostaOBSERVACAO: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBSERVACAO'
      Origin = 'BD.CRMFORECASTENVIOPROPOSTA.OBSERVACAO'
      FixedChar = True
      Size = 100
    end
    object qEnvioPropostaDATA: TDateTimeField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
      Origin = 'BD.CRMFORECASTENVIOPROPOSTA.DATA'
    end
    object qEnvioPropostaNUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NUMERO'
      Origin = 'BD.CRMFORECASTENVIOPROPOSTA.NUMERO'
      FixedChar = True
      Size = 10
    end
    object qEnvioPropostaUSUARIOCRIACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMFORECASTENVIOPROPOSTA.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qEnvioPropostaDATACRIACAO: TDateTimeField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMFORECASTENVIOPROPOSTA.DATACRIACAO'
    end
    object qEnvioPropostaUSUARIOALTERACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMFORECASTENVIOPROPOSTA.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qEnvioPropostaDATAALTERACAO: TDateTimeField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMFORECASTENVIOPROPOSTA.DATAALTERACAO'
    end
    object qEnvioPropostaEMAIL: TStringField
      DisplayLabel = 'E-mail'
      FieldName = 'EMAIL'
      Origin = 'BD.CRMFORECASTENVIOPROPOSTA.EMAIL'
      FixedChar = True
      Size = 100
    end
  end
  object dsProduto: TDataSource
    DataSet = qProduto
    Left = 340
    Top = 19
  end
  object qProduto: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDCRMPRODUTO, DESCRICAO FROM CRMPRODUTO'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND ISNULL(ATIVO, '#39'N'#39') = '#39'S'#39)
    Left = 340
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qProdutoIDCRMPRODUTO: TIntegerField
      FieldName = 'IDCRMPRODUTO'
    end
    object qProdutoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
  object dsColaborador: TDataSource
    DataSet = qColaborador
    Left = 420
    Top = 19
  end
  object qColaborador: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDCRMCOLABORADOR, NOME FROM CRMCOLABORADOR'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '     AND ATIVO = '#39'S'#39
      'ORDER BY NOME')
    Left = 420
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
    object qColaboradorNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object qCliente: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDCRMCLIENTE, NOME'
      '  FROM CRMCLIENTE'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      ' ORDER BY NOME')
    Left = 511
    Top = 66
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qClienteIDCRMCLIENTE: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMCLIENTE.IDCRMCLIENTE'
    end
    object qClienteNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMCLIENTE.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsCliente: TDataSource
    DataSet = qCliente
    Left = 511
    Top = 18
  end
  object dsHabilidade: TDataSource
    DataSet = qHabilidade
    Left = 591
    Top = 18
  end
  object qHabilidade: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDHABILIDADE, DESCRICAO'
      '  FROM CRMHABILIDADE')
    Left = 591
    Top = 66
    object qHabilidadeIDHABILIDADE: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDHABILIDADE'
      Origin = 'BD.CRMHABILIDADE.IDHABILIDADE'
      FixedChar = True
      Size = 10
    end
    object qHabilidadeDESCRICAO: TStringField
      DisplayLabel = 'Habilidade'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMHABILIDADE.DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
  object dsFilial: TDataSource
    DataSet = qFilial
    Left = 663
    Top = 18
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDCRMFILIAL, NOME '
      '  FROM CRMFILIAL'
      '  WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 663
    Top = 74
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFilialIDCRMFILIAL: TIntegerField
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMFILIAL.IDCRMFILIAL'
    end
    object qFilialNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMFILIAL.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsTotalForecast: TDataSource
    DataSet = qTotalForecast
    Left = 204
    Top = 19
  end
  object qTotalForecast: TQuery
    AfterInsert = qItemAfterInsert
    BeforePost = qItemBeforePost
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT  ISNULL(SUM(A.QTDEHORAS),0) TOTALHORAS,'
      
        '        ISNULL((SUM(A.QTDEHORAS) * B.VALORHORA),0)  VALORTOTALHO' +
        'RAS,'
      
        '        ISNULL((SUM(A.QTDEHORAS) * B.VALORHORA) + VALORLICENCA, ' +
        '0) VALORPROPOSTA'
      'FROM CRMFORECASTITEM A, CRMFORECAST B'
      ''
      'WHERE A.CODCOLIGADA = B.CODCOLIGADA'
      '   AND A.IDCRMFORECAST = B.IDCRMFORECAST'
      '   AND A.CODCOLIGADA = :CODCOLIGADA'
      '   AND A.IDCRMFORECAST = :IDCRMFORECAST'
      'GROUP BY B.VALORHORA, VALORLICENCA')
    Left = 204
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMFORECAST'
        ParamType = ptInput
      end>
    object qTotalForecastTOTALHORAS: TBCDField
      FieldName = 'TOTALHORAS'
      DisplayFormat = '###,###,##0.00'
      Precision = 32
    end
    object qTotalForecastVALORTOTALHORAS: TBCDField
      FieldName = 'VALORTOTALHORAS'
      DisplayFormat = '###,###,##0.00'
      Precision = 32
      Size = 6
    end
    object qTotalForecastVALORPROPOSTA: TBCDField
      FieldName = 'VALORPROPOSTA'
      DisplayFormat = '###,###,##0.00'
      Precision = 32
      Size = 6
    end
  end
  object dsVisaoItem: TDataSource
    DataSet = qVisaoItem
    Left = 28
    Top = 147
  end
  object qVisaoItem: TQuery
    AfterScroll = qVisaoItemAfterScroll
    OnCalcFields = qVisaoItemCalcFields
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.*,'
      '       B.DESCRICAO HABILIDADE,'
      '       C.NOME FILIAL  '
      'FROM CRMFORECASTITEM A'
      
        'LEFT OUTER JOIN CRMHABILIDADE B ON B.IDHABILIDADE = A.IDHABILIDA' +
        'DE'
      
        'LEFT OUTER JOIN CRMFILIAL C ON C.CODCOLIGADA = A.CODCOLIGADA AND' +
        ' C.IDCRMFILIAL = A.IDCRMFILIAL '
      'WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '  AND A.IDCRMFORECAST = :IDCRMFORECAST')
    Left = 28
    Top = 203
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMFORECAST'
        ParamType = ptInput
      end>
    object qVisaoItemCODCOLIGADA: TIntegerField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
    end
    object qVisaoItemIDCRMFORECAST: TIntegerField
      DisplayLabel = 'Id Forecast'
      FieldName = 'IDCRMFORECAST'
    end
    object qVisaoItemIDCRMFORECASTITEM: TIntegerField
      DisplayLabel = 'Item'
      FieldName = 'IDCRMFORECASTITEM'
    end
    object qVisaoItemIDHABILIDADE: TStringField
      DisplayLabel = 'Id Habilidade'
      FieldName = 'IDHABILIDADE'
      FixedChar = True
      Size = 10
    end
    object qVisaoItemIDCRMFILIAL: TIntegerField
      DisplayLabel = 'Id Filial'
      FieldName = 'IDCRMFILIAL'
    end
    object qVisaoItemUSUARIOCRIACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoItemDATACRIACAO: TDateTimeField
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
    end
    object qVisaoItemUSUARIOALTERACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoItemDATAALTERACAO: TDateTimeField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object qVisaoItemHABILIDADE: TStringField
      DisplayLabel = 'Habilidade'
      FieldName = 'HABILIDADE'
      FixedChar = True
      Size = 100
    end
    object qVisaoItemFILIAL: TStringField
      DisplayLabel = 'Filial'
      FieldName = 'FILIAL'
      FixedChar = True
      Size = 100
    end
    object qVisaoItemTOTALITEM: TBCDField
      DisplayLabel = 'Total Item'
      FieldKind = fkCalculated
      FieldName = 'TOTALITEM'
      DisplayFormat = '###,###,##0.00'
      Size = 6
      Calculated = True
    end
    object qVisaoItemQTDEHORAS: TBCDField
      DisplayLabel = 'Qtde. Horas'
      FieldName = 'QTDEHORAS'
    end
  end
  object dsVisaoForecast: TDataSource
    DataSet = qVisaoForecast
    Left = 28
    Top = 19
  end
  object qVisaoForecast: TQuery
    AfterScroll = qVisaoForecastAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM ('
      ''
      'SELECT A.*,'
      '       B.NOME COLABORADOR,'
      '       C.NOME CLIENTE,'
      '       D.DESCRICAO PRODUTO,'
      '       CASE A.TIPO'
      '         WHEN 1 THEN '#39'CONSERVADOR'#39
      '         WHEN 2 THEN '#39'OTIMISTA'#39
      '         WHEN 3 THEN '#39'EM CASA'#39
      '       END DESCTIPO,'
      
        '       ISNULL((Select SUM(ISNULL(QTDEHORAS,0)) FROM CRMFORECASTI' +
        'TEM E WHERE E.CODCOLIGADA = A.CODCOLIGADA AND E.IDCRMFORECAST = ' +
        'A.IDCRMFORECAST),0) TOTALHORAS,'
      
        '       ISNULL((Select SUM(ISNULL(QTDEHORAS,0))* ISNULL(VALORHORA' +
        ',0) FROM CRMFORECASTITEM E WHERE E.CODCOLIGADA = A.CODCOLIGADA A' +
        'ND E.IDCRMFORECAST = A.IDCRMFORECAST),0) VALORTOTALHORAS,'
      
        '       ISNULL((Select SUM(ISNULL(QTDEHORAS,0))* ISNULL(VALORHORA' +
        ',0) FROM CRMFORECASTITEM E WHERE E.CODCOLIGADA = A.CODCOLIGADA A' +
        'ND E.IDCRMFORECAST = A.IDCRMFORECAST),0) + VALORLICENCA VALORPRO' +
        'POSTA'
      'FROM CRMFORECAST A'
      
        'LEFT OUTER JOIN CRMCOLABORADOR B ON B.CODCOLIGADA = A.CODCOLIGAD' +
        'A AND B.IDCRMCOLABORADOR = A.IDCRMCOLABORADOR'
      
        'LEFT OUTER JOIN CRMCLIENTE C ON C.CODCOLIGADA = A.CODCOLIGADA AN' +
        'D C.IDCRMCLIENTE = A.IDCRMCLIENTE'
      
        'LEFT OUTER JOIN CRMPRODUTO D ON D.CODCOLIGADA = A.CODCOLIGADA AN' +
        'D D.IDCRMPRODUTO = A.IDCRMPRODUTO'
      ') X'
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 28
    Top = 75
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qVisaoForecastIDCRMFORECAST: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMFORECAST'
    end
    object qVisaoForecastCODCOLIGADA: TIntegerField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
    end
    object qVisaoForecastIDCRMCOLABORADOR: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Colaborador'
      FieldName = 'IDCRMCOLABORADOR'
    end
    object qVisaoForecastIDCRMCLIENTE: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Prospect'
      FieldName = 'IDCRMCLIENTE'
    end
    object qVisaoForecastIDCRMPRODUTO: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Produto'
      FieldName = 'IDCRMPRODUTO'
    end
    object qVisaoForecastNOMECONTATO: TStringField
      Tag = 1
      DisplayLabel = 'Contato'
      FieldName = 'NOMECONTATO'
      FixedChar = True
      Size = 100
    end
    object qVisaoForecastNOMEDECISOR: TStringField
      Tag = 1
      DisplayLabel = 'Decisor'
      FieldName = 'NOMEDECISOR'
      FixedChar = True
      Size = 100
    end
    object qVisaoForecastTIPO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Tipo'
      FieldName = 'TIPO'
      FixedChar = True
      Size = 1
    end
    object qVisaoForecastMESPREVISAOFECHAMENTO: TSmallintField
      Tag = 1
      DisplayLabel = 'M'#234's Previs'#227'o Fechamento'
      FieldName = 'MESPREVISAOFECHAMENTO'
    end
    object qVisaoForecastANOPREVISAOFECHAMENTO: TIntegerField
      Tag = 1
      DisplayLabel = 'Ano Previs'#227'o Fechamento'
      FieldName = 'ANOPREVISAOFECHAMENTO'
    end
    object qVisaoForecastOBSERVACAO: TStringField
      Tag = 1
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBSERVACAO'
      FixedChar = True
      Size = 200
    end
    object qVisaoForecastUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoForecastDATACRIACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
    end
    object qVisaoForecastUSUARIOALTERACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoForecastDATAALTERACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object qVisaoForecastDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qVisaoForecastIMPOSTO: TIntegerField
      Tag = 1
      DisplayLabel = 'Imposto'
      FieldName = 'IMPOSTO'
    end
    object qVisaoForecastCOLABORADOR: TStringField
      Tag = 1
      DisplayLabel = 'Colaborador'
      FieldName = 'COLABORADOR'
      FixedChar = True
      Size = 100
    end
    object qVisaoForecastCLIENTE: TStringField
      Tag = 1
      DisplayLabel = 'Prospect'
      FieldName = 'CLIENTE'
      FixedChar = True
      Size = 100
    end
    object qVisaoForecastPRODUTO: TStringField
      Tag = 1
      DisplayLabel = 'Produto'
      FieldName = 'PRODUTO'
      FixedChar = True
      Size = 100
    end
    object qVisaoForecastDESCTIPO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'DESCTIPO'
      FixedChar = True
      Size = 11
    end
    object qVisaoForecastVALORHORA: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Hora'
      FieldName = 'VALORHORA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoForecastVALORLICENCA: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Licen'#231'a'
      FieldName = 'VALORLICENCA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoForecastVALORMANUTENCAO: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Manuten'#231#227'o'
      FieldName = 'VALORMANUTENCAO'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoForecastTOTALHORAS: TBCDField
      Tag = 1
      DisplayLabel = 'Total Horas'
      FieldName = 'TOTALHORAS'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoForecastVALORTOTALHORAS: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Total Horas'
      FieldName = 'VALORTOTALHORAS'
      DisplayFormat = '###,###,##0.00'
      Precision = 32
      Size = 6
    end
    object qVisaoForecastVALORPROPOSTA: TBCDField
      Tag = 1
      DisplayLabel = 'Valor Proposta'
      FieldName = 'VALORPROPOSTA'
      DisplayFormat = '###,###,##0.00'
      Precision = 32
      Size = 6
    end
  end
  object dsVisaoCliente: TDataSource
    DataSet = qVisaoCliente
    Left = 343
    Top = 138
  end
  object qVisaoCliente: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDCRMCLIENTE, NOME'
      '  FROM CRMCLIENTE'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      ' ORDER BY NOME')
    Left = 343
    Top = 186
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMCLIENTE.IDCRMCLIENTE'
    end
    object StringField1: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMCLIENTE.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsTotalGeral: TDataSource
    DataSet = qTotalGeral
    Left = 524
    Top = 195
  end
  object qTotalGeral: TQuery
    AfterInsert = qItemAfterInsert
    BeforePost = qItemBeforePost
    DatabaseName = 'BD'
    Left = 452
    Top = 200
    object qTotalGeralTOTALHORAS: TBCDField
      DisplayLabel = 'Total Horas'
      FieldName = 'TOTALHORAS'
      DisplayFormat = '###,###,##0.00'
    end
    object qTotalGeralVALORTOTAL: TBCDField
      DisplayLabel = 'Valor Total Horas'
      FieldName = 'VALORTOTAL'
      DisplayFormat = '###,###,##0.00'
      Size = 6
    end
    object qTotalGeralTOTALICENCA: TBCDField
      DisplayLabel = 'Valor Total Licen'#231'a'
      FieldName = 'TOTALICENCA'
      DisplayFormat = '###,###,##0.00'
    end
    object qTotalGeralTOTALMANUTENCAO: TBCDField
      DisplayLabel = 'Valor Total Manutencao'
      FieldName = 'TOTALMANUTENCAO'
      DisplayFormat = '###,###,##0.00'
    end
    object qTotalGeralTOTALPROPOSTA: TBCDField
      DisplayLabel = 'Valor Total Proposta'
      FieldName = 'TOTALPROPOSTA'
      DisplayFormat = '###,###,##0.00'
      Size = 6
    end
  end
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 640
    Top = 164
  end
  object qAux2: TQuery
    DatabaseName = 'BD'
    Left = 696
    Top = 164
  end
end
