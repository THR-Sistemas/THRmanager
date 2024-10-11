object dmVigencia: TdmVigencia
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 193
  Top = 110
  Height = 158
  Width = 183
  object qVigencia: TQuery
    AfterInsert = qVigenciaAfterInsert
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM CRMVIGENCIARAT A'
      '  WHERE A.CODCOLIGADA = :CODCOLIGADA')
    Left = 68
    Top = 69
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qVigenciaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMVIGENCIARAT.CODCOLIGADA'
    end
    object qVigenciaDATAINICIAL: TDateTimeField
      FieldName = 'DATAINICIAL'
      Origin = 'BD.CRMVIGENCIARAT.DATAINICIAL'
    end
    object qVigenciaDATAFINAL: TDateTimeField
      FieldName = 'DATAFINAL'
      Origin = 'BD.CRMVIGENCIARAT.DATAFINAL'
    end
    object qVigenciaDIAINICIOMETA: TIntegerField
      FieldName = 'DIAINICIOMETA'
      Origin = 'BD.CRMVIGENCIARAT.DIAINICIOMETA'
    end
    object qVigenciaDIAFIMMETA: TIntegerField
      FieldName = 'DIAFIMMETA'
      Origin = 'BD.CRMVIGENCIARAT.DIAFIMMETA'
    end
  end
  object dsVigencia: TDataSource
    DataSet = qVigencia
    Left = 68
    Top = 17
  end
end
