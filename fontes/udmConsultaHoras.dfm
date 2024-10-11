object dmConsultaHoras: TdmConsultaHoras
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 283
  Top = 229
  Height = 165
  Width = 277
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 32
    Top = 43
  end
  object dsHoras: TDataSource
    DataSet = cdsHoras
    Left = 116
    Top = 17
  end
  object cdsHoras: TClientDataSet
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
        Name = 'QTDHORAS'
        DataType = ftFloat
      end>
    IndexDefs = <
      item
        Name = 'INDICE'
        Fields = 'QTDHORAS;IDCRMCOLABORADOR'
        Options = [ixDescending]
      end>
    IndexName = 'INDICE'
    Params = <>
    StoreDefs = True
    Left = 117
    Top = 66
    Data = {
      710000009619E0BD01000000180000000400000000000300000071000B434F44
      434F4C4947414441040001000000000010494443524D434F4C41424F5241444F
      520400010000000000044E4F4D45010049000000010005574944544802000200
      320008515444484F52415308000400000000000000}
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMFILIAL '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '  AND ISNULL(FLAGGRAFICOHORAS, '#39'N'#39') = '#39'S'#39)
    Left = 188
    Top = 71
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDCRMFILIAL'
      Origin = 'BD.CRMFILIAL.IDCRMFILIAL'
    end
    object IntegerField2: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMFILIAL.CODCOLIGADA'
    end
    object StringField1: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMFILIAL.NOME'
      FixedChar = True
      Size = 100
    end
    object FloatField1: TFloatField
      FieldName = 'REPASSEIMPOSTO'
      Origin = 'BD.CRMFILIAL.REPASSEIMPOSTO'
    end
    object StringField2: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMFILIAL.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMFILIAL.DATACRIACAO'
    end
    object StringField3: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMFILIAL.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMFILIAL.DATAALTERACAO'
    end
  end
  object dsFilial: TDataSource
    DataSet = qFilial
    Left = 188
    Top = 19
  end
end
