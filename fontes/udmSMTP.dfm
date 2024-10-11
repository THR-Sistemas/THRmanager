object dmSMTP: TdmSMTP
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Left = 360
  Top = 362
  Height = 150
  Width = 441
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 32
    Top = 35
  end
  object qAux2: TQuery
    DatabaseName = 'BD'
    Left = 88
    Top = 35
  end
  object qAuxColaborador: TQuery
    DatabaseName = 'BD'
    Left = 144
    Top = 35
  end
end
