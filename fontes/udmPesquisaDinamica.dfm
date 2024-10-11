object dmPesquisaDinamica: TdmPesquisaDinamica
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 195
  Top = 110
  Height = 176
  Width = 231
  object qPesquisaDinamica: TQuery
    DatabaseName = 'BD'
    Left = 152
    Top = 24
  end
  object dsPesquisaDinamica: TDataSource
    DataSet = qPesquisaDinamica
    Left = 48
    Top = 24
  end
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 48
    Top = 80
  end
end
