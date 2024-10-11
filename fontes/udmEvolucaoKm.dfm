object dmEvolucaoKm: TdmEvolucaoKm
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 193
  Top = 110
  Height = 186
  Width = 430
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 36
    Top = 51
  end
  object dsKm: TDataSource
    DataSet = cdsKm
    Left = 136
    Top = 25
  end
  object cdsKm: TClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'CODCOLIGADA'
        DataType = ftInteger
      end
      item
        Name = 'IDCRMCOLABORADOR'
        DataType = ftInteger
      end
      item
        Name = 'NOME'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'QTDKM'
        DataType = ftFloat
      end
      item
        Name = 'DATA'
        DataType = ftDate
      end>
    IndexDefs = <
      item
        Name = 'INDICE'
        Fields = 'DATA;IDCRMCOLABORADOR;QTDKM'
      end>
    IndexName = 'INDICE'
    Params = <>
    StoreDefs = True
    Left = 137
    Top = 74
    Data = {
      7B0000009619E0BD0100000018000000050000000000030000007B000B434F44
      434F4C4947414441040001000000000010494443524D434F4C41424F5241444F
      520400010000000000044E4F4D45010049000000010005574944544802000200
      3200055154444B4D0800040000000000044441544104000600000000000000}
  end
  object qColaborador: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      '  FROM CRMCOLABORADOR'
      ' WHERE CODCOLIGADA = :CODCOLIGADA'
      '       AND ATIVO = '#39'S'#39)
    Left = 321
    Top = 73
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'IDCRMCOLABORADOR'
      Origin = 'BD.CRMCOLABORADOR.IDCRMCOLABORADOR'
    end
    object IntegerField2: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMCOLABORADOR.CODCOLIGADA'
    end
    object StringField1: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMCOLABORADOR.NOME'
      FixedChar = True
      Size = 100
    end
    object StringField2: TStringField
      FieldName = 'TIPOPESSOA'
      Origin = 'BD.CRMCOLABORADOR.TIPOPESSOA'
      FixedChar = True
      Size = 1
    end
    object StringField3: TStringField
      FieldName = 'CNPJCPF'
      Origin = 'BD.CRMCOLABORADOR.CNPJCPF'
      FixedChar = True
    end
    object StringField4: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.CRMCOLABORADOR.TELEFONE'
      FixedChar = True
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATAADMISSAO'
      Origin = 'BD.CRMCOLABORADOR.DATAADMISSAO'
    end
    object StringField5: TStringField
      FieldName = 'COMISSIONADO'
      Origin = 'BD.CRMCOLABORADOR.COMISSIONADO'
      FixedChar = True
      Size = 1
    end
    object FloatField1: TFloatField
      FieldName = 'SALARIOFIXO'
      Origin = 'BD.CRMCOLABORADOR.SALARIOFIXO'
    end
    object FloatField2: TFloatField
      FieldName = 'VALORREPASSEKM'
      Origin = 'BD.CRMCOLABORADOR.VALORREPASSEKM'
    end
    object IntegerField3: TIntegerField
      FieldName = 'IDCRMFUNCAO'
      Origin = 'BD.CRMCOLABORADOR.IDCRMFUNCAO'
    end
    object StringField6: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMCOLABORADOR.DATACRIACAO'
    end
    object StringField7: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMCOLABORADOR.DATAALTERACAO'
    end
  end
  object dsColaborador: TDataSource
    DataSet = qColaborador
    Left = 321
    Top = 25
  end
  object dsKmGeral: TDataSource
    DataSet = cdsKmGeral
    Left = 224
    Top = 25
  end
  object cdsKmGeral: TClientDataSet
    Active = True
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'CODCOLIGADA'
        DataType = ftInteger
      end
      item
        Name = 'IDCRMCOLABORADOR'
        DataType = ftInteger
      end
      item
        Name = 'NOME'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'QTDKM'
        DataType = ftFloat
      end>
    IndexDefs = <
      item
        Name = 'INDICE'
        Fields = 'QTDKM;NOME'
        Options = [ixDescending]
      end>
    IndexName = 'INDICE'
    Params = <>
    StoreDefs = True
    Left = 225
    Top = 74
    Data = {
      6E0000009619E0BD0100000018000000040000000000030000006E000B434F44
      434F4C4947414441040001000000000010494443524D434F4C41424F5241444F
      520400010000000000044E4F4D45010049000000010005574944544802000200
      3200055154444B4D08000400000000000000}
  end
end
