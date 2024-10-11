object dmConsultaRepasse: TdmConsultaRepasse
  OldCreateOrder = False
  Left = 283
  Top = 229
  Height = 165
  Width = 231
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 32
    Top = 43
  end
  object dsRepasses: TDataSource
    DataSet = cdsRepasses
    Left = 132
    Top = 17
  end
  object cdsRepasses: TClientDataSet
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
        Name = 'VALOR'
        DataType = ftFloat
      end>
    IndexDefs = <
      item
        Name = 'INDICE'
        Fields = 'VALOR;IDCRMCOLABORADOR'
        Options = [ixDescending]
      end>
    IndexName = 'INDICE'
    Params = <>
    StoreDefs = True
    Left = 133
    Top = 66
    Data = {
      6E0000009619E0BD0100000018000000040000000000030000006E000B434F44
      434F4C4947414441040001000000000010494443524D434F4C41424F5241444F
      520400010000000000044E4F4D45010049000000010005574944544802000200
      32000556414C4F5208000400000000000000}
  end
end
