object dmEnvioMalaDireta: TdmEnvioMalaDireta
  OldCreateOrder = False
  Left = 193
  Top = 110
  Height = 175
  Width = 634
  object qEnvioMalaDireta: TQuery
    AfterInsert = qEnvioMalaDiretaAfterInsert
    BeforePost = qEnvioMalaDiretaBeforePost
    AfterScroll = qEnvioMalaDiretaAfterScroll
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMENVIOMALADIRETA '
      'WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 53
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qEnvioMalaDiretaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMENVIOMALADIRETA.CODCOLIGADA'
    end
    object qEnvioMalaDiretaIDCRMENVIOMALADIRETA: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMENVIOMALADIRETA'
      Origin = 'BD.CRMENVIOMALADIRETA.IDCRMENVIOMALADIRETA'
    end
    object qEnvioMalaDiretaASSUNTO: TStringField
      FieldName = 'ASSUNTO'
      Origin = 'BD.CRMENVIOMALADIRETA.ASSUNTO'
      FixedChar = True
      Size = 30
    end
    object qEnvioMalaDiretaTEXTOCORPO: TMemoField
      FieldName = 'TEXTOCORPO'
      Origin = 'BD.CRMENVIOMALADIRETA.TEXTOCORPO'
      BlobType = ftMemo
    end
    object qEnvioMalaDiretaTEXTORODAPE: TMemoField
      FieldName = 'TEXTORODAPE'
      Origin = 'BD.CRMENVIOMALADIRETA.TEXTORODAPE'
      BlobType = ftMemo
    end
    object qEnvioMalaDiretaIMAGEMCORPO: TBlobField
      FieldName = 'IMAGEMCORPO'
      Origin = 'BD.CRMENVIOMALADIRETA.IMAGEMCORPO'
    end
    object qEnvioMalaDiretaIMAGEMRODAPE: TBlobField
      FieldName = 'IMAGEMRODAPE'
      Origin = 'BD.CRMENVIOMALADIRETA.IMAGEMRODAPE'
    end
    object qEnvioMalaDiretaFLAGENVIO: TStringField
      Tag = 1
      DisplayLabel = 'Enviada'
      FieldName = 'FLAGENVIO'
      Origin = 'BD.CRMENVIOMALADIRETA.FLAGENVIO'
      FixedChar = True
      Size = 1
    end
    object qEnvioMalaDiretaUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMENVIOMALADIRETA.USUARIOCRIACAO'
      FixedChar = True
      Size = 45
    end
    object qEnvioMalaDiretaDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMENVIOMALADIRETA.DATACRIACAO'
    end
    object qEnvioMalaDiretaUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMENVIOMALADIRETA.USUARIOALTERACAO'
      FixedChar = True
      Size = 45
    end
    object qEnvioMalaDiretaDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMENVIOMALADIRETA.DATAALTERACAO'
    end
    object qEnvioMalaDiretaUSUARIOENVIO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Envio'
      FieldName = 'USUARIOENVIO'
      Origin = 'BD.CRMENVIOMALADIRETA.USUARIOENVIO'
      FixedChar = True
      Size = 45
    end
    object qEnvioMalaDiretaDATAENVIO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Envio'
      FieldName = 'DATAENVIO'
      Origin = 'BD.CRMENVIOMALADIRETA.DATAENVIO'
    end
    object qEnvioMalaDiretaDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMENVIOMALADIRETA.DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
  object dsEnvioMalaDireta: TDataSource
    DataSet = qEnvioMalaDireta
    Left = 52
    Top = 24
  end
  object qCliente: TQuery
    AfterOpen = qClienteAfterOpen
    AfterScroll = qClienteAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.*,'
      '       B.NOMEAGENDA,'
      '       B.NOME,'
      '       B.CIDADE,'
      '       B.ESTADO '
      '  FROM CRMENVIOMALADIRETAITEM A,'
      '       CRMCLIENTE B'
      ' WHERE ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0))'
      '   AND A.IDCRMCLIENTE = B.IDCRMCLIENTE'
      '   AND A.CODCOLIGADA = :CODCOLIGADA'
      '   AND A.IDCRMENVIOMALADIRETA = :IDCRMENVIOMALADIRETA')
    Left = 133
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMENVIOMALADIRETA'
        ParamType = ptUnknown
      end>
    object qClienteCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMENVIOMALADIRETAITEM.CODCOLIGADA'
    end
    object qClienteIDCRMENVIOMALADIRETA: TIntegerField
      FieldName = 'IDCRMENVIOMALADIRETA'
      Origin = 'BD.CRMENVIOMALADIRETAITEM.IDCRMENVIOMALADIRETA'
    end
    object qClienteIDCRMCLIENTE: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMCLIENTE'
      Origin = 'BD.CRMENVIOMALADIRETAITEM.IDCRMCLIENTE'
    end
    object qClienteFLAGENVIO: TStringField
      FieldName = 'FLAGENVIO'
      Origin = 'BD.CRMENVIOMALADIRETAITEM.FLAGENVIO'
      FixedChar = True
      Size = 1
    end
    object qClienteNOMEAGENDA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Agenda'
      FieldName = 'NOMEAGENDA'
      Origin = 'BD.CRMCLIENTE.NOMEAGENDA'
      FixedChar = True
      Size = 50
    end
    object qClienteNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMCLIENTE.NOME'
      FixedChar = True
      Size = 100
    end
    object qClienteCIDADE: TStringField
      Tag = 1
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      Origin = 'BD.CRMCLIENTE.CIDADE'
      FixedChar = True
      Size = 50
    end
    object qClienteESTADO: TStringField
      Tag = 1
      DisplayLabel = 'Estado'
      FieldName = 'ESTADO'
      Origin = 'BD.CRMCLIENTE.ESTADO'
      FixedChar = True
      Size = 2
    end
  end
  object dsCliente: TDataSource
    DataSet = qCliente
    Left = 132
    Top = 24
  end
  object qDestinatarios: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.NOME,'
      '       A.EMAIL,'
      '       A.IDCRMMALADIRETA,'
      
        '       ISNULL((SELECT '#39'S'#39' FROM CRMMALADIRETAENVIADOS WHERE CODCO' +
        'LIGADA = :CODCOLIGADA AND IDCRMMALADIRETAENVIO = :IDCRMMALADIRET' +
        'AENVIO AND IDCRMMALADIRETA = A.IDCRMMALADIRETA AND IDCRMCLIENTE ' +
        '= :IDCRMCLIENTE), '#39'N'#39') ENVIADO'
      '  FROM CRMMALADIRETA A'
      ' WHERE A.CODCOLIGADA = :CODCOLIGADA '
      '   AND A.IDCRMCLIENTE = :IDCRMCLIENTE'
      '   AND A.ATIVO = '#39'S'#39)
    Left = 213
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMMALADIRETAENVIO'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCLIENTE'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCRMCLIENTE'
        ParamType = ptUnknown
      end>
    object qDestinatariosNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMMALADIRETA.NOME'
      FixedChar = True
      Size = 25
    end
    object qDestinatariosEMAIL: TStringField
      Tag = 1
      DisplayLabel = 'Email'
      FieldName = 'EMAIL'
      Origin = 'BD.CRMMALADIRETA.EMAIL'
      FixedChar = True
      Size = 50
    end
    object qDestinatariosIDCRMMALADIRETA: TIntegerField
      FieldName = 'IDCRMMALADIRETA'
      Origin = 'BD.CRMMALADIRETA.IDCRMMALADIRETA'
    end
    object qDestinatariosENVIADO: TStringField
      Tag = 1
      DisplayLabel = 'Enviado'
      FieldName = 'ENVIADO'
      FixedChar = True
      Size = 1
    end
  end
  object dsDestinatarios: TDataSource
    DataSet = qDestinatarios
    Left = 212
    Top = 24
  end
  object dsClienteCadastro: TDataSource
    DataSet = cdsClienteCadastro
    Left = 299
    Top = 24
  end
  object cdsClienteCadastro: TClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'SELECIONADO'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'CODCOLIGADA'
        DataType = ftInteger
      end
      item
        Name = 'IDCRMCLIENTE'
        DataType = ftInteger
      end
      item
        Name = 'NOME'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'CIDADE'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'ESTADO'
        DataType = ftString
        Size = 2
      end>
    IndexDefs = <
      item
        Name = 'CODIGO'
        Fields = 'IDCRMCLIENTE'
      end
      item
        Name = 'CODIGO2'
        Fields = 'IDCRMCLIENTE'
        Options = [ixDescending]
      end
      item
        Name = 'NOME'
        Fields = 'NOME'
      end
      item
        Name = 'NOME2'
        Fields = 'NOME'
        Options = [ixDescending]
      end
      item
        Name = 'CIDADE'
        Fields = 'CIDADE'
      end
      item
        Name = 'CIDADE2'
        Fields = 'CIDADE'
        Options = [ixDescending]
      end
      item
        Name = 'ESTADO'
        Fields = 'ESTADO'
      end
      item
        Name = 'ESTADO2'
        Fields = 'ESTADO'
        Options = [ixDescending]
      end>
    IndexName = 'NOME'
    Params = <>
    StoreDefs = True
    Left = 299
    Top = 72
    Data = {
      B20000009619E0BD010000001800000006000000000003000000B2000B53454C
      4543494F4E41444F01004900000001000557494454480200020014000B434F44
      434F4C494741444104000100000000000C494443524D434C49454E5445040001
      0000000000044E4F4D4501004900000001000557494454480200020032000643
      49444144450100490000000100055749445448020002001E000645535441444F
      01004900000001000557494454480200020002000000}
  end
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 397
    Top = 51
  end
end
